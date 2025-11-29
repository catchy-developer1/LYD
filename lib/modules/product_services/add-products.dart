// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:locate_your_dentist/common_widgets/common_textfield.dart';
// import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
// import 'package:image_picker/image_picker.dart';
// import '../../common_widgets/color_code.dart';
//
//
// class AddProduct extends StatefulWidget {
//   const AddProduct({super.key});
//   @override
//   State<AddProduct> createState() => _AddProductState();
// }
// class _AddProductState extends State<AddProduct> {
//   TextEditingController serviceTitleController=TextEditingController();
//   TextEditingController serviceDescriptionController =TextEditingController();
//   TextEditingController serviceCostController=TextEditingController();
//   List<File> _images = [];
//   late List<Map<String,dynamic>>addList;
//   final ImagePicker _picker = ImagePicker();
// String? selectedUserType;
//   File? _image;
//
//   Future<void> pickImage() async {
//     final XFile? pickedFile = await _picker.pickImage(
//       source: ImageSource.gallery,
//     );
//
//     if (pickedFile != null) {
//       setState(() {
//         _image = File(pickedFile.path);
//       });
//     }
//   }
//     if(selectedUserType=='Dental Clinic') {
//   addList = [
//   {"fieldName1": "Service Title"},
//   {"fieldName2": "Service Description"},
//   {"fieldName3": "Service Cost"},
//   ];
//   }
//     else{
//   addList = [
//   {"fieldName": "Product Title"},
//   {"fieldName": "Product Description"},
//   {"fieldName": "Product Cost"},
//   ];
//   }
//   @override
//   Widget build(BuildContext context) {
//     double size=MediaQuery.of(context).size.width;
//     return Scaffold(
//       appBar: AppBar(backgroundColor: AppColors.primary,
//       automaticallyImplyLeading: true,iconTheme: IconThemeData(color: AppColors.white),
//         title: Text('Add New Service',style: AppTextStyles.headline(context,color: AppColors.white),)
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(15.0),
//           child: Column(
//            crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               CustomDropdownField(
//                 hint: "Select UserType",
//                 icon: Icons.person_outline,
//                 items: ["Dental Clinic", "Dental Lab", "Dental Shop","Dental Mechanic"],
//                 selectedValue: selectedUserType,
//                 onChanged: (value) {
//                   setState(() {
//                     selectedUserType = value;
//                     print('$selectedUserType');
//                   });
//                 },
//               ),
//
//               Text('Service Details',style: AppTextStyles.subtitle(context,color: AppColors.black),),
//               SizedBox(height: size * 0.03),
//               CustomTextField(
//                 hint: "Service Title",
//                 controller: serviceTitleController,
//                 borderColor: AppColors.grey,
//                 fillColor: AppColors.white,
//               ),
//               SizedBox(height: size*0.06,),
//               CustomTextField(
//                 hint: "Service Description",
//                 controller: serviceDescriptionController,
//                 borderColor: AppColors.grey,
//                 fillColor: AppColors.white,
//               ),
//               SizedBox(height: size*0.06,),
//
//               CustomTextField(
//                 hint: "Service Cost",
//                 controller: serviceCostController,
//                 borderColor: AppColors.grey,
//                 fillColor: AppColors.white,
//                 keyboardType: TextInputType.number,
//                 maxLength: 5,
//               ),
//               SizedBox(height: size*0.06,),
//               Center(
//                 child: SizedBox(
//                   width: size*0.43,
//                   child: ElevatedButton(
//                     onPressed: ()async {
//                       //Get.toNamed('/registerPage');
//                       pickImage();
//
//                     },
//                     style: ElevatedButton.styleFrom(
//                       side: const BorderSide(
//                         color:AppColors.primary,
//                         width: 0.4,
//                       ),
//                       backgroundColor:AppColors.primary,
//                       foregroundColor: Colors.black,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(5,),
//                       ),
//                     ),
//                     child: Center(
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(Icons.upload, color: AppColors.white, size: size * 0.05),
//                           const SizedBox(width: 5),
//                           Text(
//                             "Upload Image",
//                             style: AppTextStyles.caption(context, color: AppColors.white),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: size*0.04,),
//               SizedBox(
//                 height: _image != null ? size * 0.55 : 30,
//                 child: _image == null
//                     ? Center(
//                   child: Text(
//                     "No image selected",
//                     style: AppTextStyles.caption(context, color: AppColors.black),
//                   ),
//                 )
//                     : Stack(
//                   children: [
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(10),
//                       child: Image.file(
//                         _image!,
//                         fit: BoxFit.cover,
//                         width: double.infinity,
//                         height: double.infinity,
//                       ),
//                     ),
//                     Positioned(
//                       right: 0,
//                       top: 0,
//                       child: GestureDetector(
//                         onTap: () {
//                           setState(() {
//                             _image = null; // remove image
//                           });
//                         },
//                         child: const Icon(
//                           Icons.cancel,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: size*0.06,),
//
//               Center(
//                 child: SizedBox(
//                   height: size*0.12,
//                   width: size*0.55,
//                   child: ElevatedButton(onPressed:(){} ,child:Text('Add',style: AppTextStyles.body(context,color: AppColors.white,fontWeight: FontWeight.bold),),
//                   style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: const BorderSide(
//                     color:AppColors.primary,
//                     width: 0.34,
//                   ),),backgroundColor: AppColors.primary),),
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locate_your_dentist/common_widgets/common_textfield.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import '../../common_widgets/color_code.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});
  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController costController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  File? _image;
  String? selectedUserType;
  List<Map<String, String>> addList = [];
  @override
  void initState() {
    super.initState();
    _updateFields();
  }
  void _updateFields() {
    if (selectedUserType == 'Dental Clinic') {
      addList = [
        {"fieldName": "Service Title"},
        {"fieldName": "Service Description"},
        {"fieldName": "Service Cost"},
      ];
    } else {
      addList = [
        {"fieldName": "Product Title"},
        {"fieldName": "Product Description"},
        {"fieldName": "Product Cost"},
      ];
    }
    setState(() {});
  }

  Future<void> pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: AppColors.white),
        title: Text(
          selectedUserType == 'Dental Clinic'
              ? 'Add New Service'
              : 'Add New Product',
          style: AppTextStyles.headline(context, color: AppColors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dropdown to select user type
              CustomDropdownField(
                hint: "Select User Type",
                //icon: Icons.person_outline,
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
                    _updateFields();
                  });
                },
              ),
              const SizedBox(height: 20),

              // Dynamic section title
              Text(
                selectedUserType == 'Dental Clinic'
                    ? 'Service Details'
                    : 'Product Details',
                style: AppTextStyles.subtitle(context, color: AppColors.black),
              ),
              SizedBox(height: size * 0.03),

              // Dynamic text fields based on addList
              CustomTextField(
                hint: addList.isNotEmpty ? addList[0]["fieldName"]! : "",
                controller: titleController,
                borderColor: AppColors.grey,
                fillColor: AppColors.white,
              ),
              SizedBox(height: size * 0.06),

              CustomTextField(
                hint: addList.length > 1 ? addList[1]["fieldName"]! : "",
                controller: descriptionController,
                borderColor: AppColors.grey,
                fillColor: AppColors.white,
                maxLines: 3,
              ),
              SizedBox(height: size * 0.06),

              CustomTextField(
                hint: addList.length > 2 ? addList[2]["fieldName"]! : "",
                controller: costController,
                borderColor: AppColors.grey,
                fillColor: AppColors.white,
                keyboardType: TextInputType.number,
                maxLength: 5,
              ),
              SizedBox(height: size * 0.06),

              // Upload image button
              Center(
                child: SizedBox(
                  width: size * 0.43,
                  child: ElevatedButton(
                    onPressed: pickImage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.upload, color: AppColors.white, size: size * 0.05),
                        const SizedBox(width: 5),
                        Text(
                          "Upload Image",
                          style: AppTextStyles.caption(context, color: AppColors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: size * 0.04),

              // Preview selected image
              if (_image != null)
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        _image!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: size * 0.55,
                      ),
                    ),
                    Positioned(
                      right: 8,
                      top: 8,
                      child: GestureDetector(
                        onTap: () => setState(() => _image = null),
                        child: const Icon(Icons.cancel, color: Colors.white),
                      ),
                    ),
                  ],
                )
              else
                Center(
                  child: Text(
                    "No image selected",
                    style: AppTextStyles.caption(context, color: AppColors.black),
                  ),
                ),
              SizedBox(height: size * 0.06),

              // Add button
              Center(
                child: SizedBox(
                  height: size * 0.12,
                  width: size * 0.55,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      selectedUserType == 'Dental Clinic'
                          ? 'Add Service'
                          : 'Add Product',
                      style: AppTextStyles.body(
                        context,
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
