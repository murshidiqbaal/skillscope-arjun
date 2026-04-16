import 'package:flutter_riverpod/legacy.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../models/chat_message_model.dart';
import '../models/chat_session_model.dart';
import '../services/chat_api_service.dart';

class ChatState {
  final List<ChatMessageModel> messages;
  final List<ChatSessionModel> sessions;
  final String? activeSessionId;
  final bool isLoading;
  final bool isSessionLoading;
  final String? error;

  const ChatState({
    this.messages = const [],
    this.sessions = const [],
    this.activeSessionId,
    this.isLoading = false,
    this.isSessionLoading = false,
    this.error,
  });

  ChatState copyWith({
    List<ChatMessageModel>? messages,
    List<ChatSessionModel>? sessions,
    String? activeSessionId,
    bool? isLoading,
    bool? isSessionLoading,
    String? error,
  }) => ChatState(
    messages: messages ?? this.messages,
    sessions: sessions ?? this.sessions,
    activeSessionId: activeSessionId ?? this.activeSessionId,
    isLoading: isLoading ?? this.isLoading,
    isSessionLoading: isSessionLoading ?? this.isSessionLoading,
    error: error,
  );
}

class ChatNotifier extends StateNotifier<ChatState> {
  final ChatApiService _apiService;
  final _uuid = const Uuid();

  ChatNotifier(this._apiService) : super(const ChatState()) {
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await refreshSessions(loadActiveSessionMessages: true);
  }

  Future<void> refreshSessions({bool loadActiveSessionMessages = false}) async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      return;
    }

    state = state.copyWith(isSessionLoading: true, error: null);

    try {
      var sessions = await _apiService.getChatSessions(user.id);

      if (sessions.isEmpty) {
        final created = await _apiService.createSession(userId: user.id);
        sessions = [created];
      }

      final activeSessionId = _resolveActiveSessionId(sessions);

      state = state.copyWith(
        sessions: sessions,
        activeSessionId: activeSessionId,
        isSessionLoading: false,
      );

      if (loadActiveSessionMessages && activeSessionId != null) {
        await loadSessionMessages(activeSessionId, showLoader: false);
      }
    } catch (error) {
      state = state.copyWith(
        isSessionLoading: false,
        error: 'Failed to load chat sessions: $error',
      );
    }
  }

  Future<void> createNewSession() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      state = state.copyWith(error: 'User not authenticated');
      return;
    }

    state = state.copyWith(isSessionLoading: true, error: null);

    try {
      final created = await _apiService.createSession(userId: user.id);
      final updatedSessions = [created, ...state.sessions];

      state = state.copyWith(
        sessions: updatedSessions,
        activeSessionId: created.id,
        messages: const [],
        isSessionLoading: false,
      );
    } catch (error) {
      state = state.copyWith(
        isSessionLoading: false,
        error: 'Failed to create a new chat: $error',
      );
    }
  }

  Future<void> deleteSession(String sessionId) async {
    state = state.copyWith(isSessionLoading: true, error: null);

    try {
      await _apiService.deleteSession(sessionId);
      
      final updatedSessions = state.sessions.where((s) => s.id != sessionId).toList();
      String? newActiveId = state.activeSessionId;

      if (newActiveId == sessionId) {
        newActiveId = updatedSessions.isNotEmpty ? updatedSessions.first.id : null;
      }

      state = state.copyWith(
        sessions: updatedSessions,
        activeSessionId: newActiveId,
        isSessionLoading: false,
      );

      if (newActiveId != null) {
        await loadSessionMessages(newActiveId);
      } else {
        state = state.copyWith(messages: const []);
      }
    } catch (error) {
      state = state.copyWith(
        isSessionLoading: false,
        error: 'Failed to delete session: $error',
      );
    }
  }

  Future<void> selectSession(String sessionId) async {
    if (state.activeSessionId == sessionId) {
      return;
    }

    state = state.copyWith(activeSessionId: sessionId, error: null);
    await loadSessionMessages(sessionId);
  }

  Future<void> loadSessionMessages(
    String sessionId, {
    bool showLoader = true,
  }) async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      return;
    }

    if (showLoader) {
      state = state.copyWith(isLoading: true, error: null);
    }

    try {
      final history = await _apiService.getChatHistory(
        user.id,
        conversationId: sessionId,
      );

      state = state.copyWith(messages: history, isLoading: false);
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load chat history: $error',
      );
    }
  }

  Future<void> sendMessage(String text) async {
    final trimmedText = text.trim();
    if (trimmedText.isEmpty || state.isLoading) {
      return;
    }

    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      state = state.copyWith(error: 'User not authenticated');
      return;
    }

    var sessionId = state.activeSessionId;
    if (sessionId == null || sessionId.isEmpty) {
      try {
        final created = await _apiService.createSession(userId: user.id);
        sessionId = created.id;
        state = state.copyWith(
          sessions: [created, ...state.sessions],
          activeSessionId: sessionId,
          messages: const [],
        );
      } catch (error) {
        state = state.copyWith(
          error: 'Unable to create chat session. Please try again.',
        );
        return;
      }
    }

    final userMessage = ChatMessageModel(
      id: _uuid.v4(),
      userId: user.id,
      conversationId: sessionId,
      message: trimmedText,
      sender: 'user',
      createdAt: DateTime.now(),
    );

    state = state.copyWith(
      messages: [...state.messages, userMessage],
      isLoading: true,
      error: null,
    );

    try {
      await _apiService.saveMessage(userMessage);
      await _maybePromoteSessionTitle(sessionId, trimmedText);
    } catch (_) {
      // Keep chat responsive even if persistence fails temporarily.
    }

    try {
      final aiReply = await _apiService.sendMessage(
        trimmedText,
        conversationId: sessionId,
      );

      final aiMessage = ChatMessageModel(
        id: _uuid.v4(),
        userId: user.id,
        conversationId: sessionId,
        message: aiReply,
        sender: 'ai',
        createdAt: DateTime.now(),
      );

      state = state.copyWith(
        messages: [...state.messages, aiMessage],
        isLoading: false,
      );

      try {
        await _apiService.saveMessage(aiMessage);
      } catch (_) {
        // Keep chat responsive even if persistence fails temporarily.
      }
      await refreshSessions(loadActiveSessionMessages: false);
    } catch (error) {
      final errorMessage = ChatMessageModel(
        id: _uuid.v4(),
        userId: user.id,
        conversationId: sessionId,
        message: 'Bot Error: ${error.toString().replaceAll('Exception: ', '')}',
        sender: 'ai',
        isError: true,
        createdAt: DateTime.now(),
      );

      state = state.copyWith(
        messages: [...state.messages, errorMessage],
        isLoading: false,
        error: 'Failed to get response',
      );

      try {
        await _apiService.saveMessage(errorMessage);
      } catch (_) {
        // Keep chat responsive even if persistence fails temporarily.
      }
      await refreshSessions(loadActiveSessionMessages: false);
    }
  }

  String? _resolveActiveSessionId(List<ChatSessionModel> sessions) {
    if (sessions.isEmpty) {
      return null;
    }

    final current = state.activeSessionId;
    if (current != null && sessions.any((session) => session.id == current)) {
      return current;
    }

    return sessions.first.id;
  }

  ChatSessionModel? _findSessionById(String sessionId) {
    for (final session in state.sessions) {
      if (session.id == sessionId) {
        return session;
      }
    }
    return null;
  }

  Future<void> _maybePromoteSessionTitle(
    String sessionId,
    String firstUserMessage,
  ) async {
    final currentSession = _findSessionById(sessionId);
    if (currentSession == null) {
      return;
    }

    final title = currentSession.title.trim().toLowerCase();
    if (title != 'new chat' && title != 'new') {
      return;
    }

    final promotedTitle = _buildSessionTitle(firstUserMessage);
    await _apiService.updateSessionTitle(
      sessionId: sessionId,
      title: promotedTitle,
    );
  }

  String _buildSessionTitle(String text) {
    final compact = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (compact.length <= 38) {
      return compact;
    }
    return '${compact.substring(0, 38)}...';
  }
}

final chatProvider = StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  final apiService = ref.watch(chatApiServiceProvider);
  return ChatNotifier(apiService);
});
