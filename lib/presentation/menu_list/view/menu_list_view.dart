import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hyper_ui/core.dart';

class MenuListView extends StatelessWidget {
  const MenuListView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MenuListController());

    return Scaffold(
      body: QNavigation(
        mode: QNavigationMode.nav0,
        pages: [
          DashboardView(),
          ReportAttendancesView(),
          ProfileView(),
        ],
        menus: [
          NavigationMenu(
            icon: Icons.dashboard,
            label: "Dashboard",
          ),
          NavigationMenu(
            icon: Icons.history,
            label: "History",
          ),
          NavigationMenu(
            icon: Icons.person,
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
