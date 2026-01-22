import 'package:flutter_test/flutter_test.dart';
import 'package:string_calculator/string_calculator.dart';

void main() {
  test('Empty string should return 0', () {
    final calculator = StringCalculator();
    expect(calculator.add(""), 0);
  });

  test('Single number returns itself', () {
    final calculator = StringCalculator();
    expect(calculator.add("1"), 1);
  });


  test('Two numbers separated by comma', () {
    final calculator = StringCalculator();
    expect(calculator.add("1,5"), 6);
  });


  test('Multiple numbers separated by comma', () {
    final calculator = StringCalculator();
    expect(calculator.add("1,2,3,4"), 10);
  });


  test('New lines between numbers', () {
    final calculator = StringCalculator();
    expect(calculator.add("1\n2,3"), 6);
  });

  test('Custom delimiter support', () {
    final calculator = StringCalculator();
    expect(calculator.add("//;\n1;2"), 3);
  });


  test('Negative numbers throw exception', () {
    final calculator = StringCalculator();

    expect(
          () => calculator.add("1,-2,3,-5"),
      throwsA(
        predicate(
              (e) => e.toString().contains(
            'negative numbers not allowed -2,-5',
          ),
        ),
      ),
    );
  });

}
