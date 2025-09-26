import 'package:flutter/material.dart';

class FlagCard extends StatelessWidget {
   FlagCard({super.key, required this.flag, required this.name});

   final String flag;
   final String name;

  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      height: media.height * 0.13,
      width: media.width / 3,
      decoration: BoxDecoration(
          color: Colors.transparent
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // flag container
          Container(
            height: media.height * 0.10,
            width: media.width / 3.2,
            decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(flag), fit: BoxFit.cover)
            ),
          ),
          Text(name, style: TextStyle(fontSize: 18, fontFamily: "Poppins", fontWeight: FontWeight.w500),)
        ],
      ),
    );
  }
}
