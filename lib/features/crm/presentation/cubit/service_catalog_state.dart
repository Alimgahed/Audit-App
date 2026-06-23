import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/service_template_model.dart';

part 'service_catalog_state.freezed.dart';

@freezed
abstract class ServiceCatalogState with _$ServiceCatalogState {
  const factory ServiceCatalogState.initial() = _Initial;
  const factory ServiceCatalogState.loading() = _Loading;
  const factory ServiceCatalogState.loaded(List<ServiceTemplateModel> templates) = _Loaded;
  const factory ServiceCatalogState.error(String message) = _Error;
}
