import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_shop_app/blocs/cart/cart_cubit.dart';
import 'package:laza_shop_app/l10n/app_localizations.dart';
import 'package:laza_shop_app/models/products_model.dart';
import 'package:laza_shop_app/screens/cart_screen.dart';


class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocConsumer<CartCubit, CartState>(
      listenWhen: (prev, curr) => curr.items.length > prev.items.length,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: const Text("Item Added to Cart"),
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
      },
      builder: (context, cartState) => Scaffold(
        appBar: ProductDetailsAppBar(
          l10n: l10n!,
          cartItemCount: cartState.itemCount,
        ),
        body: ProductDetailsBody(product: product, l10n: l10n),
        bottomNavigationBar: ProductDetailsBottomBar(
          product: product,
          l10n: l10n,
        ),
      ),
    );
  }
}


class ProductDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final AppLocalizations l10n;
  final int cartItemCount;

  const ProductDetailsAppBar({
    super.key,
    required this.l10n,
    required this.cartItemCount,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
  final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return AppBar(
      title: Text(isArabic ? "تفاصيل المنتج" : "Product Details"),
      actions: [
        Badge(
          isLabelVisible: cartItemCount > 0,
          label: Text('$cartItemCount'),
          child: IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
          
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            ),
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}


class ProductDetailsBody extends StatelessWidget {
  final ProductModel product;
  final AppLocalizations l10n;

  const ProductDetailsBody({
    super.key,
    required this.product,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProductDetailsImage(imageUrl: product.image),
          const SizedBox(height: 20),
          ProductDetailsInfo(product: product, l10n: l10n),
        ],
      ),
    );
  }
}


class ProductDetailsImage extends StatelessWidget {
  final String imageUrl;

  const ProductDetailsImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 280,
          width: double.infinity,
          color: Theme.of(context)
              .colorScheme
              .surfaceContainerHighest,
          padding: const EdgeInsets.all(16),
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.contain,
            placeholder: (_, __) =>
                const Center(child: CircularProgressIndicator()),
            errorWidget: (_, __, ___) => const Icon(
              Icons.broken_image_outlined,
              size: 60,
            ),
          ),
        ),
      ),
    );
  }
}


class ProductDetailsInfo extends StatelessWidget {
  final ProductModel product;
  final AppLocalizations l10n;

  const ProductDetailsInfo({
    super.key,
    required this.product,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProductCategoryChip(category: product.category),
        const SizedBox(height: 10),
        Text(
          product.title,
          style: theme.textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ProductRatingRow(rating: product.rating, l10n: l10n),
        const SizedBox(height: 16),
        ProductPriceRow(price: product.price, l10n: l10n),
        const SizedBox(height: 20),
        ProductDescriptionSection(
          description: product.description,
          l10n: l10n,
        ),
      ],
    );
  }
}


class ProductCategoryChip extends StatelessWidget {
  final String category;

  const ProductCategoryChip({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        category,
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
      backgroundColor:
          Theme.of(context).colorScheme.primary,
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(horizontal: 4),
    );
  }
}


class ProductRatingRow extends StatelessWidget {
  final ProductRating rating;
  final AppLocalizations l10n;

  const ProductRatingRow({
    super.key,
    required this.rating,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
        const SizedBox(width: 4),
        Text(
          rating.rate.toStringAsFixed(1),
          style: theme.textTheme.bodyMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 4),
        Text(
          '(${rating.count})',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}


class ProductPriceRow extends StatelessWidget {
  final double price;
  final AppLocalizations l10n;

  const ProductPriceRow({
    super.key,
    required this.price,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Price:',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(width: 8),
        Text(
          '\$${price.toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }
}


class ProductDescriptionSection extends StatelessWidget {
  final String description;
  final AppLocalizations l10n;

  const ProductDescriptionSection({
    super.key,
    required this.description,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Description",
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}


class ProductDetailsBottomBar extends StatelessWidget {
  final ProductModel product;
  final AppLocalizations l10n;

  const ProductDetailsBottomBar({
    super.key,
    required this.product,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: () => context.read<CartCubit>().addToCart(product),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            icon: const Icon(Icons.add_shopping_cart_rounded),
            label: const Text(
              "Add To Cart",
              style:  TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}