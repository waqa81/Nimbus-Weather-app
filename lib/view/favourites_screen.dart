import 'package:flutter/material.dart';
import 'package:nimbus/constants/app_assets.dart';
import 'package:nimbus/view/widget/favorite_city_card.dart';
import '../constants/app_colors.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.LoginScreenBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 35),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: const TextSpan(
                      text: "Favorites\n",
                      style: TextStyle(
                        color: AppColors.LoginScreenPrimaryText,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                      children: [
                        TextSpan(
                          text: "2 cities saved",
                          style: TextStyle(
                            color: AppColors.LoginScreenSecondaryText,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 42,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(
                      color: const Color(0xFF376BFF),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 20,
                        ),
                        SizedBox(width: 6),
                        Text(
                          "Add",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(height: 14,),
              FavoriteCityCard(city: "Karachi", temperature: "28", location: "Home Town", weatherIcon: AppAssets.cloudIcon, onEdit: (){}, onDelete: (){}, onLocationEdit: (){}),
              FavoriteCityCard(city: "Karachi", temperature: "28", location: "Home Town", weatherIcon: AppAssets.cloudIcon, onEdit: (){}, onDelete: (){}, onLocationEdit: (){}),
              FavoriteCityCard(city: "Karachi", temperature: "28", location: "Home Town", weatherIcon: AppAssets.cloudIcon, onEdit: (){}, onDelete: (){}, onLocationEdit: (){}),
              FavoriteCityCard(city: "Karachi", temperature: "28", location: "Home Town", weatherIcon: AppAssets.cloudIcon, onEdit: (){}, onDelete: (){}, onLocationEdit: (){}),
              FavoriteCityCard(city: "Karachi", temperature: "28", location: "Home Town", weatherIcon: AppAssets.cloudIcon, onEdit: (){}, onDelete: (){}, onLocationEdit: (){}),

            ],
          ),
        ),
      ),
    );
  }
}