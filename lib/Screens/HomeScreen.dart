import 'package:flutter/material.dart';
import 'package:vibexa_music/Screens/Category/Playlist.dart';
import 'package:vibexa_music/Screens/Category/Trending.dart';
class Homescreen extends StatefulWidget{
  const Homescreen({super.key});
  @override
  State<Homescreen> createState()=> _HomescreenState();
}
class _HomescreenState extends State<Homescreen>{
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
        body: 
        
        SafeArea(
          
          child: Container(
            padding: EdgeInsets.only(top: 1,left: 15),
          
            
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                HeaderIcons(),
                SearchBar(),
                Expanded(child: Category())
      
      
                
              ],
            ),
          )
          
          ),
      
      ),
    );
  }
}



class  HeaderIcons extends StatelessWidget{
  const HeaderIcons({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(onPressed: (){}, icon: Icon(Icons.tune_rounded),color: Color(0xFFFFFFFF),iconSize: 25,),
              IconButton(onPressed: (){}, icon: Icon(Icons.more_vert),color: Color(0xFFFFFFFF),iconSize: 25,)
            
            ],
          ),
    );
    
  }
}

class SearchBar extends StatelessWidget{
  const SearchBar({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 25,bottom: 2),
          child: Text('Hello Sir',style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
          
          ),),

        ),
        Text('What you want to hear sir?',style: TextStyle(
            color: Colors.white,
            
            letterSpacing: 1,
            
          
          ),),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Container(
              height: 50,
              width: MediaQuery.of(context).size.width *0.9,
              
              decoration: BoxDecoration(
                border: Border.all(color: const Color.fromARGB(255, 78, 19, 88).withOpacity(0.4),width: 1.5),
                borderRadius: BorderRadius.circular(10),
                
                color: const Color.fromARGB(255, 30, 5, 34).withOpacity(0.3)
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7)
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search here',hintStyle: TextStyle(
                          color: Colors.white.withOpacity(0.3)
                        ),
                        contentPadding: EdgeInsets.all(10),
                        border: InputBorder.none
                        
                      ),
                      
                      
                    ),
                  ),
                  IconButton(onPressed: (){}, icon: Icon(Icons.search),color: Colors.white.withOpacity(0.3),)
                ],
              ),
            ),
          )
      ],
    );
     }
}



class Category extends StatefulWidget {
  const Category({super.key});

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 8,
      child: Column(
        
        children: [
           TabBar(
              isScrollable: true,
              
    
              dividerColor: Colors.transparent,
              // indicatorColor: Colors.green,
              indicatorWeight: 1,
              tabAlignment: TabAlignment.start,
              indicator: BoxDecoration(
                border: Border(bottom: BorderSide(width: 4,color: Colors.white54))
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(text: 'Trending'),
                Tab(text: 'Playlists'),
                Tab(text: 'Favorites'),
                Tab(text: 'Artists'),
                Tab(text: 'Albums'),
                Tab(text: 'Genres'),
                Tab(text: 'Albums'),
                Tab(text: 'Genres'),
              ],
            ),
          

          /// TAB BAR VIEW (FULL SCREEN HEIGHT)
          Flexible(
            flex: 1,
            child: TabBarView(
              children: [
                Trending(),
                Playlist(),
                Container(color: Colors.green),
                Container(color: Colors.orange),
                Container(color: Colors.purple),
                Container(color: Colors.teal),
                Container(color: Colors.purple),
                Container(color: Colors.teal),
              ],
            ),
          ),
        ],
      ),
    );
  }
}