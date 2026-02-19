import 'package:flutter/material.dart';

class AboutUi extends StatefulWidget {
  const AboutUi({super.key});

  @override
  State<AboutUi> createState() => _AboutUiState();
}

class _AboutUiState extends State<AboutUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(
                height: 200,
              ),
              Text(
                "Body Health Calculator",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                )
              ),
              SizedBox(
                height: 30,
              ),
              Image.asset(
                'assets/images/logo.png',
                width: 150,
                height: 150,
                fit: BoxFit.cover,
              ),
              SizedBox(
                height: 30,
              ),
              Text(
                "คำนวณหาค่าดัชนีมวลกาย (BMI)",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold
                )
              ),
              SizedBox(
                height: 15
              ),
              Text(
                "คำนวณหาค่าแคลอรี่ที่ร่างกายต้องการในแต่ละวัน (BMR)",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold
                )
              ),
              SizedBox(
                height: 150),
              Image.network(
                'https://upload.wikimedia.org/wikipedia/commons/4/47/Logosau-02.png',
                height: 80,
                width: 80,
                fit: BoxFit.cover,
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Developed by Mercere SAU 2026",
              )
            ],
          ),
        ),
      ),
    );
  }
}