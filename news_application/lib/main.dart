import 'package:flutter/material.dart';
import 'package:news_application/views/home_view.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //locale: DevicePreview.locale(context),
      debugShowCheckedModeBanner: false,
      home: HomeView(),
    );
  }
}
 


 // void main() {
//   runApp(
//     DevicePreview(
//       enabled: false, // Change to false to disable preview
//       builder: (context) => NewsApp(),
//     ),
//   );
// }