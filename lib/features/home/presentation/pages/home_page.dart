import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/home_view.dart';
import '../widgets/library_view.dart';
import '../widgets/gallery_view.dart';
import '../widgets/settings_view.dart';

/// Pantalla principal de la aplicación
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBeige,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            // Logo pequeño
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.accentPurple,
                    AppColors.primaryMagenta,
                  ],
                ),
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/icon.jpeg',
                  width: 32,
                  height: 32,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.auto_awesome,
                      color: Colors.white,
                      size: 18,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Azzuna',
              style: TextStyle(
                color: AppColors.accentPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          HomeView(),
          LibraryView(),
          GalleryView(),
          SettingsView(),
        ],
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: _currentIndex,
        onTabChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

