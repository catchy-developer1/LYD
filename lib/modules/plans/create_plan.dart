import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_textfield.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import '../../common_widgets/common_bottom_navigation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CreatePlan extends StatefulWidget {
  const CreatePlan({super.key});

  @override
  State<CreatePlan> createState() => _CreatePlanState();
}

class _CreatePlanState extends State<CreatePlan> {
  TextEditingController userTypeController=TextEditingController();
  TextEditingController planNameController=TextEditingController();
  TextEditingController priceController=TextEditingController();
  TextEditingController featuresController=TextEditingController();
  TextEditingController durationDaysController=TextEditingController();
  String? selectedUserType;
  List<String> userList=[];
  String? selectedItem;
  @override
  void initState() {
    super.initState();
    _loadItems();
  }
  Future<void> _loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final savedList = prefs.getStringList('myList');
    if (savedList != null) {
      setState(() {
        userList = savedList;
      });
    }
  }
  Future<void> _saveItems() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('myList', userList);
  }
  void _addItem() {
    final text = featuresController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      userList.add(text);
    });
    featuresController.clear();
    _saveItems();
  }
  void _removeItem(String item) {
    setState(() {
      userList.remove(item);
    });
    _saveItems();
  }


  Widget build(BuildContext context) {
    double size=MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(centerTitle: false,automaticallyImplyLeading:true,iconTheme: const IconThemeData(color: AppColors.white),
        title: Text('Create Plan',style: AppTextStyles.headline(context,color: AppColors.white),
        ),backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Add Plan Details',style: AppTextStyles.subtitle(context,color: AppColors.black,)),
              SizedBox(height:size* 0.01,),
              Text('Add and edit user Plan details',style: AppTextStyles.caption(context,color: AppColors.grey,)),
              SizedBox(height:size* 0.04,),
              CustomDropdownField(
                hint: "Select User Type",
                //icon: Icons.person_outline,
                borderColor: AppColors.grey,fillColor: AppColors.white,
                items: const [
                  "Dental Clinic",
                  "Dental Lab",
                  "Dental Shop",
                  "Dental Mechanic"
                ],
                selectedValue: selectedUserType,
                onChanged: (value) {
                  setState(() {
                    selectedUserType = value;
                    // _updateFields();
                  });
                },
              ),
              SizedBox(height:size* 0.01,),
//Text('Plan Name',style: AppTextStyles.caption(context,color: AppColors.black,fontWeight: FontWeight.bold)),
              // SizedBox(height:size* 0.01,),
              CustomTextField(
                hint: "Plan Name",
                controller: planNameController,
                borderColor: AppColors.grey,
                fillColor: AppColors.white,
              ),
              // SizedBox(height:size* 0.01,),
              // Text('Price Name',style: AppTextStyles.caption(context,color: AppColors.black,fontWeight: FontWeight.bold)),
              SizedBox(height:size* 0.03,),
              CustomTextField(
                hint: "Price",
                controller: priceController,
                borderColor: AppColors.grey,
                fillColor: AppColors.white,
              ),
              SizedBox(height:size* 0.03,),
              // Text('Features',style: AppTextStyles.caption(context,color: AppColors.black,fontWeight: FontWeight.bold)),

              // Text('Duration Days',style: AppTextStyles.caption(context,color: AppColors.black,fontWeight: FontWeight.bold)),
              // SizedBox(height:size* 0.01,),
              CustomTextField(
                hint: "Duration Days",
                controller: planNameController,
                borderColor: AppColors.grey,
                fillColor: AppColors.white,
                maxLength: 3,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height:size* 0.01,),
              CustomDropdownField(
                hint: "Select Feature",
               // icon: Icons.list_alt,
                fillColor: Colors.grey[100],
                borderColor: AppColors.grey,
                items: userList.toSet().toList(),
                selectedValue: selectedItem,
                onChanged: (value) {
                  setState(() {
                    selectedItem = value;
                  });
                },
              ),

              // DropdownButton<String>(
              //   isExpanded: true,
              //   value: userList.contains(selectedItem) ? selectedItem : null,
              //   hint: const Text("Select Feature"),
              //   items: userList
              //       .toSet() // removes duplicates
              //       .map((item) => DropdownMenuItem<String>(
              //     value: item,
              //     child: Row(
              //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //       children: [
              //         Expanded(child: Text(item, overflow: TextOverflow.ellipsis)),
              //         GestureDetector(
              //           onTap: () {
              //             setState(() {
              //               userList.remove(item); // remove from list
              //               if (selectedItem == item) selectedItem = null; // update selectedItem
              //               _saveItems(); // save to SharedPreferences
              //             });
              //           },
              //           child: const Icon(Icons.delete, color: Colors.red),
              //         ),
              //       ],
              //     ),
              //   ))
              //       .toList(),
              //   onChanged: (value) {
              //     setState(() {
              //       selectedItem = value;
              //     });
              //   },
              // ),


              SizedBox(height:size* 0.04,),

              Center(child: SizedBox(
                width: size*0.4,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary,shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                    onPressed: (){}, child: Text('Create Plan',style: AppTextStyles.body(context,color: AppColors.white,fontWeight: FontWeight.bold),)),
              )),
              SizedBox(height:size* 0.04,),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: size*0.6,
                    child: CustomTextField(
                      hint: "Features",
                      controller: featuresController,
                      borderColor: AppColors.grey,
                      fillColor: AppColors.white,
                    ),
                  ),
                  SizedBox(
                    width: size*0.3,
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary,shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                        onPressed: (){
                          _addItem();
                        }, child: Text('Add',style: AppTextStyles.body(context,color: AppColors.white,fontWeight: FontWeight.bold),)),
                  )
                ],
              ),
              SizedBox(height:size* 0.01,),

              SizedBox(height:size* 0.01,),     userList.isEmpty
                  ? Center(
                child: Text("No items saved yet!",
                    style:
                    AppTextStyles.caption(context, color: AppColors.black)),
              )
                  : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: userList.length,
                itemBuilder: (context, index) {
                  final item = userList[index];
                  return Card(
                    margin:  EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      title: Text(item),
                      trailing: IconButton(
                        icon:  Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _removeItem(item),
                      ),
                    ),
                  );
                },
              ),


              // SizedBox(
              //   height: 60, // fixed height for horizontal cards
              //   child: userList.isEmpty
              //       ? Center(
              //     child: Text("No items saved yet!", style: AppTextStyles.caption(context,color: AppColors.black)),
              //   )
              //       : ListView.builder(
              //     scrollDirection: Axis.vertical,
              //     itemCount: userList.length,
              //     itemBuilder: (context, index) {
              //       final item = userList[index];
              //       return Container(
              //         width: 160, // fixed width
              //         margin:  EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              //         child: Card(
              //           child: Padding(
              //             padding:  EdgeInsets.symmetric(horizontal: 8.0),
              //             child: Row(
              //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //               children: [
              //                 Expanded(
              //                   child: Text(item, overflow: TextOverflow.ellipsis),
              //                 ),
              //                 IconButton(
              //                   icon:  Icon(Icons.delete, color: Colors.red),
              //                   onPressed: () => _removeItem(item),
              //                 ),
              //               ],
              //             ),
              //           ),
              //         ),
              //       );
              //     },
              //   ),
              // ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
    );
  }
}
