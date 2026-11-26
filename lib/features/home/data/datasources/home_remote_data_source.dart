import '../models/home_message_model.dart';

abstract interface class HomeRemoteDataSource {
  Future<HomeMessageModel> fetchWelcome();
}

class HomeRemoteDataSourceFake implements HomeRemoteDataSource {
  const HomeRemoteDataSourceFake();

  @override
  Future<HomeMessageModel> fetchWelcome() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return const HomeMessageModel(
      title: 'Bienvenue sur airborne',
      body: 'Ton app Flutter avec Shorebird, Riverpod et go_router est prête à décoller.',
    );
  }
}
