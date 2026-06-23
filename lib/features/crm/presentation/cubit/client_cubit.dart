import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/repositories/client_repository.dart';
import '../../data/models/client_model.dart';
import '../../data/models/sub_models/client_sub_models.dart';

part 'client_cubit.freezed.dart';
part 'client_state.dart';

class ClientCubit extends Cubit<ClientState> {
  final ClientRepository repository;

  ClientCubit({required this.repository}) : super(const ClientState.initial());

  Future<void> fetchClients() async {
    emit(const ClientState.loading());
    try {
      final clients = await repository.getClients();
      emit(ClientState.loaded(clients));
    } catch (e) {
      emit(ClientState.error(e.toString()));
    }
  }

  Future<void> addClient(ClientModel client) async {
    emit(const ClientState.loading());
    try {
      await repository.addClient(client);
      final clients = await repository.getClients();
      emit(ClientState.loaded(clients));
    } catch (e) {
      emit(ClientState.error(e.toString()));
    }
  }
  Future<void> updateClient(ClientModel client) async {
    emit(const ClientState.loading());
    try {
      await repository.updateClient(client);
      final clients = await repository.getClients();
      emit(ClientState.loaded(clients));
    } catch (e) {
      emit(ClientState.error(e.toString()));
    }
  }

  Future<void> addContractToClient(String clientId, ClientContract contract) async {
    state.maybeWhen(
      loaded: (clients) async {
        try {
          final client = clients.firstWhere((c) => c.id == clientId);
          final updatedClient = client.copyWith(
            contracts: [...client.contracts, contract],
          );
          await updateClient(updatedClient);
        } catch (e) {
          emit(ClientState.error(e.toString()));
        }
      },
      orElse: () {},
    );
  }

  Future<void> updateContractSignatureStatus(String clientId, String contractId, String status) async {
    state.maybeWhen(
      loaded: (clients) async {
        try {
          final client = clients.firstWhere((c) => c.id == clientId);
          final updatedContracts = client.contracts.map((c) {
            if (c.id == contractId) {
              return c.copyWith(signatureStatus: status);
            }
            return c;
          }).toList();
          final updatedClient = client.copyWith(contracts: updatedContracts);
          await updateClient(updatedClient);
        } catch (e) {
          emit(ClientState.error(e.toString()));
        }
      },
      orElse: () {},
    );
  }
}
