import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class Unauthenticated extends AuthState {}

class Authenticated extends AuthState {
  final String role; // 'admin', 'employee', 'client'

  const Authenticated({required this.role});

  @override
  List<Object?> get props => [role];
}
