import 'package:flutter/material.dart';
void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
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
        // hint for the to do task:Considering creating the different for different tabs
          for(final tab in tabs)
          ListView.builder(
            itemCount: tabs.length,
            itemBuilder: (BuildContext context, int index) {
              if (tabs.indexOf(tab) == 0){
                return Center(
                  child: Card(
                    color: Colors.blueAccent,
                    child: SizedBox(
                      width: 500,
                      height: 500,
                      child: Center(
                        child: Text(tab),
                      ),
                    ),
                  ),
                );
              } else if (tabs.indexOf(tab) == 1){
                return Center(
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
                );
              }
            }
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