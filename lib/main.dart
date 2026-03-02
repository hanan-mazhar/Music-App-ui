import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:vibexa_music/Screens/Category/Playlistview.dart';
import 'package:vibexa_music/Screens/Category/TrendingView.dart';
import 'package:vibexa_music/Screens/HomeScreen.dart';

 void main() => runApp(
  DevicePreview(
    enabled: true,
    builder: (context) => Vibexa(), // Aapki main class

  ),

);
class Vibexa extends StatelessWidget{
  const Vibexa({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      
      title: 'Vibexa',
      routes: 
      {
        '/':(context)=> Homescreen(),
        'Playlist':(context)=>Playlistview(),
        'Trending':(context)=>Trendingview()
      },
    );
  }
}