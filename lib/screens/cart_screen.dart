import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_shop_app/blocs/cart/cart_cubit.dart';
import 'package:laza_shop_app/l10n/app_localizations.dart';
import 'package:laza_shop_app/widgets/cart_item_tile.dart';



class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocListener<CartCubit, CartState>(
      listenWhen: (prev, curr) => prev.items.isNotEmpty && curr.items.isEmpty,
      listener: (context, _) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: const Text("Empty Cart"),
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
      },
      child: Scaffold(
        appBar: CartAppBar(l10n: l10n!),
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state.isEmpty) return CartEmptyView(l10n: l10n);
            return CartContentView(state: state, l10n: l10n);
          },
        ),
      ),
    );
  }
}


class CartAppBar extends StatelessWidget implements PreferredSizeWidget {
  final AppLocalizations l10n;

  const CartAppBar({super.key, required this.l10n});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text("Cart Items (${context.read<CartCubit>().state.items.length})"),
      actions: [
        BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state.isEmpty) return const SizedBox.shrink();
            return TextButton.icon(
              onPressed: () => context.read<CartCubit>().clearCart(),
              icon: Icon(
                Icons.delete_sweep_rounded,
                color: Theme.of(context).colorScheme.error,
              ),
              label: Text(
                "Clear Cart",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            );
          },
        ),
        const SizedBox(width: 4),
      ],
    );
  }
}


class CartEmptyView extends StatelessWidget {
  final AppLocalizations l10n;

  const CartEmptyView({super.key, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          Text(
            "Your Cart is empty",
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
         
        ],
      ),
    );
  }
}


class CartContentView extends StatelessWidget {
  final CartState state;
  final AppLocalizations l10n;

  const CartContentView({
    super.key,
    required this.state,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: CartItemsList(state: state)),
        CartTotalBar(totalPrice: state.totalPrice, l10n: l10n),
      ],
    );
  }
}


class CartItemsList extends StatelessWidget {
  final CartState state;

  const CartItemsList({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      itemCount: state.items.length,
      itemBuilder: (_, i) => CartItemTile(cartItem: state.items[i]),
    );
  }
}


class CartTotalBar extends StatelessWidget {
  final double totalPrice;
  final AppLocalizations l10n;

  const CartTotalBar({
    super.key,
    required this.totalPrice,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: theme.cardColor,
          boxShadow:const [
            BoxShadow(
              color: Colors.black,
              blurRadius: 12,
              offset:  Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CartTotalLabel(l10n: l10n),
            CartTotalAmount(totalPrice: totalPrice),
          ],
        ),
      ),
    );
  }
}


class CartTotalLabel extends StatelessWidget {
  final AppLocalizations l10n;

  const CartTotalLabel({super.key, required this.l10n});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Total",
      style: Theme.of(context)
          .textTheme
          .titleLarge
          ?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}


class CartTotalAmount extends StatelessWidget {
  final double totalPrice;

  const CartTotalAmount({super.key, required this.totalPrice});

  @override
  Widget build(BuildContext context) {
    return Text(
      '\$${totalPrice.toStringAsFixed(2)}',
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
    );
  }
}