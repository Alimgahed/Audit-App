import 'package:flutter_bloc/flutter_bloc.dart';
import 'master_data_state.dart';
import '../../data/models/master_data_models.dart';

class MasterDataCubit extends Cubit<MasterDataState> {
  MasterDataCubit() : super(const MasterDataState.initial());

  void loadMasterData() {
    emit(const MasterDataState.loading());
    
    Future.delayed(const Duration(milliseconds: 500), () {
      final suppliers = [
        const SupplierModel(
          id: 'SUP-001',
          name: 'مكتبة جرير',
          category: 'أدوات مكتبية',
          contactPerson: 'حسن علي',
          phone: '+9665000000',
          email: 'sales@jarir.com',
          balance: 0.0,
        ),
        const SupplierModel(
          id: 'SUP-002',
          name: 'شركة النظافة الحديثة',
          category: 'نظافة وضيافة',
          contactPerson: 'إبراهيم سعيد',
          phone: '+9665111111',
          email: 'clean@modern.com',
          balance: 1500.0,
        ),
      ];

      final thirdParties = [
        const ThirdPartyModel(
          id: 'TP-001',
          name: 'مصلحة الزكاة والدخل',
          type: 'جهة حكومية',
          description: 'الجهة المسؤولة عن تحصيل الضرائب والزكاة',
        ),
        const ThirdPartyModel(
          id: 'TP-002',
          name: 'وزارة التجارة',
          type: 'جهة حكومية',
          description: 'السجلات التجارية للعملاء',
        ),
      ];

      emit(MasterDataState.loaded(
        suppliers: suppliers,
        thirdParties: thirdParties,
      ));
    });
  }
}
