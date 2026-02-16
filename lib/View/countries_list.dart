import 'package:covid_19/Services/stats_services.dart';
import 'package:covid_19/View/details_screen.dart';
import 'package:covid_19/consts/colors.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CountriesListScreen extends StatefulWidget {
  const CountriesListScreen({super.key});

  @override
  State<CountriesListScreen> createState() => _CountriesListScreenState();
}

class _CountriesListScreenState extends State<CountriesListScreen>
    with TickerProviderStateMixin {
  TextEditingController searchController = .new();

  late final AnimationController animationController = .new(
    duration: Duration(seconds: 3),
    vsync: this,
  )..repeat();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    searchController.dispose();
    animationController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    StatsServices statsServices = .new();
    return Scaffold(
      appBar: AppBar(
        elevation: 0,

        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 20),
                  hintText: 'Search with country name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              ),
            ),
            Expanded(
              child: FutureBuilder<List<dynamic>>(
                future: statsServices.fetchCountriesApi(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return ListView.builder(
                      itemCount: 20,
                      itemBuilder: (context, index) {
                        return Shimmer.fromColors(
                          baseColor: shimmerBaseColor,
                          highlightColor: shimmerHighlightColor,
                          child: Column(
                            children: [
                              ListTile(
                                title: Container(
                                  height: 10,
                                  width: 80,
                                  color: whiteColor,
                                ),
                                subtitle: Container(
                                  height: 10,
                                  width: 80,
                                  color: whiteColor,
                                ),
                                leading: Container(
                                  height: 50,
                                  width: 50,
                                  color: whiteColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  } else if (snapshot.hasError) {
                    return Expanded(
                      child: Center(child: Text('Error: ${snapshot.error}')),
                    );
                  } else if (!snapshot.hasData) {
                    return ListView.builder(
                      itemCount: 20,
                      itemBuilder: (context, index) {
                        return Shimmer.fromColors(
                          baseColor: shimmerBaseColor,
                          highlightColor: shimmerHighlightColor,
                          child: Column(
                            children: [
                              ListTile(
                                title: Container(
                                  height: 10,
                                  width: 80,
                                  color: whiteColor,
                                ),
                                subtitle: Container(
                                  height: 10,
                                  width: 80,
                                  color: whiteColor,
                                ),
                                leading: Container(
                                  height: 50,
                                  width: 50,
                                  color: whiteColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  } else {
                    var data = snapshot.data!;
                    return ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        String countryName = data[index]['country'];
                        if (searchController.text.isEmpty) {
                          return Column(
                            children: [
                              InkWell(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DetailsScreen(
                                      name: data[index]['country'],
                                      image: data[index]['countryInfo']['flag'],
                                      totalCases: data[index]['cases'],
                                      totalRecovered: data[index]['recovered'],
                                      totalDeaths: data[index]['deaths'],
                                      active: data[index]['active'],
                                      test: data[index]['tests'],
                                      todayRecovered:
                                          data[index]['todayRecovered'],
                                      critical: data[index]['critical'],
                                    ),
                                  ),
                                ),
                                child: ListTile(
                                  title: Text(countryName),
                                  subtitle: Text(
                                    data[index]['cases'].toString(),
                                  ),
                                  leading: Image(
                                    height: 50,
                                    width: 50,
                                    image: NetworkImage(
                                      data[index]['countryInfo']['flag'],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        } else if (countryName.toLowerCase().contains(
                          searchController.text.toLowerCase(),
                        )) {
                          return Column(
                            children: [
                              InkWell(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DetailsScreen(
                                      name: data[index]['country'],
                                      image: data[index]['countryInfo']['flag'],
                                      totalCases: data[index]['cases'],
                                      totalRecovered: data[index]['recovered'],
                                      totalDeaths: data[index]['deaths'],
                                      active: data[index]['active'],
                                      test: data[index]['tests'],
                                      todayRecovered:
                                          data[index]['todayRecovered'],
                                      critical: data[index]['critical'],
                                    ),
                                  ),
                                ),
                                child: ListTile(
                                  title: Text(countryName),
                                  subtitle: Text(
                                    data[index]['cases'].toString(),
                                  ),
                                  leading: Image(
                                    height: 50,
                                    width: 50,
                                    image: NetworkImage(
                                      data[index]['countryInfo']['flag'],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        } else {
                          return Container();
                        }
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
