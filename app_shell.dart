import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import 'dashboard_page.dart';
import 'module_pages.dart';

class AppShell extends StatefulWidget {
  final Future<void> Function() onLogout;
  const AppShell({super.key, required this.onLogout});
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int selected = 0;
  final items = const [
    (Icons.dashboard_rounded, 'Dashboard'),
    (Icons.groups_2_outlined, 'Patients'),
    (Icons.medical_services_outlined, 'Doctors'),
    (Icons.badge_outlined, 'Staff'),
    (Icons.calendar_month_outlined, 'Appointments'),
    (Icons.apartment_outlined, 'Departments'),
    (Icons.description_outlined, 'Medical Records'),
    (Icons.science_outlined, 'Laboratory'),
    (Icons.medication_outlined, 'Pharmacy'),
    (Icons.receipt_long_outlined, 'Billing & Payments'),
    (Icons.bed_outlined, 'Bed Management'),
    (Icons.notifications_none_outlined, 'Notifications'),
    (Icons.analytics_outlined, 'Reports & Analytics'),
    (Icons.person_outline, 'User Profile'),
    (Icons.settings_outlined, 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final desktop = width >= 1100;
    final tablet = width >= 700;
    if (desktop) {
      return Scaffold(
        body: Row(
          children: [
            _Sidebar(
              items: items,
              selected: selected,
              onLogout: widget.onLogout,
              onSelected: (i) => setState(() => selected = i),
            ),
            Expanded(
              child: _MainArea(selected: selected, title: items[selected].$2),
            ),
          ],
        ),
      );
    }
    return Scaffold(
      drawer: Drawer(
        child: _Sidebar(
          items: items,
          selected: selected,
          drawerMode: true,
          onLogout: widget.onLogout,
          onSelected: (i) {
            setState(() => selected = i);
            Navigator.pop(context);
          },
        ),
      ),
      body: _MainArea(
        selected: selected,
        title: items[selected].$2,
        mobile: !tablet,
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  final List<(IconData, String)> items;
  final int selected;
  final bool drawerMode;
  final ValueChanged<int> onSelected;
  final Future<void> Function() onLogout;
  const _Sidebar({
    required this.items,
    required this.selected,
    required this.onSelected,
    required this.onLogout,
    this.drawerMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: drawerMode ? 270 : 248,
      color: AppTheme.navy,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppTheme.blue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.local_hospital_rounded,
                      color: Colors.white,
                      size: 21,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'LUNA CARE',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemCount: items.length,
                itemBuilder: (_, i) {
                  final active = i == selected;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 3),
                    child: Material(
                      color: active
                          ? const Color(0xFF246BFD)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(9),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(9),
                        onTap: () => onSelected(i),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 11,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                items[i].$1,
                                size: 19,
                                color: active
                                    ? Colors.white
                                    : const Color(0xFFAFC0D1),
                              ),
                              const SizedBox(width: 11),
                              Expanded(
                                child: Text(
                                  items[i].$2,
                                  style: TextStyle(
                                    color: active
                                        ? Colors.white
                                        : const Color(0xFFD5DFEA),
                                    fontSize: 13,
                                    fontWeight: active
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF1A3A5A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage('assets/images/photo4.jpg'),
                  ),
                  SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Alex Morgan',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Administrator',
                          style: TextStyle(
                            color: Color(0xFFAAC0D4),
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Sign out',
                    onPressed: onLogout,
                    icon: const Icon(
                      Icons.logout_rounded,
                      color: Colors.white70,
                      size: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MainArea extends StatelessWidget {
  final int selected;
  final String title;
  final bool mobile;
  const _MainArea({
    required this.selected,
    required this.title,
    this.mobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 72,
          padding: EdgeInsets.symmetric(horizontal: mobile ? 16 : 28),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: AppTheme.border)),
          ),
          child: Row(
            children: [
              if (mobile)
                IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.navy,
                ),
              ),
              const Spacer(),
              IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
              Stack(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none_rounded),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
              if (!mobile) ...[
                const SizedBox(width: 8),
                const CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage('assets/images/photo4.jpg'),
                ),
              ],
            ],
          ),
        ),
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            child: selected == 0
                ? const DashboardPage(key: ValueKey('dashboard'))
                : ModulePages(key: ValueKey(selected), index: selected),
          ),
        ),
      ],
    );
  }
}
