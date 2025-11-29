import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'color_code.dart';
import 'package:url_launcher/url_launcher.dart';

void confirmRemoveImage(BuildContext context, int index, VoidCallback onTap ) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(
        "Remove Image",
        style: AppTextStyles.caption(context, color: AppColors.black),
      ),
      content: Text(
        "Are you sure you want to remove this image?",
        style: AppTextStyles.caption(context, color: AppColors.black),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(ctx).pop();
          },
          child: Text(
            "Cancel",
            style: AppTextStyles.caption(context, color: AppColors.black),
          ),
        ),
        TextButton(
          onPressed: onTap,
          child: Text(
            "Remove",
            style: AppTextStyles.caption(context, color: Colors.red),
          ),
        ),
      ],
    ),
  );
}
String timeAgo(DateTime date) {
  final Duration diff = DateTime.now().difference(date);

  if (diff.inSeconds < 60) {
    return "just now";
  } else if (diff.inMinutes < 60) {
    return "${diff.inMinutes} minutes ago";
  } else if (diff.inHours < 24) {
    return "${diff.inHours} hours ago";
  } else if (diff.inDays < 7) {
    return "${diff.inDays} days ago";
  } else if (diff.inDays < 30) {
    return "${(diff.inDays / 7).floor()} weeks ago";
  } else if (diff.inDays < 365) {
    return "${(diff.inDays / 30).floor()} months ago";
  } else {
    return "${(diff.inDays / 365).floor()} years ago";
  }
}
class CommonListTile extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  const CommonListTile({
    super.key,
  required this.title,
  required this.onTap});

  @override
  Widget build(BuildContext context) {
    double s= MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: onTap,
      child: ListTile(title: Text(title,style: AppTextStyles.subtitle(context,color: AppColors.black
      ),),trailing: IconButton(onPressed:onTap,
          icon: Icon(Icons.arrow_forward_ios,color: AppColors.black,size:s*0.04,)),),
    );
  }
}
String pageUserType(String userType) {
  String page;
  switch (userType) {
    case "Dental Clinic":
      page = "dentalClinicDashboard";
      break;
    case "Dental Shop":
      page = "patientDashboard";
      break;
    case "Dental Mechanic":
      page = "patientDashboard";
      break;
    case "Dental Lab":
      page = "patientDashboard";
      break;
    case "Job Seekers":
      page = "jobSeekerDashboard";
      break;
    case "admin":
      page = "superAdminDashboard";
      break;
    case "superAdmin":
      page = "superAdminDashboard";
      break;
    default:
      page = "patientDashboard";
  }
  return page;
}
String profilePage(String userType) {
  String page;
  switch (userType) {
    case "Dental Clinic":
      page = "clinicProfilePage";
      break;
    case "Dental Shop":
      page = "labProfilePage";
      break;
    case "Dental Mechanic":
      page = "labProfilePage";
      break;
    case "Dental Lab":
      page = "labProfilePage";
      break;
    case "Job Seekers":
      page = "jobSeekerViewProfilePage";
      break;
    case "Dental Consultant":
      page = "clinicProfilePage";
      break;
    case "admin":
      page = "patientDashboard";
      break;
    case "superAdmin":
      page = "superAdminDashboard";
      break;
    default:
      page = "patientDashboard";
  }
  return page;
}
String imgUserType(String userType) {
  String page;
  switch (userType) {
    case "Dental Clinic":
      page = "assets/images/Dental_clinic.jpg";
      break;
    case "Dental Shop":
      page = "assets/images/dental_shop.jpg";
      break;
    case "Dental Mechanic":
      page = "assets/images/lp3.jpg";
      break;
    case "Dental Lab":
      page = "assets/images/Dental_Lab02.jpg";
      break;
    case "Dental Consultant":
      page = "assets/images/doctor1.jpg";
      break;
    case "Dental Consultant":
      page = "assets/images/hospital2.png";
      break;
    case "Dental Consultant":
      page = "assets/images/hospital2.png";
      break;
    default:
      page = "assets/images/hospital2.png";
  }
  return page;
}
Future<void> launchCall(String input) async {
  Uri uri;
  if (RegExp(r'^\+?\d+$').hasMatch(input)) {
    final phone = input.startsWith('+') ? input : '+$input';
    uri = Uri(scheme: 'tel', path: phone);
  } else if (!input.startsWith('http')) {
    uri = Uri.parse('https://$input');
  } else {
    uri = Uri.parse(input);
  }
  try {
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('Cannot launch $uri');
    }
  } catch (e) {
    debugPrint('Launch error: $e');
  }
}

 class CommonSettingContainer extends StatefulWidget {
  final String images;
  const CommonSettingContainer({
    super.key,
    required this.images,
  });
  @override
  State<CommonSettingContainer> createState() => _CommonSettingContainerState();
 }

 class _CommonSettingContainerState extends State<CommonSettingContainer> {
  @override
  Widget build(BuildContext context) {
    double s = MediaQuery.of(context).size.width;
    return Container(
      height: s * 0.13,
      width: s * 0.12,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.grey, width: 0.3),
        color: AppColors.white,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            widget.images,
            color: AppColors.black,fit: BoxFit.cover,
            //height: s * 1,width: s*0.0006,
          ),
        ),
      ),
    );
  }
}

class CommonContactContainer extends StatefulWidget {
  final IconData icons;
  final VoidCallback? onTap;
  final String? title;
  const CommonContactContainer({
    super.key,
    required this.icons,this.onTap,this.title,
  });
  @override
  State<CommonContactContainer> createState() => _CommonContactContainerState();
}
class _CommonContactContainerState extends State<CommonContactContainer> {
  @override
  Widget build(BuildContext context) {
    double s = MediaQuery.of(context).size.width;
    return Container(
      height: s * 0.25,
      width: s * 0.26,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.grey, width: 0.3),
        color: AppColors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: IconButton(
               onPressed: widget.onTap,icon: Icon(widget.icons,color: AppColors.primary,size: s*0.08,),
              ),
            ),
            SizedBox(height: s*0.02,),
            Text(widget.title.toString(),style: AppTextStyles.caption(context,color: AppColors.grey),)
          ],
        ),
      ),
    );
  }
}
