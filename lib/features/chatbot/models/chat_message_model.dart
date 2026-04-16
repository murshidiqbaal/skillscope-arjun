import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_message_model.freezed.dart';
part 'chat_message_model.g.dart';

@freezed
abstract class ChatMessageModel with _$ChatMessageModel {
  const ChatMessageModel._();

  const factory ChatMessageModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'conversation_id') required String conversationId,
    required String message,
    required String sender, // 'user' or 'ai'
    @JsonKey(name: 'is_error') @Default(false) bool isError,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _ChatMessageModel;

  bool get isUser => sender == 'user';

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageModelFromJson(json);
}
