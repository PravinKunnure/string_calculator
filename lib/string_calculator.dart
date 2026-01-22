class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    String delimiter = ',';
    String data = numbers;

    // Check for custom delimiter
    if (numbers.startsWith('//')) {
      final parts = numbers.split('\n');
      delimiter = parts[0][2]; // gets the delimiter character
      data = parts[1];
    }

    // Replace newline with delimiter
    final normalized = data.replaceAll('\n', delimiter);

    // Split using the delimiter
    final values = normalized.split(delimiter);

    // Convert to int and sum
    return values.map(int.parse).reduce((a, b) => a + b);
  }

}
