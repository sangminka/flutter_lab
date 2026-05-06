import 'package:flutter/material.dart';

// SliverAppbar + SliverList
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              pinned: true,
              snap: false,
              floating: false,
              expandedHeight: 250,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  "sliver appbar",
                  style: TextStyle(color: Colors.black, fontSize: 18),
                ),
                background: Container(color: Colors.amber),
                centerTitle: false,
                titlePadding: EdgeInsetsDirectional.only(
                  start: 16,
                  bottom: 16,
                ),
                collapseMode: CollapseMode.parallax,
              ),
            ),
            SliverPersistentHeader(delegate: MyHeader(), pinned: true),
            SliverToBoxAdapter(
              child: Container(
                height: 300,
                color: Colors.red,
              ),
            ),
            SliverFillViewport(
              delegate: SliverChildBuilderDelegate(
                childCount: 5,
                (context, index) {
                  return Container(
                    height: 50,
                    color: Colors.yellow[100 * (index % 9)],
                    child: Text("$index"),
                  );
                },
              ),
            ),
          ];
        },
        body: CustomScrollView(
          slivers: [
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Container(
                    height: 50,
                    color: Colors.lightBlue[100 * (index % 9)],
                    child: Text("$index"),
                  );
                },
                childCount: 30,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyHeader extends SliverPersistentHeaderDelegate {
  /// 이 위젯은 헤더가 보이는 Sliver 콘텐츠의 일부일 때 빌드됩니다.
  /// `shrinkOffset`: 0.0부터 `maxExtent` 사이의 값으로, 헤더가 화면 밖으로 얼마나 스크롤되었는지 나타냅니다.
  /// `overlapsContent`: 헤더가 다른 콘텐츠(예: 플로팅 앱바)와 겹쳐 있으면 true입니다.
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      height: 200, // maxExtent와 동일해야한다.
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text("Persistence Header"),
          Icon(Icons.access_time_filled_rounded),
        ],
      ),
    );
  }

  /// 헤더가 가질 수 있는 최대 높이입니다. 일반적으로 헤더가 완전히 확장되었을 때의 높이입니다.
  @override
  double get maxExtent => 200;

  /// 헤더가 가질 수 있는 최소 높이입니다. 일반적으로 헤더가 완전히 축소되었을 때의 높이입니다.
  @override
  double get minExtent => 50;

  /// 헤더를 다시 빌드해야 하는지 결정합니다.
  /// 구성이 변경되었을 때만 다시 빌드하는 것이 좋습니다.
  /// 이 구현에서는 이전 delegate가 같은 타입이 아니거나 최대/최소 높이가 변경되었을 때 다시 빌드합니다.
  @override
  bool shouldRebuild(covariant MyHeader oldDelegate) {
    return false;
  }
}
