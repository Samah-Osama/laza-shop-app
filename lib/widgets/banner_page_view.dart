import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:laza_shop_app/models/products_model.dart';


class BannerPageView extends StatefulWidget {
  final List<ProductModel> products;

  const BannerPageView({super.key, required this.products});

  @override
  State<BannerPageView> createState() => _BannerPageViewState();
}

class _BannerPageViewState extends State<BannerPageView> {
  late final PageController _pageController;
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startAutoPlay();
  }

  void _startAutoPlay() {
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      final next = (_currentPage + 1) % widget.products.length;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.width * 0.52;

    return SizedBox(
      height: height,
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: widget.products.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (_, i) => BannerItem(product: widget.products[i]),
          ),
          BannerDotIndicators(
            count: widget.products.length,
            currentIndex: _currentPage,
          ),
        ],
      ),
    );
  }
}


class BannerItem extends StatelessWidget {
  final ProductModel product;

  const BannerItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: product.image,
              fit: BoxFit.contain,
              color: Theme.of(context)
                  .colorScheme
                  .surfaceContainerHighest,
              colorBlendMode: BlendMode.srcOver,
              placeholder: (_, __) => const BannerPlaceholder(),
              errorWidget: (_, __, ___) => const BannerErrorWidget(),
            ),
            const BannerGradientOverlay(),
            Positioned(
              bottom: 12,
              left: 14,
              right: 50,
              child: BannerProductTitle(title: product.title),
            ),
          ],
        ),
      ),
    );
  }
}


class BannerPlaceholder extends StatelessWidget {
  const BannerPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Center(child: CircularProgressIndicator()),
    );
  }
}

class BannerErrorWidget extends StatelessWidget {
  const BannerErrorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Icon(Icons.broken_image_outlined, size: 40),
    );
  }
}

class BannerGradientOverlay extends StatelessWidget {
  const BannerGradientOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.center,
          colors: [
            Colors.black,
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}

class BannerProductTitle extends StatelessWidget {
  final String title;

  const BannerProductTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        shadows: [Shadow(blurRadius: 4, color: Colors.black54)],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}


class BannerDotIndicators extends StatelessWidget {
  final int count;
  final int currentIndex;

  const BannerDotIndicators({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 10,
      right: 14,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          count,
          (i) => BannerDot(isActive: i == currentIndex),
        ),
      ),
    );
  }
}

class BannerDot extends StatelessWidget {
  final bool isActive;

  const BannerDot({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 3),
      width: isActive ? 20 : 7,
      height: 7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: isActive
            ? Theme.of(context).colorScheme.primary
            : Colors.white,
      ),
    );
  }
}