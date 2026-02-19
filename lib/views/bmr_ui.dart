// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

class BmrUi extends StatefulWidget {
  const BmrUi({super.key});

  @override
  State<BmrUi> createState() => _BmiUiState();
}

class _BmiUiState extends State<BmrUi> {
  //ตัวควบคุม TextField
  TextEditingController heightCtrl = TextEditingController();
  TextEditingController weightCtrl = TextEditingController();
  TextEditingController ageCtrl = TextEditingController();

  //ตัวแปรเก็บค่า BMR
  double bmrValue = 0;

  int gender = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 30),
              Text(
                "คำนวณหาอัตราการเผาผลาญที่",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "ร่างกายต้องการเผาผลาญ (BMR)",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30),
              Image.asset(
                'assets/images/bmr.png',
                width: 120,
                height: 120,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 30),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "เพศ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                gender = 1;
                              });
                            },
                            child: Text(
                              "ชาย",
                              style: TextStyle(
                                color:
                                    gender == 1 ? Colors.indigo : Colors.black,
                                fontWeight: gender == 1
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: gender == 1
                                  ? Colors.blue[200]
                                  : Colors.grey[300],
                              padding: EdgeInsets.symmetric(vertical: 20),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                gender = 2;
                              });
                            },
                            child: Text(
                              "หญิง",
                              style: TextStyle(
                                color: gender != 1 ? Colors.pink : Colors.black,
                                fontWeight: gender == 2
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: gender == 2
                                  ? Colors.pink[200]
                                  : Colors.grey[300],
                              padding: EdgeInsets.symmetric(vertical: 20),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "น้ำหนัก (kg.)",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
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
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "ส่วนสูง (cm.)",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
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
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "อายุ (ปี)",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: ageCtrl,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.all(20),
                        hintText: "กรอกอายุของคุณ",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      //Validate input
                      if (weightCtrl.text.isEmpty || heightCtrl.text.isEmpty || ageCtrl.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("กรุณากรอกข้อมูลให้ครบ"),
                            backgroundColor: Colors.red,
                            duration: Duration(seconds: 2),
                          ),
                        );
                        return;
                      }

                      //คำนวณ BMR
                      double weight = double.parse(weightCtrl.text);
                      double height = double.parse(heightCtrl.text);
                      int age = int.parse(ageCtrl.text);
                      double bmr = 0;

                      if (gender == 1) {
                        bmr = 66 + (13.7 * weight) + (5 * height) - (6.8 * age);
                      } else if (gender == 2) {
                        bmr = 655 + (9.6 * weight) + (1.8 * height) - (4.7 * age);
                      }

                      setState(() {
                        bmrValue = bmr;
                      });
                    },
                    child: Text(
                      "คำนวณ BMR",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange[900],
                      padding: EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        weightCtrl.text = '';
                        heightCtrl.text = '';
                        ageCtrl.text = '';
                        bmrValue = 0;
                        gender = 1;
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
                      padding: EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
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
                          'BMR',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          bmrValue.toStringAsFixed(2),
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'kcal/day',
                          style: TextStyle(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
