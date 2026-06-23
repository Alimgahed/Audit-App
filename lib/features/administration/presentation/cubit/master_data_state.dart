import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/master_data_models.dart';

part 'master_data_state.freezed.dart';

@freezed
abstract class MasterDataState with _$MasterDataState {
  const factory MasterDataState.initial() = _Initial;
  const factory MasterDataState.loading() = _Loading;
  const factory MasterDataState.loaded({
    required List<SupplierModel> suppliers,
    required List<ThirdPartyModel> thirdParties,
  }) = _Loaded;
  const factory MasterDataState.error(String message) = _Error;
}
