import 'dart:io';

void main() {
  while (true) {
    print("\n==== UNIT CONVERTER ====");
    print("1. Length Converter");
    print("2. Weight Converter");
    print("3. Temperature Converter");
    print("4. Exit");
    stdout.write("Enter your choice: ");

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        lengthConverter();
        break;
      case '2':
        weightConverter();
        break;
      case '3':
        temperatureConverter();
        break;
      case '4':
        print("Exiting...");
        return;
      default:
        print("Invalid choice!");
    }
  }
}

// 🔹 LENGTH CONVERTER
void lengthConverter() {
  print("\n-- Length Converter --");
  print("1. Meter to Kilometer");
  print("2. Kilometer to Meter");
  print("3. Meter to Centimeter");
  print("4. Centimeter to Meter");

  stdout.write("Choose conversion: ");
  int choice = int.parse(stdin.readLineSync()!);

  stdout.write("Enter value: ");
  double value = double.parse(stdin.readLineSync()!);

  double result;

  switch (choice) {
    case 1:
      result = value / 1000;
      print("Result: $result km");
      break;
    case 2:
      result = value * 1000;
      print("Result: $result m");
      break;
    case 3:
      result = value * 100;
      print("Result: $result cm");
      break;
    case 4:
      result = value / 100;
      print("Result: $result m");
      break;
    default:
      print("Invalid choice!");
  }
}

// 🔹 WEIGHT CONVERTER
void weightConverter() {
  print("\n-- Weight Converter --");
  print("1. Kilogram to Gram");
  print("2. Gram to Kilogram");

  stdout.write("Choose conversion: ");
  int choice = int.parse(stdin.readLineSync()!);

  stdout.write("Enter value: ");
  double value = double.parse(stdin.readLineSync()!);

  double result;

  switch (choice) {
    case 1:
      result = value * 1000;
      print("Result: $result g");
      break;
    case 2:
      result = value / 1000;
      print("Result: $result kg");
      break;
    default:
      print("Invalid choice!");
  }
}

// 🔹 TEMPERATURE CONVERTER
void temperatureConverter() {
  print("\n-- Temperature Converter --");
  print("1. Celsius to Fahrenheit");
  print("2. Fahrenheit to Celsius");

  stdout.write("Choose conversion: ");
  int choice = int.parse(stdin.readLineSync()!);

  stdout.write("Enter value: ");
  double value = double.parse(stdin.readLineSync()!);

  double result;

  switch (choice) {
    case 1:
      result = (value * 9 / 5) + 32;
      print("Result: $result °F");
      break;
    case 2:
      result = (value - 32) * 5 / 9;
      print("Result: $result °C");
      break;
    default:
      print("Invalid choice!");
  }
}