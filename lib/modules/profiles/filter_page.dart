import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';

class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    double size=MediaQuery.of(context).size.width;
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(centerTitle: false,title:Text('Filter',style: AppTextStyles.headline(context),),
        actions: [IconButton(icon: Icon(Icons.menu,color: AppColors.primary,size:size*0.03 ,),onPressed: (){
          _scaffoldKey.currentState!.openDrawer();

        },)]
      ),
      drawer:Drawer(
        child: ListView(
        children: [
           DrawerHeader(
            decoration: const BoxDecoration(
              color:AppColors.primary,
            ), // BoxDecoration
            child: UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Colors.green),
              accountName: const Text(
                "Vaishnavi",
                style: TextStyle(fontSize: 18),
              ),
              accountEmail: Text("vaishnavi977@gmail.com",style: AppTextStyles.body(context,color: AppColors.black),),
              currentAccountPictureSize: const Size.square(50),
              currentAccountPicture: CircleAvatar(
                backgroundColor: const Color.fromARGB(255, 165, 255, 137),
                child: Text(
                  "A",
                    style: AppTextStyles.body(context,color: AppColors.black)
                ), // Text
              ), // CircleAvatar
            ), // UserAccountDrawerHeader
          ), // DrawerHeader
          ListTile(
            leading:  const Icon(Icons.person),
            title:  Text(' My Profile ',style: AppTextStyles.body(context),),
          ),
        ],
      ),),
    );
  }
}
