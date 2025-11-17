class BMICalculator {
  final double heightCm;
  final double weightKg;

  BMICalculator({required this.heightCm, required this.weightKg});

  double calculateBMI() {
    final h = heightCm / 100;
    final bmi = weightKg / (h * h);
    return double.parse(bmi.toStringAsFixed(1));
  }

  static String getCategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 24.9) return 'Normal';
    if (bmi < 29.9) return 'Overweight';
    return 'Obese';
  }

  static String getAdvice(double bmi) {
    if (bmi < 18.5) return 'You are underweight. Consider a balanced diet with more calories and strength training.';
    if (bmi < 24.9) return 'Great! Keep maintaining your healthy lifestyle with balanced diet and regular exercise.';
    if (bmi < 29.9) return 'You are overweight. Try a mix of cardio, strength training and a calorie-aware diet.';
    return 'Obese category. Consult a health professional and consider a supervised weight-loss plan.';
  }
}
