import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_input_field.dart';

class LoginRegistrationScreen extends StatefulWidget {
  const LoginRegistrationScreen({super.key});

  @override
  State<LoginRegistrationScreen> createState() => _LoginRegistrationScreenState();
}

class _LoginRegistrationScreenState extends State<LoginRegistrationScreen> {
  bool _registerMode = false;
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuC7oQSEAUSbXMgWSjeXHi83Ce8ysaJtYhWm2p0uiW2xcZ0bOFOt4Y-WmG3CGO5Nb2Etqur_bPrjl1Cd4BprLf8o_nm9Q0DvXmaajfmkNMLTriD4KToFDMHabvl0CvBw2NzGjqOjbLFiWb06D_8fmEQjlDtzCWjI6VbtORiMGH0mejY3MIz2mH5hztJs_b2dU0bf3u9kQeb9EY_Hx62fRGSkJ4Be_cPBV2ihMFes8btQM9GznYzyROCfnRCVuooaJVd-PYMulGj5cbA',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.surface.withOpacity(0.95),
                    AppTheme.surface.withOpacity(0.75),
                    AppTheme.surface.withOpacity(0.95),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _registerMode ? 'Editorial Noir' : 'The Nocturnal Boutique',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w900,
                              letterSpacing: -1.2,
                            ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.help_outline, color: AppTheme.onSurface),
                      )
                    ],
                  ),
                  const SizedBox(height: 40),
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceContainerLow.withOpacity(0.78),
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.2)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.35),
                          blurRadius: 28,
                          offset: const Offset(0, 16),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _registerMode ? 'Create Account' : 'Welcome back, Fathima Thahiya',
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                color: AppTheme.onSurface,
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _registerMode
                              ? 'Join an exclusive collective of nocturnal curators and experience electric noir.'
                              : 'Curated elegance for the electric soul.',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: AppTheme.onSurfaceVariant, height: 1.6),
                        ),
                        const SizedBox(height: 28),
                        if (_registerMode)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomInputField(
                                label: 'Full Name',
                                hintText: 'Fathima Thahiya',
                                icon: Icons.person,
                              ),
                              const SizedBox(height: 18),
                            ],
                          ),
                        CustomInputField(
                          label: 'Email Address',
                          hintText: 'fathima.thahiya@vividmidnight.com',
                          icon: Icons.alternate_email,
                        ),
                        const SizedBox(height: 18),
                        CustomInputField(
                          label: 'Password',
                          hintText: '••••••••••••',
                          icon: Icons.lock_open,
                          obscureText: _obscurePassword,
                          suffixIcon: _obscurePassword ? Icons.visibility : Icons.visibility_off,
                          suffixAction: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                        const SizedBox(height: 28),
                        CustomButton(
                          label: _registerMode ? 'Create Account' : 'Enter',
                          onTap: () {
                            context.read<AuthProvider>().signIn();
                          },
                          trailing: Icon(
                            Icons.arrow_forward,
                            color: AppTheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _registerMode
                                  ? 'Already have an account? '
                                  : 'New account? ',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: AppTheme.onSurfaceVariant),
                            ),
                            GestureDetector(
                              onTap: () => setState(() => _registerMode = !_registerMode),
                              child: Text(
                                _registerMode ? 'Login' : 'Sign Up',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppTheme.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (!_registerMode)
                    Column(
                      children: [
                        Row(
                          children: [
                            Expanded(child: Divider(color: AppTheme.outlineVariant.withOpacity(0.35))),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text('Access via Network', style: TextStyle(color: AppTheme.onSurfaceVariant, letterSpacing: 1.4, fontSize: 11)),
                            ),
                            Expanded(child: Divider(color: AppTheme.outlineVariant.withOpacity(0.35))),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.g_mobiledata, color: AppTheme.onSurface),
                                label: const Text('Google'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppTheme.onSurface,
                                  backgroundColor: AppTheme.surfaceContainerHigh.withOpacity(0.6),
                                  side: BorderSide(color: AppTheme.outlineVariant.withOpacity(0.2)),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.apple, color: AppTheme.onSurface),
                                label: const Text('Apple'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppTheme.onSurface,
                                  backgroundColor: AppTheme.surfaceContainerHigh.withOpacity(0.6),
                                  side: BorderSide(color: AppTheme.outlineVariant.withOpacity(0.2)),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
