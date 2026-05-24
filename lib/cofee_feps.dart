import 'package:flutter/material.dart';

class CoffeePrefs extends StatefulWidget {
  const CoffeePrefs({super.key});

  @override
  State<CoffeePrefs> createState() => _CoffeePrefsState();
}

class _CoffeePrefsState extends State<CoffeePrefs> {
  int strenth = 1;
  int suger = 1;
  void increaseStrength() {
    setState(() {
      strenth = strenth < 5 ? strenth + 1 : 1;
    });
  }

  void increseSuger() {
    setState(() {
      suger = suger < 5 ? suger + 1 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Text('Strength: '),

            for (int i = 0; i < strenth; i++)
              Image.asset(
                'assets/img/iconone.ico',
                width: 25,
                color: Colors.brown[100],
                colorBlendMode: BlendMode.multiply,
              ),

            const Expanded(child: SizedBox(width: 100)),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.brown,
                foregroundColor: Colors.white,
              ),
              onPressed: () => increaseStrength(),
              child: const Text('+'),
            ),
          ],
        ),
        Row(
          children: [
            const Text('Sugars: '),

            if (suger == 0) const Text('no suger'),

            for (int i = 0; i < suger; i++)
              Image.asset(
                'assets/img/COMPUTER.ico',
                width: 25,
                color: Colors.brown[100],
                colorBlendMode: BlendMode.multiply,
              ),

            const Expanded(child: SizedBox(width: 100)),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.brown,
                foregroundColor: Colors.white,
              ),
              onPressed: () => increseSuger(),
              child: const Text('+'),
            ),
          ],
        ),
      ],
    );
  }
}
