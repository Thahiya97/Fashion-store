import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 820;
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTopBar(context),
                  const SizedBox(height: 18),
                  isWide ? _buildWideLayout(context, cart) : _buildNarrowLayout(context, cart),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back, color: AppTheme.onSurface),
            ),
            const SizedBox(width: 8),
            Text('Checkout', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 30, fontWeight: FontWeight.w900)),
          ],
        ),
        Text('Secure', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.onSurfaceVariant)),
      ],
    );
  }

  Widget _buildWideLayout(BuildContext context, CartProvider cart) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildDetailsColumn(context)),
        const SizedBox(width: 22),
        SizedBox(width: 380, child: _buildSummary(context, cart)),
      ],
    );
  }

  Widget _buildNarrowLayout(BuildContext context, CartProvider cart) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildDetailsColumn(context),
        const SizedBox(height: 22),
        _buildSummary(context, cart),
      ],
    );
  }

  Widget _buildDetailsColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Delivery Address', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 14),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _addressCard(context, 'Default Home', true),
            _addAddressCard(context),
          ],
        ),
        const SizedBox(height: 28),
        Text('Payment Methods', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 14),
        _paymentMethodCard(context),
        const SizedBox(height: 16),
        _paymentOptionCard(context, 'Cash on Delivery', 'Pay when you receive the package', true),
      ],
    );
  }

  Widget _addressCard(BuildContext context, String title, bool selected) {
    return SizedBox(
      width: 320,
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: AppTheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: selected ? AppTheme.primary : AppTheme.outlineVariant.withOpacity(0.16), width: selected ? 1.8 : 1.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title.toUpperCase(), style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppTheme.primary, fontSize: 10, letterSpacing: 1.5)),
                Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off, color: AppTheme.primary),
              ],
            ),
            const SizedBox(height: 16),
            Text('No. 42, Skyline Avenue', style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 6),
            Text('Colombo 00700, Sri Lanka', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
            const SizedBox(height: 4),
            Text('+94 77 123 4567', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }

  Widget _addAddressCard(BuildContext context) {
    return SizedBox(
      width: 320,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          backgroundColor: AppTheme.surfaceContainerHigh,
          side: BorderSide(color: AppTheme.outlineVariant.withOpacity(0.25), style: BorderStyle.solid),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          padding: const EdgeInsets.all(22),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.add_location_alt, size: 34, color: AppTheme.onSurfaceVariant),
            SizedBox(height: 16),
            Text('Add New Address', style: TextStyle(color: AppTheme.onSurface, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }

  Widget _paymentMethodCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.14)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: AppTheme.surfaceContainerLowest, borderRadius: BorderRadius.circular(18)),
                child: const Icon(Icons.credit_card, color: AppTheme.primary),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Credit / Debit Card', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w800)),
                  Text('Visa, Mastercard, AMEX', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
                ],
              ),
              const Spacer(),
              const Icon(Icons.radio_button_checked, color: AppTheme.primary),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(child: _paymentTextField(context, 'Card Number', '•••• •••• •••• ••••')),
              const SizedBox(width: 12),
              Expanded(child: _paymentTextField(context, 'Expiry', 'MM/YY')),
              const SizedBox(width: 12),
              Expanded(child: _paymentTextField(context, 'CVV', '•••')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _paymentTextField(BuildContext context, String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppTheme.onSurfaceVariant, fontSize: 10, letterSpacing: 1.5)),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: AppTheme.onSurfaceVariant.withOpacity(0.8)),
            filled: true,
            fillColor: AppTheme.surfaceContainerLow,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: AppTheme.outlineVariant.withOpacity(0.18)),
            ),
          ),
          style: const TextStyle(color: AppTheme.onSurface),
        ),
      ],
    );
  }

  Widget _paymentOptionCard(BuildContext context, String title, String subtitle, bool selected) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: selected ? AppTheme.primary : AppTheme.outlineVariant.withOpacity(0.12), width: selected ? 1.8 : 1.0),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppTheme.surfaceContainerHigh, borderRadius: BorderRadius.circular(18)),
            child: const Icon(Icons.payments, color: AppTheme.onSurfaceVariant),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(subtitle, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
              ],
            ),
          ),
          Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off, color: selected ? AppTheme.primary : AppTheme.onSurfaceVariant),
        ],
      ),
    );
  }

  Widget _buildSummary(BuildContext context, CartProvider cart) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.14)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Order Summary', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 20),
          _summaryRow(context, 'Subtotal', cart.subtotal),
          const SizedBox(height: 12),
          _summaryRow(context, 'Shipping', cart.shipping, color: AppTheme.primary),
          const SizedBox(height: 12),
          _summaryRow(context, 'Discount', -1200, color: AppTheme.primary),
          const SizedBox(height: 24),
          const Divider(color: AppTheme.outlineVariant),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total Amount', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppTheme.primary, letterSpacing: 1.5)),
                  const SizedBox(height: 6),
                  Text('LKR ${cart.total.toStringAsFixed(0)}', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 28, fontWeight: FontWeight.w900)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryContainer,
              foregroundColor: AppTheme.onPrimaryContainer,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
              padding: const EdgeInsets.symmetric(vertical: 18),
            ),
            child: const Text('Place Order', style: TextStyle(fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 16),
          Text(
            'By placing your order, you agree to Vivid Midnight’s Terms of Service & Privacy Policy',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.onSurfaceVariant, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(BuildContext context, String label, double amount, {Color color = AppTheme.onSurface}) {
    final formatted = amount < 0 ? '- LKR ${amount.abs().toStringAsFixed(0)}' : 'LKR ${amount.toStringAsFixed(0)}';
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
        Text(formatted, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: color, fontWeight: FontWeight.w700)),
      ],
    );
  }
}
