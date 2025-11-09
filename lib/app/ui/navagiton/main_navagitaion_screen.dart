import 'package:customer_app/app/ui/customers/customers_screen.dart';
import 'package:flutter/material.dart';
import 'package:customer_app/app/ui/profile/profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({Key? key}) : super(key: key);

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  // 🧭 Screens list
  final List<Widget> _screens = [const CustomersTab(), const ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF6A43FF);
    const accent = Color(0xFF8C6CFF);

    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: accent.withOpacity(0.1),
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() => _currentIndex = index);
          },
          destinations: const [
            
            
            NavigationDestination(
              icon: Icon(Icons.people_outline),
              selectedIcon: Icon(Icons.people, color: Color(0xFF6A43FF)),
              label: 'Customers',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person, color: Color(0xFF6A43FF)),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}






class SettingsTab extends StatelessWidget {
  const SettingsTab({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "⚙️ Settings Screen",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
