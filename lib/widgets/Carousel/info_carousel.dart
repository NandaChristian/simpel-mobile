import 'package:flutter/material.dart';
import 'dart:async';

import 'card_carousel.dart';

class InfoCarousel extends StatefulWidget {
  const InfoCarousel({super.key});

  @override
  State<InfoCarousel> createState() => _InfoCarouselState();
}

class _InfoCarouselState extends State<InfoCarousel> {
  final PageController _controller = PageController();

  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_currentIndex < 2) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }

      _controller.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 140,

          child: PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },

            children: const [
              CardCarousel(
                imagePath: 'assets/images/melihat-cv.png',
                title: 'Setiap hari, peluang baru!',
                subtitle: 'Jangan sampai ketinggalan lowongan terbaru',
              ),

              CardCarousel(
                imagePath: 'assets/images/data-cv.png',
                title: 'Baru! Fitur CV Digital',
                subtitle: 'Bikin CV keren, cepat, dan siap apply!',
              ),

              CardCarousel(
                imagePath: 'assets/images/jabat-tangan.png',
                title: 'Bingung ngatur uang jajan atau tabungan?',
                subtitle: 'Tenang, Asisten Keuangan siap bantu kamu!”',
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // DOT INDICATOR
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: _currentIndex == index ? 12 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: _currentIndex == index ? Colors.blue : Colors.grey,
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
      ],
    );
  }
}
