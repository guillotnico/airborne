import '../entities/home_message.dart';

abstract interface class HomeRepository {
  Future<HomeMessage> fetchWelcome();
}
