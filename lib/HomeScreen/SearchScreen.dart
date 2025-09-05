// ignore_for_file: prefer_const_constructors, use_build_context_synchronously

import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
const SearchScreen({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
backgroundColor: Colors.blue,
leading: IconButton(
onPressed: () {
Navigator.pop(context);
},
icon: Icon(Icons.arrow_back),
),
title: Text("Weather App"),
centerTitle: true,
actions: [
IconButton(
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(builder: (context) => SearchScreen()),
);
},
icon: Icon(Icons.search),
),
],
),
body: Padding(
padding: const EdgeInsets.all(10.0),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
TextFormField(
decoration: InputDecoration(
labelText: "City Name",
prefix: Padding(
padding: const EdgeInsets.only(right: 8),
child: Icon(Icons.location_city),
),
border: OutlineInputBorder(),
),
),
],
),
),
);
}
}