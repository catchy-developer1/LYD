import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/common_widgets/common_widget_all.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../common_widgets/common_textfield.dart';

class ContactForm extends StatefulWidget {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  TextEditingController doctorNameController=TextEditingController();
  TextEditingController clinicNameController=TextEditingController();
  TextEditingController clinicAddressController=TextEditingController();
  TextEditingController detailsController=TextEditingController();

  Future<void> _launch(String input) async {
    Uri uri;
    // Check if input is a phone number
    if (RegExp(r'^\+?\d+$').hasMatch(input)) {
      final phone = input.startsWith('+') ? input : '+$input';
      uri = Uri(scheme: 'tel', path: phone);
      // Check if input is an email
    } else if (RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(input)) {
      uri = Uri(scheme: 'mailto', path: input);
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
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: AppColors.white,
        title: Text('Contact Shop',style: AppTextStyles.subtitle(context,color: AppColors.black),),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Contact Form',style: AppTextStyles.headline(context),),
              SizedBox(height: size*0.02,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
              CommonContactContainer(icons: Icons.call,onTap: (){
                _launch('8876876656');
              },title: 'Call Us',),
              CommonContactContainer(icons: Icons.email,onTap: (){
                _launch('contact@catchytechnologies.com');
                },title: 'Email Us',),
              CommonContactContainer(icons: Icons.search,onTap: (){},title: 'Search FAQs',),
          ]),
              SizedBox(height: size*0.04,),

              CustomTextField(
                hint: "Doctor Name",
                controller: doctorNameController,
                borderColor: AppColors.grey,
                fillColor: AppColors.white,
              ),
              SizedBox(height: size*0.04,),

              CustomTextField(
                hint: "Clinic Name",
                controller: doctorNameController,borderColor: AppColors.grey,
                fillColor: AppColors.white,
              ),
              SizedBox(height: size*0.04,),

              CustomTextField(
                hint: "Clinic Address",
                controller: doctorNameController,
                borderColor: AppColors.grey,
                fillColor: AppColors.white,
              ),
              SizedBox(height: size*0.04,),

              CustomTextField(
                hint: "Details on material requirement",
                controller: detailsController,
                borderColor: AppColors.grey,
                fillColor: AppColors.white,maxLines: 4,
              ),
              SizedBox(height: size*0.06,),

              Center(
                child: SizedBox(
                  width: size*0.5,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                      onPressed: (){},
                      child: Text('Submit',style: AppTextStyles.caption(context,color: AppColors.white,fontWeight: FontWeight.bold),
                      )),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
