import 'package:flutter/material.dart';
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
  final TextEditingController _controller = TextEditingController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
            TextField(
              controller: _controller,
              readOnly: true,
              style: TextStyle(
                fontSize: 48,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                hintText: '0',
                hintStyle: TextStyle(fontSize: 48, color: Colors.white54),
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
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
                      onPressed: () {},
                      color: AppColors.lightGray,
                    ),
                    islemButonlari(
                      deger: "C",
                      onPressed: () {},
                      color: AppColors.lightGray,
                    ),
                    islemButonlari(
                      deger: "%",
                      onPressed: () {},
                      color: AppColors.lightGray,
                    ),
                    islemButonlari(
                      deger: "÷",
                      onPressed: () {},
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
                      controller: _controller,
                      color: Color(0xFF505050),
                    ),
                    sayiButonlari(
                      deger: "8",
                      controller: _controller,
                      color: Color(0xFF505050),
                    ),
                    sayiButonlari(
                      deger: "9",
                      controller: _controller,
                      color: Color(0xFF505050),
                    ),
                    islemButonlari(
                      deger: "x",
                      onPressed: () {},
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
                      controller: _controller,
                      color: Color(0xFF505050),
                    ),
                    sayiButonlari(
                      deger: "5",
                      controller: _controller,
                      color: Color(0xFF505050),
                    ),
                    sayiButonlari(
                      deger: "6",
                      controller: _controller,
                      color: Color(0xFF505050),
                    ),
                    islemButonlari(
                      deger: "-",
                      onPressed: () {},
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
                      controller: _controller,
                      color: Color(0xFF505050),
                    ),
                    sayiButonlari(
                      deger: "2",
                      controller: _controller,
                      color: Color(0xFF505050),
                    ),
                    sayiButonlari(
                      deger: "3",
                      controller: _controller,
                      color: Color(0xFF505050),
                    ),
                    islemButonlari(
                      deger: "+",
                      onPressed: () {},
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
                      controller: _controller,
                      color: Color(0xFF505050),
                    ),
                    sayiButonlari(
                      deger: "0",
                      controller: _controller,
                      color: Color(0xFF505050),
                    ),
                    sayiButonlari(
                      deger: ",",
                      controller: _controller,
                      color: Color(0xFF505050),
                    ),
                    islemButonlari(
                      deger: "=",
                      onPressed: () {},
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
  final TextEditingController controller;
  final Color color;

  const sayiButonlari({
    super.key,
    required this.deger,
    required this.controller,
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
        onPressed: () {
          controller.text += deger;
        },
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            deger,
            style: TextStyle(color: Colors.white, fontSize: 35),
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
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        ),
      ),
    );
  }
}
