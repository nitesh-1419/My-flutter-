import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/product_model.dart';
import '../../providers/cart_provider.dart';
import '../../providers/product_provider.dart';

enum PaymentMethod { upi, card, cod }

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _noteController = TextEditingController();
  PaymentMethod _paymentMethod = PaymentMethod.upi;
  bool _isPlacingOrder = false;

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final products = context.watch<ProductProvider>().products;
    final items = _buildItems(cart, products);

    final subtotal = cart.totalPriceFor(products);
    final deliveryFee = subtotal == 0 ? 0.0 : 25.0;
    final packagingFee = subtotal == 0 ? 0.0 : 10.0;
    final tax = subtotal * 0.05;
    final total = subtotal + deliveryFee + packagingFee + tax;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surfaceContainerHighest,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
            children: [
              const _CheckoutSteps(),
              const SizedBox(height: 12),
              _SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionHeader(
                      title: 'Delivery details',
                      subtitle: 'We will deliver in 20-30 minutes.',
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _addressController,
                      decoration: const InputDecoration(
                        labelText: 'Delivery address',
                        hintText: 'House / apartment, street, area',
                      ),
                      maxLines: 2,
                      validator: (value) {
                        if (value == null || value.trim().length < 8) {
                          return 'Enter a valid address';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _phoneController,
                      decoration: const InputDecoration(
                        labelText: 'Phone number',
                        hintText: '10-digit mobile number',
                      ),
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        final digits =
                            value?.replaceAll(RegExp(r'\D'), '') ?? '';
                        if (digits.length < 10) {
                          return 'Enter a valid phone number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _noteController,
                      decoration: const InputDecoration(
                        labelText: 'Delivery note (optional)',
                        hintText: 'Leave at the door, call on arrival...',
                      ),
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionHeader(
                      title: 'Payment method',
                      subtitle: 'All transactions are secure and encrypted.',
                    ),
                    const SizedBox(height: 12),
                    RadioGroup<PaymentMethod>(
                      groupValue: _paymentMethod,
                      onChanged: _setPaymentMethod,
                      child: Column(
                        children: [
                          _PaymentOptionTile(
                            value: PaymentMethod.upi,
                            isSelected: _paymentMethod == PaymentMethod.upi,
                            title: 'UPI',
                            subtitle: 'Pay via UPI apps',
                            icon: Icons.account_balance_wallet_outlined,
                            onTap: () => _setPaymentMethod(PaymentMethod.upi),
                          ),
                          _PaymentOptionTile(
                            value: PaymentMethod.card,
                            isSelected: _paymentMethod == PaymentMethod.card,
                            title: 'Credit / Debit Card',
                            subtitle: 'Visa, Mastercard, Rupay',
                            icon: Icons.credit_card,
                            onTap: () => _setPaymentMethod(PaymentMethod.card),
                          ),
                          _PaymentOptionTile(
                            value: PaymentMethod.cod,
                            isSelected: _paymentMethod == PaymentMethod.cod,
                            title: 'Cash on Delivery',
                            subtitle: 'Pay when the order arrives',
                            icon: Icons.money_outlined,
                            onTap: () => _setPaymentMethod(PaymentMethod.cod),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionHeader(
                      title: 'Order summary',
                      subtitle: '${items.length} items in your cart',
                    ),
                    const SizedBox(height: 12),
                    if (items.isEmpty)
                      const _EmptySummary()
                    else
                      Column(
                        children: items
                            .map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: _OrderItemTile(item: item),
                              ),
                            )
                            .toList(),
                      ),
                    const SizedBox(height: 16),
                    _PriceRow(label: 'Subtotal', value: subtotal),
                    _PriceRow(label: 'Delivery fee', value: deliveryFee),
                    _PriceRow(label: 'Packaging fee', value: packagingFee),
                    _PriceRow(label: 'Taxes & charges', value: tax),
                    const Divider(height: 24),
                    _PriceRow(label: 'Grand total', value: total, isBold: true),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Payable',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Rs ${total.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _isPlacingOrder || items.isEmpty
                      ? null
                      : () => _placeOrder(total, items.length),
                  icon: _isPlacingOrder
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.lock),
                  style: FilledButton.styleFrom(
                    backgroundColor:
                        Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  label: Text(
                    _paymentMethod == PaymentMethod.cod
                        ? 'Place Order'
                        : 'Pay & Place Order',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _setPaymentMethod(PaymentMethod? method) {
    if (method == null) {
      return;
    }
    setState(() => _paymentMethod = method);
  }

  Future<void> _placeOrder(double total, int itemCount) async {
    if (itemCount == 0 || _isPlacingOrder) {
      return;
    }

    if (_formKey.currentState?.validate() != true) {
      return;
    }

    final cart = context.read<CartProvider>();
    setState(() => _isPlacingOrder = true);

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) {
      return;
    }

    cart.clearCart();
    setState(() => _isPlacingOrder = false);

    final orderId = DateTime.now().millisecondsSinceEpoch.toString();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Order confirmed'),
        content: Text(
          'Your order #$orderId has been placed successfully. '
          'Total paid: Rs ${total.toStringAsFixed(0)}.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('OK'),
          ),
        ],
      ),
    );

    if (!mounted) {
      return;
    }

    Navigator.pop(context);
  }

  List<_CheckoutItem> _buildItems(
    CartProvider cart,
    List<Product> products,
  ) {
    if (cart.items.isEmpty) {
      return [];
    }

    final productById = {
      for (final product in products) product.id: product,
    };

    return cart.items.entries.map((entry) {
      final product = productById[entry.key] ??
          Product(
            id: entry.key,
            name: 'Unknown item',
            image: '',
            price: 0,
            category: '',
            rating: 0,
            reviews: 0,
          );

      return _CheckoutItem(product: product, quantity: entry.value);
    }).toList();
  }
}

class _CheckoutItem {
  final Product product;
  final int quantity;

  const _CheckoutItem({
    required this.product,
    required this.quantity,
  });
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeader({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 4,
          decoration: BoxDecoration(
            color: colorScheme.primary,
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
        ),
      ],
    );
  }
}

class _CheckoutSteps extends StatelessWidget {
  const _CheckoutSteps();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          _StepChip(label: '1  Delivery'),
          _StepDivider(),
          _StepChip(label: '2  Payment'),
          _StepDivider(),
          _StepChip(label: '3  Review'),
        ],
      ),
    );
  }
}

class _StepChip extends StatelessWidget {
  final String label;

  const _StepChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

class _StepDivider extends StatelessWidget {
  const _StepDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 1,
      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;

  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _PaymentOptionTile extends StatelessWidget {
  final PaymentMethod value;
  final bool isSelected;
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback? onTap;

  const _PaymentOptionTile({
    required this.value,
    required this.isSelected,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tileColor = Theme.of(context).cardColor;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isSelected
            ? colorScheme.primary.withValues(alpha: 0.08)
            : tileColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isSelected
              ? colorScheme.primary
              : (isDark ? Colors.grey[800]! : Colors.grey[200]!),
        ),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Radio<PaymentMethod>(value: value),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Icon(icon, color: colorScheme.primary),
      ),
    );
  }
}

class _OrderItemTile extends StatelessWidget {
  final _CheckoutItem item;

  const _OrderItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final product = item.product;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                '${item.quantity} x Rs ${product.price.toStringAsFixed(0)}',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
        Text(
          'Rs ${(product.price * item.quantity).toStringAsFixed(0)}',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final double value;
  final bool isBold;

  const _PriceRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
      fontSize: isBold ? 16 : 14,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text('Rs ${value.toStringAsFixed(0)}', style: style),
        ],
      ),
    );
  }
}

class _EmptySummary extends StatelessWidget {
  const _EmptySummary();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.shopping_bag_outlined, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Your cart is empty. Add items to place an order.',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }
}
