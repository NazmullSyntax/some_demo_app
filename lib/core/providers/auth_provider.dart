// lib/core/providers/auth_provider.dart
import 'package:desh_explorer/core/models/user_model.dart';
import 'package:desh_explorer/core/services/firebase_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  final UserModel? user;
  final bool isAuthenticated;
  final bool isLoading;

  AuthState({
    this.user,
    this.isAuthenticated = false,
    this.isLoading = false,
  });

  AuthState copyWith({
    UserModel? user,
    bool? isAuthenticated,
    bool? isLoading,
  }) {
    return AuthState(
      user: user ?? this.user,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState()) {
    _checkAuthStatus();
  }

  void _checkAuthStatus() async {
    state = state.copyWith(isLoading: true);
    final currentUser = FirebaseService.getCurrentUser();
    if (currentUser != null) {
      final userData = await FirebaseService.getDocument(
        'users',
        currentUser.uid,
      );
      if (userData.exists) {
        state = state.copyWith(
          user: UserModel.fromMap(userData.data() as Map<String, dynamic>),
          isAuthenticated: true,
          isLoading: false,
        );
      }
    } else {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> signInWithEmail(String email, String password) async {
    state = state.copyWith(isLoading: true);
    try {
      final user = await FirebaseService.signInWithEmail(email, password);
      if (user != null) {
        final userData = await FirebaseService.getDocument('users', user.uid);
        state = state.copyWith(
          user: UserModel.fromMap(userData.data() as Map<String, dynamic>),
          isAuthenticated: true,
          isLoading: false,
        );
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
      rethrow;
    }
  }

  Future<void> signUpWithEmail(String email, String password, String name) async {
    state = state.copyWith(isLoading: true);
    try {
      final user = await FirebaseService.signUpWithEmail(email, password, name);
      if (user != null) {
        state = state.copyWith(
          user: UserModel(
            id: user.uid,
            name: name,
            email: email,
          ),
          isAuthenticated: true,
          isLoading: false,
        );
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
      rethrow;
    }
  }

  Future<void> signInWithGoogle() async {
    state = state.copyWith(isLoading: true);
    try {
      final user = await FirebaseService.signInWithGoogle();
      if (user != null) {
        state = state.copyWith(
          user: UserModel(
            id: user.uid,
            name: user.displayName ?? 'User',
            email: user.email ?? '',
          ),
          isAuthenticated: true,
          isLoading: false,
        );
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
      rethrow;
    }
  }

  Future<void> resetPassword(String email) async {
    state = state.copyWith(isLoading: true);
    try {
      await FirebaseService.resetPassword(email);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
      rethrow;
    }
  }

  Future<void> signOut() async {
    await FirebaseService.signOut();
    state = AuthState();
  }
}

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});