import 'package:flutter/material.dart';
import 'package:mypal/constents/colors.dart';

class MenuBtn extends StatelessWidget {
  const MenuBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) => InkWell(
        onTap: () {
          Scaffold.of(context).openDrawer();
        },
        child: const Icon(
          Icons.menu,
          color: primarycolor,
          size: 36,
        ),
      ),
    );
  }
}
