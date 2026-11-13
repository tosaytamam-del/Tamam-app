import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const Color darkBlue = Color(0xFF0B1B3A);
const Color lightBlue1 = Color(0xFF5B9BD5);
const Color lightBlue2 = Color(0xFF8EC1EE);

const BoxDecoration fabricBackground = BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [lightBlue1, lightBlue2, lightBlue1],
  ),
);

const BoxDecoration navyBackground = BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF050E24),
      Color(0xFF0B1B3A),
      Color(0xFF14284F),
    ],
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StartPage(),
    );
  }
}

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تمام', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: darkBlue,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0B1B3A),
              Color(0xFF14284F),
              Color(0xFF0B1B3A),
            ],
          ),
        ),
        child: Center(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: darkBlue,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MainPage()),
              );
            },
            child: const Text('اضغط هنا'),
          ),
        ),
      ),
    );
  }
}
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 3;

  final List<String> titles = ['Account', 'Tamam Pay', 'Order', 'Home'];

  final List<String> circleLabels = [
    'الخدمات الحرفية والمهنية العامة',
    'القطاع الطبي والصحي',
    'القطاع القانوني والقضائي',
    'القطاع الهندسي والفني والاستشاري',
    'القطاع المحاسبة والمالية والأعمال',
    'القطاع الإبداعي والإعلامي والفني',
  ];

  Widget buildCircle(int index) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SectorPage(title: circleLabels[index]),
            ),
          );
        },
        child: Column(
          children: [
            Container(
              width: 78,
              height: 78,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.85),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              circleLabels[index],
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildHome() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 8),
          const Text(
            'تمّام',
            style: TextStyle(
              color: Color(0xFF2F6FD0),
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'What service?',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDEDED),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.calendar_today, size: 16),
                        SizedBox(width: 6),
                        Text(
                          'Later',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildCircle(0),
              buildCircle(1),
              buildCircle(2),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildCircle(3),
              buildCircle(4),
              buildCircle(5),
            ],
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget buildAppBar() {
    if (selectedIndex == 3) {
      return AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            children: const [
              Icon(Icons.lightbulb, color: Color(0xFF2E9CCA), size: 32),
              SizedBox(width: 8),
              Text(
                'تمام',
                style: TextStyle(
                  color: darkBlue,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        centerTitle: false,
      );
    }
    return AppBar(
      title: Text(
        titles[selectedIndex],
        style: const TextStyle(color: Colors.white),
      ),
      centerTitle: true,
      backgroundColor: darkBlue,
    );
  }

  Widget buildFloatingBar() {
    const List<IconData> icons = [
      Icons.person,
      Icons.account_balance_wallet,
      Icons.shopping_bag,
      Icons.home,
    ];
    const List<String> labels = ['Account', 'Tamam Pay', 'Order', 'Home'];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: darkBlue,
            borderRadius: BorderRadius.circular(40),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: List.generate(4, (i) {
              final bool selected = selectedIndex == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => selectedIndex = i),
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 2,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0xFF24407A)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          icons[i],
                          size: 22,
                          color: selected ? Colors.white : Colors.white54,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          labels[i],
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight:
                                selected ? FontWeight.bold : FontWeight.normal,
                            color: selected ? Colors.white : Colors.white54,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        extendBody: true,
        appBar: buildAppBar(),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: selectedIndex == 3 ? navyBackground : fabricBackground,
          child: selectedIndex == 3
              ? buildHome()
              : Center(
                  child: Text(
                    titles[selectedIndex],
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
        ),
        bottomNavigationBar: buildFloatingBar(),
      ),
    );
  }
}
class SectorPage extends StatefulWidget {
  final String title;

  const SectorPage({super.key, required this.title});

  @override
  State<SectorPage> createState() => _SectorPageState();
}

class _SectorPageState extends State<SectorPage> {
  bool constructionOpen = false;

  static const List<String> craftSectors = [
    'قطاع التشييد والبناء والتشطيبات المعمارية',
    'قطاع التركيبات والصيانة الكهروميكانيكية',
    'الحرف اليدوية الدقيقة والصناعات التراثية',
    'قطاع صيانة وسائل النقل والمركبات',
    'الخدمات الشخصية والمهنية الميدانية',
  ];

  static const List<String> constructionSubs = [
    'البناء والإنشاءات الهيكلية',
    'التأسيس والتمديدات الكهروميكانيكية',
    'المحارة والقصارة',
    'التشطيبات والديكورات المعمارية',
  ];

  Widget buildMainTile(String name, VoidCallback? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 70,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: Color(0xFFE0E6F0)),
          ),
        ),
        child: Text(
          name,
          textAlign: TextAlign.right,
          style: const TextStyle(
            color: Color(0xFF2F6FD0),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget buildSubTile(String name) {
    return Container(
      width: double.infinity,
      height: 70,
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: darkBlue,
        border: Border(
          bottom: BorderSide(color: Color(0xFF24407A)),
        ),
      ),
      child: Text(
        name,
        textAlign: TextAlign.right,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget buildCraftList() {
    return SingleChildScrollView(
      child: Column(
        children: [
          buildMainTile(
            craftSectors[0],
            () => setState(() => constructionOpen = !constructionOpen),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: constructionOpen
                ? Column(
                    children: constructionSubs
                        .map((name) => buildSubTile(name))
                        .toList(),
                  )
                : const SizedBox(width: double.infinity, height: 0),
          ),
          buildMainTile(craftSectors[1], null),
          buildMainTile(craftSectors[2], null),
          buildMainTile(craftSectors[3], null),
          buildMainTile(craftSectors[4], null),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isCraft = widget.title == 'الخدمات الحرفية والمهنية العامة';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.title,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          centerTitle: true,
          backgroundColor: darkBlue,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: isCraft
              ? buildCraftList()
              : Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      widget.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
