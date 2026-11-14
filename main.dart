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
    int selectedFilter = 0;

  final List<String> titles = ['Account', 'Tamam Pay', 'History', 'Home'];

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
      Widget buildAccount() {
    Widget infoBox(String label, String value) {
      return Expanded(
        child: Container(
          height: 90,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                value,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
    }

    Widget actionBox(IconData icon, String label) {
      return Expanded(
        child: Container(
          height: 90,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 28),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 100),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                height: 230,
                width: double.infinity,
                color: Colors.white.withOpacity(0.18),
              ),
              Positioned(
                top: 150,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 160,
                      width: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF24407A),
                        border: Border.all(color: Colors.white, width: 4),
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 80,
                        color: Colors.white70,
                      ),
                    ),
                    Positioned(
                      bottom: -19,
                      right: 20,
                      child: GestureDetector(
                        onTap: () {},
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF2F6FD0),
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(
                            Icons.edit,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 100),
          const Text(
            'سيد',
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Row(
                  children: [
                    infoBox('العمر', '25 سنة'),
                    const SizedBox(width: 10),
                    infoBox('النوع', 'ذكر'),
                    const SizedBox(width: 10),
                    infoBox('اسم العائلة', 'موسى'),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  height: 90,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'الوظيفة',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'المؤسس والرئيس التنفيذي لخدمات تمام',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    actionBox(Icons.settings, 'إعدادات الحساب'),
                    const SizedBox(width: 10),
                    actionBox(Icons.credit_card, 'طرق الدفع'),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    actionBox(Icons.logout, 'تسجيل الخروج'),
                    const SizedBox(width: 10),
                    actionBox(Icons.support_agent, 'الدعم والمساعدة'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget buildPay() {
    Widget quickCircle({bool plus = false}) {
      return Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.15),
          border: Border.all(color: Colors.white54, width: 1.5),
        ),
        child: plus
            ? const Icon(Icons.add, color: Colors.white)
            : null,
      );
    }

    Widget emptyRow() {
      return Container(
        height: 64,
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
      );
    }

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF24407A),
                  ),
                  child: const Icon(Icons.person, color: Colors.white70),
                ),
                const SizedBox(width: 10),
                const Text(
                  'أهلا بك، سيد',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.notifications_none,
                  color: Colors.white,
                  size: 28,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'رصيدك الحالي',
                    style: TextStyle(color: Colors.black54, fontSize: 14),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '10,000.50 ج.م.',
                    style: TextStyle(
                      color: darkBlue,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            color: darkBlue,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'إضافة رصيد',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            color: const Color(0xFFD6E6FA),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.swap_horiz,
                                color: darkBlue,
                                size: 20,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'تحويل',
                                style: TextStyle(
                                  color: darkBlue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'تحويل سريع',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                quickCircle(),
                quickCircle(),
                quickCircle(),
                quickCircle(),
                quickCircle(plus: true),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'المعاملات الأخيرة',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'عرض الكل',
                  style: TextStyle(color: Color(0xFF8EC1EE), fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 12),
            emptyRow(),
            emptyRow(),
            emptyRow(),
          ],
        ),
      ),
    );
  }
      String toArabicDigits(String input) {
    const western = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const eastern = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    String result = input;
    for (int i = 0; i < 10; i++) {
      result = result.replaceAll(western[i], eastern[i]);
    }
    return result;
  }

  Widget buildHistory() {
    Widget filterChip(String label, int index) {
      final bool selected = selectedFilter == index;
      return GestureDetector(
        onTap: () => setState(() => selectedFilter = index),
        child: Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: selected ? const Color(0xFF2F6FD0) : Colors.transparent,
            border: Border.all(
              color: selected ? const Color(0xFF2F6FD0) : Colors.white54,
              width: 1.5,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: selected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ),
      );
    }

    Widget historyItem(String amount, Color amountColor) {
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF2F6FD0),
              ),
              child: const Icon(Icons.bolt, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'الخدمات الكهربائية (الكهرباء المنزلية والتجارية)',
                    style: TextStyle(
                      color: darkBlue,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '1:41 ص',
                    style: TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              amount,
              style: TextStyle(
                color: amountColor,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    }

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'السجل',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                filterChip('الكل', 0),
                const SizedBox(width: 10),
                filterChip(toArabicDigits('خدمة 1'), 1),
                const SizedBox(width: 10),
                filterChip(toArabicDigits('خدمة 2'), 2),
              ],
            ),
            const SizedBox(height: 22),
            Text(
              toArabicDigits('14 نوفمبر 2026'),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            historyItem('دفع نقدا', darkBlue),
            historyItem('+50 ج.م.', Colors.green),
          ],
        ),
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
      Icons.history,
      Icons.home,
    ];
    const List<String> labels = ['Account', 'Tamam Pay', 'History', 'Home'];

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
                                appBar: (selectedIndex == 0 ||
                selectedIndex == 1 ||
                selectedIndex == 2)
            ? null
            : buildAppBar(),
        body: Container(
          width: double.infinity,
          height: double.infinity,
                                       decoration: (selectedIndex == 3 ||
                  selectedIndex == 0 ||
                  selectedIndex == 1 ||
                  selectedIndex == 2)
              ? navyBackground
              : fabricBackground, 
                                       child: selectedIndex == 3
              ? buildHome()
              : selectedIndex == 0
                  ? buildAccount()
                  : selectedIndex == 1
                      ? buildPay()
                      : selectedIndex == 2
                          ? buildHistory()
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
  int openSector = -1;
  int openSub = -1;
  int openThird = -1;

  static const Color marineBlue = Color(0xFF1F5F8B);
  static const Color lightMarine = Color(0xFF3F8FC2);

  static const List<String> craftSectors = [
    'قطاع التشييد والبناء والتشطيبات المعمارية',
    'قطاع التركيبات والصيانة الكهروميكانيكية',
    'الحرف اليدوية الدقيقة والصناعات التراثية',
    'قطاع صيانة وسائل النقل والمركبات',
    'الخدمات الشخصية والمهنية الميدانية',
  ];

  static const List<List<String>> subLevel = [
    [
      'البناء والإنشاءات الهيكلية',
      'التأسيس والتمديدات الكهروميكانيكية',
      'المحارة والقصارة',
      'التشطيبات والديكورات المعمارية',
    ],
    [
      'الخدمات الكهربائية',
      'أنظمة التبريد والتكييف والتهوية',
      'الأنظمة الهيدروليكية والسباكة وضغط السوائل',
      'صيانة الأجهزة المنزلية والمعدات الميكانيكية',
    ],
    [
      'صناعة المجوهرات والحلي اليدوية',
      'النجارة الفنية والزخرفية (الأويما)',
      'الصناعات المعدنية النحاسية والزخرفية',
      'صناعة الجلود الطبيعية والحرف الجلدية',
      'الفنون التراثية والنسيجية والخزفية',
    ],
        [
      'صيانة السيارات الميكانيكية والبرمجة',
      'السمكرة والدوكو وتجديد المظهر',
      'صيانة المركبات الثقيلة والمعدات',
      'صيانة وسائل النقل الخفيفة والتخصصية',
    ],
    [
      'خدمات الخياطة والأزياء',
      'خدمات الحدادة والديكورات المعدنية',
      'خدمات الأقفال والتأمين الميداني',
      'خدمات اللياقة والتغذية المستقلة',
      'التجميل والعناية الشخصية المستقلة',
    ],
  ];

  static const List<List<List<String>>> thirdLevel = [
    [
      [
        'المقاول العام ومقاول البناء',
        'البنّاء المعلّم',
        'الحداد المسلّح',
        'النجار المسلّح',
        'فني الخرسانات',
      ],
      [
        'فني السباكة الصحية (التأسيس)',
        'فني الكهرباء (التأسيس)',
      ],
      [
        'المحار',
      ],
      [
        'فني السيراميك والبورسلين والرخام',
        'فني الجبس',
        'النقاش',
        'النجار المعماري',
        'فني الألومتال والزجاج',
      ],
    ],
    [
      [
        'الكهرباء المنزلية والتجارية',
        'الكهرباء الصناعية وقوة التيار',
      ],
      [
        'الأنظمة المنزلية والتجارية الصغيرة',
        'الأنظمة المركزية والصناعية',
      ],
      [
        'السباكة والمياه المنزلية',
        'الشبكات الصناعية وتطبيقات الضغط',
      ],
      [
        'الأجهزة المنزلية الذكية والثقيلة',
        'المعدات الميكانيكية',
      ],
    ],
    [
      [
        'صياغة الذهب والفضة التقليدي',
        'تطعيم المعادن والأحجار الكريمة',
      ],
      [
        'فنون الأويما والنحت على الخشب',
        'التطعيم بالصدف والنحاس',
      ],
      [
        'النحاسيات والمطرقات',
        'صناعة الفوانيس والتحف المعدنية',
      ],
      [
        'الجلود المدبوغة يدويا',
        'النقش والضغط على الجلود',
      ],
      [
        'السجاد اليدوي والكليم',
        'الفخار والزخرفة التقليدية',
        'الزجاج المعشق باليد',
      ],
    ],
        [
      [
        'ميكانيك المحركات والدوافع',
        'الكهرباء والإلكترونيات الحيوية',
      ],
      [],
      [
        'الشاحنات والحافلات (النقل الثقيل)',
        'معدات البناء والمقاولات',
      ],
      [],
    ],
    [
      [],
      [],
      [],
      [],
      [],
    ],
  ];

  static const Map<String, List<String>> fourthLevel = {
    '1-0-0': [
      'التأسيس والتوصيل',
      'تركيب أجهزة الحماية',
      'أنظمة الإضاءة الحديثة',
    ],
    '1-0-1': [
      'لوحات التحكم الآلي',
      'المحركات والمولدات',
      'أنظمة الطوارئ والحماية',
    ],
  };
  Widget buildTile({
    required String name,
    required Color color,
    required Color textColor,
    required Color borderColor,
    required double fontSize,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 70,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: color,
          border: Border(bottom: BorderSide(color: borderColor)),
        ),
        child: Text(
          name,
          textAlign: TextAlign.right,
          style: TextStyle(
            color: textColor,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget buildMainTile(String name, VoidCallback? onTap) {
    return buildTile(
      name: name,
      color: Colors.white,
      textColor: const Color(0xFF2F6FD0),
      borderColor: const Color(0xFFE0E6F0),
      fontSize: 18,
      onTap: onTap,
    );
  }

  Widget buildSubTile(String name, VoidCallback? onTap) {
    return buildTile(
      name: name,
      color: darkBlue,
      textColor: Colors.white,
      borderColor: const Color(0xFF24407A),
      fontSize: 17,
      onTap: onTap,
    );
  }

  Widget buildThirdTile(String name, VoidCallback? onTap) {
    return buildTile(
      name: name,
      color: marineBlue,
      textColor: Colors.white,
      borderColor: const Color(0xFF3A7CA8),
      fontSize: 16,
      onTap: onTap,
    );
  }

  Widget buildFourthTile(String name) {
    return buildTile(
      name: name,
      color: lightMarine,
      textColor: Colors.white,
      borderColor: const Color(0xFF6BADD6),
      fontSize: 15,
    );
  }

  Widget buildAnimated(bool open, Widget child) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      alignment: Alignment.topCenter,
      child: open
          ? child
          : const SizedBox(width: double.infinity, height: 0),
    );
  }

  Widget buildThirds(int sector, int sub) {
    final List<Widget> items = [];
    final List<String> thirds = thirdLevel[sector][sub];
    for (int t = 0; t < thirds.length; t++) {
      final String key = '$sector-$sub-$t';
      final List<String>? fourths = fourthLevel[key];
      items.add(
        buildThirdTile(
          thirds[t],
          fourths == null
              ? null
              : () => setState(() => openThird = (openThird == t) ? -1 : t),
        ),
      );
      if (fourths != null) {
        items.add(
          buildAnimated(
            openThird == t,
            Column(
              children: fourths.map((n) => buildFourthTile(n)).toList(),
            ),
          ),
        );
      }
    }
    return Column(children: items);
  }

  Widget buildSubs(int sector) {
    final List<Widget> items = [];
    for (int i = 0; i < subLevel[sector].length; i++) {
      items.add(
        buildSubTile(
          subLevel[sector][i],
          () => setState(() {
            openSub = (openSub == i) ? -1 : i;
            openThird = -1;
          }),
        ),
      );
      items.add(
        buildAnimated(
          openSub == i,
          buildThirds(sector, i),
        ),
      );
    }
    return Column(children: items);
  }

  Widget buildCraftList() {
    final List<Widget> items = [];
    for (int s = 0; s < craftSectors.length; s++) {
      items.add(
        buildMainTile(
          craftSectors[s],
          subLevel[s].isEmpty
              ? null
              : () => setState(() {
                    openSector = (openSector == s) ? -1 : s;
                    openSub = -1;
                    openThird = -1;
                  }),
        ),
      );
      items.add(
        buildAnimated(
          openSector == s,
          buildSubs(s),
        ),
      );
    }
    return SingleChildScrollView(child: Column(children: items));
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
                        fontSize: 18,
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
