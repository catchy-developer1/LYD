import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../common_widgets/color_code.dart';


class DashboardCarousel extends StatefulWidget {
  final List<String> imageList;
  const DashboardCarousel({
    Key? key,
    required this.imageList,
  }) : super(key: key);

  @override
  _DashboardCarouselState createState() => _DashboardCarouselState();
}

class _DashboardCarouselState extends State<DashboardCarousel> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    double size=MediaQuery.of(context).size.width;
    return Column(
      children: [
        CarouselSlider(
          items: widget.imageList.map((img) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: img.startsWith("http")
                  ? Image.network(img, width: double.infinity, fit: BoxFit.cover)
                  : Image.asset(img, width: double.infinity, fit: BoxFit.cover),
            );
          }).toList(),
          options: CarouselOptions(
            height: size*0.5,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            enlargeCenterPage: false,
            viewportFraction: 1,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        ),

        const SizedBox(height: 12),

        // Dot Indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: widget.imageList.asMap().entries.map((entry) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: _currentIndex == entry.key ? 22 : 10,
              height: 8,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: _currentIndex == entry.key
                    ? AppColors.primary
                    : Colors.grey.shade400,
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
