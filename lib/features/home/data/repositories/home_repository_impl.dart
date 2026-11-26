import '../../domain/entities/home_message.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._remote);

  final HomeRemoteDataSource _remote;

  @override
  Future<HomeMessage> fetchWelcome() async {
    final model = await _remote.fetchWelcome();
    return model.toEntity();
  }
}
