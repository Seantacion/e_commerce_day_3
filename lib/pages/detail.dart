import 'package:flutter/material.dart';
import 'package:o3d/o3d.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  O3DController controller = O3DController();
  int values = 36;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.favorite_outline),
          ),
          SizedBox(width: MediaQuery.of(context).size.width * 0.05,)
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 300,
                child: O3D.asset(
                  src: 'assets/products/converse_red.glb', 
                  controller: controller,
                ),
              ),
              SizedBox(height:20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: Text("Converse Chuck 70'", style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700),overflow: TextOverflow.ellipsis,)),
                  Text("Rp. 666.666", style: TextStyle(fontSize: 18,fontWeight: FontWeight.w700, color: Colors.deepOrange),),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.deepOrange,size: 18,),
                  SizedBox(width: 5,),
                  Text("4.9 (100+ Review)", style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600, color: Colors.deepOrange),),
                ],
              ),
              SizedBox(height:10),
              Text("Details",style: TextStyle(fontWeight: FontWeight.w600),),
              Text("Converse Chuck Taylor 70' is a polyester fabric designed to help you keep dry so you can more comfortably work harder longer.",style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13, color: Colors.black54),),
              SizedBox(height:15),
              // Color
              Text("Color:",style: TextStyle(fontWeight: FontWeight.w600),),
              SizedBox(height:8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: BoxBorder.all(color: Colors.black12)
                ),
                width: 30,
                height: 30,
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(4)
                    ),
                    width: 20,
                    height: 20,
                  ),
                ),
              ),
              SizedBox(height:15),
              // Size
              Text("Size:",style: TextStyle(fontWeight: FontWeight.w600),),
              SizedBox(height:8),
              SizedBox(
                height: 30,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 12,
                  itemBuilder: (context, index) {
                    int size = values++;
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: BoxBorder.all(color: Colors.black12)
                      ),
                      width: 30,
                      height: 30,
                      child: Center(child: Text(size.toString(), style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12),)),
                    );
                  } 
                ),
              ),
              SizedBox(height:20),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.deepOrange,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Center(child: Text("Buy Now", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),)))
            ],
          ),
        ),
      ),
    );
  }
}