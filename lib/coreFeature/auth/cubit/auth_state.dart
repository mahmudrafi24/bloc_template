/*
 * @Author: Modacher Mahmud Rafi
 * @Date: 2026-04-25 02:21:22
 * @Email: work.rafi.mahmud@gmail.com
 */
import 'package:equatable/equatable.dart';

class AuthState extends Equatable {
  final String accessToken;
  final String refreshToken;
  final bool isLoading;

  const AuthState({this.accessToken = '', this.refreshToken = '', this.isLoading = false});

  AuthState copyWith({String? accessToken, String? refreshToken, bool? isLoading}) {
    return AuthState(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [accessToken, refreshToken, isLoading];
}
