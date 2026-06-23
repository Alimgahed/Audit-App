import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_note_model.freezed.dart';
part 'review_note_model.g.dart';

@freezed
abstract class ReviewNoteModel with _$ReviewNoteModel {
  const ReviewNoteModel._();

  const factory ReviewNoteModel({
    required String id,
    required String workingPaperId,
    required String reviewerId,
    required String noteText,
    required bool isResolved,
    required DateTime createdAt,
    String? resolutionText,
  }) = _ReviewNoteModel;

  factory ReviewNoteModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewNoteModelFromJson(json);
}
