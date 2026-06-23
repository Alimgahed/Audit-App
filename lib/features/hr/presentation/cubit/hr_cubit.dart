import 'package:flutter_bloc/flutter_bloc.dart';
import 'hr_state.dart';
import '../../data/models/hr_models.dart';

class HrCubit extends Cubit<HrState> {
  HrCubit() : super(const HrState.initial());

  void loadEmployees() {
    emit(const HrState.loading());
    
    // بيانات وهمية (Dummy Data) للموظفين والعهد
    Future.delayed(const Duration(milliseconds: 500), () {
      final dummyEmployees = [
        EmployeeModel(
          id: 'EMP-001',
          fullName: 'أحمد محمود السيد',
          position: 'مراجع أول',
          department: 'المراجعة الخارجية',
          baseSalary: 15000,
          joinDate: DateTime(2020, 3, 1),
          status: 'نشط',
          pettyCash: [
            PettyCashModel(
              id: 'PC-001',
              employeeId: 'EMP-001',
              amount: 5000,
              type: 'عهدة سفر',
              issueDate: DateTime.now().subtract(const Duration(days: 10)),
              status: 'مفتوحة',
              description: 'بدلات سفر وانتقالات لمأمورية الإسكندرية',
            ),
          ],
          salaries: [
            SalaryModel(id: 's1', payrollElement: 'الراتب الأساسي', amount: 15000, date: DateTime.now()),
            SalaryModel(id: 's2', payrollElement: 'بدل انتقال', amount: 2000, date: DateTime.now()),
            SalaryModel(id: 's3', payrollElement: 'خصم تأخير', amount: -500, date: DateTime.now()),
          ],
        ),
        EmployeeModel(
          id: 'EMP-002',
          fullName: 'سارة خالد كامل',
          position: 'مدير الموارد البشرية',
          department: 'الشؤون الإدارية',
          baseSalary: 25000,
          joinDate: DateTime(2018, 5, 15),
          status: 'نشط',
          pettyCash: [
            PettyCashModel(
              id: 'PC-002',
              employeeId: 'EMP-002',
              amount: 10000,
              type: 'عهدة مستديمة',
              issueDate: DateTime(2023, 1, 1),
              status: 'مفتوحة',
              description: 'مصروفات مكتبية ونثرية شهرية',
            ),
          ],
          salaries: [
            SalaryModel(id: 's4', payrollElement: 'الراتب الأساسي', amount: 25000, date: DateTime.now()),
            SalaryModel(id: 's5', payrollElement: 'مكافأة أداء', amount: 5000, date: DateTime.now()),
          ],
        ),
        EmployeeModel(
          id: 'EMP-003',
          fullName: 'محمد إبراهيم توفيق',
          position: 'محاسب حديث',
          department: 'المراجعة',
          baseSalary: 8000,
          joinDate: DateTime(2024, 1, 10),
          status: 'نشط',
          pettyCash: [],
          salaries: [
            SalaryModel(id: 's6', payrollElement: 'الراتب الأساسي', amount: 8000, date: DateTime.now()),
          ],
        ),
      ];
      emit(HrState.loaded(dummyEmployees));
    });
  }
}
