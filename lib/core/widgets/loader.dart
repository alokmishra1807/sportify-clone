import 'package:flutter/material.dart';

class Loader extends StatelessWidget {
  final String text;
  const Loader({super.key,
  this.text = ''});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
           CircularProgressIndicator.adaptive(),
          Text(text,style: TextStyle(fontSize: 20),)
        ],
      ),
    );
  }
}
