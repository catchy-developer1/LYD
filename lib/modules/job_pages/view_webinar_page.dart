import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';

import '../../common_widgets/color_code.dart';

class WebinarViewPage extends StatelessWidget {
  // final Map<String, dynamic> webinarData;
  //
  // const WebinarViewPage({super.key, required this.webinarData});

  @override
  Widget build(BuildContext context) {
   // final details = webinarData["details"];

    return Scaffold(
      appBar: AppBar(title: Text('Webinars',style: AppTextStyles.subtitle(context,color: AppColors.white),),
        backgroundColor: AppColors.primary,iconTheme: const IconThemeData(color: AppColors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                "assets/images/addimg2.jpg",
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Webinar",
             // webinarData["webinarTitle"],
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                const Icon(Icons.business, color: Colors.grey),
                const SizedBox(width: 6),
                Text("Catchy Technologies",
                  //webinarData["orgName"],
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    _infoItem(Icons.calendar_month, "Date", "24-09-2025"),
                    _infoItem(Icons.access_time, "Time",
                        "10.00am - 11.00am"
                    ),
                    _infoItem(Icons.location_on, "Location",
                        "Kattupakkam,chennai"
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Description",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text("Words have power. Although these days visuals are gaining in popularity, the written content is still highly important. Users type questions and phrases into browsers to find solutions to their problems. That's how they might come across your website or stumble upon your online event and hit the button. However, the potency of the words you use in your webinar description is much more comprehensive. ",
              //webinarData["webinarDescription"],
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),

            const SizedBox(height: 25),

            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // launchUrl(Uri.parse("https://${details["webinarLink"]}"));
                },
                icon: const Icon(Icons.link),
                label:  Text("Join Webinar",style: AppTextStyles.body(context,color: AppColors.white),),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _infoItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 26),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      fontSize: 14, color: Colors.black54)),
              Text(value,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600)),
            ],
          )
        ],
      ),
    );
  }
}
