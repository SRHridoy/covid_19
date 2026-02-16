import 'package:covid_19/Services/stats_services.dart';
import 'package:covid_19/View/countries_list.dart';
import 'package:covid_19/consts/colors.dart';
import 'package:covid_19/reusable_widgets/reuseable_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pie_chart/pie_chart.dart';

class WorldStatsScreen extends StatefulWidget {
  const WorldStatsScreen({super.key});

  @override
  State<WorldStatsScreen> createState() => _WorldStatsScreenState();
}

class _WorldStatsScreenState extends State<WorldStatsScreen>
    with TickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Duration(seconds: 3),
  )..repeat();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    StatsServices statsServices = StatsServices();
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              SizedBox(height: size.height * .01),
              FutureBuilder(
                future: statsServices.fetchWorldStatsRecords(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Expanded(
                      child: Center(
                        child: SpinKitFadingCircle(
                          color: Colors.white,
                          size: 50,
                          controller: _controller,
                        ),
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return Expanded(
                      child: Center(child: Text('Error: ${snapshot.error}')),
                    );
                  } else if (!snapshot.hasData) {
                    return Expanded(
                      child: Center(
                        child: SpinKitFadingCircle(
                          color: Colors.white,
                          size: 50,
                          controller: _controller,
                        ),
                      ),
                    );
                  } else {
                    var data = snapshot.data!;
                    return Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            PieChart(
                              dataMap: {
                                'Total': data.cases!.toDouble(),
                                'Recovered': data.recovered!.toDouble(),
                                'Deaths': data.deaths!.toDouble(),
                              },
                              chartValuesOptions: const ChartValuesOptions(
                                showChartValuesInPercentage: true,
                              ),
                              chartRadius: size.width / 3.2,
                              animationDuration: const Duration(
                                milliseconds: 1200,
                              ),
                              chartType: ChartType.ring,
                              colorList: colorList,
                              legendOptions: const LegendOptions(
                                legendPosition: LegendPosition.left,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: size.height * .06,
                              ),
                              child: Card(
                                child: Column(
                                  children: [
                                    ReusableRow(
                                      title: 'Total',
                                      value: data.cases.toString(),
                                    ),

                                    ReusableRow(
                                      title: 'Deaths',
                                      value: data.deaths.toString(),
                                    ),
                                    ReusableRow(
                                      title: 'Recovered',
                                      value: data.recovered.toString(),
                                    ),

                                    ReusableRow(
                                      title: 'Critical',
                                      value: data.critical.toString(),
                                    ),
                                    ReusableRow(
                                      title: 'Today Cases',
                                      value: data.todayCases.toString(),
                                    ),
                                    ReusableRow(
                                      title: 'Today Deaths',
                                      value: data.todayDeaths.toString(),
                                    ),
                                    ReusableRow(
                                      title: 'Today Recovered',
                                      value: data.todayRecovered.toString(),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CountriesListScreen(),
                                  ),
                                );
                              },
                              child: Container(
                                height: 50,
                                decoration: BoxDecoration(
                                  color: greenColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Center(
                                  child: Text('Track Countries'),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
