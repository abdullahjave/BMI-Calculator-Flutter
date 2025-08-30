import 'package:bmi_app/buttons.dart';
import 'package:bmi_app/calculateBMI.dart';
import 'package:bmi_app/calculatorbrain.dart';
import 'package:bmi_app/constants.dart';
import 'package:bmi_app/containerbutton.dart';
import 'package:bmi_app/floatingbuttons.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

 enum Gender {
  Male,
  Female,
}

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  Gender? selectedgander;
  double height = 180.0;
  double weight = 75.0;
  int age = 19;

  // Color maleColor = inactiveColor;
  // Color femaleColor = inactiveColor;

  // void CheckPress(Gender selectedGender) {
  //   if (selectedGender == Gender.Male) {
  //     if (maleColor == inactiveColor) {
  //       maleColor = activeColor;
  //       femaleColor = inactiveColor;
  //     } else {
  //       maleColor = inactiveColor;
  //     }
  //   } else if (selectedGender == Gender.Female) {
  //     if (femaleColor == inactiveColor) {
  //       femaleColor = activeColor;
  //       maleColor = inactiveColor;
  //     } else {
  //       femaleColor = inactiveColor;
  //     }
  //   }
  // }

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
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Buttons(
                    onPressed: () {
                      setState(() {
                        selectedgander = Gender.Male;
                      });
                    },
                    activeColor: selectedgander == Gender.Male
                        ? activeColor
                        : inactiveColor,
                    iconandtext: const ContainerButton(
                      label: "MALE",
                      iconss:  Icon(
                        FontAwesomeIcons.mars,
                        size: 80,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Buttons(
                    onPressed: () {
                      setState(() {
                        selectedgander = Gender.Female;
                      });
                    },
                    activeColor: selectedgander == Gender.Female
                        ? activeColor
                        : inactiveColor,
                    iconandtext: const ContainerButton(
                      label: "FEMALE",
                      iconss: const Icon(
                        FontAwesomeIcons.venus,
                        size: 80,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Buttons(
                    onPressed: () {
                      setState(() {});
                    },
                    iconandtext: Column(
                      children: [
                        const ContainerButton(
                          label: "HEIGHT",
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              height.toString(),
                              style: styles,
                            ),
                            const Text("cm"),
                          ],
                        ),
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                              inactiveTrackColor: const Color(0xFF8D8E98),
                              activeTrackColor: Colors.white,
                              thumbColor: Colors.pink,
                              overlayColor: const Color(0x29EB1555),
                              thumbShape: const RoundSliderThumbShape(
                                  enabledThumbRadius: 15),
                              overlayShape: const RoundSliderOverlayShape(
                                overlayRadius: 30,
                              )),
                          child: Slider(
                            value: height.toDouble(),
                            min: 140.0,
                            max: 280.0,
                            onChanged: (double value) {
                              setState(() {
                                height = value.roundToDouble();
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    activeColor: const Color(0XFF1D1E33),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Buttons(
                    iconandtext: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const ContainerButton(
                          label: "WEIGHT",
                        ),
                        Text(
                          weight.toString(),
                          style: styles,
                        ),
                        const SizedBox(
                          height: 20,
                        ),

                        //Floating Actions Buttons
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Floatingbuttons(
                              icon: const Icon(Icons.remove),
                              ifPressed: () {
                                setState(
                                  () {
                                    weight--;
                                  },
                                );
                              },
                            ),
                            const SizedBox(
                              width: 30,
                            ),
                            Floatingbuttons(
                              icon: const Icon(Icons.add),
                              ifPressed: () {
                                setState(
                                  () {
                                    weight++;
                                  },
                                );
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                    activeColor: const Color(0XFF1D1E33),
                  ),
                ),

                //Last Container Widget Design
                Expanded(
                  child: Buttons(
                    iconandtext: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const ContainerButton(
                          label: "AGE",
                        ),
                        Text(
                          age.toString(),
                          style: styles,
                        ),
                        const SizedBox(
                          height: 20,
                        ),

                        //Floating Actions Buttons
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Floatingbuttons(
                              icon: const Icon(Icons.remove),
                              ifPressed: () {
                                setState(
                                  () {
                                    age--;
                                  },
                                );
                              },
                            ),
                            const SizedBox(
                              width: 30,
                            ),
                            Floatingbuttons(
                              icon: const Icon(Icons.add),
                              ifPressed: () {
                                setState(
                                  () {
                                    age++;
                                  },
                                );
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                    activeColor: const Color(0XFF1D1E33),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              Calculatorbrain calc = Calculatorbrain(height: height.toInt(), weight: weight.toInt());
               // Calculate BMI before navigating
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Calculatebmi(
                    bmiResult: calc.calculateBMI(),
                    interpretation: calc.getInterpretation(),
                    resultText: calc.getResult(),
                  ),
                ),
              );
            },
            child: Container(
              width: double.infinity,
              color: const Color(0xFFEB1555),
              margin: const EdgeInsets.only(top: 10.0),
              height: 80,
              child: const Center(
                child: Text(
                  "Calculate your BMI",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 35,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
