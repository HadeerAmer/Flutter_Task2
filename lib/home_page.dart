import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Social Dashboard"),
      ),
      body: Center(
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  "   Profiles",
                  textAlign: TextAlign.start,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,),
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: NetworkImage(
                          "https://cdn-icons-png.flaticon.com/128/3135/3135715.png"),
                    ),
                    Positioned(
                      bottom: 3,
                      right: 1,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 3,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                CircleAvatar(
                  radius: 45,
                  backgroundImage: NetworkImage(
                      "https://cdn-icons-png.flaticon.com/128/3135/3135789.png"),
                ),
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: NetworkImage(
                          "https://cdn-icons-png.flaticon.com/128/18269/18269550.png"),
                    ),
                    Positioned(
                      bottom: 3,
                      right: 1,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 3,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 60,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundImage: NetworkImage(
                      "https://cdn-icons-png.flaticon.com/128/10438/10438143.png"),
                ),
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: NetworkImage(
                          "https://cdn-icons-png.flaticon.com/128/6837/6837225.png"),
                    ),
                    Positioned(
                      bottom: 3,
                      right: 1,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 3,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                CircleAvatar(
                  radius: 45,
                  backgroundImage: NetworkImage(
                      "https://cdn-icons-png.flaticon.com/128/236/236832.png"),
                ),
              ],
            ),
            SizedBox(
              height: 60,
            ),
            Row(
              children: [
                Text(
                  "   Featured Post",
                  textAlign: TextAlign.start,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,),
                ),
              ],
            ),
            SizedBox(
              height: 5,
            ),
            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    height: 200,
                    width: double.infinity,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    child: Image.network(
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWYOrgR1Q1OT6spNnn3FaU2T8uFpXwF7APAg&s",
                      fit: BoxFit.cover,),
                  ),
                ),
                Positioned(
                    bottom: 10,
                    left: 0,
                    right: 0,
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(20),
                        bottomLeft: Radius.circular(20),
                      ),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Text("     Amazing View!",
                        style: TextStyle(color: Colors.white,),
                      ),
                    )
                )
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "   Likes: $counter",
                  textAlign: TextAlign.start,
                  style: TextStyle(fontSize: 20,),
                ),
                Container(
                  width: 330,
                ),
                IconButton(onPressed: () {
                  setState(() {
                    counter++;
                  });
                },
                   icon: Icon(Icons.thumb_up),
                ),
                Text("Like      "),
              ],
            ),
          ],
        ),
      ),
    );
  }
}