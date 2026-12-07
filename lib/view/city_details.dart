import 'package:flutter/material.dart';
import 'package:nimbus/model/city_model.dart';
import 'package:nimbus/view/widget/forecast_card.dart';
import 'package:nimbus/view/widget/things_to_do_card.dart';
import 'package:nimbus/view/widget/weather_info_card.dart';

class CityDetails extends StatefulWidget {
  const CityDetails({super.key, required this.data});

  final City data;

  @override
  State<CityDetails> createState() => _CityDetailsState();
}

class _CityDetailsState extends State<CityDetails> {
  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF2F6FF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 35,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back and Favourite buttons
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.arrow_back,
                      size: 20,
                      color: Color(0xff182746),
                    ),
                  ),
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.favorite_border,
                      size: 20,
                      color: Color(0xff182746),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Main Weather Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xff6190FF), Color(0xff2454DF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          color: Colors.white70,
                          size: 14,
                        ),
                        SizedBox(width: 3),
                        Text(
                          'Pakistan · Asia',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6,),

                    Text(
                     " ${widget.data.name}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '28°',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 64,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Icon(
                          Icons.wb_cloudy_outlined,
                          color: Colors.white,
                          size: 64,
                        ),
                      ],
                    ),

                    const SizedBox(height: 2),

                    const Text(
                      'Partly cloudy · Feels like 29°',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // Weather Information Cards
              const Row(
                children: [
                  Expanded(
                    child: WeatherInfoCard(
                      icon: Icons.water_drop_outlined,
                      title: 'Humidity',
                      value: '64%',
                      iconColor: Color(0xff3977FF),
                    ),
                  ),
                  SizedBox(width: 7),
                  Expanded(
                    child: WeatherInfoCard(
                      icon: Icons.air,
                      title: 'Wind',
                      value: '14 km/h',
                      iconColor: Color(0xff3977FF),
                    ),
                  ),
                  SizedBox(width: 7),
                  Expanded(
                    child: WeatherInfoCard(
                      icon: Icons.wb_sunny_outlined,
                      title: 'UV index',
                      value: '6',
                      iconColor: Color(0xff3977FF),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Forecast Card
              const ForecastCard(),

              const SizedBox(height: 14),

              // Things to Do Heading
              const Text(
                'Things to do',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff172746),
                ),
              ),

              const SizedBox(height: 14),

              // Places
              const ThingsToDoCard(
                icon: Icons.wb_sunny_outlined,
                title: 'Clifton Beach',
                category: 'Beach',
              ),

              const SizedBox(height: 14),

              const ThingsToDoCard(
                icon: Icons.account_balance_outlined,
                title: 'Mohatta Palace',
                category: 'Museum',
              ),

              const SizedBox(height: 14),

              const ThingsToDoCard(
                icon: Icons.account_balance_outlined,
                title: 'Quaid-e-Azam Mausoleum',
                category: 'Landmark',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
