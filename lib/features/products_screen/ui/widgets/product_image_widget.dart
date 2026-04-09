import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumi_orders/core/helpers/image_cache_helper.dart';

class ProductImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;

  const ProductImage({
    super.key, 
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    final w = width ?? 80.w;
    final h = height ?? 80.h;
    
    if (imageUrl.isEmpty) {
      return Container(
        width: w,
        height: h,
        color: Colors.grey.shade200,
        child: Icon(Icons.image_outlined, color: Colors.grey, size: 28.sp),
      );
    }

    if (imageUrl.startsWith('http') || imageUrl.startsWith('https')) {
      return _CachedNetworkFileImage(
        url: imageUrl,
        width: w,
        height: h,
        fit: fit,
      );
    } else {
      return Image.file(
        File(imageUrl),
        width: w,
        height: h,
        fit: fit,
        errorBuilder: (_, __, ___) => _errorContainer(w, h),
      );
    }
  }

  Widget _errorContainer(double w, double h) {
    return Container(
      width: w,
      height: h,
      color: Colors.red.shade50,
      child: Icon(Icons.broken_image_outlined, color: Colors.red, size: 28.sp),
    );
  }
}

class _CachedNetworkFileImage extends StatefulWidget {
  final String url;
  final double width;
  final double height;
  final BoxFit fit;

  const _CachedNetworkFileImage({
    required this.url,
    required this.width,
    required this.height,
    required this.fit,
  });

  @override
  State<_CachedNetworkFileImage> createState() => _CachedNetworkFileImageState();
}

class _CachedNetworkFileImageState extends State<_CachedNetworkFileImage> {
  Future<File?>? _future;

  @override
  void initState() {
    super.initState();
    _future = _getOrDownload(widget.url);
  }

  @override
  void didUpdateWidget(covariant _CachedNetworkFileImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.url != widget.url) {
      _future = _getOrDownload(widget.url);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<File?>(
      future: _future,
      builder: (context, snap) {
        final file = snap.data;
        if (file != null) {
          return Image.file(
            file,
            width: widget.width,
            height: widget.height,
            fit: widget.fit,
            errorBuilder: (_, __, ___) => _errorContainer(widget.width, widget.height),
          );
        }

        if (snap.connectionState == ConnectionState.waiting) {
          return _placeholderContainer(widget.width, widget.height);
        }

        return _errorContainer(widget.width, widget.height);
      },
    );
  }

  Widget _errorContainer(double w, double h) {
    return Container(
      width: w,
      height: h,
      color: Colors.red.shade50,
      child: Icon(Icons.broken_image_outlined, color: Colors.red, size: 28.sp),
    );
  }

  Widget _placeholderContainer(double w, double h) {
    return Container(
      width: w,
      height: h,
      color: Colors.grey.shade200,
      child: Icon(Icons.image_outlined, color: Colors.grey, size: 28.sp),
    );
  }


  Future<File?> _getOrDownload(String url) async {
    final file = await ImageCacheHelper.cacheFileForUrl(url);
    if (await file.exists()) return file;

    final connectivity = await Connectivity().checkConnectivity();
    final isOnline = connectivity.any((r) => r != ConnectivityResult.none);
    if (!isOnline) return null;

    try {
      final client = HttpClient();
      final request = await client.getUrl(Uri.parse(url));
      final response = await request.close();
      if (response.statusCode != 200) return null;

      await file.parent.create(recursive: true);
      final bytes = await consolidateHttpClientResponseBytes(response);
      await file.writeAsBytes(bytes, flush: true);
      return file;
    } catch (_) {
      return null;
    }
  }
}

