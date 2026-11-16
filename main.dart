import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

const Color darkBlue = Color(0xFF0B1B3A);
const Color lightBlue1 = Color(0xFF5B9BD5);
const Color lightBlue2 = Color(0xFF8EC1EE);
const Color accentBlue = Color(0xFF2F6FD0);
const Color midNavy = Color(0xFF24407A);

// دالة مساعدة بدل withOpacity القديمة
Color whiteAlpha(double alpha) => Colors.white.withValues(alpha: alpha);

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
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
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
  int selectedIndex = 4;
  int selectedFilter = 0;

  // عناوين الصفحات بالعربي
    final List<String> titles = ['الحساب', 'تمام باي', 'السجل', 'الشركات', 'الرئيسية'];

  final List<String> circleLabels = [
    'الخدمات الحرفية والمهنية العامة',
    'القطاع الطبي والصحي',
    'القطاع القانوني والقضائي',
    'القطاع الهندسي والفني والاستشاري',
    'القطاع المحاسبة والمالية والأعمال',
    'القطاع الإبداعي والإعلامي والفني',
  ];

    final List<IconData> circleIcons = [
    Icons.handyman,
    Icons.medical_services,
    Icons.gavel,
    Icons.architecture,
    Icons.calculate,
    Icons.palette,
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
                color: whiteAlpha(0.85),
              ),
              child: Icon(circleIcons[index], size: 38, color: darkBlue),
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
      // الـ padding السفلي ١١٠ عشان الشريط العائم ما يغطيش المحتوى
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
      child: Column(
        children: [
          const SizedBox(height: 8),
          const Text(
  'تمام',
  style: TextStyle(
    color: lightBlue2,
    fontSize: 40,
    fontWeight: FontWeight.bold,
  ),
),
          const SizedBox(height: 12),
          Directionality(
            textDirection: TextDirection.rtl,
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
                        hintText: 'أي خدمة تحتاج؟',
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
                    child: const Row(
                      children: [
                        Icon(Icons.calendar_today, size: 16),
                        SizedBox(width: 6),
                        Text(
                          'لاحقاً',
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
            color: whiteAlpha(0.15),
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
            color: whiteAlpha(0.15),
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
      padding: const EdgeInsets.only(bottom: 110),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                height: 230,
                width: double.infinity,
                color: whiteAlpha(0.18),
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
                        color: midNavy,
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
                            color: accentBlue,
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
                    color: whiteAlpha(0.15),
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
          color: whiteAlpha(0.15),
          border: Border.all(color: Colors.white54, width: 1.5),
        ),
        child: plus ? const Icon(Icons.add, color: Colors.white) : null,
      );
    }

    Widget emptyRow() {
      return Container(
        height: 64,
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: whiteAlpha(0.15),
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
                    color: midNavy,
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
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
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
                  style: TextStyle(color: lightBlue2, fontSize: 14),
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
            color: selected ? accentBlue : Colors.transparent,
            border: Border.all(
              color: selected ? accentBlue : Colors.white54,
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
                color: accentBlue,
              ),
              child: const Icon(Icons.bolt, color: Colors.white),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                filterChip('خدمة ١', 1),
                const SizedBox(width: 10),
                filterChip('خدمة ٢', 2),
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
      Widget buildCompanies() {
    return const CompaniesView();
  }
    PreferredSizeWidget buildAppBar() {
    if (selectedIndex == 4) {
      return AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Row(
          children: [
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
      Icons.business,
      Icons.home,
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 6),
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
            children: List.generate(5, (i) {
              final bool selected = selectedIndex == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => selectedIndex = i),
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 1,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? midNavy : Colors.transparent,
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
                          titles[i],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 9,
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

    Widget buildBody() {
    switch (selectedIndex) {
      case 0:
        return buildAccount();
      case 1:
        return buildPay();
      case 2:
        return buildHistory();
      case 3:
        return buildCompanies();
      default:
        return buildHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    // الصفحات ٠ و١ و٢ ليها عنوان داخلي، فمفيش AppBar فوق
    final bool hideAppBar = selectedIndex != 4;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        extendBody: true,
        appBar: hideAppBar ? null : buildAppBar(),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: buildBody(),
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
  // مفتاح العنصر الثالث المفتوح بالشكل 'قطاع-فرعي-ثالث' أو فاضي
  String openThirdKey = '';
    // المفتاح المسؤول عن النافذة المفتوحة حالياً، فاضي يعني مفيش نافذة
  String infoOpenKey = '';
  OverlayEntry? infoEntry;
  final Map<String, GlobalKey> infoKeys = {};

      static const Map<String, String> infoTexts = {
    '0-0-0':
        'المسؤول عن إدارة الموقع وتنفيذ الهيكل الخرساني بالكامل وفقاً للرسومات الهندسية',
    '0-0-1':
        'المتخصص في بناء الطوب (الحجر والطوب الأحمر أو الطوب الطفلي) وإقامة الجدران والحوائط بدقة وميزان سليم',
    '0-0-2':
        'المتخصص في تقطيع وتشكيل وربط أسياخ الحديد (التسليح للأسقف والأعمدة والقواعد الخرسانية)',
    '0-0-3':
        'المسؤول عن تفصيل وتركيب الشدات الخشبية أو المعدنية (الفرم التي يصب فيها الخرسانة)',
    '0-0-4':
        'المقاول الفرعي المسؤول عن إدارة أعمال صب الخرسانات الجاهزة واستخدام الهزازات لضمان جودة ومتانة الخرسانة',
    '0-1-0':
        'تمديد مواسير الصرف الصحي وتغذية المياه وخطوط الطرد داخل الحوائط والأرضيات قبل المحارة',
    '0-1-1':
        'تكسير وتمديد خراطيم الكهرباء (البواطات وعلب الماجيك) وخطوط الأحمال الرئيسية داخل الجدران والأسقف',
    '0-2-0':
        'المتخصص في فرد طبقة المونة الإسمنتية على الجدران والأسقف (بياض التأسيس والبطانة والظهارة) لضبط استواء الحوائط وجعلها جاهزة للدهن أو التركيب',
    '0-3-0':
        'متخصصون في تركيب الأرضيات والحوائط بالمواد اللاصقة أو المونة مع ضبط الميول الهندسية وتقطيع الوزارات والزوايا',
    '0-3-1':
        'تنفيذ الأسقف المعلقة والكورنيش والديكورات المودرن وبيت الستارة باستخدام ألواح الجبس بورد',
    '0-3-2':
        'المتخصص في معجون الحوائط والصنفرة وتطبيق الدهانات الحديثة (زي اللاستيك والكويك والإيبوكسي، أو ورق الجدران والديكورات الإسفنجية والقطيفة)',
    '0-3-3':
        'تركيب الأبواب والشبابيك والحلوق والبركية والأرضيات الخشبية، بالإضافة إلى تركيب المطابخ والدريسينج روم',
    '0-3-4':
        'تفصيل وتركيب أبواب وشبابيك الألمنيوم والواجهات الزجاجية السيكوريت (ومظلات الحماية)',
  };

  void closeInfo() {
    infoEntry?.remove();
    infoEntry = null;
    if (mounted) setState(() => infoOpenKey = '');
  }

  void toggleInfo(String key) {
    if (infoOpenKey == key) {
      closeInfo();
      return;
    }
    closeInfo();
    final GlobalKey iconKey = infoKeys[key]!;
    final RenderBox box =
        iconKey.currentContext!.findRenderObject() as RenderBox;
    final Offset pos = box.localToGlobal(Offset.zero);
    final Size iconSize = box.size;
    final Size screen = MediaQuery.of(context).size;

    const double popupWidth = 250;
    // النافذة تنزل تحت الأيقونة، ومحاذية لحافتها اليسرى
    double left = pos.dx;
    if (left + popupWidth > screen.width - 12) {
      left = screen.width - popupWidth - 12;
    }
    if (left < 12) left = 12;
    final double top = pos.dy + iconSize.height + 8;

    infoEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: closeInfo,
              child: const SizedBox.expand(),
            ),
          ),
          Positioned(
            left: left,
            top: top,
            width: popupWidth,
            child: InfoPopup(text: infoTexts[key] ?? ''),
          ),
        ],
      ),
    );
    Overlay.of(context).insert(infoEntry!);
    setState(() => infoOpenKey = key);
  }

  @override
  void dispose() {
    infoEntry?.remove();
    infoEntry = null;
    super.dispose();
  }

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
      textColor: accentBlue,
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
      borderColor: midNavy,
      fontSize: 17,
      onTap: onTap,
    );
  }

    Widget buildThirdTile(String name, VoidCallback? onTap, {String? infoKey}) {
    Widget? infoButton;
    if (infoKey != null) {
      final GlobalKey iconKey =
          infoKeys.putIfAbsent(infoKey, () => GlobalKey());
      final bool active = infoOpenKey == infoKey;
      infoButton = GestureDetector(
        onTap: () => toggleInfo(infoKey),
        child: AnimatedContainer(
          key: iconKey,
          duration: const Duration(milliseconds: 250),
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? accentBlue : Colors.transparent,
            border: Border.all(
              color: active ? Colors.white : lightBlue2,
              width: 1.6,
            ),
          ),
          child: Icon(
            Icons.question_mark_rounded,
            size: 18,
            color: active ? Colors.white : lightBlue2,
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: const BoxDecoration(
          color: marineBlue,
          border: Border(
            bottom: BorderSide(color: Color(0xFF3A7CA8)),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                name,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (infoButton != null) ...[
              const SizedBox(width: 12),
              infoButton,
            ],
          ],
        ),
      ),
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

      VoidCallback? onTap;
      if (key == '0-0-0') {
        // المقاول العام ومقاول البناء: يفتح شاشة الرادار
        onTap = () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const RadarPage()),
          );
        };
      } else if (fourths != null) {
        onTap = () => setState(
              () => openThirdKey = (openThirdKey == key) ? '' : key,
            );
      }

            items.add(
        buildThirdTile(
          thirds[t],
          onTap,
          infoKey: infoTexts.containsKey(key) ? key : null,
        ),
      );

      if (fourths != null) {
        items.add(
          buildAnimated(
            openThirdKey == key,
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
      // لو مفيش عناصر في المستوى الثالث، العنصر مش قابل للضغط
      final bool hasThirds = thirdLevel[sector][i].isNotEmpty;
      items.add(
        buildSubTile(
          subLevel[sector][i],
          hasThirds
              ? () => setState(() {
                    openSub = (openSub == i) ? -1 : i;
                    openThirdKey = '';
                  })
              : null,
        ),
      );
      if (hasThirds) {
        items.add(
          buildAnimated(
            openSub == i,
            buildThirds(sector, i),
          ),
        );
      }
    }
    return Column(children: items);
  }

  Widget buildCraftList() {
    final List<Widget> items = [];
    for (int s = 0; s < craftSectors.length; s++) {
      // القطاع قابل للضغط فقط لو فيه عنصر فرعي واحد على الأقل فيه محتوى
      final bool hasContent =
          thirdLevel[s].any((list) => list.isNotEmpty);
      items.add(
        buildMainTile(
          craftSectors[s],
          hasContent
              ? () => setState(() {
                    openSector = (openSector == s) ? -1 : s;
                    openSub = -1;
                    openThirdKey = '';
                  })
              : null,
        ),
      );
      if (hasContent) {
        items.add(
          buildAnimated(
            openSector == s,
            buildSubs(s),
          ),
        );
      }
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(children: items),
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

class RadarPage extends StatefulWidget {
  const RadarPage({super.key});

  @override
  State<RadarPage> createState() => _RadarPageState();
}

class _RadarPageState extends State<RadarPage> with TickerProviderStateMixin {
  // تحكم في دوران خط الرادار
  late final AnimationController _sweepController;
  // تحكم في نبض الدواير والنقاط
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _sweepController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
  }

  @override
  void dispose() {
    _sweepController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

    @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: darkBlue,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // الجزء العلوي: ٦٥٪ للرادار
            Expanded(
              flex: 65,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: RepaintBoundary(
                      child: AnimatedBuilder(
                        animation: Listenable.merge(
                          [_sweepController, _pulseController],
                        ),
                        builder: (context, _) {
                          return CustomPaint(
                            painter: RadarPainter(
                              sweep: _sweepController.value,
                              pulse: _pulseController.value,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  // زر الرجوع العايم
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: whiteAlpha(0.18),
                            border: Border.all(
                              color: whiteAlpha(0.45),
                              width: 1.2,
                            ),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // الجزء السفلي: الخانة الزرقاء وتحتها خانتين
            Expanded(
              flex: 35,
              child: Container(
                width: double.infinity,
                color: darkBlue,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: accentBlue,
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: [
                            BoxShadow(
                              color: accentBlue.withValues(alpha: 0.45),
                              blurRadius: 18,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'جاري البحث الآن',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 4),
                            AnimatedBuilder(
                              animation: _pulseController,
                              builder: (context, _) {
                                final double t = _pulseController.value;
                                return Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: List.generate(3, (i) {
                                    final double phase = (t * 3 - i) % 3;
                                    final double alpha =
                                        phase < 1 ? 1.0 : 0.25;
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 1.5,
                                      ),
                                      child: Container(
                                        width: 5,
                                        height: 5,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white
                                              .withValues(alpha: alpha),
                                        ),
                                      ),
                                    );
                                  }),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                height: 90,
                                decoration: BoxDecoration(
                                  color: whiteAlpha(0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.close_rounded,
                                      color: Color(0xFFE57373),
                                      size: 28,
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'إلغاء البحث',
                                      style: TextStyle(
                                        color: Color(0xFFE57373),
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {},
                              child: Container(
                                height: 90,
                                decoration: BoxDecoration(
                                  color: whiteAlpha(0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.add_rounded,
                                      color: Colors.white,
                                      size: 28,
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'إضافة خدمة أخرى',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class RadarPainter extends CustomPainter {
  final double sweep; // من ٠ إلى ١ على مدار دورة كاملة
  final double pulse; // من ٠ إلى ١ على مدار نبضة كاملة

  RadarPainter({required this.sweep, required this.pulse});

  // نقاط ثابتة: الزاوية بالدرجات، ونسبة البعد عن المركز
  static const List<List<double>> blips = [
    [32, 0.38],
    [118, 0.62],
    [205, 0.30],
    [262, 0.78],
    [318, 0.52],
    [75, 0.86],
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = math.min(size.width, size.height) * 0.46;
    final Rect fullRect = Offset.zero & size;

    // خلفية متدرجة من المركز للأطراف
    canvas.drawRect(
      fullRect,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xFF14325F), Color(0xFF0B1B3A), Color(0xFF050E24)],
          stops: [0.0, 0.6, 1.0],
        ).createShader(Rect.fromCircle(center: center, radius: radius * 1.9)),
    );

    // لون خطوط الشبكة
    final Paint ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = lightBlue2.withValues(alpha: 0.35);

    // الدواير المتداخلة الثابتة
    for (int i = 1; i <= 4; i++) {
      canvas.drawCircle(center, radius * i / 4, ringPaint);
    }

    // الخطوط المتقاطعة، أفقي ورأسي وقطريين
    final Paint linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = lightBlue2.withValues(alpha: 0.20);
    for (int i = 0; i < 4; i++) {
      final double a = i * math.pi / 4;
      final Offset d = Offset(math.cos(a), math.sin(a)) * radius;
      canvas.drawLine(center - d, center + d, linePaint);
    }

    // دواير النبض: بتتوسع من المركز وتخفت
    for (int i = 0; i < 2; i++) {
      final double t = (pulse + i * 0.5) % 1.0;
      canvas.drawCircle(
        center,
        radius * t,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2
          ..color = lightBlue2.withValues(alpha: 0.45 * (1 - t)),
      );
    }

    // الخط الدوار وذيله المتدرج
    final double sweepAngle = sweep * 2 * math.pi;
    final Rect circleRect = Rect.fromCircle(center: center, radius: radius);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(sweepAngle);
    canvas.translate(-center.dx, -center.dy);

    // الذيل بيمتد ورا الخط بزاوية ٧٠ درجة
    const double tail = 70 * math.pi / 180;
    canvas.drawArc(
      circleRect,
      -tail,
      tail,
      true,
      Paint()
        ..style = PaintingStyle.fill
        ..shader = SweepGradient(
          center: Alignment.center,
          startAngle: -tail,
          endAngle: 0,
          colors: [
            lightBlue2.withValues(alpha: 0.0),
            lightBlue2.withValues(alpha: 0.55),
          ],
          transform: const GradientRotation(0),
        ).createShader(circleRect),
    );

    // الخط نفسه
    canvas.drawLine(
      center,
      Offset(center.dx + radius, center.dy),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..color = Colors.white.withValues(alpha: 0.95),
    );
    canvas.restore();

    // النقاط: بتظهر لما الخط يعدي عليها وتخفت بعد كده
    for (final List<double> b in blips) {
      final double angle = b[0] * math.pi / 180;
      final double dist = b[1] * radius;
      final Offset p = center + Offset(math.cos(angle), math.sin(angle)) * dist;

      // كام زاوية عدّاها الخط من وقت ما عدى على النقطة
      double diff = (sweepAngle - angle) % (2 * math.pi);
      if (diff < 0) diff += 2 * math.pi;
      final double fade = (1 - diff / (2 * math.pi)).clamp(0.0, 1.0);
      final double alpha = fade * fade;

      canvas.drawCircle(
        p,
        10,
        Paint()..color = lightBlue2.withValues(alpha: 0.22 * alpha),
      );
      canvas.drawCircle(
        p,
        4,
        Paint()..color = Colors.white.withValues(alpha: 0.95 * alpha),
      );
    }

    // نقطة المركز
    canvas.drawCircle(center, 5, Paint()..color = Colors.white);
    canvas.drawCircle(
      center,
      12,
      Paint()..color = lightBlue2.withValues(alpha: 0.25),
    );
  }

  @override
  bool shouldRepaint(covariant RadarPainter old) {
    return old.sweep != sweep || old.pulse != pulse;
  }
}
class CompaniesView extends StatefulWidget {
  const CompaniesView({super.key});

  @override
  State<CompaniesView> createState() => _CompaniesViewState();
}

class _CompaniesViewState extends State<CompaniesView> {
  // رقم القطاع المفتوح حالياً، والقيمة -1 يعني مفيش قطاع مفتوح
  int openSector = -1;

  static const Color marineBlue = Color(0xFF1F5F8B);

  static const List<String> sectors = [
    'قطاع الخدمات والحلول المتخصصة',
    'قطاع التشييد والتطوير العقاري',
    'قطاع الصناعة والإنتاج',
    'قطاع التجارة والسياحة',
  ];

  static const List<List<String>> subSectors = [
    [
      'تكنولوجيا المعلومات والحلول الرقمية',
      'الخدمات اللوجستية وإدارة سلاسل الإمداد',
      'الخدمات الاستشارية والمهنية',
      'الرعاية الصحية المتخصصة',
      'خدمات التعهيد وإسناد الأعمال',
    ],
    [
      'التطوير العقاري',
      'المقاولات والبنية التحتية',
      'الصناعات المغذية ومواد البناء',
    ],
    [
      'الصناعات الغذائية والحاصلات الزراعية',
      'الصناعات الهندسية والمعدنية',
      'الغزل والنسيج والملابس الجاهزة',
      'الصناعات الكيماوية والبلاستيكية',
      'الصناعات الدوائية والمستحضرات',
    ],
    [
      'قطاع التجارة والتجزئة',
      'قطاع السياحة والضيافة',
    ],
  ];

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

  Widget buildSubs(int sector) {
    return Column(
      children: subSectors[sector]
          .map(
            (name) => buildTile(
              name: name,
              color: marineBlue,
              textColor: Colors.white,
              borderColor: const Color(0xFF3A7CA8),
              fontSize: 16,
            ),
          )
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> items = [];
    for (int s = 0; s < sectors.length; s++) {
      items.add(
        buildTile(
          name: sectors[s],
          color: Colors.white,
          textColor: accentBlue,
          borderColor: const Color(0xFFE0E6F0),
          fontSize: 18,
          onTap: () => setState(() {
            openSector = (openSector == s) ? -1 : s;
          }),
        ),
      );
      items.add(buildAnimated(openSector == s, buildSubs(s)));
    }

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 16, bottom: 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: Text(
                'الشركات',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ...items,
          ],
        ),
      ),
    );
  }
}
class InfoPopup extends StatefulWidget {
  final String text;

  const InfoPopup({super.key, required this.text});

  @override
  State<InfoPopup> createState() => _InfoPopupState();
}

class _InfoPopupState extends State<InfoPopup>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    final CurvedAnimation curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _fade = curved;
    _scale = Tween<double>(begin: 0.85, end: 1.0).animate(curved);
    _slide = Tween<Offset>(
      begin: const Offset(0, -0.08),
      end: Offset.zero,
    ).animate(curved);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: ScaleTransition(
            scale: _scale,
            alignment: Alignment.topLeft,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: darkBlue,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: lightBlue2, width: 1.2),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 18,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Text(
                  widget.text,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    height: 1.6,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
class AnimatedDots extends StatefulWidget {
  const AnimatedDots({super.key});

  @override
  State<AnimatedDots> createState() => _AnimatedDotsState();
}

class _AnimatedDotsState extends State<AnimatedDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            // كل نقطة بتبدأ بعد اللي قبلها بتلت دورة
            final double t = (_controller.value - i / 3) % 1.0;
            final double opacity = t < 0.5 ? 0.25 + t * 1.5 : 1.0 - (t - 0.5) * 1.5;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1.5),
              child: Opacity(
                opacity: opacity.clamp(0.2, 1.0),
                child: Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
