import 'dart:convert';

import 'package:covid_19/Models/WorldStatsModel.dart';
import 'package:covid_19/Services/Utilities/app_url.dart';
import 'package:http/http.dart' as http;

class StatsServices {
  Future<WorldStatsModel> fetchWorldStatsRecords() async {
    final url = Uri.parse(AppUrl.worldStatesApi);
    final response = await http.get(
      url,
      headers: {'Accept': 'application/json'},
    );

    var data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return WorldStatsModel.fromJson(data);
    } else {
      throw Exception('Error fetching data!');
    }
  }

  Future<List<dynamic>> fetchCountriesApi() async {
    final url = Uri.parse(AppUrl.countriesList);
    final response = await http.get(
      url,
      headers: {'Accept': 'application/json'},
    );

    var data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return data;
    } else {
      throw Exception('Error fetching data!');
    }
  }
}
