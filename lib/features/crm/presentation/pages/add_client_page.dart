import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/client_model.dart';
import '../../data/models/sub_models/client_sub_models.dart';
import '../cubit/client_cubit.dart';

class AddClientPage extends StatefulWidget {
  const AddClientPage({super.key});

  @override
  State<AddClientPage> createState() => _AddClientPageState();
}

class _AddClientPageState extends State<AddClientPage> {
  int _currentStep = 0;
  final _formKey = GlobalKey<FormState>();

  // Basic Info Controllers
  final _codeCtrl = TextEditingController();
  final _nameArCtrl = TextEditingController();
  final _nameEnCtrl = TextEditingController();
  String _clientType = 'شركة مساهمة';
  String _industry = 'أخرى';

  // Legal Info Controllers
  final _taxNumberCtrl = TextEditingController();
  final _taxExpiryDateCtrl = TextEditingController();
  final _crNumberCtrl = TextEditingController();
  final _crExpiryDateCtrl = TextEditingController();
  final _vatNumberCtrl = TextEditingController();

  // Contact & Branch Controllers
  final _contactNameCtrl = TextEditingController();
  final _contactEmailCtrl = TextEditingController();
  final _contactPhoneCtrl = TextEditingController();
  final _branchNameCtrl = TextEditingController(text: 'الفرع الرئيسي');
  final _branchCityCtrl = TextEditingController();

  // Financial Controllers
  final _billingTypeCtrl = TextEditingController(text: 'شهري');
  final _currencyCtrl = TextEditingController(text: 'ر.س');
  final _bankNameCtrl = TextEditingController();
  final _accountNumCtrl = TextEditingController();
  final _ibanCtrl = TextEditingController();

  DateTime? _selectedTaxExpiry;
  DateTime? _selectedCrExpiry;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('إضافة عميل جديد'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
        ),
        body: Form(
          key: _formKey,
          child: Stepper(
            currentStep: _currentStep,
            onStepContinue: () {
              if (_currentStep < 3) {
                setState(() => _currentStep += 1);
              } else {
                _submitForm();
              }
            },
            onStepCancel: () {
              if (_currentStep > 0) {
                setState(() => _currentStep -= 1);
              } else {
                context.pop();
              }
            },
            controlsBuilder: (context, details) {
              return Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Row(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6E56), foregroundColor: Colors.white),
                      onPressed: details.onStepContinue,
                      child: Text(_currentStep == 3 ? 'حفظ وإنشاء العميل' : 'التالي'),
                    ),
                    const SizedBox(width: 16),
                    TextButton(
                      onPressed: details.onStepCancel,
                      child: const Text('رجوع', style: TextStyle(color: Colors.grey)),
                    ),
                  ],
                ),
              );
            },
            steps: [
              Step(
                title: const Text('البيانات الأساسية'),
                isActive: _currentStep >= 0,
                content: Column(
                  children: [
                    _buildTextField(_codeCtrl, 'كود العميل', isRequired: true),
                    _buildTextField(_nameArCtrl, 'الاسم بالعربية', isRequired: true),
                    _buildTextField(_nameEnCtrl, 'الاسم بالإنجليزية'),
                    DropdownButtonFormField<String>(
                      value: _clientType,
                      decoration: const InputDecoration(labelText: 'نوع العميل'),
                      items: ['شركة مساهمة', 'ذات مسئولية محدودة', 'تضامن', 'مؤسسة فردية']
                          .map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                      onChanged: (v) => setState(() => _clientType = v!),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: _industry,
                      decoration: const InputDecoration(labelText: 'القطاع'),
                      items: ['تقنية', 'تعليم', 'طبي', 'تجاري', 'صناعي', 'أخرى']
                          .map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                      onChanged: (v) => setState(() => _industry = v!),
                    ),
                  ],
                ),
              ),
              Step(
                title: const Text('البيانات القانونية'),
                isActive: _currentStep >= 1,
                content: Column(
                  children: [
                    _buildTextField(_taxNumberCtrl, 'الرقم الضريبي'),
                    _buildDatePicker('تاريخ انتهاء البطاقة الضريبية', _selectedTaxExpiry, (d) => setState(() => _selectedTaxExpiry = d)),
                    const SizedBox(height: 16),
                    _buildTextField(_crNumberCtrl, 'رقم السجل التجاري'),
                    _buildDatePicker('تاريخ انتهاء السجل التجاري', _selectedCrExpiry, (d) => setState(() => _selectedCrExpiry = d)),
                    const SizedBox(height: 16),
                    _buildTextField(_vatNumberCtrl, 'رقم القيمة المضافة'),
                  ],
                ),
              ),
              Step(
                title: const Text('بيانات التواصل والفروع'),
                isActive: _currentStep >= 2,
                content: Column(
                  children: [
                    const Text('جهة الاتصال الرئيسية', style: TextStyle(fontWeight: FontWeight.bold)),
                    _buildTextField(_contactNameCtrl, 'الاسم'),
                    _buildTextField(_contactEmailCtrl, 'البريد الإلكتروني'),
                    _buildTextField(_contactPhoneCtrl, 'رقم الهاتف'),
                    const Divider(),
                    const Text('الفرع الرئيسي', style: TextStyle(fontWeight: FontWeight.bold)),
                    _buildTextField(_branchCityCtrl, 'المدينة'),
                  ],
                ),
              ),
              Step(
                title: const Text('البيانات المالية والبنكية'),
                isActive: _currentStep >= 3,
                content: Column(
                  children: [
                    _buildTextField(_billingTypeCtrl, 'نوع الفوترة (مثال: شهري)'),
                    _buildTextField(_currencyCtrl, 'العملة'),
                    const Divider(),
                    const Text('الحساب البنكي', style: TextStyle(fontWeight: FontWeight.bold)),
                    _buildTextField(_bankNameCtrl, 'اسم البنك'),
                    _buildTextField(_accountNumCtrl, 'رقم الحساب'),
                    _buildTextField(_ibanCtrl, 'رقم الآيبان (IBAN)'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController ctrl, String label, {bool isRequired = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: isRequired ? (v) => v!.isEmpty ? 'هذا الحقل مطلوب' : null : null,
      ),
    );
  }

  Widget _buildDatePicker(String label, DateTime? selectedDate, Function(DateTime) onSelect) {
    return InkWell(
      onTap: () async {
        final d = await showDatePicker(
          context: context,
          initialDate: selectedDate ?? DateTime.now().add(const Duration(days: 365)),
          firstDate: DateTime(2000),
          lastDate: DateTime(2050),
        );
        if (d != null) onSelect(d);
      },
      child: InputDecorator(
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        child: Text(selectedDate != null ? selectedDate.toString().split(' ')[0] : 'اختر التاريخ'),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final newClient = ClientModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        clientCode: _codeCtrl.text,
        nameAr: _nameArCtrl.text,
        nameEn: _nameEnCtrl.text.isNotEmpty ? _nameEnCtrl.text : _nameArCtrl.text,
        clientType: _clientType,
        mainEmail: _contactEmailCtrl.text,
        mainPhone: _contactPhoneCtrl.text,
        industry: _industry,
        status: 'نشط',
        legalInfo: ClientLegalInfo(
          taxRegistrationNumber: _taxNumberCtrl.text,
          taxRegistrationExpiryDate: _selectedTaxExpiry,
          commercialRegistrationNumber: _crNumberCtrl.text,
          commercialRegistrationIssueDate: DateTime.now(),
          commercialRegistrationExpiryDate: _selectedCrExpiry ?? DateTime.now().add(const Duration(days: 365)),
          vatRegistrationNumber: _vatNumberCtrl.text,
          legalForm: _clientType,
        ),
        contactPersons: [
          ClientContactPerson(
            id: 'cp1',
            fullName: _contactNameCtrl.text.isNotEmpty ? _contactNameCtrl.text : 'مسؤول التواصل',
            position: 'المدير',
            email: _contactEmailCtrl.text,
            phone: _contactPhoneCtrl.text,
          ),
        ],
        branches: [
          ClientBranch(
            id: 'b1',
            branchName: _branchNameCtrl.text,
            country: 'السعودية',
            city: _branchCityCtrl.text,
            address: '',
          ),
        ],
        financialProfile: null,
        billingSettings: ClientBillingSettings(
          billingType: _billingTypeCtrl.text,
          currency: _currencyCtrl.text,
          paymentTerms: 'صافي ٣٠ يوم',
          creditLimit: 0,
        ),
        bankAccounts: [
          ClientBankAccount(
            id: 'bank1',
            bankName: _bankNameCtrl.text,
            branchName: 'الرئيسي',
            accountNumber: _accountNumCtrl.text,
            iban: _ibanCtrl.text,
            swiftCode: '',
            currency: _currencyCtrl.text,
          ),
        ],
        contracts: [],
        services: [],
      );

      context.read<ClientCubit>().addClient(newClient);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تمت إضافة العميل بنجاح!'), backgroundColor: Colors.green));
      context.pop();
    }
  }
}
