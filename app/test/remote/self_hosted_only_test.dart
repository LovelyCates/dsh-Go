import 'package:dsh_app/remote/secret_store.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Remote stays disconnected until a server is configured', () async {
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer(
      overrides: [secretStoreProvider.overrideWithValue(MemorySecretStore())],
    );
    addTearDown(container.dispose);

    expect(container.read(relayBackendProvider).available, isFalse);

    await container.read(relayServerProvider.notifier).useServer('https://relay.example.com');
    final backend = container.read(relayBackendProvider);
    expect(backend.available, isTrue);
    expect(backend.serverLabel, 'relay.example.com');
  });
}
