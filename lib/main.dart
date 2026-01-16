import 'package:flutter/material.dart';
import 'package:my_life_in_days/my_life_material_page.dart';

void main() {
  runApp(const MyLife());
}

// Stateless, stateful and inherited widgets

class MyLife extends StatelessWidget {
  const MyLife({super.key}); //this is my constructor and where i set my key.

  // This is where i implement the widget method because i inherited it from the statelessWidget Abstract class
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: MyLifeMaterialPage());
  }
}


// Wherever there is material app, there will be home

// Wherever there is center, there will be child