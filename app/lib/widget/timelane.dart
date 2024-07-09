import 'package:app/theme/theme.dart';
import 'package:flutter/material.dart';

class Timeline extends StatelessWidget {
  final String? no;
  final String? title;
  final Color? color;
  final VoidCallback? onTap;

  const Timeline({
    super.key,
    this.no,
    this.title,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        child: Column(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color,
              ),
              child: Center(
                child: Text(
                  '$no',
                  style: whiteTextStyle.copyWith(
                    fontSize: 20,
                    fontWeight: black,
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              '$title',
              style: blackTextStyle.copyWith(
                fontSize: 12,
                fontWeight: medium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
