import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../providers/menu_provider.dart';
import '../providers/order_provider.dart';
import 'create_order_screen.dart';
import 'active_queue_screen.dart';
import 'history_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    CreateOrderScreen(),
    ActiveQueueScreen(),
    HistoryScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MenuProvider>().loadActiveMenus();
      context.read<OrderProvider>().loadAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Consumer<OrderProvider>(
        builder: (context, orderProv, _) {
          final queueCount = orderProv.activeOrders.length;

          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
              boxShadow: [
                BoxShadow(
                  color: Color(0x0D000000),
                  blurRadius: 10,
                  offset: Offset(0, -3),
                ),
              ],
            ),
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (idx) => setState(() => _currentIndex = idx),
              backgroundColor: Colors.white,
              elevation: 0,
              selectedItemColor: AppTheme.primaryGreen,
              unselectedItemColor: const Color(0xFF94A3B8),
              selectedLabelStyle: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700),
              unselectedLabelStyle: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w500),
              type: BottomNavigationBarType.fixed,
              items: [
                const BottomNavigationBarItem(
                  icon: Padding(
                    padding: EdgeInsets.only(bottom: 2),
                    child: Icon(Icons.sync_rounded),
                  ),
                  activeIcon: Padding(
                    padding: EdgeInsets.only(bottom: 2),
                    child: Icon(Icons.sync_rounded, color: AppTheme.primaryGreen),
                  ),
                  label: 'Catat',
                ),
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: queueCount > 0
                        ? Badge(
                            label: Text(
                              '$queueCount',
                              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                            ),
                            backgroundColor: AppTheme.accentOrange,
                            child: const Icon(Icons.groups_rounded),
                          )
                        : const Icon(Icons.groups_rounded),
                  ),
                  activeIcon: Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: queueCount > 0
                        ? Badge(
                            label: Text(
                              '$queueCount',
                              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                            ),
                            backgroundColor: AppTheme.accentOrange,
                            child: const Icon(Icons.groups_rounded, color: AppTheme.primaryGreen),
                          )
                        : const Icon(Icons.groups_rounded, color: AppTheme.primaryGreen),
                  ),
                  label: 'Antrean',
                ),
                const BottomNavigationBarItem(
                  icon: Padding(
                    padding: EdgeInsets.only(bottom: 2),
                    child: Icon(Icons.access_time_rounded),
                  ),
                  activeIcon: Padding(
                    padding: EdgeInsets.only(bottom: 2),
                    child: Icon(Icons.access_time_rounded, color: AppTheme.primaryGreen),
                  ),
                  label: 'Riwayat',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
