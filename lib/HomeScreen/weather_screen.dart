
import 'package:flutter/material.dart';

class WeatherScreen extends StatelessWidget {
@override
Widget build(BuildContext context) {

      return Scaffold(
   body: Stack(
   fit: StackFit.expand,
 children: [
            Image.asset(
    'Assets/images/images.jpg',
    fit: BoxFit.cover,
),
       SafeArea(
              child: Padding(
       padding: const EdgeInsets.all(16.0),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.center,
      children: [
      Text(
             'Sohag',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
),
         SizedBox(height: 8),
        Text(
    'Updated at 9:35 AM\n2025-07-11',
     textAlign: TextAlign.center,
     style: TextStyle(fontSize: 16, color: Colors.white),
),
        SizedBox(height: 16),
   Card(
color: Colors.white.withOpacity(0.7),
child: Padding(
padding: const EdgeInsets.all(16.0),
child: Column(
children: [
Text('33.8°C', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
Text('Sunny', style: TextStyle(fontSize: 20)),
Text('Max: 40.6°C  Min: 26.9°C'),
],
),
),
),
SizedBox(height: 16),
Expanded(
child: ListView(
scrollDirection: Axis.horizontal,
children: [
forecastCard('Friday', '2025-07-11', '33.8°C', 'Sunny'),
forecastCard('Saturday', '2025-07-12', '34.0°C', 'Sunny'),
forecastCard('Sunday', '2025-07-13', '32.5°C', 'Cloudy'),
],
),
),
],
),
),
),
],
),
);
}

Widget forecastCard(String day, String date, String temp, String desc) {
return Container(
width: 140,
margin: EdgeInsets.only(right: 12),
child: Card(
color: Colors.white.withOpacity(0.7),
child: Padding(
padding: const EdgeInsets.all(12.0),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(day, style: TextStyle(fontWeight: FontWeight.bold)),
Text(date),
SizedBox(height: 8),
Icon(Icons.wb_sunny),
Text(temp, style: TextStyle(fontSize: 18)),
Text(desc),
],
),
),
),
);
}
}
