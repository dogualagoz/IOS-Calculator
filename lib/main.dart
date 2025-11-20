import 'package:flutter/material.dart';
import 'package:hesap_makinesi/core/calculator_logic.dart';
import 'package:hesap_makinesi/core/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final CalculatorLogic _calc = CalculatorLogic();

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              alignment: Alignment.centerRight,
              child: Text(
                _calc.getDisplayText(),
                style: TextStyle(
                  fontSize: 48,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.right,
              ),
            ),
            SizedBox(height: 5),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                  children: [
                    islemButonlari(
                      deger: "Sil",
                      onPressed: () {
                        setState(() {
                          _calc.deleteLast();
                        });
                      },
                      color: AppColors.lightGray,
                    ),
                    islemButonlari(
                      deger: "C",
                      onPressed: () {
                        setState(() {
                          _calc.clear();
                        });
                      },
                      color: AppColors.lightGray,
                    ),
                    islemButonlari(
                      deger: "%",
                      onPressed: () {
                        setState(() {
                          _calc.percentage();
                        });
                      },
                      color: AppColors.lightGray,
                    ),
                    islemButonlari(
                      deger: "÷",
                      onPressed: () {
                        setState(() {
                          _calc.selectOperation("÷");
                        });
                      },
                      color: AppColors.orange,
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    sayiButonlari(
                      deger: "7",
                      onPressed: () {
                        setState(() {
                          _calc.addNumber("7");
                        });
                      },
                      color: AppColors.darkGray,
                    ),
                    sayiButonlari(
                      deger: "8",
                      onPressed: () {
                        setState(() {
                          _calc.addNumber("8");
                        });
                      },
                      color: AppColors.darkGray,
                    ),
                    sayiButonlari(
                      deger: "9",
                      onPressed: () {
                        setState(() {
                          _calc.addNumber("9");
                        });
                      },
                      color: AppColors.darkGray,
                    ),
                    islemButonlari(
                      deger: "x",
                      onPressed: () {
                        setState(() {
                          _calc.selectOperation("x");
                        });
                      },
                      color: AppColors.orange,
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    sayiButonlari(
                      deger: "4",
                      onPressed: () {
                        setState(() {
                          _calc.addNumber("4");
                        });
                      },
                      color: AppColors.darkGray,
                    ),
                    sayiButonlari(
                      deger: "5",
                      onPressed: () {
                        setState(() {
                          _calc.addNumber("5");
                        });
                      },
                      color: AppColors.darkGray,
                    ),
                    sayiButonlari(
                      deger: "6",
                      onPressed: () {
                        setState(() {
                          _calc.addNumber("6");
                        });
                      },
                      color: AppColors.darkGray,
                    ),
                    islemButonlari(
                      deger: "-",
                      onPressed: () {
                        setState(() {
                          _calc.selectOperation("-");
                        });
                      },
                      color: AppColors.orange,
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    sayiButonlari(
                      deger: "1",
                      onPressed: () {
                        setState(() {
                          _calc.addNumber("1");
                        });
                      },
                      color: AppColors.darkGray,
                    ),
                    sayiButonlari(
                      deger: "2",
                      onPressed: () {
                        setState(() {
                          _calc.addNumber("2");
                        });
                      },
                      color: AppColors.darkGray,
                    ),
                    sayiButonlari(
                      deger: "3",
                      onPressed: () {
                        setState(() {
                          _calc.addNumber("3");
                        });
                      },
                      color: AppColors.darkGray,
                    ),
                    islemButonlari(
                      deger: "+",
                      onPressed: () {
                        setState(() {
                          _calc.selectOperation("+");
                        });
                      },
                      color: AppColors.orange,
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    sayiButonlari(
                      deger: "+-",
                      onPressed: () {
                        setState(() {
                          _calc.toggleSign();
                        });
                      },
                      color: AppColors.darkGray,
                    ),
                    sayiButonlari(
                      deger: "0",
                      onPressed: () {
                        setState(() {
                          _calc.addNumber("0");
                        });
                      },
                      color: AppColors.darkGray,
                    ),
                    sayiButonlari(
                      deger: ",",
                      onPressed: () {
                        setState(() {
                          _calc.addDecimal();
                        });
                      },

                      color: AppColors.darkGray,
                    ),
                    islemButonlari(
                      deger: "=",
                      onPressed: () {
                        setState(() {
                          _calc.calculate();
                        });
                      },
                      color: AppColors.orange,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class sayiButonlari extends StatelessWidget {
  final String deger;
  final VoidCallback onPressed;
  final Color color;

  const sayiButonlari({
    super.key,
    required this.deger,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 90,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: CircleBorder(
            side: BorderSide(color: Colors.white, width: 0.12),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: onPressed,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            deger,
            style: TextStyle(color: Colors.white, fontSize: 50),
          ),
        ),
      ),
    );
  }
}

class islemButonlari extends StatelessWidget {
  final String deger;
  final VoidCallback onPressed; // Fonksiyon parametresi
  final Color color;

  const islemButonlari({
    super.key,
    required this.deger,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 90,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: CircleBorder(
            side: BorderSide(color: Colors.white, width: 0.12),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: onPressed, // Dışarıdan gelen fonksiyon
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            deger,
            style: TextStyle(color: Colors.white, fontSize: 40),
          ),
        ),
      ),
    );
  }
}
