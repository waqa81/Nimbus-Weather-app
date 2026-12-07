import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nimbus/constants/app_assets.dart';
import 'package:nimbus/controller/home_controller.dart';
import 'package:nimbus/view/city_details.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app_colors.dart';
import '../model/user_model.dart';
import '../utils/app_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.user});

  final User user;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController _searchController = TextEditingController();
  ScrollController _scrollController = ScrollController();
  double _scrollThreshold = 150;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
  if (!_scrollController.hasClients) return;

  if (_scrollController.position.extentAfter <= _scrollThreshold) {
    if (homeController.hasNextPage &&
        !homeController.isLoadingMore) {
      homeController.getAllCities();
    }
  }
});
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  HomeController homeController = Get.find<HomeController>();
  AppModel appModel = Get.find<AppModel>();

  InputDecoration _fieldDecoration(String hint, {Widget? prefixIcon}) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.fieldBorderColor),
    );
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.LoginScreenFieldHint,
      ),
      filled: true,
      fillColor: AppColors.SplashScreenPrimaryText,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: const BorderSide(
          color: AppColors.LoginScreenIconBg,
          width: 1.5,
        ),
      ),
      prefixIcon: prefixIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.HomeScreenBg,
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 30,
        children: [
          FloatingActionButton(
            heroTag: UniqueKey(),
            onPressed: () {
              _scrollController.jumpTo(
                _scrollController.position.minScrollExtent,
              );
            },
            child: const Icon(Icons.arrow_upward),
          ),
          FloatingActionButton(
            heroTag: UniqueKey(),
            onPressed: () {
              _scrollController.jumpTo(
                _scrollController.position.maxScrollExtent,
              );
            },
            child: const Icon(Icons.arrow_downward),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appModel.getGreeting(),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.LoginScreenSecondaryText,
                        ),
                      ),
                      Text(
                        widget.user.user!.name!,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: AppColors.LoginScreenPrimaryText,
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.LoginScreenIconBg,
                    child: Text(
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                      widget.user.user!.name!
                          .trim()
                          .split(' ')
                          .map((l) => l[0])
                          .join()
                          .toUpperCase(),
                    ),
                  ),
                ],
              ),
              TextField(
                onChanged: homeController.searchCities ,
                controller: _searchController,
                decoration: _fieldDecoration(
                  "Search cities or countries",
                  prefixIcon: const Icon(Icons.search),
                ),
              ),

              Obx(() {
                final selected = homeController.selectedRegionIndex.value;
                return homeController.isRegionLoading.value
                    ? SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Shimmer.fromColors(
                          period: const Duration(milliseconds: 1000),
                          // Colors.grey.shade300
                          // Colors.grey.shade100
                          baseColor: Colors.grey.shade400,
                          highlightColor: Colors.grey.shade200,
                          child: Row(
                            children: [
                              regionChipShimmer(),
                              regionChipShimmer(),
                              regionChipShimmer(),
                              regionChipShimmer(),
                              regionChipShimmer(),
                              regionChipShimmer(),
                              regionChipShimmer(),
                            ],
                          ),
                        ),
                      )
                    : SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            for (
                              int i = 0;
                              i < homeController.regions.length;
                              i++
                            )
                              GestureDetector(
                                onTap: () => homeController.changeRegion(i),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 9,
                                  ),
                                  margin: const EdgeInsets.only(
                                    left: 15,
                                    top: 14,
                                    bottom: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: i == selected
                                        ? AppColors.LoginScreenIconBg
                                        : AppColors.SplashScreenPrimaryText,
                                    borderRadius: BorderRadius.circular(99),
                                    border: Border.all(
                                      color: i == selected
                                          ? Colors.blue
                                          : AppColors.sideBorderColor,
                                    ),
                                  ),
                                  child: Text(
                                    homeController.regions[i],
                                    style: TextStyle(
                                      color: i == selected
                                          ? AppColors.SplashScreenPrimaryText
                                          : null,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
              }),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Cities",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      color: AppColors.LoginScreenPrimaryText,
                    ),
                  ),
                  Obx(
                    () => Text(
                      homeController.isCitiesCountLoading.value
                          ? 'Loading....'
                          : "${homeController.citiesCount} results",
                      style: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                        color: AppColors.LoginScreenSecondaryText,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 14,
              ),

              GetBuilder<HomeController>(
                builder: (c) => Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount:
                        c.citiesWeather.length + (c.hasNextPage ? 1 : 0),

                    itemBuilder: (context, index) {
                      if (index < c.citiesWeather.length) {
                        final citiesWeather = c.citiesWeather[index];
                        return GestureDetector(
                          onTap: () => {
                            Get.to( CityDetails(data: citiesWeather))
                            },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 14),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Container(
                                      height: 52,
                                      width: 52,
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: appModel.getWeatherIconBg(
                                          appModel.getWeatherEnum(
                                            citiesWeather.weather!.condition!.icon!,
                                          ),
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: SvgPicture.asset(
                                        appModel.getWeatherSvgIcon(
                                          appModel.getWeatherEnum(
                                            citiesWeather.weather!.condition!.icon!,
                                          ),
                                        ),
                                      ),
                                    ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        citiesWeather.name!,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 16,
                                          color: AppColors.LoginScreenPrimaryText,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        "${citiesWeather.country!} · ${citiesWeather.region!}",
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 13,
                                          color:
                                              AppColors.LoginScreenSecondaryText,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Text(
                                  "${citiesWeather.weather!.temperatureC!.toStringAsFixed(0)}°",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 22,
                                    color: AppColors.LoginScreenPrimaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      } else {
                        // return SizedBox(
                        //   width: double.infinity,
                        //   child: ElevatedButton(
                        //     onPressed: () {
                        //       c.getCities(page: 2);
                        //     },
                        //     child: const Text("Show more"),
                        //   ),
                        // );
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              height: 85,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget regionChipShimmer([double horizontalPadding = 30]) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: 14,
      ),
      margin: const EdgeInsets.only(left: 15, top: 14, bottom: 14),
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(
          color: AppColors.sideBorderColor,
        ),
      ),
    );
  }
}
