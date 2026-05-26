import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/main_tab_provider.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/login_registration_screen.dart';
import 'screens/main_shell.dart';
import 'screens/product_listing_screen.dart';
import 'theme/app_theme.dart';
import 'utils/app_routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => MainTabProvider()),
      ],
      child: const NocturnalBoutiqueApp(),
    ),
  );
}

class NocturnalBoutiqueApp extends StatelessWidget {
  const NocturnalBoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Nocturnal Boutique',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: const _AuthGate(),
      routes: {
        AppRoutes.productListing: (_) => const ProductListingScreen(),
        AppRoutes.checkout: (_) => const CheckoutScreen(),
        AppRoutes.cart: (_) => const CartScreen(),
      },
    );
  }
}

class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        return auth.signedIn
            ? const MainShell()
            : const LoginRegistrationScreen();
      },
    );
  }
}
