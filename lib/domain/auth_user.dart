import 'package:equatable/equatable.dart';

class AuthUser extends Equatable {
  const AuthUser({required this.uid, required this.email, this.displayName});
  final String uid, email;
  final String? displayName;
  String get label =>
      (displayName?.trim().isNotEmpty ?? false) ? displayName!.trim() : email;
  @override
  List<Object?> get props => [uid, email, displayName];
}
