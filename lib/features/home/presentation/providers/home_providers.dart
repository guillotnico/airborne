import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/datasources/home_remote_data_source.dart';
import '../../data/repositories/home_repository_impl.dart';
import '../../domain/entities/home_message.dart';
import '../../domain/repositories/home_repository.dart';

part 'home_providers.g.dart';

@Riverpod(keepAlive: true)
HomeRemoteDataSource homeRemoteDataSource(Ref ref) =>
    const HomeRemoteDataSourceFake();

@Riverpod(keepAlive: true)
HomeRepository homeRepository(Ref ref) =>
    HomeRepositoryImpl(ref.watch(homeRemoteDataSourceProvider));

@riverpod
Future<HomeMessage> homeWelcome(Ref ref) =>
    ref.watch(homeRepositoryProvider).fetchWelcome();
