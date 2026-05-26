import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Column(
            children: [
              _buildHeader(context),
              const SizedBox(height: 26),
              _buildProfileCard(context),
              const SizedBox(height: 24),
              _buildStats(context),
              const SizedBox(height: 24),
              _buildMenu(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Icon(Icons.menu, color: AppTheme.primary),
        Text('Vivid Midnight', style: TextStyle(color: AppTheme.onSurface, fontWeight: FontWeight.w900, fontSize: 22)),
        Icon(Icons.search, color: AppTheme.primary),
      ],
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.14)),
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                top: -20,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.primary.withOpacity(0.15),
                    boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.15), blurRadius: 40, spreadRadius: 10)],
                  ),
                ),
              ),
              CircleAvatar(
                radius: 50,
                backgroundColor: AppTheme.surfaceContainerHigh,
                child: const Icon(Icons.person, color: AppTheme.onSurfaceVariant, size: 48),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text('Fathima Thahiya', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 26, fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text('Thahiya@gmail.com', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
        ],
      ),
    );
  }

  Widget _buildStats(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildStatCard(context, 'Orders', '12')),
        const SizedBox(width: 14),
        Expanded(child: _buildStatCard(context, 'Points', '2,450')),
      ],
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.14)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(), style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppTheme.primary, fontSize: 10, letterSpacing: 1.6)),
          const SizedBox(height: 12),
          Text(value, style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 28, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }

  Widget _buildMenu(BuildContext context) {
    return Column(
      children: [
        _buildMenuButton(context, Icons.shopping_bag, 'Orders'),
        const SizedBox(height: 14),
        _buildMenuButton(context, Icons.settings, 'Settings'),
        const SizedBox(height: 14),
        _buildMenuButton(context, Icons.logout, 'Logout', color: AppTheme.error),
      ],
    );
  }

  Widget _buildMenuButton(BuildContext context, IconData icon, String label, {Color color = AppTheme.onSurface}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.14)),
      ),
      child: TextButton(
        onPressed: () {},
        style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 18), foregroundColor: AppTheme.onSurface),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: AppTheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(child: Text(label, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800))),
            Icon(Icons.chevron_right, color: AppTheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
