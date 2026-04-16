import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_session_model.freezed.dart';
part 'chat_session_model.g.dart';

@freezed
abstract class ChatSessionModel with _$ChatSessionModel {
  const ChatSessionModel._();

  const factory ChatSessionModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String title,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @Default('') String lastMessage,
    DateTime? lastMessageAt,
    @Default(0) int messageCount,
  }) = _ChatSessionModel;

  String get effectiveSubtitle {
    if (lastMessage.trim().isNotEmpty) {
      return lastMessage;
    }
    return 'No messages yet';
  }

  factory ChatSessionModel.fromJson(Map<String, dynamic> json) =>
      _$ChatSessionModelFromJson(json);
}
