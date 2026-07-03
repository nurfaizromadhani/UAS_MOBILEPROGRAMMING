import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const CustomCard({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),

          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),

        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.indigo,

            child: Icon(
              Icons.book,
              color: Colors.white,
            ),
          ),

          title: Text(
            title,

            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          subtitle: Text(subtitle),

          trailing: Icon(
            Icons.arrow_forward_ios_rounded,
          ),
        ),
      ),
    );
  }
}