import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_textfield.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:get/get.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';

import '../../../common_widgets/custom_toast.dart';
// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});
//
//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }
//
// class _LoginPageState extends State<LoginPage> {
//   String? selectedUserType;
//   final _formKeyLogin = GlobalKey<FormState>();
//   final TextEditingController fullNameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController clinicNameController = TextEditingController();
//   final TextEditingController mobileController = TextEditingController();
//   final TextEditingController addressController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController confirmPasswordController = TextEditingController();
//
//   @override
//   // Future<UserModel?> loginUser(String email, String password) async {
//   //   final prefs = await SharedPreferences.getInstance();
//   //   List<String> userList = prefs.getStringList("users") ?? [];
//   //
//   //   for (var userStr in userList) {
//   //     final Map<String, dynamic> userMap = jsonDecode(userStr);
//   //     final user = UserModel.fromJson(userMap);
//   //
//   //     if (user.email == email && user.password == password) {
//   //       print(
//   //           "Logged in as ${user.email} name: ${user.fullName} userType: ${user
//   //               .userType} regId: ${user.regId}");
//   //       return user;
//   //     }
//   //   }
//   //   return null;
//   // }
//
//   DateTime? currentBackPressTime;
//
//   Future<bool> _onWillPop() async {
//     DateTime now = DateTime.now();
//     if (currentBackPressTime == null ||
//         now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
//       currentBackPressTime = now;
//       //CommonDialog.showExitDialog(context);
//       return false;
//     }
//     exit(0);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery
//         .of(context)
//         .size;
//     return WillPopScope(
//       onWillPop: _onWillPop,
//       child: Scaffold(
//         backgroundColor: AppColors.black,
//         body: SingleChildScrollView(
//           physics: const NeverScrollableScrollPhysics(),
//           child: Padding(
//             padding: const EdgeInsets.all(10),
//             child: Form(
//               key: _formKeyLogin,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Container(
//                     width: double.infinity,
//                     height: size.width * 0.45,
//                     decoration: const BoxDecoration(
//                       //color: bgColor,
//                       // Or use gradient:
//                       gradient: LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [Color(0xFF5A46F3), AppColors.primary],
//                       ),
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Center(
//                           child: Image.asset(
//                             "assets/images/tooth.png",
//                             width: size.width * 0.12, // adjust size
//                             height: size.width * 0.12,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 10,),
//                   Container(
//                     width: double.infinity,
//                     height: 800,
//                     decoration: const BoxDecoration(
//                       color: AppColors.white,
//                       // Or use gradient:
//                       borderRadius: BorderRadius.only(
//                         topLeft: Radius.circular(60),
//                         topRight: Radius.circular(60),
//                       ),),
//                     child: Padding(
//                       padding: const EdgeInsets.all(12.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Title
//                           Center(
//                             child: Text(
//                                 "SignIn", textAlign: TextAlign.center,
//                                 style: AppTextStyles.headline(
//                                     context, )
//                             ),
//                           ),
//
//                           SizedBox(height: size.height * 0.01),
//
//                           // Subtitle
//                           Center(
//                             child: Text(
//                                 "Sign In and get the best Medical experience",
//                                 textAlign: TextAlign.center,
//                                 style: AppTextStyles.body(
//                                     context,)
//                             ),
//                           ),
//
//                           const SizedBox(height: 40),
//
//                           //sectionTitle("Enter Your Email", context,
//                            //   Colors.grey),
//                           _buildTextField("Email", Icons.email, context,
//                               controller: emailController),
//                           const SizedBox(height: 20),
//
//                           //sectionTitle("Enter Your Password", context, Colors.grey),
//                           _buildTextField(
//                             "Password", // Hint text
//                             Icons.lock, // Prefix icon
//                             context, // BuildContext
//                             isPassword: true,
//                             controller: passwordController, // Controller for the field
//                           ),
//
//                           const SizedBox(height: 55),
//
//                           // Sign Up Button
//                           SizedBox(
//                             width: size.width * 1,
//                             height: 50,
//                             child: ElevatedButton(
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: AppColors.primary,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                               ),
//                               onPressed: () async {
//                                 if (_formKeyLogin.currentState!.validate()) {
//                                   String email = emailController.text.trim();
//                                   String password = passwordController.text;
//
//                                   if (email.isEmpty || password.isEmpty) {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       const SnackBar(
//                                           content: Text(
//                                               "Please enter email and password")),
//                                     );
//                                     return;
//                                   }
//                                   // UserModel? user = await loginUser(
//                                   //     email, password);
//
//                                   // if (user != null) {
//                                   //   ScaffoldMessenger.of(context).showSnackBar(
//                                   //     const SnackBar(content: Text(
//                                   //         "Login Successfully")),
//                                   //   );
//
//                                     emailController.clear();
//                                     passwordController.clear();
//                                     // Navigator.push(
//                                     //   context,
//                                     //   MaterialPageRoute(
//                                     //     builder: (context) =>
//                                     //         DentalHomePage(
//                                     //             regId: user.regId ?? "",
//                                     //             userType: user.userType ?? "",
//                                     //             fullName: user.fullName ?? "",
//                                     //             place: user.address ?? ""
//                                     //         ),
//                                     //   ),
//                                     // );
//                                   } else {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       const SnackBar(content: Text(
//                                           "Invalid email or password")),
//                                     );
//                                   }
//                                 },
//                               child: Text(
//                               "Sign In",
//                               style: AppTextStyles.body(
//                                   context,),
//                             ),
//                             ),
//                           ),
//
//
//                           const SizedBox(height: 20),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text("Are You New User ? Please Click Register ",
//                                 style: AppTextStyles.subtitle(context),),
//                               GestureDetector(
//                                 onTap: () {
//                                   // Navigator.push(
//                                   //   context,
//                                   //   MaterialPageRoute(builder: (
//                                   //       context) => const RegisterPage()),
//                                   // );
//                                 },
//                                 child: const Text(
//                                   "Sign Up",
//                                   style: TextStyle(
//                                     color: AppColors.primary,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTextField(String hint,
//       IconData icon,
//       BuildContext context, {
//         bool isPassword = false,
//         TextEditingController? controller,
//         String? Function(String?)? validator,
//         int? maxLength,
//       }) {
//     bool _obscureText = isPassword;
//
//     return StatefulBuilder(
//       builder: (context, setState) {
//         return TextFormField(
//           controller: controller,
//           obscureText: isPassword ? _obscureText : false,
//           style: AppTextStyles.subtitle(context, ),
//           maxLength: maxLength,
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: AppTextStyles.subtitle(context),
//             prefixIcon: Icon(icon, color: AppColors.grey),
//             suffixIcon: isPassword
//                 ? IconButton(
//               icon: Icon(
//                 _obscureText ? Icons.visibility_off : Icons.visibility,
//                 color: AppColors.grey,
//               ),
//               onPressed: () {
//                 setState(() {
//                   _obscureText = !_obscureText;
//                 });
//               },
//             )
//                 : null,
//             filled: true,
//             fillColor: Colors.grey[100],
//             contentPadding:
//             const EdgeInsets.symmetric(vertical: 3, horizontal: 12),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(20),
//               borderSide: const BorderSide(color: AppColors.white),
//             ),
//           ),
//           validator: validator ??
//                   (value) {
//                 if (value == null || value.isEmpty) {
//                   return "$hint cannot be empty";
//                 }
//                 if (hint == "Email" &&
//                     !RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$")
//                         .hasMatch(value)) {
//                   return "Enter a valid email";
//                 }
//                 return null;
//               },
//         );
//       },
//     );
//   }
// }
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  //final TextEditingController fullNameController = TextEditingController();
  final _formKeyLogin = GlobalKey<FormState>();
  DateTime? currentBackPressTime;
 final loginController=Get.put(LoginController());
  Future<bool> _onWillPop() async {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null || now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
      currentBackPressTime = now;
      //CommonDialog.showExitDialog(context);
      return false;
    }
    exit(0);
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;
    String platform = kIsWeb
        ? "Web"
        : Platform.isAndroid
        ? "Android"
        : Platform.isIOS
        ? "iOS"
        : "Unknown";
    return WillPopScope(
           onWillPop: _onWillPop,
        child: Scaffold(
        body:  Form(
          key: _formKeyLogin,
          child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: Container(
                    //width: double.infinity,
                    //height: double.infinity,
                    decoration:  const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.primary, AppColors.secondary],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(height: size* 0.2),

                        Center(
                          child: Text(
                              "LYD", textAlign: TextAlign.center,
                              style: AppTextStyles.headline1(
                                context,color: AppColors.white )
                          ),
                        ),
                        SizedBox(height: size * 0.01),
                       Icon(Icons.local_hospital,color: AppColors.white,size:size*0.2 ,),
                        SizedBox(height: size* 0.09),

                        Center(
                          child: Container(
                            width: size* 0.85,
                            padding:  const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow:  const [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 10,
                                  offset: Offset(0, 5),
                                )
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                              Center(
                                            child: Text(
                                                "WELCOME BACK", textAlign: TextAlign.center,
                                                style: AppTextStyles.headline(
                                                    context, )
                                            ),
                                          ),

                                          SizedBox(height: size * 0.01),

                                          // Subtitle
                                          Center(
                                            child: Text(
                                                "Fill Out the Information below In order to access your account.",
                                                textAlign: TextAlign.center,
                                                style: AppTextStyles.body(
                                                    context,)
                                            ),
                                          ),
                                const SizedBox(height: 40),
                                CustomTextField(
                            hint: "Email",
                            icon: Icons.email,
                            controller: loginController.emailController,
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            hint: "Password",
                            icon: Icons.lock,
                            isPassword: true,
                            controller: loginController.passwordController,
                          ),
                                          const SizedBox(height: 20),

                                          // Sign Up Button
                                          SizedBox(
                                            width: size* 1,
                                            height: 50,
                                            child: ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: AppColors.primary,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                              ),
                                              onPressed: () async {
                                                if (_formKeyLogin.currentState!
                                                    .validate()) {
                                                  String email = loginController.emailController
                                                      .text.trim();
                                                  String password = loginController.passwordController
                                                      .text;

                                                  if (email.isEmpty ||
                                                      password.isEmpty) {
                                                    showCustomToast(context, "Please enter email and password",backgroundColor: AppColors.secondary);

                                                    // ScaffoldMessenger
                                                    //     .of(context)
                                                    //     .showSnackBar(
                                                    //   const SnackBar(
                                                    //       content: Text(
                                                    //           "Please enter email and password")),
                                                    // );
                                                    return;
                                                  }
                                                  await loginController.login(
                                                      loginController.emailController.text.toString(),
                                                      loginController.passwordController.text.toString(),platform,context);
                                                 loginController.emailController.clear();
                                                 loginController.passwordController.clear();
                                                } else {
                                                  showCustomToast(context,  "Invalid email or password",backgroundColor: AppColors.secondary);

                                                }
                                              },
                                                  child:
                                             loginController.isLoading==true? const CircularProgressIndicator():    Text(
                                                    "Sign In",
                                                    style: AppTextStyles.body(
                                                        context,
                                                        color: AppColors.white))),),
                                TextButton(
                                  onPressed: () {
                                    Get.toNamed('/registerPage');
                                    },
                                  child:  RichText(
                                    text: TextSpan(
                                      text: "Don't have an account? ",
                                      style: AppTextStyles.body(context, color: AppColors.grey),
                                      children: [
                                        TextSpan(
                                          text: "Sign Up here",
                                          style: AppTextStyles.body(
                                            context,
                                            color: AppColors.primary,fontWeight: FontWeight.bold
                                          ),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {
                                            },
                                        ),
                                      ],
                                    ),
                                  ),

                                ),

                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
          ),
        ),
      ),
    );
  }
}