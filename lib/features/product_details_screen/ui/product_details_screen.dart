import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumi_orders/core/widgets/app_bar_widget.dart';
import 'package:lumi_orders/features/products_screen/data/models/product_api_model.dart';
import 'widgets/product_id_badge.dart';
import 'widgets/product_details_image.dart';
import 'widgets/product_info_header.dart';
import 'widgets/product_description_section.dart';
import 'widgets/add_to_orders_button.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductApiModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FBFF), // Light background
      extendBodyBehindAppBar: true,
      appBar: const CustomAppBar(
        title: 'تفاصيل المنتج',
      ),
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFE0F7FA),
              Color(0xFFFFF0F5),
              Color(0xFFFFF8E1),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 24.h),
                  ProductIdBadge(id: product.id),
                  SizedBox(height: 20.h),
                  ProductDetailsImage(
                    imageUrl: product.images.isNotEmpty
                        ? product.images.first
                        : product.thumbnail,
                  ),
                  SizedBox(height: 32.h),
                  ProductInfoHeader(
                    name: product.title,
                    category: product.category,
                    price: product.price,
                  ),
                  SizedBox(height: 24.h),
                  ProductDescriptionSection(description: product.description),
                  SizedBox(height: 40.h),
                  const AddToOrdersButton(),
                  SizedBox(height: 16.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
