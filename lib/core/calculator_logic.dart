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
    double num1 = double.parse(previousNumber.replaceAll(',', '.'));
    double num2 = double.parse(currentNumber.replaceAll(',', '.'));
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
      currentNumber = result.toStringAsFixed(5);
      currentNumber = currentNumber.replaceAll(RegExp(r'0*$'), '');
      currentNumber = currentNumber.replaceAll(RegExp(r'\.$'), '');
      currentNumber = currentNumber.replaceAll(
        '.',
        ',',
      ); // Noktayı tekrar virgüle çevir
    }
    previousNumber = '';
    operation = '';
    shouldResetDisplay = true;

    return getDisplayText();
  }

  String percentage() {
    if (operation.isEmpty || previousNumber.isEmpty) {
      double num = double.parse(currentNumber);
      currentNumber = (num / 100).toString();
      return getDisplayText();
    }

    double base = double.parse(previousNumber);
    double percent = double.parse(currentNumber);
    switch (operation) {
      case '+':
      case '-':
        // 100 + 20% → 20'yi 100'ün %20'sine çevir → 20
        currentNumber = ((base * percent) / 100).toString();
        break;
      case 'x':
      case '÷':
        // 100 x 20% → 20'yi 0.2'ye çevir
        currentNumber = (percent / 100).toString();
        break;
    }

    return getDisplayText();
  }

  String addDecimal() {
    if (shouldResetDisplay) {
      currentNumber = '0,';
      shouldResetDisplay = false;
    } else if (currentNumber.isEmpty) {
      currentNumber = '0,';
    } else if (currentNumber.contains(',')) {
      return getDisplayText();
    } else {
      currentNumber = currentNumber + ',';
    }
    return getDisplayText();
  }

  String toggleSign() {
    if (currentNumber.isEmpty || currentNumber == '0') {
      return getDisplayText();
    }
     if (currentNumber.startsWith('-')) {
      currentNumber = currentNumber.substring(1); // İlk karakteri (- işaretini) çıkar
    } 
    // Eğer sayı pozitifse negatif yap
    else {
      currentNumber = '-$currentNumber'; // Başına - ekle
    }
    
    return getDisplayText();
  }
}
