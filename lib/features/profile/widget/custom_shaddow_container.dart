import 'package:flutter/material.dart';

class CustomShaddowContainer extends StatelessWidget {
  final dynamic padding;
  final Widget child;
  const CustomShaddowContainer({super.key, required this.child, this.padding = 16.0});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      decoration: ShapeDecoration(
        color: Colors.white ,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 20,
            offset: Offset(0, 0),
            spreadRadius: 0,
          )
        ],
      ),
      child: Padding(padding: EdgeInsets.all(padding), child: child,),
    );
  }
}
