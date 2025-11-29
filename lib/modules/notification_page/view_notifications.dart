import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';

import '../../common_widgets/color_code.dart';


class ViewNotification extends StatefulWidget {
  const ViewNotification({super.key});

  @override
  State<ViewNotification> createState() => _ViewNotificationState();
}
class _ViewNotificationState extends State<ViewNotification> {
  List<Map<String,dynamic>> notificationData=[
    {"title":"view","message":"Anu (LYD01) viewed your profile","createdDate":"Nov,13",},
    {"title":"plan","message":"Raji (LYD01) Plan Going to Expire within 7 days","createdDate":"Nov,12",},
    {"title":"renewal","message":"Lavanya (LYD01) Renewal new plan","createdDate":"Nov,10",}];

  IconData changeIcon(String title){
    switch(title){
      case "view":
        return Icons.visibility;
      case "plan":
        return Icons.next_plan_outlined;
      case "renewal":
        return Icons.autorenew;
      case "add":
        return Icons.person;
      default:
        return Icons.message;
    }
  }
  @override
  Widget build(BuildContext context) {
    double size=MediaQuery.of(context).size.width;
    return Scaffold(
     // backgroundColor: Colors.grey[300],
      appBar: AppBar(centerTitle: true,backgroundColor: AppColors.white,title: Text('Notification',style: AppTextStyles.headline(context,color: AppColors.black),),),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            ListView.builder(
        itemCount:notificationData.length,
        shrinkWrap: true,
        //notificationData.length,
        itemBuilder: (BuildContext context,index) {
          return Padding(
            padding:  EdgeInsets.all(5.0),
            child: Card(
              elevation: 4,
              child: ListTile(
                leading: CircleAvatar(radius: size * 0.06,
                  backgroundColor: AppColors.primary,
                  child: Icon(  changeIcon(notificationData[index]['title'].toString()),
                    size: size * 0.05,color: AppColors.white,),),
                title: Text(notificationData[index]['message'],
                  style: AppTextStyles.caption(context, color: AppColors.black),),
                trailing: Text(notificationData[index]['createdDate'], style: AppTextStyles.caption(context,),),
              ),
            ),
          );
        })
          ]),
      ),
        bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),

    );
  }
}
