import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumi_orders/features/products_screen/logic/cubit/products_cubit.dart';
import 'package:lumi_orders/features/products_screen/logic/cubit/products_state.dart';
import 'package:lumi_orders/features/products_screen/ui/widgets/product_item_widget.dart';

class ProductsStateWidget extends StatelessWidget {
  const ProductsStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        if (state is ProductsLoading) {
          return const Center(
              child: CircularProgressIndicator(color: Colors.indigo));
        }

        if (state is ProductsError) {
          return Center(
              child: Text(state.message,
                  style: const TextStyle(color: Colors.red)));
        }

        if (state is ProductsLoaded && state.products.isEmpty) {
          return Center(
            child: Text(
              'لا توجد منتجات حالياً',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
            ),
          );
        }

        if (state is ProductsLoaded) {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.products.length,
            itemBuilder: (context, index) {
              return ProductItem(product: state.products[index]);
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
