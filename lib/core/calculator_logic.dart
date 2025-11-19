class CalculatorLogic {
  String currentNumber = '0';
  String previousNumber = '';
  String operation = '';
  bool shouldResetDisplay = false;

  String getDisplayText() {
    if (operation.isEmpty) {
      return currentNumber;
    } else {
      return '$previousNumber$operation$currentNumber';
    }
  }

  //
  String addNumber(String number) {
    if (shouldResetDisplay) {
      currentNumber = number;
      shouldResetDisplay = false;
    } else {
      if (currentNumber == '0') {
        currentNumber = number;
      } else {
        currentNumber = currentNumber + number;
      }
    }
    return getDisplayText();
  }

  String clear() {
    currentNumber = '0';
    previousNumber = '';
    operation = '';
    shouldResetDisplay = false;
    return getDisplayText();
  }

  String deleteLast() {
    if (currentNumber.length > 1) {
      currentNumber = currentNumber.substring(0, currentNumber.length - 1);
    } else {
      currentNumber = '0';
    }
    return getDisplayText();
  }

  String selectOperation(String op) {
    if (currentNumber == '0' || currentNumber.isEmpty) {
      return getDisplayText();
    }
    if (previousNumber.isNotEmpty && operation.isNotEmpty) {
      calculate();
    }
    operation = op;
    previousNumber = currentNumber;
    currentNumber = '';
    shouldResetDisplay = false;
    return getDisplayText();
  }

  String calculate() {
    if (previousNumber.isEmpty || currentNumber.isEmpty || operation.isEmpty) {
      return getDisplayText();
    }
    double num1 = double.parse(previousNumber);
    double num2 = double.parse(currentNumber);
    double result = 0;

    switch (operation) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case 'x':
        result = num1 * num2;
        break;
      case '÷':
        if (num2 == 0) {
          clear();
          return 'hata';
        }
        result = num1 / num2;
        break;
    }
    if (result % 1 == 0) {
      currentNumber = result.toInt().toString();
    } else {
      currentNumber = result.toString();
    }
    previousNumber = '';
    operation = '';
    shouldResetDisplay = true;

    return getDisplayText();
  }
}
