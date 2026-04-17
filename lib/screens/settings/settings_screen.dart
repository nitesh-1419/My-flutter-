import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../generated/l10n/app_localizations.dart';
import '../../providers/cart_provider.dart';
import '../../providers/settings_provider.dart';
import '../../providers/wishlist_provider.dart';

class SettingsScreen extends StatelessWidget {
  final VoidCallback? onLoggedOut;

  const SettingsScreen({super.key, this.onLoggedOut});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsTitle),
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          _ProfileCard(
            name: settings.userName,
            email: settings.userEmail,
            onEdit: () => _showEditProfileDialog(context),
          ),
          const SizedBox(height: 20),
          _SectionTitle(title: l10n.homeTab), // Or add a 'Preferences' key to ARB
          const SizedBox(height: 8),
          _SectionCard(
            child: Column(
              children: [
                SwitchListTile.adaptive(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                  title: Text(l10n.darkMode),
                  subtitle: const Text('Switch between light and dark theme'),
                  value: settings.isDarkMode,
                  onChanged: (value) {
                    context.read<SettingsProvider>().setThemeMode(
                      value ? ThemeMode.dark : ThemeMode.light,
                    );
                    _showMessage(
                      context,
                      value ? 'Dark mode enabled' : 'Light mode enabled',
                    );
                  },
                ),
                const Divider(height: 1),
                SwitchListTile.adaptive(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                  title: const Text('Notifications'),
                  subtitle: const Text('Order updates and promotions'),
                  value: settings.notificationsEnabled,
                  onChanged: (value) {
                    context
                        .read<SettingsProvider>()
                        .setNotificationsEnabled(value);
                    _showMessage(
                      context,
                      value ? 'Notifications enabled' : 'Notifications paused',
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  title: Text(l10n.language),
                  subtitle: Text(settings.languageLabel),
                  trailing: const Icon(Icons.arrow_drop_down),
                  onTap: () => _showLanguageDialog(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const _SectionTitle(title: 'Account & Security'),
          const SizedBox(height: 8),
          _SectionCard(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.notifications_outlined),
                  title: const Text('Manage Notifications'),
                  subtitle: Text(settings.notificationsSummary),
                  onTap: () => _showNotificationSettings(context),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.security),
                  title: const Text('Privacy and Security'),
                  subtitle: Text(settings.privacySummary),
                  onTap: () => _showPrivacySettings(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const _SectionTitle(title: 'Support'),
          const SizedBox(height: 8),
          _SectionCard(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.help_outline),
                  title: const Text('Help and Support'),
                  subtitle: const Text('FAQ and support channels'),
                  onTap: () => _showHelpAndSupport(context),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('About Instamart'),
                  subtitle: const Text('Version 1.0.0'),
                  onTap: () => _showAboutDialog(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              icon: const Icon(Icons.logout),
              label: Text(l10n.logout),
              style: FilledButton.styleFrom(
                backgroundColor: colorScheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onPressed: () => _showLogoutDialog(context),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showEditProfileDialog(BuildContext context) async {
    final settings = context.read<SettingsProvider>();
    final nameController = TextEditingController(text: settings.userName);
    final emailController = TextEditingController(text: settings.userEmail);
    final formKey = GlobalKey<FormState>();

    final didSave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter your name';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  final email = value?.trim() ?? '';

                  if (email.isEmpty || !email.contains('@')) {
                    return 'Enter a valid email';
                  }

                  return null;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState?.validate() != true) {
                return;
              }

              settings.updateProfile(
                name: nameController.text,
                email: emailController.text,
              );
              Navigator.pop(dialogContext, true);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    nameController.dispose();
    emailController.dispose();

    if (didSave == true && context.mounted) {
      _showMessage(context, 'Profile updated');
    }
  }

  Future<void> _showLanguageDialog(BuildContext context) async {
    final settings = context.read<SettingsProvider>();
    final l10n = AppLocalizations.of(context)!;

    AppLanguage? selectedLanguage = settings.language;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => SimpleDialog(
          title: Text(l10n.language),
          children: [
            RadioGroup<AppLanguage>(
              groupValue: selectedLanguage,
              onChanged: (value) {
                if (value == null) {
                  return;
                }

                setDialogState(() {
                  selectedLanguage = value;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Radio<AppLanguage>(value: AppLanguage.english),
                    title: Text(l10n.english),
                  ),
                  ListTile(
                    leading: const Radio<AppLanguage>(value: AppLanguage.hindi),
                    title: Text(l10n.hindi),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('OK'),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (selectedLanguage != null &&
        selectedLanguage != settings.language &&
        context.mounted) {
      settings.setLanguage(selectedLanguage!);
      _showMessage(context, '${settings.languageLabel} selected');
    }
  }

  Future<void> _showNotificationSettings(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => Consumer<SettingsProvider>(
        builder: (context, settings, child) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Notification Preferences',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text('Choose which updates you want to receive.'),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Order Updates'),
                  subtitle: const Text('Delivery status and cart reminders'),
                  value: settings.orderUpdatesEnabled,
                  onChanged: settings.notificationsEnabled
                      ? (value) => context
                            .read<SettingsProvider>()
                            .setOrderUpdatesEnabled(value)
                      : null,
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Offers and Promotions'),
                  subtitle: const Text('Discounts, deals, and coupon drops'),
                  value: settings.promotionsEnabled,
                  onChanged: settings.notificationsEnabled
                      ? (value) => context
                            .read<SettingsProvider>()
                            .setPromotionsEnabled(value)
                      : null,
                ),
                if (!settings.notificationsEnabled)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      'Turn notifications back on from the main toggle to edit these preferences.',
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showPrivacySettings(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => Consumer<SettingsProvider>(
        builder: (context, settings, child) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Privacy and Security',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Biometric App Lock'),
                  subtitle: const Text(
                    'Require biometrics when reopening the app',
                  ),
                  value: settings.biometricLockEnabled,
                  onChanged: (value) => context
                      .read<SettingsProvider>()
                      .setBiometricLockEnabled(value),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Share Usage Analytics'),
                  subtitle: const Text('Help improve the app experience'),
                  value: settings.shareAnalyticsEnabled,
                  onChanged: (value) => context
                      .read<SettingsProvider>()
                      .setShareAnalyticsEnabled(value),
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: () {
                    Navigator.pop(sheetContext);
                    _showMessage(context, 'Security settings updated');
                  },
                  icon: const Icon(Icons.verified_user_outlined),
                  label: const Text('Done'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showHelpAndSupport(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Help and Support',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.mail_outline),
                title: Text('support@instamart.app'),
                subtitle: Text('Typical response time: under 24 hours'),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.call_outlined),
                title: Text('+91 98765 43210'),
                subtitle: Text('Customer care: 9 AM to 9 PM'),
              ),
              Divider(),
              Text(
                'Common questions',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8),
              Text('1. Add and edit products from the Home and Cart tabs.'),
              SizedBox(height: 4),
              Text(
                '2. Wishlist items stay available while this app session is active.',
              ),
              SizedBox(height: 4),
              Text(
                '3. Use Settings anytime to change theme, language, or notifications.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Instamart Clone',
      applicationVersion: '1.0.0',
      applicationIcon: const CircleAvatar(
        backgroundColor: Color(0xFFE97A3D),
        child: Icon(Icons.shopping_bag, color: Colors.white),
      ),
      children: const [
        Text(
          'Instamart Clone is a grocery shopping demo with wishlist, cart, and settings support.',
        ),
      ],
    );
  }

  Future<void> _showLogoutDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.logout),
        content: const Text(
          'This will clear your cart and wishlist for the current session.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.logout),
          ),
        ],
      ),
    );

    if (shouldLogout != true || !context.mounted) {
      return;
    }

    context.read<CartProvider>().clearCart();
    context.read<WishlistProvider>().clearWishlist();
    onLoggedOut?.call();
    _showMessage(context, 'Logged out for this session');
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _ProfileCard extends StatelessWidget {
  final String name;
  final String email;
  final VoidCallback onEdit;

  const _ProfileCard({
    required this.name,
    required this.email,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primary,
            colorScheme.primary.withValues(alpha: 0.78),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.white.withValues(alpha: 0.2),
            child: const Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white70,
                      ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onEdit,
            icon: const Icon(Icons.edit, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: Colors.grey[700],
            letterSpacing: 0.3,
          ),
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
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.06),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}
