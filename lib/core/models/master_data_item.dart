import 'package:freezed_annotation/freezed_annotation.dart';

part 'master_data_item.freezed.dart';
part 'master_data_item.g.dart';

@freezed
abstract class MasterDataItem with _$MasterDataItem {
  const MasterDataItem._();
  const factory MasterDataItem({
    required String id,
    required String code,
    required String nameEn,
    required String nameAr,
    @Default(true) bool isActive,
    String? description,
  }) = _MasterDataItem;

  factory MasterDataItem.fromJson(Map<String, dynamic> json) => _$MasterDataItemFromJson(json);
}
