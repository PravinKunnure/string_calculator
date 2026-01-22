class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    String delimiter = ',';
    String data = numbers;

    if (numbers.startsWith('//')) {
      final lines = numbers.split('\n');
      delimiter = lines[0].substring(2);
      data = lines[1];
    }

    final normalized = data.replaceAll('\n', delimiter);
    final values = normalized.split(delimiter).map(int.parse).toList();

    final negatives = values.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception(
        'negative numbers not allowed ${negatives.join(",")}',
      );
    }

    return values.reduce((a, b) => a + b);
  }
}
