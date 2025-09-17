import 'package:flutter/material.dart';

import '../models/post_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Icon(Icons.camera_alt),
        title: Text("FlutterLelo"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.send)),
          IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
        ],
      ),
      backgroundColor: Colors.grey,
      body: Column(
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(color: Colors.white),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final currentIndex = posts[index];
                return Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(4),
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade600,
                        shape: BoxShape.circle,
                      ),
                      child: CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(currentIndex.userImage),
                      ),
                    ),
                    Text(currentIndex.username),
                  ],
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final postIndex = posts[index];
                return Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(postIndex.userImage),
                        ),
                        title: Text(postIndex.username),
                        subtitle: Text(postIndex.timeAgo),
                        trailing: Icon(Icons.more_horiz),
                      ),
                      Container(
                        margin: EdgeInsets.all(15),
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(postIndex.postImage),
                            fit: BoxFit.cover,
                          ),
                          color: Colors.grey,
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                          boxShadow: [
                            BoxShadow(offset: Offset(0.1, 0.1), blurRadius: 2),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Icon(
                                  Icons.favorite,
                                  color: Colors.red,
                                  size: 30,
                                ),
                                SizedBox(width: 10),
                                Icon(
                                  Icons.message,
                                  color: Colors.grey,
                                  size: 30,
                                ),
                                SizedBox(width: 10),
                                Icon(Icons.send, color: Colors.grey, size: 30),
                              ],
                            ),
                            Icon(Icons.settings, color: Colors.grey, size: 30),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
