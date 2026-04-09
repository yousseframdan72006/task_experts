import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumi_orders/core/di/service_locator.dart';
import 'package:lumi_orders/core/widgets/app_bar_widget.dart';
import 'package:lumi_orders/features/products_screen/logic/cubit/products_cubit.dart';
import 'package:lumi_orders/features/products_screen/logic/cubit/products_state.dart';
import 'package:lumi_orders/features/products_screen/ui/widgets/products_body_widget.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProductsCubit>()..getProducts(),
      child: const _OrdersScreenBody(),
    );
  }
}

class _OrdersScreenBody extends StatelessWidget {
  const _OrdersScreenBody();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FBFF), // Light background
      extendBodyBehindAppBar: true,
      appBar: const CustomAppBar(
        title: 'الطلبات',
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFE0F7FA), // Light cyan
              Color(0xFFFFF0F5), // Lavender blush/pink
              Color(0xFFFFF8E1), // Light pastel yellow/peach
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, state) {
            if (state is ProductsLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.purpleAccent),
              );
            }
            return SingleChildScrollView(
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  child: const Column(children: [ProductsBodyWidget()]),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
