import 'package:flutter/material.dart';

class CustomFloatingActionButton extends StatelessWidget {
  const CustomFloatingActionButton({super.key, required this.onPressed});
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    // final scheme = Theme.of(context).colorScheme;
    return FloatingActionButton(
      elevation: 0,
      shape: CircleBorder(),
      onPressed: onPressed,
      child: Icon(Icons.add, color: Colors.white,),
    );
  }
}
