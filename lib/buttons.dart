import 'package:flutter/material.dart';



class Buttons extends StatefulWidget {
  final Widget? iconandtext;
  final Color? activeColor;
  final VoidCallback? onPressed;

   const Buttons({super.key,  this.iconandtext ,  this.activeColor ,  this.onPressed});

  @override
  State<Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<Buttons> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPressed,
      child: Container(
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: widget.activeColor,
            borderRadius: BorderRadius.circular(15)
        ),
        child: widget.iconandtext,
        // child: Text(widget.texts , s ),
      ),
    );
  }
}
