import 'package:flutter/material.dart';
class Playlistview extends StatelessWidget{
  const Playlistview({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          const Color.fromARGB(255, 13, 5, 39).withOpacity(0.6),
           const Color.fromARGB(255, 58, 25, 160).withOpacity(0.9),
        ],
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter
        )
      ),
      child: Scaffold(
        backgroundColor:Colors.transparent, 
        body:SafeArea(
          child: Column(
           
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                 IconButton(onPressed: (){
                  Navigator.pop(context);
                 }, icon: Icon(Icons.arrow_back_ios),color: Color(0xFFFFFFFF),iconSize: 25,),
                IconButton(onPressed: (){}, icon: Icon(Icons.more_vert),color: Color(0xFFFFFFFF),iconSize: 25,)
                            
                
                ],),
              ),
              Container(
                margin: EdgeInsets.only(top: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20)
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child:Image.asset('asssets/images/music.png',height: 300,width: 260,fit: BoxFit.cover,)
                ),
              ),
              SizedBox(height: 10,),
              Text('Believer',style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                color: Colors.white
              ),),
              Text('Imagine Dragons',style: TextStyle(
                fontSize: 17,
                // fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color: Colors.white70
              ),),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
                margin: EdgeInsets.all(9),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                   TextButton.icon(onPressed: (){},
                   
                   
                   icon: Icon(Icons.play_arrow),
                   style: TextButton.styleFrom(
                    padding: EdgeInsets.all(20),
                    
                    iconSize: 30,
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black
                    
                    
                   ),
                   
                    label: Text('Play All',style: TextStyle(
                      fontSize: 20,
                      
                      
                    ),),),
                    TextButton.icon(onPressed: (){},
                   icon: Icon(Icons.shuffle),
                   style: TextButton.styleFrom(
                    padding: EdgeInsets.all(20),
                    backgroundColor: const Color.fromARGB(255, 30, 5, 34).withOpacity(0.5),
                    foregroundColor: Colors.white
                   ),
                   
                    label: Text('shuffle',style: TextStyle(
                      fontSize: 20
                    ),),)
                  ],
                ),
              ),
              

            ],
          ),
        ) 
        )

    );
  }
}