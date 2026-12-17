import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 69,
        centerTitle: false,
        backgroundColor: Color(0xff100E09),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/maps.png', width: 15, height: 15),
            const SizedBox(width: 3),
            Text(
              'Nilambur',
              style: GoogleFonts.montserrat(
                color: Color(0xffFFFFFF),
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
                height: 1.0,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(36),
                  border: Border.all(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
