# COVID-19 ট্র্যাকার অ্যাপ - সম্পূর্ণ বাংলা টিউটোরিয়াল

## 📱 অ্যাপ সম্পর্কে

এটি একটি Flutter দিয়ে তৈরি COVID-19 ট্র্যাকিং অ্যাপ্লিকেশন যা রিয়েল-টাইম COVID-19 ডেটা দেখায়। এই অ্যাপে রয়েছে:

- 🌍 বিশ্বব্যাপী COVID-19 পরিসংখ্যান
- 🔍 দেশ অনুসন্ধান এবং ফিল্টার
- 📊 Pie Chart দিয়ে ডেটা ভিজুয়ালাইজেশন
- ✨ সুন্দর UI এনিমেশন এবং Shimmer Effect
- 🎨 ডার্ক থিম ইন্টারফেস

---

## 📸 অ্যাপ স্ক্রিনশট

### 1. স্প্ল্যাশ স্ক্রিন

![Splash Screen](app_images/splash_screen.jpeg)
প্রথম স্ক্রিন যেখানে ঘূর্ণায়মান COVID-19 আইকন দেখা যায়।

### 2. ওয়ার্ল্ড স্ট্যাটস স্ক্রিন

![World Stats](app_images/world_stats_screen.jpeg)
বিশ্বব্যাপী COVID-19 পরিসংখ্যান Pie Chart ও ডেটা লিস্ট সহ।

### 3. কান্ট্রি লিস্ট

![Country List](app_images/country_list.jpeg)
সকল দেশের তালিকা দেখতে পারবেন।

### 4. কান্ট্রি ভিউ

![Country View](app_images/country_view.jpeg)
নির্দিষ্ট দেশের বিস্তারিত তথ্য।

### 5. শিমার লোডিং ইফেক্ট

![Shimmer Effect](app_images/country_shimmer.jpeg)
ডেটা লোড হওয়ার সময় সুন্দর শিমার এফেক্ট।

### 6. সার্চ ফিল্টার

![Search Filter](app_images/filter.jpeg)
দেশ খুঁজে বের করার জন্য সার্চ বক্স।

### 7. ফিল্টার ভিউ

![Filter View](app_images/filter_view.jpeg)
সার্চ করার পর ফিল্টার করা দেশের তালিকা।

### 8. লোডিং স্ক্রিন

![Loading](app_images/loading.jpeg)
ডেটা লোড হওয়ার সময় স্পিনার।

---

## 📚 প্রজেক্ট স্ট্রাকচার

```
lib/
├── main.dart                    # অ্যাপের মূল এন্ট্রি পয়েন্ট
├── consts/
│   └── colors.dart             # সব কালার ডিফাইন
├── Models/
│   └── WorldStatsModel.dart    # ডেটা মডেল ক্লাস
├── Services/
│   ├── stats_services.dart     # API কল সার্ভিস
│   └── Utilities/
│       └── app_url.dart        # API URL গুলো
├── reusable_widgets/
│   └── reuseable_row.dart      # পুনঃব্যবহারযোগ্য উইজেট
└── View/
    ├── splash_screen.dart      # স্প্ল্যাশ স্ক্রিন
    ├── world_stats.dart        # বিশ্ব পরিসংখ্যান
    ├── countries_list.dart     # দেশের তালিকা
    └── details_screen.dart     # বিস্তারিত তথ্য
```

---

## 🎯 ব্যবহৃত প্যাকেজ সমূহ

```yaml
dependencies:
    http: ^1.6.0 # API কল করার জন্য
    pie_chart: ^5.4.0 # Pie Chart দেখানোর জন্য
    flutter_spinkit: ^5.2.2 # সুন্দর লোডিং এনিমেশন
    shimmer: ^3.0.0 # শিমার ইফেক্ট
```

---

## 🔥 কোর কনসেপ্ট সমূহ (বিস্তারিত)

---

## ১. স্প্ল্যাশ স্ক্রিন এনিমেশন 🎬

### 📖 স্প্ল্যাশ স্ক্রিন কী?

স্প্ল্যাশ স্ক্রিন হলো অ্যাপ খোলার সময় যে প্রথম স্ক্রিন দেখা যায়। এটি ব্যবহারকারীকে একটি সুন্দর অভিজ্ঞতা দেয় এবং অ্যাপ লোড হওয়ার সময় অপেক্ষা করতে সাহায্য করে।

### 📁 ফাইল: `lib/View/splash_screen.dart`

```dart
import 'dart:async';
import 'dart:math' as math;
import 'package:covid_19/View/world_stats.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {

  // Animation Controller তৈরি
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Duration(seconds: 3),
  )..repeat();

  @override
  void initState() {
    super.initState();

    // 5 সেকেন্ড পর World Stats Screen এ যাওয়া
    Timer(
      Duration(seconds: 5),
      () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => WorldStatsScreen()),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ঘূর্ণায়মান COVID-19 আইকন
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _controller.value * 2.0 * math.pi,
                  child: SizedBox(
                    height: 200,
                    width: 200,
                    child: Center(
                      child: Image(image: AssetImage('images/Corona.png')),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: MediaQuery.of(context).size.height * .08),
            Align(
              alignment: Alignment.center,
              child: Text(
                'Covid-19\nTracker App',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

### 🎓 স্প্ল্যাশ এনিমেশন - গভীর ব্যাখ্যা

#### **১. AnimationController কী?**

`AnimationController` হলো Flutter এ এনিমেশন নিয়ন্ত্রণ করার প্রধান টুল।

```dart
late final AnimationController _controller = AnimationController(
  vsync: this,                    // সিঙ্ক্রোনাইজেশন
  duration: Duration(seconds: 3), // এনিমেশন কত সময় চলবে
)..repeat();                      // বারবার রিপিট হবে
```

**ব্যাখ্যা:**

- `vsync: this` - এটি `TickerProviderStateMixin` থেকে আসে। এটি নিশ্চিত করে যে স্ক্রিন দেখা যাচ্ছে তখনই এনিমেশন চলবে (ব্যাটারি সাশ্রয়ের জন্য)
- `duration` - এনিমেশন এক সাইকেল সম্পূর্ণ হতে কত সময় লাগবে
- `..repeat()` - এনিমেশন শেষ হলে আবার শুরু হবে

#### **২. TickerProviderStateMixin কেন দরকার?**

```dart
class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
```

এটি `AnimationController` কে বলে দেয় কখন স্ক্রিন আপডেট করতে হবে। এটি ছাড়া এনিমেশন কাজ করবে না।

#### **৩. ঘূর্ণন এনিমেশন কীভাবে কাজ করে?**

```dart
AnimatedBuilder(
  animation: _controller,
  builder: (context, child) {
    return Transform.rotate(
      angle: _controller.value * 2.0 * math.pi,
      child: Image(image: AssetImage('images/Corona.png')),
    );
  },
)
```

**ব্যাখ্যা:**

- `AnimatedBuilder` - এটি প্রতিবার এনিমেশন আপডেট হলে widget rebuild করে
- `_controller.value` - এটি 0.0 থেকে 1.0 পর্যন্ত চেঞ্জ হয়
- `2.0 * math.pi` - ৩৬০ ডিগ্রি (পূর্ণ ঘূর্ণন)
- `Transform.rotate` - widget কে rotate করে

**গাণিতিক ব্যাখ্যা:**

- যখন `_controller.value = 0.0` → angle = 0 (০ ডিগ্রি)
- যখন `_controller.value = 0.5` → angle = π (১৮০ ডিগ্রি)
- যখন `_controller.value = 1.0` → angle = 2π (৩৬০ ডিগ্রি)

#### **৪. Timer দিয়ে অটো নেভিগেশন**

```dart
Timer(
  Duration(seconds: 5),
  () => Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => WorldStatsScreen()),
  ),
);
```

**কীভাবে কাজ করে:**

1. অ্যাপ চালু হয় → Timer শুরু
2. ৫ সেকেন্ড গণনা করে
3. সময় শেষ → `Navigator.push()` কল হয়
4. নতুন স্ক্রিনে যায়

#### **৫. dispose() কেন গুরুত্বপূর্ণ?**

```dart
@override
void dispose() {
  super.dispose();
  _controller.dispose();
}
```

**কারণ:**

- এনিমেশন কন্ট্রোলার মেমরি ব্যবহার করে
- স্ক্রিন বন্ধ হলে এটি ডিলিট না করলে মেমরি লিক হবে
- সবসময় `dispose()` তে controller dispose করতে হবে

---

## ২. API কল কীভাবে কাজ করে? 🌐

### 📖 API কী?

API (Application Programming Interface) হলো একটি মাধ্যম যা দিয়ে আপনার অ্যাপ ইন্টারনেট থেকে ডেটা নিয়ে আসতে পারে।

### 🔗 ব্যবহৃত API

এই অ্যাপে `https://disease.sh` API ব্যবহার করা হয়েছে।

### 📁 ফাইল: `lib/Services/Utilities/app_url.dart`

```dart
class AppUrl {
  // Base URL
  static const String baseUrl = 'https://disease.sh/v3/covid-19/';

  // বিশ্ব পরিসংখ্যান API
  static const String worldStatesApi = '${baseUrl}all';

  // সকল দেশের তালিকা API
  static const String countriesList = '${baseUrl}countries';
}
```

**ব্যাখ্যা:**

- `baseUrl` - মূল API এর ঠিকানা
- `worldStatesApi` - পুরো বিশ্বের COVID ডেটা
- `countriesList` - সকল দেশের আলাদা আলাদা ডেটা

### 📁 ফাইল: `lib/Services/stats_services.dart`

```dart
import 'dart:convert';
import 'package:covid_19/Models/WorldStatsModel.dart';
import 'package:covid_19/Services/Utilities/app_url.dart';
import 'package:http/http.dart' as http;

class StatsServices {

  // বিশ্ব পরিসংখ্যান fetch করা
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

  // সকল দেশের তালিকা fetch করা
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
```

### 🎓 API কল - গভীর ব্যাখ্যা

#### **১. http প্যাকেজ কীভাবে কাজ করে?**

```dart
import 'package:http/http.dart' as http;
```

`http` প্যাকেজ ইন্টারনেট থেকে ডেটা নিয়ে আসার জন্য ব্যবহার করা হয়।

#### **২. Future কী?**

```dart
Future<WorldStatsModel> fetchWorldStatsRecords() async {
```

**Future মানে:**

- এটি এমন কিছু যা ভবিষ্যতে আসবে
- যেমন: ইন্টারনেট থেকে ডেটা আসতে সময় লাগে
- তাই এটি Future type এর

**async কেন?**

- `async` মানে এই function টি অপেক্ষা করবে
- `await` দিয়ে ডেটা আসা পর্যন্ত অপেক্ষা করে

#### **৩. Uri.parse() কী করে?**

```dart
final url = Uri.parse(AppUrl.worldStatesApi);
```

**কাজ:**

- String URL কে Uri অবজেক্টে রূপান্তর করে
- Uri অবজেক্ট http.get() এ দরকার হয়

#### **৪. http.get() কল করা**

```dart
final response = await http.get(
  url,
  headers: {'Accept': 'application/json'},
);
```

**ধাপে ধাপে কী হয়:**

1. **Request পাঠানো** - আপনার অ্যাপ থেকে API সার্ভারে request যায়
2. **Server ডেটা পাঠায়** - Server JSON ফরম্যাটে ডেটা পাঠায়
3. **Response পাওয়া** - আপনার অ্যাপ ডেটা পায়

**headers কী?**

- `{'Accept': 'application/json'}` - Server কে বলে JSON ডেটা পাঠাতে

#### **৫. JSON ডেটা Parse করা**

```dart
var data = jsonDecode(response.body);
```

**JSON কী?**

```json
{
	"cases": 704753890,
	"deaths": 7010681,
	"recovered": 675619811
}
```

**jsonDecode() কী করে:**

- JSON String কে Dart Map/List এ রূপান্তর করে
- তারপর এটি Model ক্লাসে রূপান্তর করা যায়

#### **৬. Status Code চেক করা**

```dart
if (response.statusCode == 200) {
  return WorldStatsModel.fromJson(data);
} else {
  throw Exception('Error fetching data!');
}
```

**Status Codes:**

- `200` - সফল (OK)
- `404` - পাওয়া যায়নি (Not Found)
- `500` - Server এ সমস্যা (Server Error)

#### **৭. Model ক্লাসে রূপান্তর**

```dart
return WorldStatsModel.fromJson(data);
```

JSON ডেটা কে Dart Object এ রূপান্তর করে যাতে সহজে ব্যবহার করা যায়।

---

## ৩. ডেটা মডেল (Model Class) 📦

### 📖 Model Class কী?

Model Class হলো একটি blueprint যা API থেকে আসা ডেটা সুন্দরভাবে সংরক্ষণ করে।

### 📁 ফাইল: `lib/Models/WorldStatsModel.dart`

```dart
import 'dart:convert';

class WorldStatsModel {
  num? updated;
  num? cases;
  num? todayCases;
  num? deaths;
  num? todayDeaths;
  num? recovered;
  num? todayRecovered;
  num? active;
  num? critical;
  num? casesPerOneMillion;
  num? deathsPerOneMillion;
  num? tests;
  num? testsPerOneMillion;
  num? population;
  num? affectedCountries;

  // Constructor
  WorldStatsModel({
    this.updated,
    this.cases,
    this.todayCases,
    this.deaths,
    this.todayDeaths,
    this.recovered,
    this.todayRecovered,
    this.active,
    this.critical,
    this.casesPerOneMillion,
    this.deathsPerOneMillion,
    this.tests,
    this.testsPerOneMillion,
    this.population,
    this.affectedCountries,
  });

  // JSON থেকে Object তৈরি
  WorldStatsModel.fromJson(dynamic json) {
    updated = json['updated'];
    cases = json['cases'];
    todayCases = json['todayCases'];
    deaths = json['deaths'];
    todayDeaths = json['todayDeaths'];
    recovered = json['recovered'];
    todayRecovered = json['todayRecovered'];
    active = json['active'];
    critical = json['critical'];
    casesPerOneMillion = json['casesPerOneMillion'];
    deathsPerOneMillion = json['deathsPerOneMillion'];
    tests = json['tests'];
    testsPerOneMillion = json['testsPerOneMillion'];
    population = json['population'];
    affectedCountries = json['affectedCountries'];
  }

  // Object থেকে JSON তৈরি
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['updated'] = updated;
    map['cases'] = cases;
    map['todayCases'] = todayCases;
    map['deaths'] = deaths;
    map['todayDeaths'] = todayDeaths;
    map['recovered'] = recovered;
    map['todayRecovered'] = todayRecovered;
    map['active'] = active;
    map['critical'] = critical;
    map['casesPerOneMillion'] = casesPerOneMillion;
    map['deathsPerOneMillion'] = deathsPerOneMillion;
    map['tests'] = tests;
    map['testsPerOneMillion'] = testsPerOneMillion;
    map['population'] = population;
    map['affectedCountries'] = affectedCountries;
    return map;
  }
}
```

### 🎓 Model Class - গভীর ব্যাখ্যা

#### **১. কেন Model Class দরকার?**

**Model ছাড়া:**

```dart
var cases = data['cases'];  // সরাসরি Map থেকে
```

**Model সহ:**

```dart
var cases = worldStats.cases;  // Type-safe
```

**সুবিধা:**

- Type Safety - ভুল টাইপ বন্ধ করে
- IDE Autocomplete - কোড লিখতে সহজ
- Error কম হয়
- কোড পরিষ্কার থাকে

#### **২. Constructor কী?**

```dart
WorldStatsModel({
  this.cases,
  this.deaths,
  this.recovered,
});
```

**কাজ:**

- Object তৈরি করার সময় ডেটা সেট করে
- `this.cases` মানে class এর `cases` variable

#### **৩. fromJson() কীভাবে কাজ করে?**

```dart
WorldStatsModel.fromJson(dynamic json) {
  updated = json['updated'];
  cases = json['cases'];
  deaths = json['deaths'];
}
```

**উদাহরণ:**

**Input JSON:**

```json
{
	"cases": 704753890,
	"deaths": 7010681
}
```

**Process:**

```dart
cases = json['cases'];      // cases = 704753890
deaths = json['deaths'];    // deaths = 7010681
```

**Output Object:**

```dart
WorldStatsModel(
  cases: 704753890,
  deaths: 7010681
)
```

#### **৪. nullable (?) কেন ব্যবহার করা হয়?**

```dart
num? cases;  // nullable
```

**কারণ:**

- API থেকে কোনো ডেটা না আসতে পারে
- `?` মানে এটি null হতে পারে
- Null safety নিশ্চিত করে

---

## ৪. Pie Chart দেখানো 📊

### 📖 Pie Chart কী?

Pie Chart হলো একটি গোলাকার চার্ট যা ডেটা শতাংশ আকারে দেখায়।

### 📁 ফাইল: `lib/View/world_stats.dart`

```dart
import 'package:pie_chart/pie_chart.dart';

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
  animationDuration: const Duration(milliseconds: 1200),
  chartType: ChartType.ring,
  colorList: colorList,
  legendOptions: const LegendOptions(
    legendPosition: LegendPosition.left,
  ),
)
```

### 🎓 Pie Chart - গভীর ব্যাখ্যা

#### **১. dataMap কী?**

```dart
dataMap: {
  'Total': data.cases!.toDouble(),
  'Recovered': data.recovered!.toDouble(),
  'Deaths': data.deaths!.toDouble(),
}
```

**Map Structure:**

- Key: লেবেল (যেমন: 'Total')
- Value: সংখ্যা (যেমন: 704753890)

**উদাহরণ:**

```dart
{
  'Total': 704753890.0,
  'Recovered': 675619811.0,
  'Deaths': 7010681.0
}
```

**toDouble() কেন?**

- Pie Chart শুধু double নম্বর নেয়
- `num` টাইপ তাই `double` এ convert করতে হয়

#### **২. ! (bang operator) কী?**

```dart
data.cases!.toDouble()
```

**ব্যাখ্যা:**

- `cases` nullable (`num?`)
- `!` বলে "আমি নিশ্চিত এটি null না"
- সতর্কতা: যদি null হয় তাহলে crash হবে

#### **৩. chartValuesOptions**

```dart
chartValuesOptions: const ChartValuesOptions(
  showChartValuesInPercentage: true,
)
```

**কাজ:**

- `true` = শতাংশ দেখাবে (যেমন: 85%)
- `false` = আসল সংখ্যা দেখাবে (যেমন: 675619811)

#### **৪. chartRadius নির্ধারণ**

```dart
chartRadius: size.width / 3.2
```

**ব্যাখ্যা:**

- `size.width` = স্ক্রিনের পূর্ণ প্রস্থ
- `/3.2` = প্রস্থের এক তৃতীয়াংশ
- এতে chart সব স্ক্রিনে fit হয়

#### **৫. animationDuration**

```dart
animationDuration: const Duration(milliseconds: 1200)
```

1200 milliseconds = 1.2 সেকেন্ডে chart animate হবে।

#### **৬. chartType**

```dart
chartType: ChartType.ring
```

**Types:**

- `ChartType.ring` - মাঝে ফাঁকা (Ring/Donut)
- `ChartType.disc` - পূর্ণ গোলক (Disc)

#### **৭. colorList**

```dart
colorList: [blueColor, greenColor, orangeColor]
```

প্রতিটি section এ আলাদা রঙ:

- Total = Blue
- Recovered = Green
- Deaths = Orange

---

## ৫. FutureBuilder কীভাবে কাজ করে? ⏳

### 📖 FutureBuilder কী?

`FutureBuilder` হলো এমন একটি widget যা API থেকে ডেটা আসার জন্য অপেক্ষা করে এবং ডেটা অনুযায়ী UI দেখায়।

### 📁 কোড উদাহরণ:

```dart
FutureBuilder(
  future: statsServices.fetchWorldStatsRecords(),
  builder: (context, snapshot) {
    // Loading state
    if (snapshot.connectionState == ConnectionState.waiting) {
      return Center(
        child: SpinKitFadingCircle(
          color: Colors.white,
          size: 50,
          controller: _controller,
        ),
      );
    }
    // Error state
    else if (snapshot.hasError) {
      return Center(
        child: Text('Error: ${snapshot.error}'),
      );
    }
    // No data state
    else if (!snapshot.hasData) {
      return Center(
        child: SpinKitFadingCircle(
          color: Colors.white,
          size: 50,
          controller: _controller,
        ),
      );
    }
    // Success state
    else {
      var data = snapshot.data!;
      return PieChart(...);
    }
  },
)
```

### 🎓 FutureBuilder - গভীর ব্যাখ্যা

#### **১. future প্যারামিটার**

```dart
future: statsServices.fetchWorldStatsRecords()
```

**কাজ:**

- এটি API কল করে
- ডেটা আসার জন্য অপেক্ষা করে
- ডেটা এলে `snapshot` এ রাখে

#### **২. builder ফাংশন**

```dart
builder: (context, snapshot) { ... }
```

**snapshot কী?**

- এটি Future এর বর্তমান অবস্থা রাখে
- ডেটা এসেছে কিনা চেক করে
- Error হয়েছে কিনা জানায়

#### **৩. ConnectionState - বিভিন্ন অবস্থা**

**a) Waiting (লোডিং)**

```dart
if (snapshot.connectionState == ConnectionState.waiting)
```

**অর্থ:**

- API কল হচ্ছে
- ডেটা এখনো আসেনি
- এই সময় Loader দেখানো হয়

**b) Done (শেষ)**

```dart
snapshot.connectionState == ConnectionState.done
```

**অর্থ:**

- API কল শেষ
- ডেটা এসেছে অথবা Error

#### **৪. Data চেক করা**

```dart
if (!snapshot.hasData) {
  // কোনো ডেটা নেই
}
```

**hasData:**

- `true` = ডেটা এসেছে
- `false` = ডেটা আসেনি

#### **৫. Error Handle করা**

```dart
else if (snapshot.hasError) {
  return Text('Error: ${snapshot.error}');
}
```

**hasError:**

- API কলে সমস্যা হলে `true`
- Error message দেখানো যায়

#### **৬. Data ব্যবহার করা**

```dart
else {
  var data = snapshot.data!;
  return PieChart(...);
}
```

**data:**

- `snapshot.data` থেকে actual ডেটা পাওয়া যায়
- `!` দিয়ে null না বলা হয়

### 🔄 FutureBuilder এর পূর্ণ Flow

```
1. initState
   ↓
2. API Call শুরু
   ↓
3. ConnectionState.waiting → Loader দেখায়
   ↓
4. ডেটা আসছে...
   ↓
5. ConnectionState.done
   ↓
6. hasData চেক
   ↓
   যদি data থাকে → UI দেখায়
   যদি error থাকে → Error message
```

---

## ৬. দেশ অনুসন্ধান ফিল্টার 🔍

### 📖 Search Filter কী?

Search Filter দিয়ে ব্যবহারকারী টেক্সট টাইপ করে নির্দিষ্ট দেশ খুঁজে বের করতে পারে।

### 📁 ফাইল: `lib/View/countries_list.dart`

```dart
class _CountriesListScreenState extends State<CountriesListScreen> {
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Search TextField
          TextFormField(
            controller: searchController,
            onChanged: (value) {
              setState(() {});  // UI পুনরায় Build করা
            },
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 20),
              hintText: 'Search with country name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50),
              ),
            ),
          ),

          // Countries ListView
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: statsServices.fetchCountriesApi(),
              builder: (context, snapshot) {
                var data = snapshot.data!;
                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    String countryName = data[index]['country'];

                    // Filter Logic
                    if (searchController.text.isEmpty) {
                      // সব দেশ দেখানো
                      return ListTile(...);
                    }
                    else if (countryName.toLowerCase().contains(
                      searchController.text.toLowerCase(),
                    )) {
                      // ম্যাচিং দেশ দেখানো
                      return ListTile(...);
                    }
                    else {
                      // কিছু দেখানো হবে না
                      return Container();
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
```

### 🎓 Search Filter - গভীর ব্যাখ্যা

#### **১. TextEditingController কী?**

```dart
TextEditingController searchController = TextEditingController();
```

**কাজ:**

- TextField এ কি লেখা হচ্ছে track করে
- Text পড়তে পারে: `searchController.text`
- Text সেট করতে পারে: `searchController.text = "value"`

**কেন দরকার?**

- TextField থেকে value নিতে
- প্রোগ্রামেটিক্যালি text চেঞ্জ করতে

#### **২. onChanged Callback**

```dart
onChanged: (value) {
  setState(() {});
}
```

**কীভাবে কাজ করে:**

```
1. ব্যবহারকারী 'B' টাইপ করে
   ↓
2. onChanged কল হয় → value = "B"
   ↓
3. setState() কল হয়
   ↓
4. Widget rebuild হয়
   ↓
5. ListView filter হয়
```

**setState() কেন?**

- Flutter কে বলে UI আপডেট করতে
- setState() ছাড়া screen update হবে না

#### **৩. Filter Logic বোঝা**

**Case 1: খালি Search Box**

```dart
if (searchController.text.isEmpty) {
  return ListTile(...);  // সব দেশ দেখাও
}
```

**Case 2: কিছু লেখা হয়েছে**

```dart
else if (countryName.toLowerCase().contains(
  searchController.text.toLowerCase(),
)) {
  return ListTile(...);  // ম্যাচিং দেশ দেখাও
}
```

**Case 3: ম্যাচ না করলে**

```dart
else {
  return Container();  // কিছু দেখাও না
}
```

#### **৪. toLowerCase() কেন ব্যবহার করা হয়?**

```dart
countryName.toLowerCase().contains(
  searchController.text.toLowerCase()
)
```

**উদাহরণ:**

**Without toLowerCase():**

```dart
"Bangladesh".contains("ban")  // false (ম্যাচ হবে না)
```

**With toLowerCase():**

```dart
"bangladesh".contains("ban")  // true (ম্যাচ হবে)
```

**কারণ:**

- Case-insensitive search
- "Bangladesh", "bangladesh", "BANGLADESH" সব ম্যাচ হবে

#### **৫. contains() মেথড কীভাবে কাজ করে?**

```dart
"Bangladesh".contains("Ban")  // true
"Bangladesh".contains("India")  // false
```

**ব্যাখ্যা:**

- String এর মধ্যে sub-string খোঁজে
- পেলে `true`, না পেলে `false`

### 🎯 পূর্ণ উদাহরণ

**Scenario:**

1. ব্যবহারকারী "ban" টাইপ করে
2. সব দেশের নাম চেক হয়:
    - "Bangladesh" → "bangladesh".contains("ban") → ✅ দেখানো হবে
    - "India" → "india".contains("ban") → ❌ লুকানো হবে
    - "Lebanon" → "lebanon".contains("ban") → ✅ দেখানো হবে

---

## ৭. Shimmer Effect কীভাবে কাজ করে? ✨

### 📖 Shimmer Effect কী?

Shimmer হলো একটি আকর্ষণীয় লোডিং এফেক্ট যা ডেটা লোড হওয়ার সময় চকচকে আলোর মত দেখায়।

### 📁 ফাইল: `lib/View/countries_list.dart`

```dart
if (snapshot.connectionState == ConnectionState.waiting) {
  return ListView.builder(
    itemCount: 20,
    itemBuilder: (context, index) {
      return Shimmer.fromColors(
        baseColor: shimmerBaseColor,       // ডার্ক রঙ
        highlightColor: shimmerHighlightColor,  // লাইট রঙ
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
}
```

### 🎓 Shimmer Effect - গভীর ব্যাখ্যা

#### **১. Shimmer.fromColors() কীভাবে কাজ করে?**

```dart
Shimmer.fromColors(
  baseColor: Colors.grey.shade700,
  highlightColor: Colors.grey.shade100,
  child: Widget,
)
```

**প্রক্রিয়া:**

```
baseColor (ডার্ক)
    ↓
highlightColor (হালকা) → চকচক করে
    ↓
baseColor (ডার্ক)
    ↓
পুনরায় repeat
```

**এনিমেশন:**

- একটি লাইট গ্র্যাডিয়েন্ট বাম থেকে ডানে চলে
- এটি অবিরাম চলতে থাকে
- একটি "লোডিং" অনুভূতি তৈরি করে

#### **২. baseColor এবং highlightColor**

```dart
final shimmerBaseColor = Colors.grey.shade700;      // গাঢ় ধূসর
final shimmerHighlightColor = Colors.grey.shade100; // হালকা ধূসর
```

**কেন দুই রঙ?**

- `baseColor` - মূল background রঙ
- `highlightColor` - চকচকে আলোর রঙ
- দুটির contrast shimmer effect তৈরি করে

#### **৩. Placeholder Widget তৈরি করা**

```dart
Container(
  height: 10,
  width: 80,
  color: whiteColor,
)
```

**কাজ:**

- আসল widget এর মত দেখতে খালি box
- এটি shimmer effect পায়
- ডেটা এলে আসল widget দিয়ে replace হয়

#### **৪. কেন ListView.builder এ 20 টি Shimmer?**

```dart
ListView.builder(
  itemCount: 20,
  itemBuilder: (context, index) {
    return Shimmer.fromColors(...);
  },
)
```

**কারণ:**

- একটি পূর্ণ স্ক্রিন দেখানোর জন্য
- ডেটা আসার আগে স্ক্রিন খালি না রাখতে
- Better user experience

#### **৫. Shimmer vs Spinner কখন কী ব্যবহার করবেন?**

**Shimmer ব্যবহার করুন:**

- List/Grid লোড হচ্ছে
- Content এর structure দেখাতে চাইলে
- Modern app design এ

**Spinner ব্যবহার করুন:**

- Single data লোড হচ্ছে
- সিম্পল loading indicator চাইলে
- Space কম থাকলে

### 🎯 Shimmer অপটিমাইজেশন

**ভাল অভ্যাস:**

```dart
// আসল widget structure এর মত placeholder
Shimmer.fromColors(
  child: ListTile(
    leading: CircleAvatar(),   // Image এর মত
    title: Container(),         // Title এর মত
    subtitle: Container(),      // Subtitle এর মত
  ),
)
```

**খারাপ অভ্যাস:**

```dart
// শুধু একটি বড় box
Shimmer.fromColors(
  child: Container(height: 100, width: double.infinity),
)
```

---

## ৮. SpinKit Loading Animation 🔄

### 📖 SpinKit কী?

SpinKit হলো সুন্দর loading spinner এর একটি collection।

### 📁 কোড:

```dart
SpinKitFadingCircle(
  color: Colors.white,
  size: 50,
  controller: _controller,
)
```

### 🎓 SpinKit - ব্যাখ্যা

#### **১. SpinKitFadingCircle**

**কীভাবে দেখায়:**

- একটি বৃত্তের চারপাশে ছোট গোলক
- একটির পর একটি fade হয়
- সুন্দর smooth এনিমেশন

#### **২. কাস্টম Controller**

```dart
late final AnimationController _controller = AnimationController(
  vsync: this,
  duration: Duration(seconds: 3),
)..repeat();
```

এটি spinner এর গতি নিয়ন্ত্রণ করে।

---

## ৯. Navigator - স্ক্রিন নেভিগেশন 🧭

### 📖 Navigator কী?

Navigator দিয়ে এক স্ক্রিন থেকে অন্য স্ক্রিনে যাওয়া যায়।

### 📁 কোড উদাহরণ:

```dart
// নতুন স্ক্রিনে যাওয়া
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => CountriesListScreen(),
  ),
);

// আগের স্ক্রিনে ফিরে যাওয়া
Navigator.pop(context);
```

### 🎓 Navigator - গভীর ব্যাখ্যা

#### **১. Stack Concept**

Navigator একটি Stack এর মত কাজ করে:

```
[Details Screen]     ← শেষে এসেছে (Top)
[Countries List]     ← দ্বিতীয়
[World Stats]        ← প্রথমে এসেছে
[Splash Screen]      ← একদম নিচে (Bottom)
```

#### **২. Navigator.push()**

```dart
Navigator.push(
  context,                // বর্তমান context
  MaterialPageRoute(      // Material animation সহ
    builder: (context) => NewScreen(),
  ),
);
```

**কাজ:**

1. নতুন স্ক্রিন Stack এ যোগ হয়
2. বাম থেকে ডানে slide animation
3. পুরাতন স্ক্রিন memory তে থাকে

#### **৩. Navigator.pop()**

```dart
Navigator.pop(context);
```

**কাজ:**

1. বর্তমান স্ক্রিন Stack থেকে সরে যায়
2. আগের স্ক্রিন ফিরে আসে
3. ডান থেকে বামে slide animation

#### **৪. Data Pass করা**

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => DetailsScreen(
      name: "Bangladesh",
      totalCases: 100000,
    ),
  ),
);
```

Constructor এ parameter পাঠানো হয়।

---

## ১০. Reusable Widget 🔧

### 📖 Reusable Widget কী?

যে widget বারবার ব্যবহার করা যায় তাকে Reusable Widget বলে।

### 📁 ফাইল: `lib/reusable_widgets/reuseable_row.dart`

```dart
class ReusableRow extends StatelessWidget {
  final String title, value;

  const ReusableRow({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title),
              Text(value),
            ],
          ),
          SizedBox(height: 5),
          Divider(),
        ],
      ),
    );
  }
}
```

### 🔨 ব্যবহার:

```dart
ReusableRow(
  title: 'Total Cases',
  value: '704753890',
)

ReusableRow(
  title: 'Deaths',
  value: '7010681',
)
```

### 🎓 কেন Reusable Widget?

**ছাড়া:**

```dart
// একই কোড বারবার লিখতে হয়
Row(children: [Text('Total'), Text('100')])
Row(children: [Text('Deaths'), Text('50')])
Row(children: [Text('Recovered'), Text('80')])
```

**সহ:**

```dart
// সহজ এবং পরিষ্কার
ReusableRow(title: 'Total', value: '100')
ReusableRow(title: 'Deaths', value: '50')
ReusableRow(title: 'Recovered', value: '80')
```

**সুবিধা:**

- কম কোড লিখতে হয়
- Maintenance সহজ
- একবার পরিবর্তন = সর্বত্র পরিবর্তন

---

## 🎨 Colors এবং Theme

### 📁 ফাইল: `lib/consts/colors.dart`

```dart
final greenColor = Color(0xff1aa260);
final orangeColor = Color(0xffde5246);
final blueColor = Color(0xff4285F4);
final whiteColor = Colors.white;
final shimmerBaseColor = Colors.grey.shade700;
final shimmerHighlightColor = Colors.grey.shade100;
final colorList = <Color>[blueColor, greenColor, orangeColor];
```

### 🎓 Color Code বোঝা

```dart
Color(0xff1aa260)
      ↓
     0xff → Alpha (opacity)
     1a → Red
     a2 → Green
     60 → Blue
```

---

## 🚀 প্রজেক্ট সেটআপ এবং চালানো

### ১. Dependencies Install করুন

```bash
flutter pub get
```

### ২. অ্যাপ চালান

```bash
flutter run
```

### ৩. Build করুন

**Android:**

```bash
flutter build apk
```

**iOS:**

```bash
flutter build ios
```

---

## 💡 গুরুত্বপূর্ণ টিপস

### ১. Error Handling

সবসময় try-catch ব্যবহার করুন:

```dart
try {
  var data = await fetchData();
} catch (e) {
  print('Error: $e');
}
```

### ২. Null Safety

nullable variable চেক করুন:

```dart
if (data != null) {
  print(data.cases);
}
```

### ৩. dispose() মনে রাখুন

Controller সবসময় dispose করুন:

```dart
@override
void dispose() {
  _controller.dispose();
  searchController.dispose();
  super.dispose();
}
```

### ৪. setState() সঠিকভাবে ব্যবহার করুন

যখন UI আপডেট করতে হবে:

```dart
setState(() {
  // state change
});
```

---

## 🎯 শেখার ধারাবাহিকতা

### নতুনদের জন্য:

1. ✅ Splash Screen animation
2. ✅ Basic API call
3. ✅ FutureBuilder
4. ✅ ListView.builder

### Intermediate:

1. ✅ Model class তৈরি
2. ✅ Search filter
3. ✅ Navigation
4. ✅ Reusable widgets

### Advanced:

1. ✅ Shimmer effect
2. ✅ Pie chart
3. ✅ Error handling
4. ✅ State management

---

## 🔍 অ্যাপের সম্পূর্ণ Flow

```
1. Splash Screen (5 sec)
   ↓
2. World Stats Screen
   - API call
   - Pie chart দেখানো
   - Loading spinner
   ↓
3. Track Countries Button click
   ↓
4. Countries List Screen
   - API call
   - Shimmer effect
   - Search filter
   ↓
5. Country ListTile click
   ↓
6. Details Screen
   - নির্দিষ্ট দেশের তথ্য
```

---

## 📖 সারসংক্ষেপ

### এই প্রজেক্ট থেকে আপনি শিখলেন:

1. **Animation:**
    - AnimationController
    - Transform.rotate
    - AnimatedBuilder

2. **API Integration:**
    - http package
    - async/await
    - Future
    - JSON parsing

3. **State Management:**
    - StatefulWidget
    - setState()
    - TextEditingController

4. **UI Components:**
    - FutureBuilder
    - ListView.builder
    - Shimmer effect
    - Pie Chart
    - SpinKit

5. **Navigation:**
    - Navigator.push()
    - Navigator.pop()
    - MaterialPageRoute

6. **Best Practices:**
    - Model class
    - Reusable widgets
    - dispose()
    - Null safety

---

## 🎓 পরবর্তী ধাপ

এই প্রজেক্ট শেষ করার পর আপনি এগুলো শিখতে পারেন:

1. **State Management:**
    - Provider
    - Riverpod
    - Bloc

2. **Database:**
    - SQLite
    - Hive
    - Shared Preferences

3. **Advanced UI:**
    - Custom animations
    - Complex layouts
    - Custom painters

4. **Backend Integration:**
    - Firebase
    - REST APIs
    - GraphQL

---

## 🤝 সাধারণ সমস্যা ও সমাধান

### ১. API কাজ করছে না

**সমাধান:**

- ইন্টারনেট চেক করুন
- API URL সঠিক আছে কিনা দেখুন
- Response status code চেক করুন

### ২. Shimmer দেখাচ্ছে না

**সমাধান:**

- `shimmer` package install করেছেন কিনা
- import সঠিক আছে কিনা

### ৩. Navigation কাজ করছে না

**সমাধান:**

- MaterialApp ব্যবহার করেছেন কিনা
- context সঠিক আছে কিনা

---

## 📱 প্রজেক্ট সম্পর্কে

**তৈরিকারী:** Flutter Developer  
**ভার্শন:** 1.0.0  
**ভাষা:** Dart  
**ফ্রেমওয়ার্ক:** Flutter

---

## 🌟 শেষ কথা

এই টিউটোরিয়াল অনুসরণ করে আপনি একটি সম্পূর্ণ COVID-19 Tracker App তৈরি করতে পারবেন। প্রতিটি কনসেপ্ট গভীরভাবে বোঝার চেষ্টা করুন এবং নিজে নিজে প্র্যাক্টিস করুন।

**মনে রাখবেন:**

- একবারে সবকিছু বোঝার চেষ্টা করবেন না
- ছোট ছোট অংশে ভাগ করে শিখুন
- প্রচুর প্র্যাক্টিস করুন
- Error দেখলে ঘাবড়াবেন না - এটি শেখার অংশ

**শুভকামনা! 🎉**

---

_এই টিউটোরিয়াল বিগিনার থেকে intermediate level এর ডেভেলপারদের জন্য তৈরি করা হয়েছে। আরও প্রশ্ন থাকলে Flutter documentation দেখুন।_
