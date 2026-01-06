import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List categories = ["Hotel", "House", "Vila", "Apartment", "Home"];
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Location",
                style: TextStyle(fontSize: 17, color: Colors.grey),
              ),
              Row(
                children: [
                  Text("Jakarta", style: TextStyle(fontSize: 25)),
                  Icon(Icons.keyboard_arrow_down_rounded),
                  Spacer(),

                  Icon(Icons.notifications_none, size: 30),
                ],
              ),
              SizedBox(height: 20),

              Row(
                spacing: 20,
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade100,

                        prefixIcon: Icon(Icons.search, size: 30),
                        hintText: "Search address, or near you",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: LinearGradient(
                        begin: AlignmentGeometry.topCenter,
                        colors: [Color(0xFFA0DAFB), Color(0xFF0A8ED9)],
                      ),
                    ),
                    height: 50,
                    width: 50,

                    child: Icon(
                      Icons.filter_list_outlined,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              SizedBox(
                height: 50,
                child: ListView.separated(
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTab = index;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: selectedTab == index
                              ? LinearGradient(
                                  begin: AlignmentGeometry.topCenter,
                                  end: AlignmentGeometry.bottomCenter,
                                  colors: [
                                    Color(0xFFA0DAFB),
                                    Color(0xFF0A8ED9),
                                  ],
                                )
                              : LinearGradient(
                                  colors: [
                                    Colors.grey.shade50,
                                    Colors.grey.shade50,
                                  ],
                                ),
                        ),
                        child: Text(
                          categories[index],
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(width: 20);
                  },
                  scrollDirection: Axis.horizontal,
                ),
              ),
              SizedBox(height: 30,),
              Text("Near from you",style: TextStyle(fontSize: 25,),),
              Stack(
                children: [
                  Image.asset("assets/images/hotel.jpg",fit: BoxFit.fill,height: 300,width: 500,),
                  Text("Dreamsville House",style: TextStyle(fontSize: 20,color: Colors.white),),
                ],
              )
              
            ],
          ),
        ),
      ),
    );
  }
}
