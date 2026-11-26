import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_message.freezed.dart';

@freezed
abstract class HomeMessage with _$HomeMessage {
  const factory HomeMessage({
    required String title,
    required String body,
  }) = _HomeMessage;
}
