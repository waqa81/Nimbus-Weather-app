import 'dart:io';
import 'dart:ui';

import 'package:get/get.dart';
import 'package:nimbus/constants/app_assets.dart';
import 'package:nimbus/constants/app_colors.dart';
import 'package:nimbus/model/app_enum.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppModel extends GetxController {
  SharedPreferences? _prefs;

  Future<void> initPref() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<bool> setStringInPref(String key, String value) async {
    return await _prefs!.setString(key, value);
  }

  String getStringInPref(String key) {
    return _prefs!.getString(key) ?? '';
  }

  // String getGreeting() {
  //   final hour = DateTime.now().hour;
  //
  //   if (hour >= 5 && hour < 12) return 'Good Morning';
  //   if (hour >= 12 && hour < 17) return 'Good Afternoon';
  //   if (hour >= 17 && hour < 21) return 'Good Evening';
  //   return 'Good Night';
  // }

  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) return 'Good Morning';
    if (hour >= 12 && hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  WeatherEnum getWeatherEnum(String apiIcon) {
    switch (apiIcon) {
      case 'sun':
        return WeatherEnum.sun;
      case 'cloud':
        return WeatherEnum.cloud;
      case 'cloud-rain':
        return WeatherEnum.cloudRain;
      case 'cloud-sun':
        return WeatherEnum.cloudSun;
      default:
        return WeatherEnum.cloudSun;
    }
  }

  String getWeatherIcon(WeatherEnum weatherData){
    switch (weatherData) {
      case WeatherEnum.sun:
        return AppAssets.sunyIcon;
      case WeatherEnum.cloud:
        return AppAssets.cloudIcon;
      case WeatherEnum.cloudRain:
        return AppAssets.cloudRainIcon;
      case WeatherEnum.cloudSun:
        return AppAssets.cloudSunIcon;
      
    }
  }

  String getWeatherSvgIcon(WeatherEnum weatherData){
    switch (weatherData) {
      case WeatherEnum.sun:
        return AppAssets.sunSvg;
      case WeatherEnum.cloud:
        return AppAssets.cloudSvg;
      case WeatherEnum.cloudRain:
        return AppAssets.rainSvg;
      case WeatherEnum.cloudSun:
        return AppAssets.cloudSunSvg;
      
    }
  }

  Color getWeatherIconBg(WeatherEnum weatherData){
    switch (weatherData) {
      case WeatherEnum.sun:
        return AppColors.weatherIconYellowColor;
      case WeatherEnum.cloud:
        return AppColors.weatherIconBlueColor;
      case WeatherEnum.cloudRain:
        return AppColors.weatherIconBlueColor;
      case WeatherEnum.cloudSun:
        return AppColors.weatherIconYellowColor;
      
    }
  } 

  Future<bool> isInternet() async {
    bool isInternet = false;
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        print('connected');
        isInternet = true;
      }
    } on SocketException catch (_) {
      print('not connected');
      isInternet = false;
    }

    return isInternet;
  }
}
