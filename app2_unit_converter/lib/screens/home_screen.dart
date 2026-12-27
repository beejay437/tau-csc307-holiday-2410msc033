import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'cgpa_tab.dart';
import 'converter_tab.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    const tabStyle = TextStyle(
      fontFamily: AppText.display,
      fontSize: 22,
      fontWeight: FontWeight.w700,
    );

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 68,
          title: Text(
            'Unit & CGPA',
            style: TextStyle(
              fontFamily: AppText.display,
              fontSize: 30,
              fontWeight: FontWeight.w700,
              color: p.ink,
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(2),
            child: Container(height: 2, color: p.ink),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 640),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: p.ink, width: 1.5),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(2.5),
                        child: TabBar(
                          indicatorSize: TabBarIndicatorSize.tab,
                          indicator: BoxDecoration(color: p.accent),
                          dividerColor: Colors.transparent,
                          labelColor: p.onAccent,
                          unselectedLabelColor: p.ink,
                          labelStyle: tabStyle,
                          unselectedLabelStyle: tabStyle,
                          tabs: const [
                            Tab(text: 'Convert'),
                            Tab(text: 'CGPA'),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const Expanded(
                child: TabBarView(children: [ConverterTab(), CgpaTab()]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
