import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repwise/features/auth/domain/auth_repository.dart';
import 'package:repwise/features/auth/presentation/controllers/auth_controller.dart';
import 'package:repwise/shared/models/models.dart';

/// Starts an OAuth flow the way Supabase does on a phone: the browser opens
/// and the method returns before any session exists.
class _RedirectingAuthRepository implements AuthRepository {
  _RedirectingAuthRepository(this.error);
  final Object error;

  @override
  Future<AppUser> signInWithGoogle() async => throw error;

  @override
  Future<AppUser> signInWithApple() async => throw error;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

List<AsyncValue<void>> _statesDuring(Object error, Future<void> Function(AuthController) action) {
  final container = ProviderContainer(
    overrides: [authRepositoryProvider.overrideWithValue(_RedirectingAuthRepository(error))],
  );
  addTearDown(container.dispose);
  final seen = <AsyncValue<void>>[];
  container.listen(authControllerProvider, (_, next) => seen.add(next), fireImmediately: false);
  action(container.read(authControllerProvider.notifier));
  return seen;
}

void main() {
  test('waiting for the Google redirect never shows as an error', () async {
    final seen = _statesDuring(StateError('OAuth flow started; awaiting redirect.'), (c) => c.signInWithGoogle());
    await pumpEventQueue();
    expect(seen.where((s) => s.hasError), isEmpty);
    expect(seen.last, const AsyncData<void>(null));
  });

  test('closing the Apple sheet never shows as an error', () async {
    final seen = _statesDuring(StateError('Sign-in cancelled.'), (c) => c.signInWithApple());
    await pumpEventQueue();
    expect(seen.where((s) => s.hasError), isEmpty);
  });

  test('a real Google sign-in failure still shows', () async {
    final seen = _statesDuring(Exception('network down'), (c) => c.signInWithGoogle());
    await pumpEventQueue();
    expect(seen.last.hasError, isTrue);
  });
}
