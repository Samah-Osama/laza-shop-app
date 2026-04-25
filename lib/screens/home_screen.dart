import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_shop_app/blocs/cart/cart_cubit.dart';
import 'package:laza_shop_app/blocs/products/product_cubit.dart';
import 'package:laza_shop_app/blocs/theme/theme_cubit.dart';
import 'package:laza_shop_app/blocs/theme/theme_state.dart';
import 'package:laza_shop_app/l10n/app_localizations.dart';
import 'package:laza_shop_app/models/products_model.dart';
import 'package:laza_shop_app/screens/cart_screen.dart';
import 'package:laza_shop_app/screens/sign_up_screen.dart';
import 'package:laza_shop_app/widgets/banner_page_view.dart';
import 'package:laza_shop_app/widgets/product_card.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProductCubit>().fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, _) => Scaffold(
        appBar: HomeAppBar(l10n: l10n!),
        body: BlocBuilder<ProductCubit, ProductState>(
          builder: (context, state) {
            if (state is ProductLoadingState) {
              return const ProductLoadingView();
            }
            if (state is ProductErrorState) {
              return ProductErrorView(
                message: state.message,
                onRetry: () => context.read<ProductCubit>().refreshProducts(),
                l10n: l10n,
              );
            }
            if (state is ProductLoadedState) {
              return ProductsLoadedView(
                products: state.products,
                l10n: l10n,
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}


class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final AppLocalizations l10n;

  const HomeAppBar({super.key, required this.l10n});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final isArabic = l10n.localeName.startsWith('ar');
    return AppBar(
      title:  Text(
      isArabic? "الرئيسية" :  "home",
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
      ),
      actions: [
        ThemeToggleButton(tooltip: l10n.toggleThemeTooltip),
        LanguageToggleButton(label: l10n.toggleLanguage),
        CartIconBadge(l10n: l10n),
        const SizedBox(width: 4),
      ],
    );
  }
}


class CartIconBadge extends StatelessWidget {
  final AppLocalizations l10n;

  const CartIconBadge({super.key, required this.l10n});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, cartState) {
        return Badge(
          isLabelVisible: cartState.itemCount > 0,
          label: Text('${cartState.itemCount}'),
          child: IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
          
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            ),
          ),
        );
      },
    );
  }
}


class ProductLoadingView extends StatelessWidget {
  const ProductLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}


class ProductErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  final AppLocalizations l10n;

  const ProductErrorView({
    super.key,
    required this.message,
    required this.onRetry,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded,
                size: 64, color: theme.colorScheme.error),
            const SizedBox(height: 16),
            Text("unexpected error: $message",
                style: theme.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
           
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text("retry", style: theme.textTheme.titleLarge),
            ),
          ],
        ),
      ),
    );
  }
}


class ProductsLoadedView extends StatelessWidget {
  final List<ProductModel> products;
  final AppLocalizations l10n;

  const ProductsLoadedView({
    super.key,
    required this.products,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    final bannerItems = products.take(5).toList();
    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth > 600 ? 3 : 2;
    final horizontalPadding = screenWidth * 0.04;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
                horizontalPadding, 16, horizontalPadding, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               const HomeSectionHeader(title: "Hot Offers"),
                const SizedBox(height: 12),
                BannerPageView(products: bannerItems),
                const SizedBox(height: 24),
             const   HomeSectionHeader(title: "New Arrivals"),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
              horizontalPadding, 0, horizontalPadding, 24),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (_, i) => ProductCard(product: products[i]),
              childCount: products.length,
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.72,
            ),
          ),
        ),
      ],
    );
  }
}


class HomeSectionHeader extends StatelessWidget {
  final String title;

  const HomeSectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context)
          .textTheme
          .titleLarge
          ?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}