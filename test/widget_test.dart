import 'package:airborne/app/app.dart';
import 'package:airborne/features/home/data/datasources/home_remote_data_source.dart';
import 'package:airborne/features/home/data/models/home_message_model.dart';
import 'package:airborne/features/home/presentation/providers/home_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _InstantHomeRemoteDataSource implements HomeRemoteDataSource {
  @override
  Future<HomeMessageModel> fetchWelcome() async => const HomeMessageModel(
        title: 'Bienvenue',
        body: 'test',
      );
}

void main() {
  testWidgets('airborne app démarre et affiche le message home', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          homeRemoteDataSourceProvider
              .overrideWithValue(_InstantHomeRemoteDataSource()),
        ],
        child: const AirborneApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('airborne'), findsOneWidget);
    expect(find.text('Bienvenue'), findsOneWidget);
    expect(find.text('test'), findsOneWidget);
  });
}
