import 'dart:io';
import 'package:flutter/material.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textfield.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locate_your_dentist/common_widgets/common_widget_all.dart';
import 'package:locate_your_dentist/common_widgets/custom_toast.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'package:get/get.dart';
import 'package:path/path.dart' as path;


  class ClinicEditProfile extends StatefulWidget {
  const ClinicEditProfile({super.key});
  @override
  State<ClinicEditProfile> createState() => _ClinicEditProfileState();
  }
  class _ClinicEditProfileState extends State<ClinicEditProfile> {
  final loginController=Get.put(LoginController());
  final _formKeyEditProfile = GlobalKey<FormState>();
  String? userId;
  @override
  final ImagePicker _picker = ImagePicker();
  Future<void> pickImages() async {
    if (loginController.editImages.length >= 3) {
      Get.snackbar("Error", "Maximum 3 images allowed");
      return;
    }
    try {
      final List<XFile> selected = await _picker.pickMultiImage();
      if (selected != null) {
        int remaining = 3 - loginController.editImages.length;
        final limited = selected.take(remaining);
        setState(() {
          loginController.editImages.addAll(
            limited.map((x) => AppImage(file: File(x.path))),
          );
        });
        if (selected.length > remaining) {
          showCustomToast(context,  "error, Only $remaining more images allowed",);
        }
      }
    } catch (e) {
      print("Error picking images: $e");
    }
  }

  Future<void> pickCertificates() async {
    if (loginController.editCertificates.length >= 3) {
      Get.snackbar("Error", "Maximum 3 images allowed");
      return;
    }
    try {
      final List<XFile> selected = await _picker.pickMultiImage();
      int remaining = 3 - loginController.editCertificates.length;
      final limited = selected.take(remaining);
      setState(() {
        loginController.editCertificates.addAll(
          limited.map((x) => AppImage(file: File(x.path))),
        );
      });
      if (selected.length > remaining) {
        showCustomToast(context,  "error, Only $remaining more images allowed",);
      }
        } catch (e) {
      print("Error picking images: $e");
    }
  }
  Future<void> uploadCertificate(int index) async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        loginController.editCertificates[index] = AppImage(file: File(picked.path));   // replace old
      });
    }
  }
  @override
  void IniState(){
    super.initState();
     userId=Get.arguments["userId"]??"";
    print('sd$userId');
    loginController.getProfileByUserId(userId!, context);
  }
  Widget build(BuildContext context) {
    double size=MediaQuery.of(context).size.width;
    return  Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: AppColors.primary,iconTheme: const IconThemeData(color: AppColors.white),
        title:Text( 'Edit Profile',style: AppTextStyles.headline(context,color: AppColors.white),
        ),
      ),
      body: GetBuilder<LoginController>(
        builder: (controller) {
          return Form(
            key: _formKeyEditProfile,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Clinic Details',style: AppTextStyles.subtitle(context,color: AppColors.black),),
                    SizedBox(height: size*0.03,),
                    CustomTextField(
                      hint: "Name",
                      icon: Icons.location_on,
                      controller: loginController.fullNameController,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey,
                    ),
                    SizedBox(height: size*0.03,),
                    CustomTextField(
                      hint: "Date of Birth",
                      controller: loginController.dobController,  fillColor: AppColors.white,
                      borderColor: AppColors.grey,
                      readOnly: true,
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime(2000),
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                        );

                        if (pickedDate != null) {
                          loginController.dobController.text =
                          "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                        }
                      },
                    ),
                    SizedBox(height: size * 0.03),
                    CustomTextField(
                      hint: "Clinic Name",
                      icon: Icons.location_on,
                      controller: loginController.typeNameController,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey,
                    ),
                    SizedBox(height: size*0.03,),

                    CustomTextField(
                      hint: "Clinic Description",
                      icon: Icons.location_on,
                      controller: loginController.descriptionController,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey,
                    ),
                    SizedBox(height: size*0.03,),

                    CustomTextField(
                      hint: "Services Offered",
                      icon: Icons.location_on,
                      controller: loginController.servicesOfferedController,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey,
                    ),
                    SizedBox(height: size*0.03,),

                    CustomTextField(
                      hint: "Email",
                      icon: Icons.location_on,
                      controller: loginController.emailController,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey,
                    ),
                    SizedBox(height: size*0.03,),
                    CustomTextField(
                      hint: "Mobile Number",
                      icon: Icons.location_on,
                      controller: loginController.mobileController,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey,maxLength: 10,
                    ),
                    SizedBox(height: size*0.03,),

                    CustomTextField(
                      hint: "Google map Link",
                      icon: Icons.location_on,
                      controller: loginController.locationController,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey,
                    ),
                    SizedBox(height: size*0.03,),
                    CustomTextField(
                      hint: "Website Link",
                      icon: Icons.web,
                      controller: loginController.websiteController,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey,
                    ),
                     SizedBox(height: size*0.03,),

                    CustomTextField(
                      hint: "Area",
                      icon: Icons.location_on,
                      controller: loginController.addressController,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey,
                    ),
                    SizedBox(height: size * 0.03),
               if(Api.userInfo.read('userType')=="admin" || Api.userInfo.read('userType')=="superAdmin")
                Column(children: [
                   CustomTextField(
                      hint: "State",
                      icon: Icons.map,
                      controller: loginController.stateController,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey
                    ),
                    SizedBox(height: size * 0.03),
                    CustomTextField(
                      hint: "District",
                      icon: Icons.location_city,
                      controller: loginController.districtController,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey,
                    ),
                    SizedBox(height: size * 0.03),
                    CustomTextField(
                      hint: "City",
                      icon: Icons.location_city,
                      controller: loginController.cityController,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey,
                    ),
                    SizedBox(height: size * 0.03),

                    CustomTextField(
                      hint: "PinCode",
                      icon: Icons.pin,
                      controller: loginController.pinCodeController,
                      keyboardType: TextInputType.number,
                      fillColor: AppColors.white,
                      borderColor: AppColors.grey,
                    ),
                    ]),
                    SizedBox(height: size * 0.02),
                    Text('Images:',style: AppTextStyles.body(context,fontWeight: FontWeight.bold),),
                    // SizedBox(
                    //   height: loginController.imagesPaths.isNotEmpty? size*0.35:30,
                    //   child: loginController.imagesPaths.isEmpty
                    //       ?  Center(child: Text("No images selected",style: AppTextStyles.caption(context,color: AppColors.black),))
                    //       : ListView.builder(
                    //     itemCount: loginController.editImages.length,
                    //     scrollDirection: Axis.horizontal,
                    //     itemBuilder: (_, index) {
                    //       final img = loginController.editImages[index];
                    //       return GestureDetector(
                    //         onTap: () => pickImages(),
                    //         child: Container(
                    //           margin: const EdgeInsets.all(8),
                    //           width: size*0.3,
                    //           height: size*0.3,
                    //           child: Stack(
                    //             children: [
                    //               ClipRRect(
                    //                 borderRadius: BorderRadius.circular(10),
                    //                 child: img.file != null
                    //                     ? Image.file(img.file!, fit: BoxFit.cover,
                    //                   width: size*0.3,
                    //                   height: size*0.3,)
                    //                     : Image.network(img.url!, fit: BoxFit.cover,width: size*0.3,
                    //                   height: size*0.3,),
                    //               ),
                    //
                    //               Positioned(
                    //                 right: 0,
                    //                 top: 0,
                    //                 child: GestureDetector(
                    //                   onTap: () {
                    //                     setState(() {
                    //                       confirmRemoveImage(context, index, () {
                    //                         loginController.editImages.removeAt(index);
                    //                         loginController.update();
                    //                       });
                    //                     });
                    //                   },
                    //                   child: const Icon(
                    //                     Icons.cancel,
                    //                     color: Colors.white,
                    //                   ),
                    //                 ),
                    //               ),
                    //               Positioned(
                    //                 right: 5,
                    //                 bottom: 5,
                    //                 child: Container(
                    //                   padding: const EdgeInsets.all(4),
                    //                   decoration: BoxDecoration(
                    //                     color: Colors.black54,
                    //                     borderRadius: BorderRadius.circular(8),
                    //                   ),
                    //                   child: const Icon(Icons.edit, color: Colors.white, size: 20),
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //         ),
                    //       );
                    //     },
                    //   ),
                    //
                    // ),
                SizedBox(
                  height: size * 0.35,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 3, // Always show 3 slots
                    itemBuilder: (_, index) {
                      // CASE 1: Existing image
                      if (index < loginController.editImages.length) {
                        final img = loginController.editImages[index];

                        return Container(
                          margin: const EdgeInsets.all(8),
                          width: size * 0.3,
                          height: size * 0.3,
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: img.file != null
                                    ? Image.file(
                                  img.file!,
                                  fit: BoxFit.cover,
                                  width: size * 0.3,
                                  height: size * 0.3,
                                )
                                    : Image.network(
                                  img.url!,
                                  fit: BoxFit.cover,
                                  width: size * 0.3,
                                  height: size * 0.3,
                                ),
                              ),

                              Positioned(
                                right: 0,
                                top: 0,
                                child: GestureDetector(
                                  onTap: () {
                                    confirmRemoveImage(context, index, () {
                                      loginController.editImages.removeAt(index);
                                      loginController.update();
                                      Navigator.of(context).pop();
                                    });
                                  },
                                  child: const Icon(Icons.cancel, color: Colors.white),
                                ),
                              ),

                              // EDIT ICON
                              Positioned(
                                right: 5,
                                bottom: 5,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.edit, color: Colors.white, size: 20),
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      return GestureDetector(
                        onTap: () => pickImages(),
                        child: Container(
                          margin: const EdgeInsets.all(8),
                          width: size * 0.3,
                          height: size * 0.3,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey),
                            color: Colors.grey.shade200,
                          ),
                          child: const Center(
                            child: Icon(Icons.add, size: 40, color: Colors.grey),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                Center(child: Text("** maximum 3 images allowed",style: TextStyle(color: Colors.redAccent,fontSize: size*0.019,fontWeight: FontWeight.normal),)),

                    Text('Certificate:',style: AppTextStyles.body(context,fontWeight: FontWeight.bold),),
                    // SizedBox(height: size*0.03,),

                    SizedBox(height: size*0.02,),
                SizedBox(
                  height: size * 0.35,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 3,
                    itemBuilder: (_, index) {
                      if (index < loginController.editCertificates.length) {
                        final cert = loginController.editCertificates[index];

                        return Container(
                          margin: const EdgeInsets.all(8),
                          width: size * 0.3,
                          height: size * 0.3,
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: _buildCertificatePreview(cert, size),
                              ),
                              Positioned(
                                right: 0,
                                top: 0,
                                child: GestureDetector(
                                  onTap: () {
                                    confirmRemoveImage(context, index, () {
                                      loginController.editCertificates.removeAt(index);
                                      loginController.update();
                                      Navigator.pop(context);
                                    });
                                  },
                                  child: const Icon(Icons.cancel, color: Colors.white),
                                ),
                              ),
                              Positioned(
                                right: 5,
                                bottom: 5,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.edit, color: Colors.white, size: 20),
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      return GestureDetector(
                        onTap: () => pickCertificates(),
                        child: Container(
                          margin: const EdgeInsets.all(8),
                          width: size * 0.3,
                          height: size * 0.3,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey),
                            color: Colors.grey.shade200,
                          ),
                          child: const Center(
                            child: Icon(Icons.add, size: 40, color: Colors.grey),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                    Center(child: Text("** maximum 3 images/pdf allowed",style: TextStyle(color: Colors.redAccent,fontSize: size*0.019,fontWeight: FontWeight.normal),)),

                    SizedBox(height: size*0.03,),

                    Center(
                      child: SizedBox(
                        width: size*0.65,
                        height: size*0.12,
                        child: ElevatedButton(onPressed: ()async
                        {
                          if (_formKeyEditProfile.currentState!.validate()) {
                            print("FULL NAME = ${loginController.fullNameController.text}");
                            print("type NAME = ${loginController.typeNameController.text}");
                            print("MOBILE = ${loginController.mobileController.text}");
                            print("EMAIL = ${loginController.emailController.text}");
                            print("ADDRESS = ${loginController.addressController.text}");
                            print("STATE = ${loginController.stateController.text}");
                            print("DISTRICT = ${loginController.districtController.text}");
                            print("CITY = ${loginController.cityController.text}");
                            print("PINCODE = ${loginController.pinCodeController.text}");
                            print("LAB NAME = ${loginController.typeNameController.text}");
                            print("IMAGES = ${loginController.images}");
                            print("CERTIFICATES = ${loginController.certificates}");
                            print('userid${ loginController.selectUserId }');
                            print('services name${loginController.servicesOfferedController.text}');
                            print('sebsite${loginController.websiteController.text}');
                            print('google location${loginController.locationController.text}');
                            List<File> fileImages = loginController.editImages
                                .where((img) => img.file != null)
                                .map((img) => img.file!)
                                .toList();
                            List<File> fileCertificate = loginController
                                .editCertificates
                                .where((img) => img.file != null)
                                .map((img) => img.file!)
                                .toList();
                            await loginController.registerUser(
                              userId:loginController.selectUserId!,
                              userType: loginController.selectedUserType!,
                              fullName: loginController.fullNameController.text,
                              martialStatus:loginController.selectedMartialStatus!,
                              dob:loginController.dobController.text,
                              mobile: loginController.mobileController.text,
                              email: loginController.emailController.text,
                              address: loginController.addressController.text,
                              confirmPassword: loginController
                                  .confirmPasswordController.text,
                              taluk: loginController.stateController.text,
                              district: loginController.districtController.text,
                              city: loginController.cityController.text,
                              pinCode: loginController.pinCodeController.text,
                              typeName: loginController.typeNameController.text,
                              image: fileImages,
                              certificate: fileCertificate,
                              description: loginController.descriptionController.text,
                              services: loginController.servicesOfferedController.text,
                              location: loginController.locationController.text,
                              website: loginController.websiteController.text,
                              context: context,
                            );
                          }
                        },
                            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary,shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                            child: Text(

                          'Update',style: AppTextStyles.body(context,color: AppColors.white,fontWeight: FontWeight.bold),)

                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        }
      ),
      bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
    );
  }
}
String getCertificateFileName(cert) {
  if (cert.file != null) {
    // Use the local file path
    return path.basename(cert.file!.path);
  } else if (cert.url != null && cert.url!.isNotEmpty) {
    // Use the network URL
    return path.basename(cert.url!);
  } else {
    return "Unknown file";
  }
}
Widget _buildCertificatePreview(cert, double size) {
  String fileName = getCertificateFileName(cert);

  if (cert.file != null) {
    final filePath = cert.file!.path.toLowerCase();
    if (filePath.endsWith(".pdf")) {
      return _pdfPlaceholder(size, fileName);
    }
    return Image.file(cert.file!, fit: BoxFit.cover, width: size * 0.3, height: size * 0.3);
  }

  if (cert.url != null && cert.url!.isNotEmpty) {
    final url = cert.url!.toLowerCase();
    if (url.endsWith(".pdf")) {
      return _pdfPlaceholder(size, fileName);
    }
    return Image.network(cert.url!, fit: BoxFit.cover, width: size * 0.3, height: size * 0.3);
  }

  return _errorPlaceholder(size);
}
Widget _pdfPlaceholder(double size, String fileName) {
  return Container(
    color: Colors.grey.shade300,
    width: size * 0.3,
    height: size * 0.3,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.picture_as_pdf, color: Colors.red, size: 40),
        const SizedBox(height: 4),
        Text(
          fileName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style:  TextStyle(fontSize: size*0.012,fontWeight: FontWeight.normal,color: AppColors.black),
        ),
      ],
    ),
  );
}
Widget _errorPlaceholder(double size) {
  return Container(
    color: Colors.grey.shade200,
    width: size * 0.3,
    height: size * 0.3,
    child: const Center(
      child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
    ),
  );
}