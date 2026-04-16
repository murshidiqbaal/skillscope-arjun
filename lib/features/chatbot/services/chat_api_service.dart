import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/constants/app_constants.dart';
import '../models/chat_message_model.dart';
import '../models/chat_session_model.dart';

class ChatApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: AppConstants.fastapiBaseUrl));
  final _supabase = Supabase.instance.client;

  Future<String> sendMessage(String message, {String? conversationId}) async {
    try {
      final response = await _dio.post(
        '/chat',
        data: {
          'message': message,
          if (conversationId != null) 'conversation_id': conversationId,
        },
        options: Options(
          sendTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );

      if (response.statusCode == 200) {
        final botResponse = response.data['reply'];
        if (botResponse == null) {
          throw Exception('Backend returned empty response');
        }
        return botResponse.toString();
      }

      throw Exception('Server returned ${response.statusCode}');
    } on DioException catch (error) {
      String message = 'Connection failed';
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        message = 'Request timed out. Please try again.';
      } else if (error.response?.data != null &&
          error.response?.data['detail'] != null) {
        message = error.response?.data['detail'];
      }
      throw Exception(message);
    } catch (error) {
      throw Exception('Unexpected error: $error');
    }
  }

  Future<ChatSessionModel> createSession({
    required String userId,
    String? title,
  }) async {
    final now = DateTime.now().toUtc();
    final sessionTitle = (title?.trim().isNotEmpty ?? false)
        ? title!.trim()
        : 'New Chat';

    final row = await _supabase
        .from('chat_sessions')
        .insert({
          'user_id': userId,
          'title': sessionTitle,
          'created_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
        })
        .select()
        .single();

    return ChatSessionModel.fromJson(Map<String, dynamic>.from(row));
  }

  Future<void> updateSessionTitle({
    required String sessionId,
    required String title,
  }) async {
    await _supabase
        .from('chat_sessions')
        .update({
          'title': title,
          'updated_at': DateTime.now().toUtc().toIso8601String(),
        })
        .eq('id', sessionId);
  }

  Future<void> deleteSession(String sessionId) async {
    // Delete session (assuming cascading delete for messages in DB)
    await _supabase.from('chat_sessions').delete().eq('id', sessionId);
  }

  Future<void> touchSession(String sessionId) async {
    await _supabase
        .from('chat_sessions')
        .update({'updated_at': DateTime.now().toUtc().toIso8601String()})
        .eq('id', sessionId);
  }

  Future<void> saveMessage(ChatMessageModel message) async {
    await _supabase.from('chat_messages').insert(message.toJson());
    await touchSession(message.conversationId);
  }

  Future<List<ChatMessageModel>> getChatHistory(
    String userId, {
    String? conversationId,
  }) async {
    var query = _supabase.from('chat_messages').select().eq('user_id', userId);

    if (conversationId != null && conversationId.isNotEmpty) {
      query = query.eq('conversation_id', conversationId);
    }

    final response = await query.order('created_at', ascending: true);
    return (response as List)
        .map((row) => ChatMessageModel.fromJson(Map<String, dynamic>.from(row)))
        .toList();
  }

  Future<List<ChatSessionModel>> getChatSessions(String userId) async {
    final sessionRows = await _supabase
        .from('chat_sessions')
        .select()
        .eq('user_id', userId)
        .order('updated_at', ascending: false);

    final sessions = (sessionRows as List)
        .map((row) => ChatSessionModel.fromJson(Map<String, dynamic>.from(row)))
        .toList();

    if (sessions.isEmpty) {
      return const [];
    }

    final messageRows = await _supabase
        .from('chat_messages')
        .select('conversation_id,message,created_at')
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    final latestByConversation = <String, Map<String, dynamic>>{};
    final countByConversation = <String, int>{};

    for (final row in (messageRows as List)) {
      final message = Map<String, dynamic>.from(row);
      final conversationId = (message['conversation_id'] ?? '').toString();
      if (conversationId.isEmpty) {
        continue;
      }

      countByConversation[conversationId] =
          (countByConversation[conversationId] ?? 0) + 1;

      latestByConversation.putIfAbsent(conversationId, () => message);
    }

    return sessions.map((session) {
      final latest = latestByConversation[session.id];
      return session.copyWith(
        lastMessage: latest?['message']?.toString() ?? '',
        lastMessageAt: _parseDateTime(latest?['created_at']),
        messageCount: countByConversation[session.id] ?? 0,
      );
    }).toList();
  }

  DateTime? _parseDateTime(dynamic value) {
    if (value == null) {
      return null;
    }
    return DateTime.tryParse(value.toString());
  }
}

final chatApiServiceProvider = Provider((ref) => ChatApiService());
