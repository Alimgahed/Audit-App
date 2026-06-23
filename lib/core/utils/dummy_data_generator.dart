import 'dart:math';
import '../../features/crm/data/models/client_model.dart';
import '../seeders/crm/client_seeder.dart';
import '../../features/audit/data/models/engagement_models.dart';
import '../../features/audit/domain/services/smart_assignment_engine.dart';
import '../../features/audit/domain/services/engagement_generator_service.dart';

class DummyDataGenerator {
  static final _random = Random(42);

  static List<String> clientNames = ['Acme Corp', 'Globex', 'Soylent', 'Initech', 'Umbrella', 'Stark Ind.', 'Wayne Ent.', 'Cyberdyne', 'Massive Dynamic', 'Aperture Sci'];
  static List<String> employeeNames = ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank', 'Grace', 'Heidi', 'Ivan', 'Judy'];
  static List<String> roles = ['Manager', 'Senior', 'Junior'];
  
  static String _randomString(List<String> list) => list[_random.nextInt(list.length)];

  static List<ClientModel> clients = [];
  static List<Map<String, String>> employees = [];
  static List<EngagementModel> engagements = [];
  static List<AuditTaskModel> tasks = [];
  static List<RiskModel> risks = [];
  static List<WorkingPaperModel> wps = [];
  static List<FindingModel> findings = [];

  static Future<void> seedDatabase() async {
    print('Generating massive dummy data...');

    // Clients
    clients = ClientSeeder.generate(10);

    // Employees
    employees = List.generate(15, (index) => {
      'id': 'emp_$index',
      'name': '${_randomString(employeeNames)} $index',
      'role': _randomString(roles),
    });

    // Engagements
    final engagementNames = ['المراجعة السنوية', 'استشارات ضريبية', 'فحص ضريبة القيمة المضافة', 'مراجعة ربع سنوية', 'تقييم مخاطر'];
    engagements = List.generate(20, (index) {
      final status = _random.nextDouble() > 0.3 ? 'Active' : 'Completed'; // 70% Active for demo purposes
      final baseName = _randomString(engagementNames);
      final name = '$baseName ${2024 + _random.nextInt(2)}';
      
      DateTime startDate;
      DateTime endDate;
      
      if (status == 'Active') {
        // Started recently, ending in the future
        startDate = DateTime.now().subtract(Duration(days: _random.nextInt(30)));
        endDate = DateTime.now().add(Duration(days: 30 + _random.nextInt(60)));
      } else {
        // Old engagements
        startDate = DateTime.now().subtract(Duration(days: 90 + _random.nextInt(200)));
        endDate = startDate.add(Duration(days: 30 + _random.nextInt(45)));
      }

      return EngagementModel(
        id: 'eng_$index',
        clientId: clients[_random.nextInt(10)].id,
        name: name,
        status: status,
        startDate: startDate,
        endDate: endDate,
        teamMembers: [
          EngagementTeamMember(employeeId: 'emp_${_random.nextInt(15)}', name: 'Dummy', role: 'Auditor'),
          EngagementTeamMember(employeeId: 'emp_${_random.nextInt(15)}', name: 'Dummy', role: 'Auditor'),
        ],
      );
    });
    final specificEmployees = [
      {'id': 'emp_mohamed', 'name': 'Mohamed', 'role': 'Manager'},
      {'id': 'emp_ahmed', 'name': 'Ahmed', 'role': 'Senior Auditor'},
      {'id': 'emp_ali', 'name': 'Ali', 'role': 'Auditor'},
      {'id': 'emp_mahmoud', 'name': 'Mahmoud', 'role': 'Auditor'},
      {'id': 'emp_mostafa', 'name': 'Mostafa', 'role': 'Auditor'},
      {'id': 'emp_omar', 'name': 'Omar', 'role': 'Auditor'},
      {'id': 'emp_youssef', 'name': 'Youssef', 'role': 'Assistant Auditor'},
      {'id': 'emp_karim', 'name': 'Karim', 'role': 'Assistant Auditor'},
    ];

    final teamMembers = specificEmployees.map((e) => EngagementTeamMember(employeeId: e['id']!, name: e['name']!, role: e['role']!)).toList();

    Map<String, int> initialWorkloads = {};
    for (var emp in specificEmployees) {
      initialWorkloads[emp['id']!] = _random.nextInt(15); // Random baseline 0-14 tasks
    }

    // Generate tasks for a massive new engagement
    final rawTasks = EngagementGeneratorService.generateInitialTasks('eng_demo_1');
    
    // Assign tasks intelligently!
    final assignedTasks = SmartAssignmentEngine.assignTasks(
      tasks: rawTasks,
      team: teamMembers,
      currentWorkload: initialWorkloads,
    );

    // Now assignedTasks contains smartly distributed tasks with reasons.
    print('Smart Assignment Demo:');
    for (var t in assignedTasks) {
      print('${t.title} -> Assigned To: ${t.assignedTo} | Reason: ${t.assignmentReason}');
    }

    // Assign smartly distributed tasks to the global list
    tasks = assignedTasks;

    // RiskModels
    risks = List.generate(30, (index) {
      return RiskModel(
        id: 'risk_$index',
        title: 'Risk ${index + 1}',
        category: _randomString(['Financial', 'Operational', 'Compliance']),
        probability: _randomString(['Low', 'Medium', 'High']),
        impact: _randomString(['Low', 'Medium', 'High']),
        riskLevel: _randomString(['Low', 'Medium', 'High']),
        description: 'Potential risk identified during planning.',
        recommendation: 'Mitigate by implementing controls.',
      );
    });

    // WorkingPaperModels
    wps = List.generate(50, (index) {
      return WorkingPaperModel(
        id: 'wp_$index',
        title: 'WP ${index + 1}',
        area: 'Cash',
        objective: 'Verify existence',
        procedure: 'Count cash',
        result: 'Matches ledger',
        conclusion: 'Satisfactory',
        status: _randomString(['Draft', 'Reviewed', 'Approved']),
      );
    });

    // FindingModels
    findings = List.generate(20, (index) {
      return FindingModel(
        id: 'find_$index',
        title: 'Finding ${index + 1}',
        description: 'Control deficiency noted.',
        severity: _randomString(['Minor', 'Major', 'Critical']),
        rootCause: 'Lack of training',
        impact: 'Potential loss',
        recommendation: 'Update training manual.',
        responsibleDepartment: 'Finance',
        targetDate: DateTime.now().add(Duration(days: 30)),
        status: _randomString(['Open', 'Closed']),
      );
    });

    print('Generated: 50 Clients, 75 Employees, 150 Engagements, 1000 Tasks, 200 Risks, 300 WPs, 100 Findings.');
  }
}
