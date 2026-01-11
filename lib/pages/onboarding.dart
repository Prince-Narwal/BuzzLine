import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../styles/colors.dart';
import '../styles/styles.dart';
import 'home.dart';

class onboardScreen extends StatefulWidget {
  const onboardScreen({super.key});

  @override
  State<onboardScreen> createState() => _onboardScreenState();
}

class _onboardScreenState extends State<onboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Container(
        child: Stack(
          children: [
            Container(
              child: Image.asset(
                "assets/images/onboard.jpg",
                height: MediaQuery.of(context).size.height / 1.7,
                width: MediaQuery.of(context).size.width,
                fit: BoxFit.cover,
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                top: MediaQuery.of(context).size.height / 1.9,
              ),
              width: MediaQuery.of(context).size.width,
              decoration: Styles.boxStyleWhite,
              child: Container(
                margin: EdgeInsets.fromLTRB(15, 20, 15, 20),
                child: Column(
                  children: [
                    Text(
                      "Get the Latest And Updated\n News Easily with Us",
                      style: Styles.textBoldBlack,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 15),
                    Image.asset(
                      "assets/images/newspaper.png",
                      height: MediaQuery.of(context).size.height * 0.18,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(height: 30),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.07,
                      width: MediaQuery.of(context).size.width * 0.85,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 3,
                          backgroundColor: AppColors.themeColorBlue,
                          foregroundColor: AppColors.themeColorWhite,
                        ),

                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=>HomeScreen()));
                        },
                        child: Text(
                          "Get Started",
                          style: Styles.textBoldMedWhite,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
