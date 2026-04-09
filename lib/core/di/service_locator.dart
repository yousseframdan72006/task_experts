import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:lumi_orders/core/network/dio_factory.dart';
import 'package:lumi_orders/core/network/api_service.dart';
import 'package:lumi_orders/features/products_screen/data/local/products_local_data_source.dart';
import 'package:lumi_orders/features/products_screen/data/repo/products_repo.dart';
import 'package:lumi_orders/features/products_screen/logic/cubit/products_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  Dio dio = DioFactory.getDio();
  getIt.registerLazySingleton<ApiService>(() => ApiService(dio));

  getIt.registerLazySingleton<ProductsLocalDataSource>(
      () => ProductsLocalDataSource());

  getIt.registerLazySingleton<ProductsRepo>(
      () => ProductsRepo(getIt(), getIt()));

  getIt.registerFactory<ProductsCubit>(() => ProductsCubit(getIt()));
}
