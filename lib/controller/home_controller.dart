
import 'dart:convert';
import 'dart:async';
import 'package:get/get.dart';
import 'package:nimbus/constants/api_constants.dart';
import 'package:nimbus/controller/api_controller.dart';
import 'package:nimbus/model/cities_model.dart';
import 'package:nimbus/model/city_model.dart';

class HomeController extends GetxController {
  RxList<dynamic> regions = [].obs;
  List<City> citiesWeather = [];
  RxInt selectedRegionIndex = 0.obs;
  RxInt citiesCount = 0.obs;
  RxBool isRegionLoading = false.obs;
  RxBool isCitiesCountLoading = false.obs;

  Timer? searchTimer;
  int currentPage = 1;
  bool hasNextPage = true;
  bool isLoadingMore = false;
  RxString searchText = "".obs;
  Worker? searchWorker;

  @override
  void onReady() {
    print("On Ready Called");
    getRegions();
    getAllCities();
    super.onReady();
  }

  @override
  void onInit() {
    // searchWorker = debounce(searchText, (value) async {
    //   await getAllCities();
    //   }, time: Duration(milliseconds: 500));
    // print("On Init Called");
    super.onInit();
  }

  @override
  void onClose() {
    searchTimer?.cancel();
    super.onClose();
  }

  void resetCities() {
    hasNextPage = true;
    currentPage = 1;
    citiesWeather.clear();
    update();
  }

  void searchCities(String value) {
    searchText.value = value;
    searchTimer?.cancel();

    searchTimer = Timer(const Duration(milliseconds: 500), () {
      resetCities();

      if (searchText.isEmpty) {
        getAllCities();
      } else {
        getSearchedCities(value);
      }
    });
  }

  void changeRegion(int index) {
    if (selectedRegionIndex.value == index) return;

    selectedRegionIndex.value = index;

    resetCities();
    getAllCities();
  }

  getRegions() async {
    isRegionLoading.value = true;
    isCitiesCountLoading.value = true;

    var response = await ApiController().get(
      url: ApiConstants.regionApi,
    );

    if (response.$1 == 200 || response.$1 == 201) {
      regions.add('All');

      var regionResponse = jsonDecode(response.$2);
      var listOfRegion = regionResponse['data'];

      for (var region in listOfRegion) {
        citiesCount = citiesCount + region['count'];
        regions.add(region['name']);
      }

      isRegionLoading.value = false;
      isCitiesCountLoading.value = false;
    }
  }

  getAllCities({int? page}) async {
    if (isLoadingMore || !hasNextPage) return;

    final nextPage = page ?? currentPage;

    isLoadingMore = true;
    update();

    try {
      final Map<String, String> queryParams = {
        'limit': '8',
        'page': '$nextPage',
      };

      if (selectedRegionIndex.value != 0) {
        queryParams.addAll({
          'region': regions[selectedRegionIndex.value].toString(),
        });
      }

      var response = await ApiController().get(
        url: ApiConstants.citiesApi,
        queryParams: queryParams,
      );

      if (response.$1 == 200 || response.$1 == 201) {
        final cities = citiesFromJson(response.$2);

        if (cities.data != null) {
          citiesWeather.addAll(cities.data!);
        }

        hasNextPage = cities.meta!.hasNext!;
        citiesCount.value = cities.meta!.total!;

        currentPage = nextPage + 1;

        print(
          "REGION: ${selectedRegionIndex.value == 0 ? 'All' : regions[selectedRegionIndex.value]}",
        );
        print("CURRENT PAGE: $nextPage");
        print("HAS NEXT: $hasNextPage");
        print("TOTAL CITIES: ${citiesWeather.length}");

        update();
      }
    } catch (e) {
      print("Cities API Error: $e");
    } finally {
      isLoadingMore = false;
      update();
    }
  }

  getSearchedCities(String search) async {
    if (search.isEmpty) return;

    var response = await ApiController().get(
      url: ApiConstants.citiesApi,
      queryParams: {
        'search': search,
      },
    );

    if (response.$1 == 200 || response.$1 == 201) {
      final cities = citiesFromJson(response.$2);

      citiesWeather.clear();

      if (cities.data != null) {
        citiesWeather.addAll(cities.data!);
      }

      update();
    }
  }

  
}
