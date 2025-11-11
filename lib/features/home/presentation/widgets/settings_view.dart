import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/services/supabase_service.dart';
import '../../../../core/constants/app_constants.dart';

/// Vista de ajustes
class SettingsView extends ConsumerWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = SupabaseService.currentUser;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ajustes',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 24),

          // Información del usuario
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.accentPurple.withValues(alpha: 0.2),
                  child: Icon(
                    Icons.person,
                    color: AppColors.accentPurple,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.email ?? 'Usuario',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Miembro desde hoy',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Opciones
          _buildSettingsSection(
            title: 'Cuenta',
            items: [
              _SettingsItem(
                icon: Icons.person_outline,
                title: 'Perfil',
                onTap: () {
                  // TODO: Navegar a perfil
                },
              ),
              _SettingsItem(
                icon: Icons.notifications_outlined,
                title: 'Notificaciones',
                onTap: () {
                  // TODO: Navegar a notificaciones
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSettingsSection(
            title: 'General',
            items: [
              _SettingsItem(
                icon: Icons.dark_mode_outlined,
                title: 'Modo oscuro',
                trailing: Switch(
                  value: false,
                  onChanged: (value) {
                    // TODO: Implementar modo oscuro
                  },
                  activeColor: AppColors.accentPurple,
                ),
              ),
              _SettingsItem(
                icon: Icons.language_outlined,
                title: 'Idioma',
                trailing: const Icon(
                  Icons.chevron_right,
                  color: AppColors.textLight,
                ),
                onTap: () {
                  // TODO: Navegar a idioma
                },
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Cerrar sesión
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                await SupabaseService.client.auth.signOut();
                if (context.mounted) {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    AppConstants.loginRoute,
                    (route) => false,
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade50,
                foregroundColor: Colors.red.shade700,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Cerrar sesión',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection({
    required String title,
    required List<_SettingsItem> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: items.map((item) => _buildSettingsItem(item)).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsItem(_SettingsItem item) {
    return ListTile(
      leading: Icon(
        item.icon,
        color: AppColors.accentPurple,
      ),
      title: Text(
        item.title,
        style: const TextStyle(
          color: AppColors.textDark,
        ),
      ),
      trailing: item.trailing ??
          const Icon(
            Icons.chevron_right,
            color: AppColors.textLight,
          ),
      onTap: item.onTap,
    );
  }
}

class _SettingsItem {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;

  _SettingsItem({
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
  });
}

