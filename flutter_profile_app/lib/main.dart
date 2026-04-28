import 'package:flutter/material.dart';

/// Flutter code sample for [TabBar].

void main() => runApp(TabBarApp());

class TabBarApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TabBarExample(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TabBarExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(backgroundColor: Colors.blue),
      appBar: _Profile_Appbar(),
      body: Column(
        children: [
          Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  SizedBox(
                    width: 100,
                    height: 100,
                    child: CircleAvatar(
                      backgroundImage: AssetImage("assets/avatar.png"),
                    ),
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "getinteher",
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "프로그래머/작가/강사",
                        style: TextStyle(fontSize: 20),
                      ),
                      Text(
                        "데어프로그레밍",
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: _profile_count()),
                  _buildLine(),
                  Expanded(child: _profile_count()),
                  _buildLine(),
                  Expanded(child: _profile_count()),
                ],
              ),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          print("버튼 클릭됨");
                        },
                        child: Container(
                          alignment: Alignment.center,
                          width: 150,
                          height: 45,
                          child: Text(
                            "Floow",
                            style: TextStyle(color: Colors.white),
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 40),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          print("버튼 클릭됨");
                        },
                        child: Container(
                          alignment: Alignment.center,
                          width: 150,
                          height: 45,
                          child: Text(
                            "message",
                            style: TextStyle(color: Colors.black),
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Expanded(
            child: DefaultTabController(
              length: 2,
              initialIndex: 0,
              child: Column(
                children: [
                  TabBar(
                    tabs: [
                      Tab(icon: Icon(Icons.car_crash)),
                      Tab(icon: Icon(Icons.car_repair)),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        Container(
                          color: Colors.red,
                        ),
                        GridView.builder(
                          itemCount: 15,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                              ),
                          itemBuilder: (context, index) {
                            return Image.network(
                              "https://picsum.photos/id/${index + 1}/200/200",
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  AppBar _Profile_Appbar() {
    return AppBar(
      leading: Icon(Icons.arrow_back_ios),
      actions: [
        Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
            );
          },
        ),
      ],
      title: Center(
        child: Text('Profile'),
      ),
    );
  }
}

class _profile_count extends StatelessWidget {
  const _profile_count({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "50",
          style: TextStyle(fontSize: 15),
        ),
        SizedBox(height: 2),
        Text(
          "Post",
          style: TextStyle(fontSize: 15),
        ),
      ],
    );
  }
}

class _buildLine extends StatelessWidget {
  const _buildLine({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 2,
      height: 60,
      color: Colors.blue,
    );
  }
}
