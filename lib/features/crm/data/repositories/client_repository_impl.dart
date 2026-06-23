import '../../domain/repositories/client_repository.dart';
import '../../data/models/client_model.dart';
import '../../../../core/utils/dummy_data_generator.dart';

class ClientRepositoryImpl implements ClientRepository {
  List<ClientModel> get _clients => DummyDataGenerator.clients;

  @override
  Future<List<ClientModel>> getClients() async {
    await Future.delayed(const Duration(milliseconds: 300)); // Simulate latency
    return _clients;
  }

  @override
  Future<void> addClient(ClientModel client) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _clients.add(client);
  }

  @override
  Future<void> updateClient(ClientModel client) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _clients.indexWhere((e) => e.id == client.id);
    if (index != -1) {
      _clients[index] = client;
    }
  }

  @override
  Future<void> deleteClient(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _clients.removeWhere((e) => e.id == id);
  }
}
