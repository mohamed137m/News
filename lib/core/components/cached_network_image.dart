import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CustomCachedNetworkImage extends StatelessWidget {
  const CustomCachedNetworkImage({
    super.key,
    required this.cachedImageNetwork,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.errorWidget, required
  });

  final String cachedImageNetwork;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Widget? errorWidget;

  @override
  Widget build(BuildContext context) {
    if (cachedImageNetwork.trim().isEmpty) {
      return _buildErrorState();
    }

    return CachedNetworkImage(
      imageUrl: cachedImageNetwork,
      height: height,
      width: width,
      fit: fit,
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(height: height, width: width, color: Colors.white),
      ),
      errorWidget: (context, url, error) => _buildErrorState(),
    );
  }

  Widget _buildErrorState() {
    return Container(
      height: height,
      width: width,
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child:
          errorWidget ??
          const Icon(Icons.broken_image_outlined, color: Colors.grey),
    );
  }
}

class CustomNetworkAvatar extends StatelessWidget {
  const CustomNetworkAvatar({
    super.key,
    required this.imageUrl,
    required this.radius,
    this.backgroundColor,
    this.iconColor = Colors.grey,
  });

  final String imageUrl;
  final double radius;
  final Color? backgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final double diameter = radius * 2;

    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor ?? Colors.grey.shade200,
      child: ClipOval(
        child: SizedBox(
          width: diameter,
          height: diameter,
          child: CustomCachedNetworkImage(
            cachedImageNetwork: imageUrl,
            height: diameter,
            width: diameter,
            errorWidget: Icon(
              Icons.person_outline,
              size: radius,
              color: iconColor,
            ),
          ),
        ),
      ),
    );
  }
}
