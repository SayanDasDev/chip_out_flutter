import 'package:chip_out/data/notifiers.dart';
import 'package:chip_out/views/pages/home_page.dart';
import 'package:chip_out/views/pages/profile_page.dart';
import 'package:chip_out/views/widgets/navbar_widget.dart';
import 'package:flutter/material.dart';

List<Widget> pages = [HomePage(), ProfilePage()];

class WidgetTree extends StatefulWidget {
  WidgetTree({Key? key}) : super(key: key);

  @override
  _WidgetTreeState createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Chip Out"),
          leading: Icon(Icons.login),
          actions: [Text("Log in")],
          backgroundColor: Colors.lime.shade900,
        ),
        body: ValueListenableBuilder(
          valueListenable: selectedPageNotifier,
          builder: (context, selectedPage, child) {
            return pages.elementAt(selectedPage);
          },
        ),
        bottomNavigationBar: NavbarWidget(),
        floatingActionButton: ValueListenableBuilder(
          valueListenable: isDarkModeNotifier,
          builder: (context, isDark, child) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 12,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    isDarkModeNotifier.value = !isDark;
                  },
                  child: Icon(isDark ? Icons.sunny : Icons.dark_mode),
                ),
              ],
            );
          },
        ),
        drawer: SafeArea(
          child: Drawer(
            child: Column(
              children: [
                DrawerHeader(child: Text("Header")),
                ListTile(title: Text("Something"), leading: Icon(Icons.star)),
              ],
            ),
          ),
        ),
      ),
    );
    ;
  }
}
