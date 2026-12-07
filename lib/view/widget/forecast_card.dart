
import 'package:flutter/material.dart';

class ForecastCard extends StatelessWidget {
  const ForecastCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '5-day forecast',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xff172746),
            ),
          ),

          SizedBox(height: 7),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ForecastDay(
                day: 'Tue',
                temperature: '29°',
                icon: Icons.wb_sunny_outlined,
                iconColor: Color(0xffFFAD00),
              ),
              ForecastDay(
                day: 'Wed',
                temperature: '30°',
                icon: Icons.wb_cloudy_outlined,
                iconColor: Color(0xffFFAD00),
              ),
              ForecastDay(
                day: 'Thu',
                temperature: '31°',
                icon: Icons.wb_sunny_outlined,
                iconColor: Color(0xffFFAD00),
              ),
              ForecastDay(
                day: 'Fri',
                temperature: '28°',
                icon: Icons.cloud_outlined,
                iconColor: Color(0xff3977FF),
              ),
              ForecastDay(
                day: 'Sat',
                temperature: '26°',
                icon: Icons.thunderstorm_outlined,
                iconColor: Color(0xff3977FF),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ForecastDay extends StatelessWidget {
  final String day;
  final String temperature;
  final IconData icon;
  final Color iconColor;

  const ForecastDay({
    super.key,
    required this.day,
    required this.temperature,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          day,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xff71809C),
          ),
        ),

        const SizedBox(height: 5),

        Icon(
          icon,
          color: iconColor,
          size: 24,
        ),

        const SizedBox(height: 4),

        Text(
          temperature,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color(0xff172746),
          ),
        ),
      ],
    );
  }
}
