import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: OrderDetailsPage(),
    debugShowCheckedModeBanner: false,
  ));
}

class OrderDetailsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 237, 183, 20),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Icon(Icons.arrow_back, color: const Color.fromARGB(255, 13, 0, 0)),
                  SizedBox(width: 10),
                  Text(
                    "Order Details",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.more_vert),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 240, 239, 236),
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(25)),
                ),
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Order No. 0054752",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Spacer(),
                        Text(
                          "Active",
                          style: TextStyle(color: Colors.orange),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Text("29 Nov, 01:20 pm",
                        style: TextStyle(color: Colors.grey)),

                    SizedBox(height: 20),
                    Divider(),
                    Row(
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: Colors.pink[50],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.local_drink, color: Colors.pink),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Strawberry Shake",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              Text("3 Items",
                                  style: TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                        Text("\$20.00",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),

                    SizedBox(height: 15),
                    Divider(),
                    Row(
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: Colors.green[50],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.restaurant_menu,
                              color: Colors.green),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Broccoli Lasagna",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              Text("3 Items",
                                  style: TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                        Text("\$12.00",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),

                    SizedBox(height: 20),
                    Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Subtotal",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("\$32.00"),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Tax and Fees",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("\$5.00"),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Delivery",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("\$3.00"),
                      ],
                    ),
                    Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Total",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18)),
                        Text("\$40.00",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18)),
                      ],
                    ),
                    Spacer(),
                                        Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 10, horizontal: 25),
                          decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(20)),
                          child: Text("Cancel Order",
                              style: TextStyle(color: Colors.white)),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 10, horizontal: 25),
                          decoration: BoxDecoration(
                              color: Colors.orange[100],
                              borderRadius: BorderRadius.circular(20)),
                          child: Text("Track Driver",
                              style: TextStyle(color: Colors.orange)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}