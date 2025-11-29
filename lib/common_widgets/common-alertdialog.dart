import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';


void showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      final userInfo=GetStorage();
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Text(
          "Confirm Logout",
          style: AppTextStyles.subtitle(context, ),
        ),
        content: Text(
          "Are you sure you want to logout?",
          style: AppTextStyles.body(context,),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: AppTextStyles.body(context,),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              userInfo.erase();
              Get.toNamed('/loginPage');
            },
            child: Text(
              "LogOut",
              style: AppTextStyles.body(context),
            ),
          ),
        ],
      );
    },
  );
}
class CommonDialog {
  static Future<void> showExitDialog(BuildContext context) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text('Exit Confirmation',
            style: AppTextStyles.body(context, ),),
          content: Text('Press back again to exit',
            style: AppTextStyles.body(context,),),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'No',
                style: AppTextStyles.body(
                    context, ),
              ),
            ),
            TextButton(
              onPressed: () {
              Get.toNamed('/loginPage');
              },
              child: Text(
                'Yes',
                style: AppTextStyles.body(
                    context, color: AppColors.primary),

              ),
            ),
          ],
        );
      },
    );
  }
}

Future<void> showSuccessDialog(
    BuildContext context, {
      required String title,
      required String message,
      VoidCallback? onOkPressed,
    }) async {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        title: Text(
          title,
          textAlign: TextAlign.center,
          style: AppTextStyles.headline(context),
        ),
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: AppTextStyles.body(context),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
              if (onOkPressed != null) {
                onOkPressed();
              }
            },
            child:  Text('OK',style: AppTextStyles.subtitle(context),),
          ),
        ],
      );
    },
  );
}
