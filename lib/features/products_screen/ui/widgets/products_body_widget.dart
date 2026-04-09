import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lumi_orders/features/products_screen/logic/cubit/products_cubit.dart';
import 'package:lumi_orders/features/products_screen/logic/cubit/products_state.dart';
import 'package:lumi_orders/features/products_screen/ui/widgets/product_item_widget.dart';

class ProductsBodyWidget extends StatelessWidget {
  const ProductsBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        if (state is ProductsLoading) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.purpleAccent),
          );
        }

        if (state is ProductsError) {
          return Center(
            child: Text(
              state.message,
              style: const TextStyle(color: Colors.red, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          );
        }

        if (state is ProductsLoaded && state.products.isEmpty) {
          return Center(
            child: Text(
              'لا توجد منتجات حالياً',
              style: TextStyle(color: Colors.white70, fontSize: 16),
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

        if (state is ProductsOffline) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.orangeAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orangeAccent.withOpacity(0.3)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.wifi_off,
                        color: Colors.orangeAccent, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'لا يوجد اتصال بالإنترنت، نعرض البيانات المحفوظة',
                      style: TextStyle(
                        color: Colors.orangeAccent.shade100,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: state.cachedProducts.length,
                itemBuilder: (context, index) {
                  return ProductItem(product: state.cachedProducts[index]);
                },
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
