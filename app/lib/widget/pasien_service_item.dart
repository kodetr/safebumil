import 'package:app/theme/theme.dart';
import 'package:flutter/material.dart';

class PasienServiceItem extends StatelessWidget {
  // final String iconUrl;
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const PasienServiceItem({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            margin: const EdgeInsets.only(
              bottom: 8,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: whiteColor,
            ),
            child: Center(
              // child: Image.asset(
              //   iconUrl,
              //   width: 26,
              // ),
              child: Icon(icon),
            ),
          ),
          Text(
            title,
            style: blackTextStyle.copyWith(fontWeight: regular, fontSize: 15),
          ),
        ],
      ),
    );
  }
}
