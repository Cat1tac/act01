import 'package:flutter/material.dart';
void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 4,
        child: _TabsNonScrollableDemo(),
      ),
    );
  }
}

class _TabsNonScrollableDemo extends StatefulWidget {
  @override
  __TabsNonScrollableDemoState createState() =>
  __TabsNonScrollableDemoState();
}

class __TabsNonScrollableDemoState extends State<_TabsNonScrollableDemo>
  with SingleTickerProviderStateMixin, RestorationMixin {
    late TabController _tabController;
    final RestorableInt tabIndex = RestorableInt(0);
    @override
    String get restorationId => 'tab_non_scrollable_demo';
    @override
    void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
      registerForRestoration(tabIndex, 'tab_index');
      _tabController.index = tabIndex.value;
    }
    @override
    void initState() {
    super.initState();
    _tabController = TabController(
      initialIndex: 0,
      length: 4,
      vsync: this,
    );
    _tabController.addListener(() {
      setState(() {
        tabIndex.value = _tabController.index;
      });
    });
  }
  @override
  void dispose() {
    _tabController.dispose();
    tabIndex.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
  // For the To do task hint: consider defining the widget and name of the tabs here
    final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Tabs Demo',
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          tabs: [
            for (final tab in tabs) Tab(text: tab),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Center(
            child: Card(
              color: const Color.fromARGB(255, 176, 182, 194),
              child: SizedBox(
                width: 500,
                height: 500,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.arrow_circle_down, size: 50, color: Colors.red),
                      Icon(Icons.arrow_circle_left, size: 50, color: Colors.orange),
                      Icon(Icons.arrow_circle_up, size: 50, color: Colors.yellow),
                      Icon(Icons.arrow_circle_right, size: 50, color: Colors.green),
                      Icon(Icons.circle_outlined, size: 50, color: Colors.blue),
                      Icon(Icons.circle, size: 50, color: Colors.indigo),
                      Icon(Icons.alarm, size: 50, color: Colors.purple),
                    ]
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(0)
                ),
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text("Alert Dialog Box"),
                    content: const Text("I told you not to click me..."),
                    actions: <Widget>[
                      TextButton(
                        onPressed: () {
                          Navigator.of(ctx).pop();
                        },
                        child: const Text("okay"),
                      ),
                    ],
                  ),
                );
              },
              child: const Text("You should NOT click on me",),
            ),
          ),
          Center(
            child: Column(
              spacing: 10.0,
              children: [
                Image.network(
                  'https://images.immediate.co.uk/production/volatile/sites/3/2023/03/goku-dragon-ball-guru-824x490-11b2006-e1697471244240.jpg?quality=90&webp=true&resize=600,400',
                  width: 600,
                  height: 300,
                ),
                SizedBox(
                  width: 400,
                  child: TextField(
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(10),
                      hintText: "How does this image make you feel?",
                      border:OutlineInputBorder(
                        borderSide: BorderSide(
                          color:Colors.black,
                        )
                      )
                    ),
                  )
                )
              ],
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            itemCount: 4,
            itemBuilder: (context, index) {
              return ListTile(
                leading: Icon(Icons.add_circle_sharp, color: Colors.indigo),
                title: Text('Rectangle ${index + 1}'),
                subtitle: Text('Description for item ${index + 1}'),
                trailing: Icon(Icons.arrow_forward_ios),
                hoverColor: Colors.orangeAccent,
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding (
          padding: EdgeInsets .symmetric(
            horizontal: 16.0, vertical: 12.0
          ),
          child: Row(
            children: [
              Icon(Icons.home, color:Colors.blueAccent),
              SizedBox(width: 12),
              Text (
                'Bottom App Bar',
                style : TextStyle (fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}