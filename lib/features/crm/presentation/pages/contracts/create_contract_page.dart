import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../cubit/client_cubit.dart';
import '../../cubit/service_catalog_cubit.dart';
import '../../widgets/contract_document_widget.dart';
import '../../cubit/service_catalog_state.dart';
import '../../../data/models/sub_models/client_sub_models.dart';
import 'package:intl/intl.dart' hide TextDirection;

class CreateContractPage extends StatefulWidget {
  final String clientId;
  const CreateContractPage({super.key, required this.clientId});

  @override
  State<CreateContractPage> createState() => _CreateContractPageState();
}

class _ServiceFormEntry {
  String? selectedServiceId;
  final TextEditingController basePriceCtrl = TextEditingController();
  final TextEditingController discountPctCtrl = TextEditingController(text: '0');
  final TextEditingController taxPctCtrl = TextEditingController(text: '15');
  bool isTaxIncluded = false;

  void dispose() {
    basePriceCtrl.dispose();
    discountPctCtrl.dispose();
    taxPctCtrl.dispose();
  }

  double get finalTotal {
    final basePrice = double.tryParse(basePriceCtrl.text) ?? 0;
    final discountPct = double.tryParse(discountPctCtrl.text) ?? 0;
    final taxPct = double.tryParse(taxPctCtrl.text) ?? 15;

    final discountAmount = basePrice * (discountPct / 100);
    final priceAfterDiscount = basePrice - discountAmount;
    
    if (isTaxIncluded) return priceAfterDiscount;
    return priceAfterDiscount + (priceAfterDiscount * (taxPct / 100));
  }
}

class _CreateContractPageState extends State<CreateContractPage> {
  int _currentStep = 0;
  final _formKey = GlobalKey<FormState>();

  // Basic Info
  final _secondPartyNameCtrl = TextEditingController();
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 365));
  DateTime _financialPeriodEnd = DateTime(DateTime.now().year, 12, 31);
  final _internalNotesCtrl = TextEditingController();

  // Services
  final List<ContractService> _selectedServices = [];
  final List<_ServiceFormEntry> _serviceEntries = [_ServiceFormEntry()];
  List<dynamic> _availableServices = [];

  @override
  void initState() {
    super.initState();
    context.read<ServiceCatalogCubit>().loadTemplates();
    _setupListeners(_serviceEntries.first);
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = context.read<ClientCubit>().state;
      state.maybeWhen(
        loaded: (clients) {
          final client = clients.firstWhere((c) => c.id == widget.clientId);
          if (mounted) {
            setState(() {
              _secondPartyNameCtrl.text = client.contactPersons.isNotEmpty 
                  ? client.contactPersons.first.fullName 
                  : '';
            });
          }
        },
        orElse: () {},
      );
    });
  }

  void _setupListeners(_ServiceFormEntry entry) {
    entry.basePriceCtrl.addListener(_updateLivePreview);
    entry.discountPctCtrl.addListener(_updateLivePreview);
    entry.taxPctCtrl.addListener(_updateLivePreview);
  }

  void _updateLivePreview() {
    setState(() {});
  }

  @override
  void dispose() {
    for (var entry in _serviceEntries) {
      entry.dispose();
    }
    super.dispose();
  }

  void _syncServices() {
    _selectedServices.clear();
    for (var entry in _serviceEntries) {
      if (entry.selectedServiceId == null || entry.basePriceCtrl.text.isEmpty) continue;
      
      final basePrice = double.tryParse(entry.basePriceCtrl.text) ?? 0;
      final discountPct = double.tryParse(entry.discountPctCtrl.text) ?? 0;
      final taxPct = double.tryParse(entry.taxPctCtrl.text) ?? 15;

      final discountAmount = basePrice * (discountPct / 100);
      final priceAfterDiscount = basePrice - discountAmount;
      
      double finalTotal = priceAfterDiscount;
      if (!entry.isTaxIncluded) {
        final taxAmount = priceAfterDiscount * (taxPct / 100);
        finalTotal = priceAfterDiscount + taxAmount;
      }

      final serviceTemplate = _availableServices.firstWhere((s) => s.id == entry.selectedServiceId);

      _selectedServices.add(ContractService(
        id: DateTime.now().millisecondsSinceEpoch.toString() + _selectedServices.length.toString(),
        serviceId: serviceTemplate.id,
        serviceName: serviceTemplate.serviceName,
        basePrice: basePrice,
        discountPercentage: discountPct,
        taxPercentage: taxPct,
        isTaxIncluded: entry.isTaxIncluded,
        finalTotal: finalTotal,
        contractBoilerplate: serviceTemplate.contractBoilerplate,
      ));
    }
  }

  double get _subtotal => _selectedServices.fold(0, (sum, s) => sum + s.basePrice);
  double get _totalDiscount => _selectedServices.fold(0, (sum, s) => sum + (s.basePrice * (s.discountPercentage / 100)));
  double get _totalTax {
    return _selectedServices.fold(0, (sum, s) {
      if (s.isTaxIncluded) return sum; 
      final priceAfterDiscount = s.basePrice - (s.basePrice * (s.discountPercentage / 100));
      return sum + (priceAfterDiscount * (s.taxPercentage / 100));
    });
  }
  double get _contractValue => _selectedServices.fold(0, (sum, s) => sum + s.finalTotal);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('إنشاء عقد جديد'),
          leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        ),
        body: Form(
          key: _formKey,
          child: Stepper(
            currentStep: _currentStep,
            type: StepperType.horizontal,
            onStepContinue: () {
              if (_currentStep == 0) {
                if (!_formKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('الرجاء إكمال البيانات الأساسية.')));
                  return;
                }
              }
              if (_currentStep == 1) {
                bool isValid = true;
                for (var entry in _serviceEntries) {
                  if (entry.selectedServiceId == null || entry.basePriceCtrl.text.trim().isEmpty) {
                    isValid = false;
                    break;
                  }
                }
                if (!isValid) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('الرجاء اختيار الخدمة وتحديد الأجر الأساسي لجميع الخدمات المضافة.')));
                  return;
                }
                _syncServices();
              }
              
              if (_currentStep < 2) {
                setState(() => _currentStep++);
              } else {
                _submitContract();
              }
            },
            onStepCancel: () {
              if (_currentStep > 0) {
                setState(() => _currentStep--);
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
                      child: Text(_currentStep == 2 ? 'توليد العقد والمراجعة' : 'التالي'),
                    ),
                    const SizedBox(width: 16),
                    TextButton(
                      onPressed: details.onStepCancel,
                      child: const Text('رجوع'),
                    ),
                  ],
                ),
              );
            },
            steps: [
              Step(
                title: const Text('البيانات الأساسية'),
                isActive: _currentStep >= 0,
                content: _buildBasicInfoStep(),
              ),
              Step(
                title: const Text('الخدمات والتسعير'),
                isActive: _currentStep >= 1,
                content: _buildServicesStep(),
              ),
              Step(
                title: const Text('الملخص والاعتماد'),
                isActive: _currentStep >= 2,
                content: _buildSummaryStep(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBasicInfoStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _secondPartyNameCtrl,
          decoration: const InputDecoration(labelText: 'اسم ممثل الطرف الثاني', border: OutlineInputBorder()),
          validator: (v) => v!.isEmpty ? 'مطلوب' : null,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildDatePicker('تاريخ التعاقد', _startDate, (d) => setState(() => _startDate = d))),
            const SizedBox(width: 16),
            Expanded(child: _buildDatePicker('تاريخ الانتهاء', _endDate, (d) => setState(() => _endDate = d))),
          ],
        ),
        const SizedBox(height: 16),
        _buildDatePicker('تاريخ انتهاء الفترة المالية محل التعاقد', _financialPeriodEnd, (d) => setState(() => _financialPeriodEnd = d)),
        const SizedBox(height: 16),
        TextFormField(
          controller: _internalNotesCtrl,
          decoration: const InputDecoration(labelText: 'ملاحظات داخلية', border: OutlineInputBorder()),
          maxLines: 3,
        ),
      ],
    );
  }

  Widget _buildDatePicker(String label, DateTime date, Function(DateTime) onSelect) {
    return InkWell(
      onTap: () async {
        final d = await showDatePicker(context: context, initialDate: date, firstDate: DateTime(2000), lastDate: DateTime(2050));
        if (d != null) onSelect(d);
      },
      child: InputDecorator(
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        child: Text(DateFormat('yyyy-MM-dd').format(date)),
      ),
    );
  }

  Widget _buildServicesStep() {
    return BlocBuilder<ServiceCatalogCubit, ServiceCatalogState>(
      builder: (context, state) {
        return state.maybeWhen(
          loaded: (services) {
            _availableServices = services;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ..._serviceEntries.asMap().entries.map((e) {
                  final index = e.key;
                  final entry = e.value;
                  return Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(8)),
                    child: Column(
                      children: [
                        DropdownButtonFormField<String>(
                          decoration: const InputDecoration(labelText: 'اختر الخدمة', border: OutlineInputBorder()),
                          value: entry.selectedServiceId,
                          items: services.map((s) => DropdownMenuItem(value: s.id, child: Text(s.serviceName))).toList(),
                          onChanged: (v) => setState(() => entry.selectedServiceId = v),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(child: TextFormField(controller: entry.basePriceCtrl, decoration: const InputDecoration(labelText: 'الأجر الأساسي', border: OutlineInputBorder()), keyboardType: TextInputType.number)),
                            const SizedBox(width: 8),
                            Expanded(child: TextFormField(controller: entry.discountPctCtrl, decoration: const InputDecoration(labelText: 'الخصم %', border: OutlineInputBorder()), keyboardType: TextInputType.number)),
                            const SizedBox(width: 8),
                            Expanded(child: TextFormField(controller: entry.taxPctCtrl, decoration: const InputDecoration(labelText: 'الضريبة %', border: OutlineInputBorder()), keyboardType: TextInputType.number)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        CheckboxListTile(
                          title: const Text('السعر شامل الضريبة؟'),
                          value: entry.isTaxIncluded,
                          onChanged: (v) => setState(() => entry.isTaxIncluded = v!),
                          controlAffinity: ListTileControlAffinity.leading,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(4)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('الإجمالي المتوقع للخدمة:'),
                              Text('${entry.finalTotal.toStringAsFixed(2)} ر.س', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.blue)),
                            ],
                          ),
                        ),
                        if (_serviceEntries.length > 1)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton.icon(
                              onPressed: () {
                                setState(() {
                                  entry.dispose();
                                  _serviceEntries.removeAt(index);
                                });
                              },
                              icon: const Icon(Icons.delete, color: Colors.red),
                              label: const Text('حذف الخدمة', style: TextStyle(color: Colors.red)),
                            ),
                          )
                      ],
                    ),
                  );
                }),
                Align(
                  alignment: Alignment.centerLeft,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF0F6E56)),
                    onPressed: () {
                      setState(() {
                        final newEntry = _ServiceFormEntry();
                        _setupListeners(newEntry);
                        _serviceEntries.add(newEntry);
                      });
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('إضافة خدمة أخرى'),
                  ),
                )
              ],
            );
          },
          orElse: () => const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  Widget _buildSummaryStep() {
    return BlocBuilder<ClientCubit, ClientState>(
      builder: (context, state) {
        return state.maybeWhen(
          loaded: (clients) {
            final client = clients.firstWhere((c) => c.id == widget.clientId);
            final tempContract = ClientContract(
              id: 'draft',
              contractNumber: 'draft',
              contractType: 'عقد مهني',
              status: 'مسودة',
              startDate: _startDate,
              endDate: _endDate,
              financialPeriodEnd: _financialPeriodEnd,
              secondPartyName: _secondPartyNameCtrl.text,
              services: _selectedServices,
              subtotal: _subtotal,
              totalDiscount: _totalDiscount,
              totalTax: _totalTax,
              contractValue: _contractValue,
              internalNotes: _internalNotesCtrl.text,
              signatureStatus: 'Draft',
            );
            return ContractDocumentWidget(contract: tempContract, client: client, isPreviewMode: true);
          },
          orElse: () => const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  void _submitContract() {
    if (!_formKey.currentState!.validate() || _selectedServices.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('الرجاء إكمال البيانات وإضافة خدمة واحدة على الأقل.')));
      return;
    }

    final contractId = 'CONT-${DateTime.now().millisecondsSinceEpoch}';
    final contract = ClientContract(
      id: contractId,
      contractNumber: contractId,
      contractType: 'عقد تقديم خدمات',
      secondPartyName: _secondPartyNameCtrl.text,
      startDate: _startDate,
      endDate: _endDate,
      financialPeriodEnd: _financialPeriodEnd,
      services: _selectedServices,
      subtotal: _subtotal,
      totalDiscount: _totalDiscount,
      totalTax: _totalTax,
      contractValue: _contractValue,
      status: 'مسودة',
      signatureStatus: 'Pending',
      internalNotes: _internalNotesCtrl.text,
    );

    context.read<ClientCubit>().addContractToClient(widget.clientId, contract);
    
    // Navigate to preview page
    context.pushReplacement('/clients/${widget.clientId}/contracts/$contractId/preview');
  }
}
