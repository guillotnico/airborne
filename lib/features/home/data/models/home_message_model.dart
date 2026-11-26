import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/home_message.dart';

part 'home_message_model.freezed.dart';
part 'home_message_model.g.dart';

@freezed
abstract class HomeMessageModel with _$HomeMessageModel {
  const HomeMessageModel._();

  const factory HomeMessageModel({
    required String title,
    required String body,
  }) = _HomeMessageModel;

  factory HomeMessageModel.fromJson(Map<String, dynamic> json) =>
      _$HomeMessageModelFromJson(json);

  HomeMessage toEntity() => HomeMessage(title: title, body: body);
}
