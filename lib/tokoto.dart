import 'package:flutter/material.dart';
import 'package:project5/register_account..dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:carousel_slider/carousel_slider.dart';

class Tokoto extends StatefulWidget {
  const Tokoto({super.key});

  @override
  State<Tokoto> createState() => _Tokoto();
}

class _Tokoto extends State<Tokoto> {
  final CarouselController _controller =
  CarouselController();
  int activeIndex = 0;
final List<String> images =[
  "assets/images/splash_1.png",
  "assets/images/splash_2.png",
  "assets/images/splash_3.png"
];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 70),
            const Text(
              "TOKOTO",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Welcome to Tokoto, Let's shop!",
              style: TextStyle(fontSize: 18, color: Colors.black54),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),
             CarouselSlider.builder(
                 itemCount: images.length, itemBuilder: (context, index ,realIndex)
                 {
                   return Image.asset(
                     images[index],
                     fit: BoxFit.contain,
                   );
                 },
               options: CarouselOptions(
                 height: 260,
                 autoPlay: true,
                 enlargeCenterPage: true ,
                 onPageChanged: (index, reason){
                   setState(()
                     => activeIndex =index);
                   },
                   ),
             ),
             SizedBox(height: 17),
            AnimatedSmoothIndicator(activeIndex: activeIndex,
                count:images.length,
            effect: ExpandingDotsEffect(
                dotHeight: 10,
                 dotWidth: 10, dotColor:
                Colors.grey.shade300,
            activeDotColor: Colors.deepOrange,),),

            const SizedBox(height: 40),

            const Spacer(),

            // زر Continue
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RegisterAccount(),
                      ),
                    );
                  },
                  child: const Text(
                    "Continue",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
