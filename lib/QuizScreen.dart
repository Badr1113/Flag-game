import 'dart:math';

import 'package:app_two/ResultScreen.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void mian() {
  runApp(HomeScreen());
}

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> countries = [
    "Estonia",
    "France",
    "Germany",
    "Ireland",
    "Italy",
    "Monaco",
    "Nigeria",
    "Poland",
    "Russia",
    "Spain",
    "UK",
    "US",
  ];
  int correct_counter = 0;
  int wrong_counter = 0;
  int num = Random().nextInt(12);
  @override
  void initState() {
    super.initState();
    countries.shuffle();
  }

  @override
  Widget build(BuildContext context) {
    countries.shuffle();
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.greenAccent,
        body: SafeArea(
          child: Center(
            child: Column(
              children: [
                SizedBox(
                  height: 16,
                ),
                Text(
                  "Guess The Flag",
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.black,
                  ),
                ),
                Text(
                  countries[num],
                  style: TextStyle(
                    fontSize: 34,
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                for (int i = 0; i < 3; i++)
                  TextButton(
                    onPressed: () {
                      if (i == num) {
                        Fluttertoast.showToast(
                          msg: "Correct Answer",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          backgroundColor: Colors.green,
                          textColor: Colors.black,
                        );
                        correct_counter++;
                      } else {
                        Fluttertoast.showToast(
                          msg: "Wrong Answer",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          backgroundColor: Colors.red,
                          textColor: Colors.black,
                        );
                        wrong_counter++;
                      }

                      setState(() {
                        countries.shuffle();
                        num = Random().nextInt(3);
                      });
                    },
                    child: Image(
                      image: AssetImage(
                        "Assets/Photos/${countries[i]}.png",
                      ),
                      height: 138,
                    ),
                  ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResultScreen(
                          correct_counter2: correct_counter,
                          wrong_counter2: wrong_counter,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    "Go To Result Screen",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
