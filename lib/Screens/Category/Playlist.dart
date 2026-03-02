import 'package:flutter/material.dart';
class Playlist extends StatelessWidget{
  const Playlist({super.key});
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> songList = [
  {"name": "Pal Pal", "artist": "Ali Soomro", "duration": "3:45", "type": "Pakistani"},
  {"name": "Die With A Smile", "artist": "Lady Gaga & Bruno Mars", "duration": "4:11", "type": "Hollywood"},
  {"name": "Blinding Lights", "artist": "Stree 2 (Sachin-Jigar)", "duration": "3:48", "type": "Hollywood"},
  {"name": "Jhol", "artist": "Maanu & Annural Khalid", "duration": "3:12", "type": "Pakistani"},
  {"name": "Believer", "artist": "Imagine Dragons", "duration": "2:49", "type": "Hollywood"},
  {"name": "Millionaire", "artist": "Yo Yo Honey Singh", "duration": "3:20", "type": "Bollywood"},
  {"name": "Ishq", "artist": "Faheem Abdullah", "duration": "4:25", "type": "Pakistani"},
  {"name": "Birds of a Feather", "artist": "Billie Eilish", "duration": "3:30", "type": "Hollywood"},
  {"name": "Sajni", "artist": "Arijit Singh", "duration": "2:50", "type": "Bollywood"},
  {"name": "Heer", "artist": "Ali Raza", "duration": "3:55", "type": "Pakistani"},
];
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Column(
        children: [
          ListView.builder(
            shrinkWrap: true,
            itemCount: songList.length,
            physics:NeverScrollableScrollPhysics(),
            itemBuilder: (context,index ){
           final Songs=songList[index];
           return InkWell(
            onTap: (){
              Navigator.pushNamed(context, 'Playlist');
            },
             child: Card(
              color: const Color.fromARGB(255, 30, 5, 34).withOpacity(0.3),
              elevation: 0.4,
               child: Padding(
                 padding: const EdgeInsets.all(4.0),
                 child: ListTile(
                  leading: Image.asset('asssets/images/music.png'),
                  title: Text(Songs['name'],style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),),
                  subtitle: Row(
                    
                    children: [
                      Text(Songs['artist'],style: TextStyle(color: Colors.white70,fontSize: 11),),
                      SizedBox(width: 7,),
                      Text('-',style: TextStyle(color: Colors.white,fontSize: 15),),
                      SizedBox(width: 7,),
                      Text(Songs['type'],style: TextStyle(color: Colors.white70,fontSize: 11),),
                 
                 
                    ],
                    
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    Icon(Icons.play_arrow_sharp,size: 35,color: Colors.white.withOpacity(0.6),),
                    
                    
                    Text(Songs['duration'],style: TextStyle(color: Colors.white,fontSize: 9),),
                  ],),
                 ),
               ),
             ),
           );
           
          
          }
          )
          
        ],
      ),
    );
  }
}