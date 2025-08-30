import 'dart:math';

class Calculatorbrain {
  final int height;
  final int weight;
  late double _bmi; // Declare _bmi as a late variable to initialize it later

  Calculatorbrain({required this.height, required this.weight});

  // Method to calculate BMI
  String calculateBMI() {
    _bmi = weight / pow(height / 100, 2);
    return _bmi.toStringAsFixed(1);
  }

  // Method to get the result based on BMI value
  String getResult() {
    if (_bmi >= 25) {
      return "Overweight";
    } else if (_bmi > 18.5) {
      return "Normal";
    } else {
      return "Underweight";
    }
  }

  // Method to get the interpretation based on BMI value
  String getInterpretation() {
    if (_bmi >= 25) {
      return "You have a higher than normal body weight. Try to exercise more.";
    } else if (_bmi > 18.5) {
      return "You have a normal body weight. Good job!";
    } else {
      return "You have a lower than normal body weight. You can eat a bit more.";
    }
  }
}
