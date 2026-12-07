
import 'package:flutter/material.dart';

class ThingsToDoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String category;

  const ThingsToDoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        children: [
          Container(
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              color: const Color(0xffE9EFFF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 18,
              color: const Color(0xff3977FF),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xff172746),
              ),
            ),
          ),

          const SizedBox(width: 5),

          Text(
            category,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xff71809C),
            ),
          ),
        ],
      ),
    );
  }
}
