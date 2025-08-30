import 'package:bmi_app/buttons.dart';
import 'package:bmi_app/constants.dart';
import 'package:flutter/material.dart';

class Calculatebmi extends StatefulWidget {
  final String bmiResult ;
  final String resultText;
  final String interpretation;
   const Calculatebmi({super.key , required this.interpretation , required this.bmiResult , required this.resultText});


  @override
  State<Calculatebmi> createState() => _CalculatebmiState();
}

class _CalculatebmiState extends State<Calculatebmi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "BMI CALCULATOR",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 20,
          ),
          const Text(
            "Your Result",
            style: TextStyle(
              fontSize: 60,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Expanded(
            flex: 5,
            child: Buttons(
              activeColor: const Color(0XFF1D1E33),
              iconandtext:  Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Center(
                      child: Text(
                        widget.resultText.toUpperCase(),
                    style: greenText,
                  )),
                  Center(
                      child: Text(
                        widget.bmiResult,
                    style: avarage,
                  )),
                  Center(
                    child: Text(
                      widget.interpretation,
                      textAlign: TextAlign.center,
                      style: resultText,
                    ),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              width: double.infinity,
              color: const Color(0xFFEB1555),
              margin: const EdgeInsets.only(top: 10.0),
              height: 80,
              child: const Center(
                child: Text(
                  "RE-CALCULATE",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 35,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
