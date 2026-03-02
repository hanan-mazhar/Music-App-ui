import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Trendingview extends StatelessWidget {
  const Trendingview({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          /// 🔹 BACKGROUND IMAGE
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('asssets/images/trending.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🔹 GRADIENT OVERLAY
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color.fromARGB(255, 13, 5, 39).withOpacity(0.2),
                  const Color.fromARGB(255, 58, 25, 160).withOpacity(0.1),
                  const Color.fromARGB(255, 36, 15, 97),
                  const Color.fromARGB(255, 34, 13, 97),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          /// 🔹 CONTENT
          SafeArea(
            child: Column(
              children: [
                /// TOP BAR
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back_ios,
                            color: Colors.white),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon:
                            const Icon(Icons.more_vert, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                /// CENTER SPACE
                Expanded(child: Container()),

                /// 🔹 PLAYER CONTENT (BOTTOM FIXED)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const Text(
                        'Believer',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Imagine Dragons',
                        style: TextStyle(
                          fontSize: 17,
                          letterSpacing: 1,
                          color: Colors.white70,
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// SLIDER
                      Slider(
                        min: 0,
                        max: 100,
                        value: 40,
                        onChanged: (value) {},
                        activeColor: Colors.white,
                        inactiveColor: Colors.white54,
                      ),

                      Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 4),
                        child: Row(
                          children: const [
                            Text('1:45',
                                style: TextStyle(color: Colors.white)),
                            Spacer(),
                            Text('4:00',
                                style: TextStyle(color: Colors.white)),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// CONTROLS
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceEvenly,
                        children: const [
                          Icon(Icons.list_outlined,
                              size: 30, color: Colors.white),
                          Icon(CupertinoIcons.backward_fill,
                              color: Colors.white),
                          Icon(Icons.play_circle_fill_outlined,
                              size: 55, color: Colors.white),
                          Icon(CupertinoIcons.forward_fill,
                              color: Colors.white),
                          Icon(Icons.download, color: Colors.white),
                        ],
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}