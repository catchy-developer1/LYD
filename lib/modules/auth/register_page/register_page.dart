
import 'dart:io' show File, Platform;
import 'package:flutter/material.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import '../../../common_widgets/color_code.dart';
import '../../../common_widgets/common_textfield.dart';
import '../../../common_widgets/common_textstyles.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  final _formKeyRegister = GlobalKey<FormState>();

 final loginController=Get.put(LoginController());
  final ImagePicker _picker = ImagePicker();
  String uploadImages(String userType) {
    String imageText;
    switch (userType) {
      case "Dental Clinic":
        imageText = "Upload Clinic Images";
        break;
      case "Dental Shop":
        imageText = "Upload Shop Images";
        break;
      case "Dental Mechanic":
        imageText = "Upload Mechanic Shop Images";
        break;
      case "Dental Lab":
        imageText = "Upload Lab Images";
        break;
      default:
        imageText = "";
    }
    return imageText;
  }
  String userTypes(String userType) {
    String prefix;
    switch (userType) {
      case "Dental Clinic":
        prefix = "Upload Clinic Certificate/Degree certificate";
        break;
      case "Dental Shop":
        prefix = "Upload Shop Certificate/Degree certificate";
        break;
      case "Dental Lab":
        prefix = "Upload Lab Certificate";
        break;
      case "Dental Consultant":
        prefix = "Upload Degree certificate";
        break;
      case "Job Seekers":
        prefix = "Upload Resume";
        break;
      default:
        prefix = "";
    }
    return prefix;
  }

  String? confirmPasswordValidator(String? value, TextEditingController passwordController) {
    if (value == null || value.isEmpty) return "Confirm Password cannot be empty";
    if (value != passwordController.text) return "Passwords do not match";
    if(passwordController.text.length>6) return "Password length must be 6 characters";
    return null;
  }

  Future<void> pickImages() async {
    if (loginController.images.length >= 3) {
      Get.snackbar("Error", "Maximum three images allowed");
      print("Maximum 3 images allowed.");
      return;
    }

    if (Platform.isAndroid || Platform.isIOS || Platform.isWindows) {
      try {
        final List<XFile>? selectedImages = await _picker.pickMultiImage();
        if (selectedImages != null) {
          int currentCount = loginController.images.length;
          int remainingSlots = 3 - currentCount;
          final limitedImages = selectedImages.take(remainingSlots).toList();
          setState(() {
            loginController.images.addAll(
              limitedImages.map((x) => File(x.path)),
            );
          });
          if (selectedImages.length > remainingSlots) {
            Get.snackbar("Error", "Maximum three images allowed");
            print("Only $remainingSlots more images allowed (max 3).");
          }
        }
      } catch (e) {
        print('Error picking images: $e');
      }
    } else {
      print('pickMultiImage not supported on this platform');
    }
  }

  Future<void> pickCertificates() async {
    if (loginController.certificates.length >= 3) {
      Get.snackbar("Error", "Maximum three certificates allowed");
      print("Maximum 3 images allowed.");
      return;
    }

    if (Platform.isAndroid || Platform.isIOS || Platform.isWindows) {
      try {
        final List<XFile>? selectedCertificates = await _picker.pickMultiImage();

        if (selectedCertificates != null) {
          int currentCount = loginController.certificates.length;
          int remainingSlots = 3 - currentCount;
          final limitedCertificates = selectedCertificates.take(remainingSlots).toList();
          setState(() {
            loginController.certificates.addAll(
              limitedCertificates.map((x) => File(x.path)),
            );
          });
          if (selectedCertificates.length > remainingSlots) {
            Get.snackbar("Error", "Maximum three images allowed");
            print("Only $remainingSlots more images allowed (max 3).");
          }
        }
      } catch (e) {
        print('Error picking images: $e');
      }
    } else {
      print('pickMultiImage not supported on this platform');
    }
  }
  @override
  void InitState(){
    loginController.fullNameController.clear();
    loginController.mobileController.clear();
    loginController.addressController.clear();
    loginController.confirmPasswordController;
    loginController.stateController.clear();
    loginController.districtController.clear();
    loginController.cityController.clear();
    loginController.pinCodeController.clear();
    loginController.typeNameController.clear();
    loginController.images = [];
    loginController.certificates = [];
    loginController.selectedUserType=null;
    loginController.selectedPlace=='';
    super.initState();
  }
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.white,
      body:  Form(
        key:_formKeyRegister ,
        child: LayoutBuilder(
            builder: (context, constraints) {
              return  SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: size * 0.05),

                              Text(
                                "LYD",
                                style: AppTextStyles.headline1(context, color: AppColors.black),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: size * 0.02),
                              Text(
                                "Create an Account",
                                style: AppTextStyles.headline1(context, color: AppColors.black),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: size * 0.01),
                              Text(
                                "Let's get started by filling out the form below",
                                textAlign: TextAlign.center,
                                style: AppTextStyles.caption(context, color: AppColors.grey),
                              ),
                              SizedBox(height: size * 0.02),

                              CustomTextField(
                                hint: "Name",
                                icon: Icons.person,
                                controller: loginController.fullNameController,
                              ),
                              SizedBox(height: size * 0.03),
                              CustomDropdownField(
                                hint: "Select Martial Status",
                               // icon: Icons.place,
                                fillColor: Colors.grey[100],borderColor: AppColors.white,
                                items: const ["Single", "Married","widow"],
                                selectedValue: loginController.selectedMartialStatus,
                                onChanged: (value) {
                                  setState(() {
                                    loginController.selectedPlace = value;
                                  });
                                },
                              ),
                              SizedBox(height: size * 0.03),

                              CustomTextField(
                                hint: "Dob",
                                icon: Icons.person,
                                controller: loginController.dobController,
                                keyboardType: TextInputType.datetime,
                              ),
                              SizedBox(height: size * 0.03),
                              CustomTextField(
                                hint: "Email",
                                icon: Icons.email,
                                controller: loginController.emailController,
                                keyboardType: TextInputType.emailAddress
                              ),
                              SizedBox(height: size * 0.03),

                              CustomTextField(
                                hint: "Mobile Number",
                                icon: Icons.phone,
                                controller: loginController.mobileController,
                                keyboardType: TextInputType.number,
                                maxLength: 10,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Mobile Number cannot be empty";
                                  }
                                  if (!RegExp(r'^[6-9]\d{9}$').hasMatch(value)) {
                                    return "Enter a valid 10-digit mobile number starting with 6-9";
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: size * 0.03),
                              CustomTextField(
                                hint: "Password",
                                icon: Icons.lock,
                                isPassword: true,
                                controller: loginController.passwordController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) return "Password cannot be empty";
                                  if (value.length < 6) return "Password must be at least 6 characters";
                                  return null;
                                },
                              ),
                              SizedBox(height: size * 0.03),

                              CustomTextField(
                                hint: "Confirm Password",
                                icon: Icons.lock,
                                isPassword: true,
                                controller: loginController.confirmPasswordController,
                                validator: (value) => confirmPasswordValidator(value, loginController.passwordController),
                              ),

                              SizedBox(height: size * 0.03),

                              CustomTextField(
                                hint: "Area",
                                icon: Icons.location_on,
                                controller: loginController.addressController,
                              ),
                              SizedBox(height: size * 0.03),

                              CustomTextField(
                                hint: "State",
                                icon: Icons.map,
                                controller: loginController.stateController,
                              ),
                              SizedBox(height: size * 0.03),

                              CustomTextField(
                                hint: "District",
                                icon: Icons.location_city,
                                controller: loginController.districtController,
                              ),
                              SizedBox(height: size * 0.03),
                              CustomTextField(
                                hint: "City",
                                icon: Icons.location_city,
                                controller: loginController.cityController,
                              ),
                              SizedBox(height: size * 0.03),

                              CustomTextField(
                                hint: "PinCode",
                                icon: Icons.pin,
                                controller: loginController.pinCodeController,
                                keyboardType: TextInputType.number,
                              ),
                              SizedBox(height: size * 0.03),

                              CustomDropdownField(
                                hint: "Select UserType",
                               // icon: Icons.person_outline,
                                fillColor: Colors.grey[100],borderColor: AppColors.white,
                                items: const ["Dental Clinic", "Dental Lab", "Dental Shop","Dental Mechanic","Job Seekers","Dental Consultant"],
                                selectedValue: loginController.selectedUserType,
                                onChanged: (value) {
                                  setState(() {
                                    loginController.selectedUserType = value;
                                    print('${loginController.selectedUserType}');
                                    loginController.images.clear();
                                    loginController.certificates.clear();
                                  });
                                },
                              ),
                              SizedBox(height: size * 0.03),
                              CustomTextField(
                                hint: loginController.selectedUserType == 'Dental Shop'? "College Name":"${loginController.selectedUserType?.split('').last} Name",
                                icon: Icons.store,
                                controller: loginController.typeNameController,
                              ),
                            //   if (loginController.selectedUserType == 'Dental Clinic') ...[
                            //     SizedBox(height: size * 0.03),
                            //     CustomTextField(
                            //       hint: "Clinic Name",
                            //       icon: Icons.local_hospital,
                            //       controller: loginController.clinicNameController,
                            //     ),
                            //   ],
                            //           if (loginController.selectedUserType == 'Dental Shop') ...[
                            // SizedBox(height: size * 0.03),
                            //   CustomTextField(
                            //     hint: loginController.selectedUserType == 'Dental Shop'? "College Name":"${loginController.selectedUserType?.split('').last} Name",
                            //     icon: Icons.store,
                            //     controller: loginController.shopNameController,
                            //   ),],
                            //           if (loginController.selectedUserType == 'Dental Lab') ...[
                            //         SizedBox(height: size * 0.03),
                            //   CustomTextField(
                            //     hint: "Lab Name",
                            //     icon: Icons.biotech,
                            //     controller: loginController.labNameController,
                            //   ),],
                            //
                            //     if (loginController.selectedUserType == 'Dental Clinic'||loginController.selectedUserType=='Dental Shop') ...[
                            //    SizedBox(height: size * 0.03),
                            //
                            //   CustomTextField(
                            //     hint: "College Name",
                            //     icon: Icons.school,
                            //     controller: loginController.collegeNameController,
                            //   ),],
                              SizedBox(height: size * 0.03),

                              CustomDropdownField(
                                hint: "Select Place",
                               // icon: Icons.place,
                                fillColor: Colors.grey[100],borderColor: AppColors.white,
                                items: const ["Chennai", "Bangalore", "Mumbai"],
                                selectedValue: loginController.selectedPlace,
                                onChanged: (value) {
                                  setState(() {
                                    loginController.selectedPlace = value;
                                  });
                                },
                              ),
                              if (loginController.selectedUserType!=null&&loginController.selectedUserType != "Dental Mechanic") ...[
                               SizedBox(height: size * 0.02),
                                ElevatedButton(
                                onPressed: ()async {
                                  //Get.toNamed('/registerPage');
                                  pickCertificates();
                                 // loginController.certificates.clear();
                                },
                                style: ElevatedButton.styleFrom(
                                  side: const BorderSide(
                                      color:AppColors.primary,
                                    width: 0.34,
                                  ),
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5,),
                                  ),
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.upload, color: AppColors.primary, size: size * 0.05),
                                      const SizedBox(width: 5),
                                      Text(userTypes(loginController.selectedUserType.toString()),
                                        // "Upload Proof / Certificate / Resume",
                                        style: TextStyle(fontSize: size*0.025,fontWeight: FontWeight.bold,color: AppColors.primary),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: size * 0.03),
                              ],
                             // SizedBox(height: size * 0.03),
                              if (loginController.selectedUserType != null &&
                                  loginController.selectedUserType != "Dental Mechanic") ...[
                          //  SizedBox(height: size * 0.03),

                            SizedBox(
                                height: loginController.certificates.isNotEmpty? size*0.35:30,
                                child: loginController.certificates.isEmpty
                                    ?  Center(child: Text("No certificate selected",style: AppTextStyles.caption(context,color: AppColors.black),))
                                    : GridView.builder(
                                  padding: const EdgeInsets.all(10),
                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    crossAxisSpacing: 10,
                                    mainAxisSpacing: 10,
                                  ),
                                  itemCount: loginController.certificates.length,
                                  itemBuilder: (context, index) {
                                    return Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius:BorderRadius.circular(10),
                                          child: Image.file(
                                            loginController.certificates[index],
                                            fit: BoxFit.cover,
                                            width: double.infinity,
                                            height: double.infinity,
                                          ),
                                        ),
                                        Positioned(
                                          right: 0,
                                          top: 0,
                                          child: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                loginController.certificates.removeAt(index);
                                              });
                                            },
                                            child: const Icon(
                                              Icons.cancel,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),

                              ),
                Center(child: Text("** maximum 3 images/pdf allowed",style: TextStyle(color: Colors.redAccent,fontSize: size*0.019,fontWeight: FontWeight.normal),))

              ],
                              //SizedBox(height: size * 0.03),
                              if (loginController.selectedUserType == 'Dental Clinic'||loginController.selectedUserType=='Dental Shop'||loginController.selectedUserType=='Dental Mechanic'||loginController.selectedUserType=='Dental Lab') ...[
                                SizedBox(height: size * 0.02),
                                ElevatedButton(
                                  onPressed: ()async {
                                    //Get.toNamed('/registerPage');
                                    pickImages();
                                    //loginController.images.clear();

                                  },
                                  style: ElevatedButton.styleFrom(
                                    side: const BorderSide(
                                      color:AppColors.primary,
                                      width: 0.34,
                                    ),
                                    backgroundColor: Colors.white,
                                    foregroundColor: Colors.black,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5,),
                                    ),
                                  ),
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.upload, color: AppColors.primary, size: size * 0.05),
                                        const SizedBox(width: 5),
                                        Text(
                                          uploadImages(loginController.selectedUserType.toString()),
                                          // "Upload Proof / Certificate / Resume",
                                          style: TextStyle(fontSize: size*0.025,fontWeight: FontWeight.bold,color: AppColors.primary),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(height: size * 0.03),
                              ],
                              if (loginController.selectedUserType == 'Dental Clinic'||loginController.selectedUserType=='Dental Shop'||loginController.selectedUserType=='Dental Mechanic'||loginController.selectedUserType=='Dental Lab') ...[
                               // SizedBox(height: size * 0.03),

                                SizedBox(
                                  height: loginController.images.isNotEmpty? size*0.35:30,
                                  child: loginController.images.isEmpty
                                      ?  Center(child: Text("No images selected",style: AppTextStyles.caption(context,color: AppColors.black),))
                                      : GridView.builder(
                                    padding: const EdgeInsets.all(10),
                                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 3,
                                      crossAxisSpacing: 10,
                                      mainAxisSpacing: 10,
                                    ),
                                    itemCount: loginController.images.length,
                                    itemBuilder: (context, index) {
                                      return Stack(
                                        children: [
                                          ClipRRect(
                                            borderRadius:BorderRadius.circular(10),
                                            child: Image.file(
                                              loginController.images[index],
                                              fit: BoxFit.cover,
                                              width: double.infinity,
                                              height: double.infinity,
                                            ),
                                          ),
                                          Positioned(
                                            right: 0,
                                            top: 0,
                                            child: GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  loginController.images.removeAt(index);
                                                });
                                              },
                                              child: const Icon(
                                                Icons.cancel,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                                Center(child: Text("** maximum 3 images allowed **",style: TextStyle(color: Colors.redAccent,fontSize: size*0.019,fontWeight: FontWeight.normal),))
                              ],
                              SizedBox(height: size * 0.03),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    if (_formKeyRegister.currentState!.validate()) {

                                      print("FULL NAME = ${loginController.fullNameController.text}");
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


                                      // await loginController.registerUser("0",loginController.selectedUserType!,loginController.fullNameController.text.toString()??"", loginController.mobileController.text.toString()??"",
                                      //     loginController.emailController.text.toString()??"", loginController.addressController.text.toString()??"",  loginController.confirmPasswordController.text.toString()??"", loginController.stateController.text.toString()??"",
                                      //     loginController.districtController.text.toString()??"", loginController.cityController.text.toString()??"", loginController.pinCodeController.text.toString()??"", loginController.typeNameController.text.toString()??"",
                                      //      loginController.images??[],loginController.certificates??[],context);
                                      await loginController.registerUser(
                                        userId: "0",
                                        userType: loginController.selectedUserType!,
                                        fullName: loginController.fullNameController.text,
                                        martialStatus:loginController.selectedMartialStatus!,
                                        dob:loginController.dobController.text,
                                        mobile: loginController.mobileController.text,
                                        email: loginController.emailController.text,
                                        address: loginController.addressController.text,
                                        confirmPassword: loginController.confirmPasswordController.text,
                                        taluk: loginController.stateController.text,
                                        district: loginController.districtController.text,
                                        city: loginController.cityController.text,
                                        pinCode: loginController.pinCodeController.text,
                                        typeName: loginController.typeNameController.text,
                                        image: loginController.images,
                                        certificate: loginController.certificates,
                                        services: loginController.servicesOfferedController.text,
                                        website: loginController.websiteController.text,
                                        description: loginController.descriptionController.text,
                                        context: context,
                                      );

                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    backgroundColor: AppColors.primary,
                                  ),
                                  child: Text(
                                    "Create Account",
                                    style: AppTextStyles.body(context, color: AppColors.white,fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                              SizedBox(height: size * 0.03),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Already have an account? ",
                                    style: AppTextStyles.body(context, color: Colors.black54),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Get.toNamed('/loginPage');

                                    },
                                    child: const Text(
                                      "Sign in here",
                                      style: TextStyle(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
        ),
      ),
    );
  }
}
