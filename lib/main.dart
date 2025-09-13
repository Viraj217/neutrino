import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:provider/provider.dart';
// import 'package:http/http.dart' as http;
// import 'package:pdf/pdf.dart';
// import 'package:csv/csv.dart';
import 'package:device_preview/device_preview.dart';
// import 'package:flutter/foundation.dart';
import 'main_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // title: 'Energy App',
      // theme: ThemeData(
      //   useMaterial3: true,
      //   colorSchemeSeed: Colors.green,
      // ),
      // home: const HomeScreen(),
      // home: const FeaturedScreen(),
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData.light(),
      darkTheme: ThemeData.light(),
      home: const MainView(),
      
    );
  }
}

