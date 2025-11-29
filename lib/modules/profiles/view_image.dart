import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';

class ViewImage extends StatefulWidget {
  const ViewImage({super.key});

  @override
  State<ViewImage> createState() => _ViewImageState();
}

class _ViewImageState extends State<ViewImage> {
  @override
  Widget build(BuildContext context) {
    double s = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      //  title: const Text("View Image", style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: InteractiveViewer(
          panEnabled: true,
          minScale: 1,
          maxScale: 5,
          child: Center(
            child: Container(
              width: s,
              height: h * 0.45,
              color: Colors.black,
              child: FittedBox(
                fit: BoxFit.cover,
                child: Image.asset(
                  'assets/images/ISO_certificate.jpg',
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
