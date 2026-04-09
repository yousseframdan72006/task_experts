import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumi_orders/core/network/api_result.dart';
import 'package:lumi_orders/features/products_screen/logic/cubit/products_state.dart';
import 'package:lumi_orders/features/products_screen/data/repo/products_repo.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductsRepo _productsRepo;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  ProductsCubit(this._productsRepo) : super(ProductsInitial()) {
    _initConnectivityListener();
  }

  void _initConnectivityListener() {
    _connectivitySubscription =
        Connectivity().onConnectivityChanged.listen((results) {
      final isOnline = results.any((r) => r != ConnectivityResult.none);
      if (isOnline && (state is ProductsOffline || state is ProductsError)) {
        getProducts();
      }
    });
  }

  @override
  Future<void> close() {
    _connectivitySubscription?.cancel();
    return super.close();
  }

  Future<void> getProducts() async {
    emit(ProductsLoading());

    final result = await _productsRepo.getProducts();

    result.when(
      success: (response) => emit(ProductsLoaded(response.products)),
      failure: (_) async {
        final cached = await _productsRepo.getCachedProducts();
        if (cached.isNotEmpty) {
          emit(ProductsOffline(cached));
        } else {
          emit(ProductsError('لا يوجد اتصال بالإنترنت ولا توجد بيانات محفوظة'));
        }
      },
    );
  }
}
