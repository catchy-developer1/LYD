import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_widget_all.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'common-alertdialog.dart';

class BottomNavController extends GetxController {
  var selectedIndex = 0.obs;
  final loginController = Get.put(LoginController());

  void changeIndex(int index, String route,dynamic context) {
    selectedIndex.value = index;
    loginController.getProfileByUserId( Api.userInfo.read('userId')??"", context);

    if (route.isNotEmpty) {
      Get.toNamed(route);
    }
  }
}

class CommonBottomNavigation extends StatelessWidget {
  CommonBottomNavigation({super.key, required int currentIndex});

  final BottomNavController controller = Get.put(BottomNavController());
  final loginController = Get.put(LoginController());

  final List<_NavigationItem> items = [
    _NavigationItem(icon: Icons.home, label: 'Home', route: '/${pageUserType(Api.userInfo.read('userType')??"")}'),
    _NavigationItem(icon: Icons.person, label: 'Person', route: '/${profilePage(Api.userInfo.read('userType')??"")}'),
    _NavigationItem(icon: Icons.settings, label: 'Settings', route: '/settingPage'),
    _NavigationItem(icon: Icons.logout, label: 'LogOut', route: ''),
  ];

  void _handleTap(BuildContext context, int index) {
    if (items[index].label == 'LogOut') {
      showLogoutDialog(context);
    } else {
      controller.changeIndex(index, items[index].route,context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return  Padding(
        padding: const EdgeInsets.all(10.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30), // rounded corners
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: controller.selectedIndex.value,
            selectedItemColor: AppColors.white,
            unselectedItemColor: Colors.grey,
            backgroundColor: AppColors.primary,
            onTap: (index) => _handleTap(context, index),
            items: items
                .map(
                  (item) => BottomNavigationBarItem(
                icon: Icon(item.icon),
                label: item.label,
              ),
            )
                .toList(),
          ),
        ),
    );
  }
}

class _NavigationItem {
  final IconData icon;
  final String label;
  final String route;

  _NavigationItem({
    required this.icon,
    required this.label,
    required this.route,
  });
}
