import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class DefultBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .center,
      crossAxisAlignment: .stretch,
      children: [
        SizedBox(
          height: MediaQuery.sizeOf(context).height * .40,
          child: Lottie.asset(
            'assets/lotiie/Data_List.json',
            animate: true,
            repeat: false,
            fit: .contain,
          ),
        ),
        Text(
          'There is No Contacts Added Here',
          textAlign: .center,
          style: TextStyle(
            color: Color(0xFFFFF1D4),
            fontSize: 20,
            fontWeight: .w500,
          ),
        ),
      ],
    );
  }
}
