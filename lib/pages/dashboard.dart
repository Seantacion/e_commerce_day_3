import 'package:e_commerce/pages/detail.dart';
import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(15)
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Container(decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16)
                            ),child: Padding(
                              padding: const EdgeInsets.only(top:9.0, bottom: 9, left: 12, right: 12),
                              child: Image.asset("assets/logo/converse.png", width: 20),
                            )),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Container(decoration: BoxDecoration(
                              // color: Colors.white,
                              borderRadius: BorderRadius.circular(16)
                            ),child: Padding(
                              padding: const EdgeInsets.only(left:8.0, right:8),
                              child: Image.asset("assets/logo/converse_ct.png", width: 20),
                            )),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.search),
                  ],
                ),
                
                SizedBox(height: 20,),
                // Greetings
                Text("Good Morning, Sena", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),),
                
                SizedBox(height: 40,),
                // Top Picks
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Top Picks for You", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),),
                    Text("View All", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),),
                  ],
                ),
                Text("Recommended products", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.black45),),
                
                SizedBox(height: 15,),
                // Card Items
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) { return DetailPage();}));
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(12)
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(top:40.0, ),
                                child: Image.asset("assets/products/converse_red.png", width: MediaQuery.of(context).size.width * 0.35,),
                              ),
                            ),
                            SizedBox(height: 10,),
                            SizedBox(width: 120, child: Text("Converse Chuck 70' High Red", style: TextStyle(fontWeight: FontWeight.w600),overflow: TextOverflow.ellipsis,), ),
                            Text("Unisex Shoes", style: TextStyle(fontWeight: FontWeight.w400, color: Colors.black54),),
                            Text("Rp. 666.666", style: TextStyle(),),
                          ],
                        ),
                      ),
                      SizedBox(width: MediaQuery.of(context).size.width * 0.03,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(top:40.0  ),
                              child: Image.asset("assets/products/ct_high.png", width: MediaQuery.of(context).size.width * 0.35,),
                            ),
                          ),
                          SizedBox(height: 10,),
                          SizedBox(width: 120, child: Text("Converse Chuck 70' High", style: TextStyle(fontWeight: FontWeight.w600),overflow: TextOverflow.ellipsis,), ),
                          Text("Unisex Shoes", style: TextStyle(fontWeight: FontWeight.w400, color: Colors.black54),),
                          Text("Rp. 700.000", style: TextStyle(),),
                        ],
                      ),
                      SizedBox(width: MediaQuery.of(context).size.width * 0.03,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(top:20.0,bottom: 20.0 ),
                              child: Image.asset("assets/products/ct_low.png", width: MediaQuery.of(context).size.width * 0.35,),
                            ),
                          ),
                          SizedBox(height: 10,),
                          SizedBox(width: 120, child: Text("Converse Chuck 70' High", style: TextStyle(fontWeight: FontWeight.w600),overflow: TextOverflow.ellipsis,), ),
                          Text("Unisex Shoes", style: TextStyle(fontWeight: FontWeight.w400, color: Colors.black54),),
                          Text("Rp. 700.000", style: TextStyle(),),
                        ],
                      ),
                      // Column(
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     Container(
                      //       decoration: BoxDecoration(
                      //         color: Colors.grey.shade100,
                      //         borderRadius: BorderRadius.circular(12)
                      //       ),
                      //       child: Padding(
                      //         padding: const EdgeInsets.only(top:20.0, ),
                      //         child: Image.asset("assets/products/ct_low.png", width: MediaQuery.of(context).size.width * 0.35,),
                      //       ),
                      //     ),
                      //     SizedBox(height: 10,),
                      //     Text("Converse CT Red", style: TextStyle(fontWeight: FontWeight.w600),),
                      //     Text("Unisex Shoes", style: TextStyle(fontWeight: FontWeight.w400, color: Colors.black54),),
                      //     Text("Rp. 666.666", style: TextStyle(),),
                      //   ],
                      // ),
                    ],
                  ),
                ),

                SizedBox(height: MediaQuery.of(context).size.height * 0.12,),
                
                // Ads
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/logo/Converse_logo.png", width: MediaQuery.of(context).size.width * 0.2,),
                    SizedBox(width: MediaQuery.of(context).size.width * 0.05,),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Sneaker of the Week ✨", style: TextStyle(fontWeight: FontWeight.w600),),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.6,
                          child: Text("Get first dibs on the most loved kicks--every Friday at 9:00AM", style: TextStyle(color: Colors.black54),)),
                      ],
                    ),
                  ],
                ),

              ],
            ),
          )),
      ),
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Shop"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), label: "Favorite"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: "Bag"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
        ]
      ),
    );
  }
}