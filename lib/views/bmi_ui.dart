// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

class BmiUi extends StatefulWidget {
  const BmiUi({super.key});

  @override
  State<BmiUi> createState() => _BmiUiState();
}

class _BmiUiState extends State<BmiUi> {
  //สร้างตัวควบคุม TextField
  TextEditingController weightCtrl =TextEditingController();
  TextEditingController heightCtrl =TextEditingController();

  //สร้างตัวแปรสำหรับเก็บค่า BMI และการประมวลผล
  double bmiValue = 0;
  String bmiResult = 'การแปรผล';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(
                height: 50,
              ),
              Text(
                "คำนวณหาค่าดัชนีมวลกาย (BMI)",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Image.asset(
                'assets/images/bmi.png',
                width: 120,
                height: 120,
                fit: BoxFit.cover,
              ),
              SizedBox(
                height: 30,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "น้ำหนัก (kg)",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    TextField(
                      controller: weightCtrl,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.all(20),
                        hintText: "กรอกน้ำหนักของคุณ",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "ส่วนสูง (cm)",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    TextField(
                      controller: heightCtrl,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.all(20),
                        hintText: "กรอกส่วนสูงของคุณ",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if(weightCtrl.text.length == 0 || heightCtrl.text.length == 0){
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("กรุณากรอกข้อมูลให้ครบ"),
                            backgroundColor: Colors.red,
                            duration: Duration(seconds: 2),
                          ),
                        );
                        return;
                      }
                      //คํานวณ BMI
                      double weight = double.parse(weightCtrl.text);
                      double height = double.parse(heightCtrl.text);
                      double bmi = weight / ((height / 100) * (height / 100));
                      setState(() {
                        bmiValue = bmi;
                      });

                      //แปรผล BMI
                      setState(() {
                        if(bmi < 18.5){
                          bmiResult = 'ผอมไป';
                        } else if(bmi <= 24.9){
                          bmiResult = 'ปกติ';
                        } else if(bmi <= 29.9){
                          bmiResult = 'เริ่มอ้วน';
                        } else if(bmi <= 34.9){
                          bmiResult = 'โรคอ้วนระดับ 1';
                        } else {
                          bmiResult = 'โรคอ้วนระดับ 2';
                        }
                      });
                      
                    },
                    child: Text(
                      "คำนวณ BMI",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      fixedSize: Size(MediaQuery.of(context).size.width, 50),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        weightCtrl.text = '';
                        heightCtrl.text = '';
                        bmiValue = 0;
                        bmiResult = 'การแปรผล';
                      });
                    },
                    child: Text(
                      "ล้างข้อมูล",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      fixedSize: Size(MediaQuery.of(context).size.width, 50),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.8,
                child: Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0)),
                  elevation: 3.0,
                  color: Color(0xFFF5F5F5),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Column(
                      children: [
                        Text(
                          'BMI',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          bmiValue.toStringAsFixed(2),
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          bmiResult,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          )
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
