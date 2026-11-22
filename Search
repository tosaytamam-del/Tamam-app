import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:async';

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
Route<T> smoothRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 220),
    reverseTransitionDuration: const Duration(milliseconds: 180),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.08, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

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
  home: LoginScreen(),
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
  final TextEditingController _searchCtrl = TextEditingController();
String query = '';

@override
void dispose() {
  _searchCtrl.dispose();
  super.dispose();
}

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
  
void _openHit(SearchHit h) {
  FocusScope.of(context).unfocus();
  if (h.key == '0-0-0') {
    // المقاول العام: يفتح الرادار
    Navigator.push(context, smoothRoute(const RadarScreen()));
  } else {
    // باقي النتائج: يفتح صفحة القطاع الحرفي
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SectorPage(title: circleLabels[0]),
      ),
    );
  }
}

Widget buildSearchResults() {
  final List<SearchHit> hits = searchServices(query);

  if (hits.isEmpty) {
    return const Padding(
      padding: EdgeInsets.only(top: 50),
      child: Center(
        child: Text(
          'لا توجد نتائج',
          style: TextStyle(color: Colors.white70, fontSize: 15),
        ),
      ),
    );
  }

  return Column(
    children: [
      for (final SearchHit h in hits)
        GestureDetector(
          onTap: () => _openHit(h),
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: whiteAlpha(0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: accentBlue,
                  ),
                  child: const Icon(Icons.handyman,
                      color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        h.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        h.path,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 11,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_left, color: Colors.white54),
              ],
            ),
          ),
        ),
    ],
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
    color: TamamHousePainter.green,   // بدل lightBlue2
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
                  Expanded(
  child: TextField(
    controller: _searchCtrl,
    onChanged: (v) => setState(() => query = v),
    decoration: const InputDecoration(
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
          if (query.trim().isEmpty) ...[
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
          ] else
            buildSearchResults(),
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

    Widget actionBox(IconData icon, String label, {VoidCallback? onTap}) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap,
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
                    actionBox(
  Icons.settings,
  'إعدادات الحساب',
  onTap: () {
    Navigator.push(context, smoothRoute(const AccountSettingsScreen()));
  },
),
                    const SizedBox(width: 10),
                    actionBox(
  Icons.credit_card,
  'طرق الدفع',
  onTap: () {
    Navigator.push(context, smoothRoute(const PaymentMethodsScreen()));
  },
),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    actionBox(
  Icons.logout,
  'تسجيل الخروج',
  onTap: () {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: darkBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text(
            'تسجيل الخروج؟',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            'هل تريد فعلاً تسجيل الخروج من حسابك؟',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('رجوع', style: TextStyle(color: lightBlue2)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pushAndRemoveUntil(
                  context,
                  smoothRoute(const LoginScreen()),
                  (route) => false,
                );
              },
              child: const Text(
                'تسجيل الخروج',
                style: TextStyle(color: Color(0xFFE57373)),
              ),
            ),
          ],
        ),
      ),
    );
  },
),
                    const SizedBox(width: 10),
                    actionBox(
  Icons.support_agent,
  'الدعم والمساعدة',
  onTap: () {
    Navigator.push(context, smoothRoute(const SupportScreen()));
  },
),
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
          Widget txRow(WalletTx t) {
      return Container(
        height: 64,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: whiteAlpha(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: accentBlue,
              ),
              child: const Icon(Icons.add, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    t.time,
                    style: const TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                ],
              ),
            ),
            Text(
              '+${formatMoney(t.amount)}',
              style: const TextStyle(
                color: TamamHousePainter.green,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    }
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
                                    ValueListenableBuilder<double>(
                    valueListenable: walletBalance,
                    builder: (context, value, _) => Text(
                      formatMoney(value),
                      style: const TextStyle(
                        color: darkBlue,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                                            Expanded(
                        child: GestureDetector(
  onTap: () => Navigator.push(
    context,
    smoothRoute(const AddBalanceScreen()),
  ),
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
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: GestureDetector(
  onTap: () => Navigator.push(
    context,
    smoothRoute(const TransferScreen()),
  ),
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
           const QuickTransferRow(),
if (false) 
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
              children: [
                Text(
                  'المعاملات الأخيرة',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    smoothRoute(const AllTransactionsScreen()),
                  ),
                  child: const Text(
                    'عرض الكل',
                    style: TextStyle(color: lightBlue2, fontSize: 14),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
                        ValueListenableBuilder<List<WalletTx>>(
              valueListenable: walletTxs,
              builder: (context, list, _) {
                final List<WalletTx> recent = list
    .where((t) => !(t.kind == 'service' && t.pay == 'cash'))
    .take(3)
    .toList();
                return Column(
                  children: [
                    for (final WalletTx t in recent) txRow(t),
                    for (int i = recent.length; i < 3; i++) emptyRow(),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
      Widget txRow(WalletTx t) {
    final bool incoming = t.amount >= 0;
    return Container(
      height: 64,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: whiteAlpha(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: incoming ? accentBlue : const Color(0xFFE57373),
            ),
            child: Icon(
              incoming ? Icons.add : Icons.arrow_upward,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  t.time,
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            '${incoming ? '+' : '-'}${formatMoney(t.amount.abs())}',
            style: TextStyle(
              color: incoming
                  ? TamamHousePainter.green
                  : const Color(0xFFE57373),
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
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

  Widget item(WalletTx t) {
    final bool service = t.kind == 'service';
    final bool incoming = t.amount >= 0;
    final Color amountColor =
        incoming ? Colors.green : const Color(0xFFD32F2F);
    final IconData icon = service
        ? Icons.handyman
        : (incoming ? Icons.add : Icons.arrow_upward);
    final String sub =
        service && t.tech != null ? '${t.tech} · ${t.time}' : t.time;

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
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: service
                  ? accentBlue
                  : (incoming ? accentBlue : const Color(0xFFE57373)),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.title,
                  style: const TextStyle(
                    color: darkBlue,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sub,
                  style: const TextStyle(color: Colors.black54, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${incoming ? '+' : '-'}${formatMoney(t.amount.abs())}',
                style: TextStyle(
                  color: amountColor,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (service)
  Text(
    t.pay == 'cash' ? 'دفع نقداً' : 'من المحفظة',
    style: const TextStyle(color: Colors.black45, fontSize: 11),
  ),
            ],
          ),
        ],
      ),
    );
  }

  return SafeArea(
    child: ValueListenableBuilder<List<WalletTx>>(
      valueListenable: walletTxs,
      builder: (context, all, _) {
        final List<WalletTx> shown = all.where((t) {
  if (selectedFilter == 1) return t.kind == 'service';
  if (selectedFilter == 2) return t.kind != 'service' || t.pay == 'wallet';
  return true;
}).toList();

        final List<Widget> children = [];
        String lastDate = '';
        for (final WalletTx t in shown) {
          final String d = dateLabel(t.date);
          if (d != lastDate) {
            children.add(Padding(
              padding: const EdgeInsets.only(bottom: 12, top: 6),
              child: Text(
                d,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ));
            lastDate = d;
          }
          children.add(item(t));
        }

        return SingleChildScrollView(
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
                  filterChip('الخدمات', 1),
                  const SizedBox(width: 10),
                  filterChip('المحفظة', 2),
                ],
              ),
              const SizedBox(height: 22),
              if (shown.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 60),
                  child: Center(
                    child: Text(
                      'لا توجد عمليات بعد',
                      style: TextStyle(color: Colors.white70, fontSize: 15),
                    ),
                  ),
                ),
              ...children,
            ],
          ),
        );
      },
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
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TamamBrandLogo(width: 30, showText: false),
              SizedBox(height: 1),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Text(
                  'Tamam',
                  style: TextStyle(
                    color: TamamHousePainter.navy,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    height: 1.0,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 8),
          Text(
            'تمام',
            style: TextStyle(
              color: TamamHousePainter.green,
              fontSize: 22,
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
State<SectorPage> createState() => SectorPageState();
}
class SectorPageState extends State<SectorPage> {
  int openSector = -1;
  int openSub = -1;
  // مفتاح العنصر الثالث المفتوح بالشكل 'قطاع-فرعي-ثالث' أو فاضي
  String openThirdKey = '';
    // المفتاح المسؤول عن النافذة المفتوحة حالياً، فاضي يعني مفيش نافذة
  String infoOpenKey = '';
  OverlayEntry? infoEntry;
  final Map<String, GlobalKey> infoKeys = {};

      static const Map<String, String> infoTexts = {
            // ---------- الخدمات الكهربائية: المستوى الرابع ----------
    '1-0-0-0':
        'تمديد الشبكات داخل الجدران وتوزيع أحمال الإضاءة والمقابس (الفيش) ولوحات التوزيع الرئيسية والفرعية',
    '1-0-0-1':
        'تركيب قواطع التيار الأوتوماتيكية وقواطع تسريب التيار لحماية الأفراد',
    '1-0-0-2':
        'تركيب الإضاءة المخفية (البروفايل ليد) والأجهزة الذكية للمنازل (سمارت هوم سيستم)',
    '1-0-1-0':
        'تجميع وصيانة لوحات الكنترول (كنترول بانل) ولوحات المنطق البرمجي (PLC)',
    '1-0-1-1':
        'صيانة وتوصيل المحركات ثلاثية الأوجه (ثري فيز موتورز) وأجهزة المبدلات المتغيرة للسرعة (VFD)',
    '1-0-1-2':
        'صيانة أنظمة إنذار الحريق ومولدات الديزل الاحتياطية وأنظمة التغذية غير المنقطعة (UPS)',
    // ---------- التبريد والتكييف ----------
    '1-1-0':
        'تركيب وصيانة أجهزة التكييف (سبليت وكاسيت)، وفحص الدوائر وشحن الفريون واكتشاف تسريبات غاز التبريد، وتنظيف المبخر والمكثف',
    '1-1-1-0':
        'تركيب وصيانة الشبكات ذات الكفاءة العالية للمباني متعددة الأدوار (VRV أو VRF)',
    '1-1-1-1':
        'صيانة وحدات تبريد المياه الضخمة (التشيلرات) ومضخاتها للمستشفيات والمصانع',
    '1-1-1-2':
        'تفصيل وتركيب شبكات توزيع الهواء ومراوح التهوية وسحب الدخان',
    '1-1-1-3':
        'صيانة وحدات حفظ الأغذية والأدوية ذات درجات الحرارة المنخفضة',
    // ---------- السباكة والمياه المنزلية ----------
    '1-2-0-0':
        'تأسيس شبكات التغذية بمواسير البولي بروبيلين واختبارها بالضغط',
    '1-2-0-1':
        'صيانة وتركيب مضخات المياه المنزلية الأوتوماتيك، وصيانة السخانات الكهربائية والغاز',
    '1-2-0-2':
        'صيانة أنظمة الفلاتر ومعالجة مياه الشرب',
    // ---------- الأجهزة المنزلية والمعدات ----------
    '1-3-0':
        'صيانة الغسالات الأوتوماتيك والثلاجات وأجهزة الميكروويف والأفران',
    '1-3-1':
        'صيانة المصاعد والسلالم المتحركة (صيانة المحركات والغيارات وأجهزة الأمان)، وصيانة البوابات والجراجات التلقائية',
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
        '1-1-1': [
      'أنظمة التدفق المتغير (VRV / VRF)',
      'تشيلرات التبريد',
      'مجاري الهواء',
      'غرف التبريد والتجميد',
    ],
    '1-2-0': [
      'تأسيس شبكات التغذية',
      'المضخات والسخانات',
      'الفلاتر ومعالجة المياه',
    ],
    '1-2-1': [
      'أنظمة مكافحة الحريق',
      'شبكات الهواء المضغوط',
      'أنظمة الغازات الطبية والصناعية',
    ],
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

  Widget buildFourthTileOld(String name) {
    return buildTile(
      name: name,
      color: lightMarine,
      textColor: Colors.white,
      borderColor: const Color(0xFF6BADD6),
      fontSize: 15,
    );
  }

    Widget buildFourthTile(String name, {String? infoKey}) {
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
              color: active ? Colors.white : Colors.white70,
              width: 1.6,
            ),
          ),
          child: const Icon(
            Icons.question_mark_rounded,
            size: 18,
            color: Colors.white,
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: lightMarine,
        border: Border(
          bottom: BorderSide(color: Color(0xFF6BADD6)),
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
                fontSize: 15,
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
  Navigator.push(context, smoothRoute(const RadarScreen()));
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
              children: [
  for (int f = 0; f < fourths.length; f++)
    buildFourthTile(
      fourths[f],
      infoKey: infoTexts.containsKey('$key-$f') ? '$key-$f' : null,
    ),
],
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
  late final AnimationController _sweepController;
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

  Widget buildCancelBox() {
    return Expanded(
      child: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: whiteAlpha(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.close_rounded, color: Color(0xFFE57373), size: 26),
              SizedBox(height: 6),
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
    );
  }

  Widget buildAddBox() {
    return Expanded(
      child: GestureDetector(
        onTap: () {},
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: whiteAlpha(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_rounded, color: Colors.white, size: 26),
              SizedBox(height: 6),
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
    );
  }

  Widget buildPathBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: whiteAlpha(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text(
        'الخدمات الحرفية والمهنية العامة - قطاع التشييد والبناء والتشطيبات المعمارية - البناء والإنشاءات الهيكلية - المقاول العام ومقاول البناء',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontSize: 12,
          height: 1.5,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

    Widget buildAddressBox() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: whiteAlpha(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: accentBlue,
              ),
              child: const Icon(
                Icons.location_on,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'عنوان الخدمة',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'القاهرة، مصر',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_left,
              color: Colors.white54,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSearchingBox() {
    return Container(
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
                  final double alpha = phase < 1 ? 1.0 : 0.25;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 1.5),
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: alpha),
                      ),
                    ),
                  );
                }),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget buildBackButton() {
    return SafeArea(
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
              border: Border.all(color: whiteAlpha(0.45), width: 1.2),
            ),
            child: const Icon(
              Icons.arrow_back_ios_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildRadar() {
    return Stack(
      children: [
        Positioned.fill(
          child: RepaintBoundary(
            child: AnimatedBuilder(
              animation: Listenable.merge([_sweepController, _pulseController]),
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
        buildBackButton(),
      ],
    );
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
            Expanded(flex: 55, child: buildRadar()),
            Expanded(
              flex: 45,
              child: Container(
                color: darkBlue,
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                child: SafeArea(
                  top: false,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        buildPathBox(),
                                                const SizedBox(height: 12),
                        buildAddressBox(),
                        const SizedBox(height: 12),
                        buildSearchingBox(),
                        const SizedBox(height: 30),
                        Row(
                          children: [
                            buildCancelBox(),
                            const SizedBox(width: 10),
                            buildAddBox(),
                          ],
                        ),
                      ],
                    ),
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
enum RequestState { idle, sending, waiting, accepted }
class RadarScreen extends StatefulWidget {
  const RadarScreen({super.key});

  @override
  State<RadarScreen> createState() => _RadarScreenState();
}

class _RadarScreenState extends State<RadarScreen>
    with TickerProviderStateMixin {
  late final AnimationController _sweepController;
  late final AnimationController _pulseController;
  late final AnimationController _foundController;
    late final AnimationController _approachController;
  final Stopwatch _clock = Stopwatch()..start();
  double _lastSweep = 0;
  bool found = false;
  RequestState requestState = RequestState.idle;
int waitSeconds = 60;
Timer? _waitTimer;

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
    _foundController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
        _approachController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );
_sweepController.addListener(_checkFound);
  }

  // لما الخط يعدي على الفني المختار (بعد ٥ ثواني بحث) الرادار يتجمد
  void _checkFound() {
    final double v = _sweepController.value;
    final double target = RadarPainterV2.blips[0][0] / 360;
    final bool crossed = _lastSweep < target && v >= target;
    _lastSweep = v;
    if (!found && crossed && _clock.elapsedMilliseconds > 5000 && mounted) {
      _sweepController.stop();
      _foundController.forward();
      setState(() => found = true);
    }
  }

    void _sendRequest() {
    if (requestState != RequestState.idle) return;
    setState(() => requestState = RequestState.sending);

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted || requestState != RequestState.sending) return;
      setState(() {
        requestState = RequestState.waiting;
        waitSeconds = 60;
      });
      _waitTimer = Timer.periodic(const Duration(seconds: 1), (t) {
        if (!mounted) {
          t.cancel();
          return;
        }
        setState(() => waitSeconds--);
        if (waitSeconds == 52) {
          t.cancel();
                    setState(() => requestState = RequestState.accepted);
          _approachController.forward();
                  Future.delayed(const Duration(milliseconds: 2500), () {
          if (!mounted || requestState != RequestState.accepted) return;
          Navigator.pushReplacement(
            context,
            smoothRoute(const TrackingScreen()),
          );
        });
        }
      });
    });
  }

      void _cancelRequest() {
    _waitTimer?.cancel();
    _approachController.reset();
    setState(() => requestState = RequestState.idle);
  }

  @override
void dispose() {
  _sweepController.removeListener(_checkFound);
  _sweepController.dispose();
  _pulseController.dispose();
  _foundController.dispose();
  _approachController.dispose();
  _waitTimer?.cancel();
  super.dispose();
}

  Widget glassBox({
    required Widget child,
    VoidCallback? onTap,
    double? height,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: whiteAlpha(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: child,
      ),
    );
  }

  Widget buildBackButton() {
    return SafeArea(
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
              border: Border.all(color: whiteAlpha(0.45), width: 1.2),
            ),
            child: const Icon(
              Icons.arrow_back_ios_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildStatusPill() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: FadeTransition(
          opacity: _foundController,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
            decoration: BoxDecoration(
              color: accentBlue,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'لقينا ٣ فنيين',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

    Widget buildRadar() {
    return Stack(
      children: [
        Positioned.fill(
          child: RepaintBoundary(
            child: AnimatedBuilder(
              animation: Listenable.merge([
                _sweepController,
                _pulseController,
                _foundController,
                _approachController,
              ]),
              builder: (context, _) {
                return CustomPaint(
                  painter: RadarPainterV2(
                    sweep: _sweepController.value,
                    pulse: _pulseController.value,
                    found: _foundController.value,
                    approach: _approachController.value,
                  ),
                );
              },
            ),
          ),
        ),
        buildBackButton(),
        buildStatusPill(),
      ],
    );
  }

  // ---------- لوحة البحث ----------
  Widget buildSearchPanel() {
    return Column(
      key: const ValueKey('search'),
      children: [
        glassBox(
          child: const Text(
            'الخدمات الحرفية والمهنية العامة - قطاع التشييد والبناء والتشطيبات المعمارية - البناء والإنشاءات الهيكلية - المقاول العام ومقاول البناء',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              height: 1.5,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        glassBox(
          onTap: () {},
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: accentBlue,
                ),
                child: const Icon(Icons.location_on,
                    color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('عنوان الخدمة',
                        style:
                            TextStyle(color: Colors.white70, fontSize: 12)),
                    SizedBox(height: 3),
                    Text(
                      'القاهرة، مصر',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_left, color: Colors.white54),
            ],
          ),
        ),
        const SizedBox(height: 12),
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
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'جاري البحث الآن',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 6),
              AnimatedDots(),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: glassBox(
                height: 80,
                onTap: () => Navigator.pop(context),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.close_rounded,
                        color: Color(0xFFE57373), size: 26),
                    SizedBox(height: 6),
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
            const SizedBox(width: 10),
            Expanded(
              child: glassBox(
                height: 80,
                onTap: () {},
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_rounded, color: Colors.white, size: 26),
                    SizedBox(height: 6),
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
          ],
        ),
      ],
    );
  }

  // ---------- بطاقة الفني ----------
  Widget buildFoundPanel() {
    Widget stat(String value, String label) {
      return Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFFEEF3FB),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: darkBlue,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ],
          ),
        ),
      );
    }

        Widget button(String label, Color bg, Color fg, {VoidCallback? onTap}) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(23),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    return Container(
      key: const ValueKey('found'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFD6E6FA),
                ),
                child: const Icon(Icons.person, color: accentBlue, size: 30),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'م. أحمد سيد',
                      style: TextStyle(
                        color: darkBlue,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'مقاول بناء · ٤٫٨ ★',
                      style: TextStyle(color: Colors.black54, fontSize: 13),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1CC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'الأعلى تقييماً',
                  style: TextStyle(
                    color: Color(0xFF7A5300),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              stat('٦ دقائق', 'الوصول'),
              const SizedBox(width: 10),
              stat('٠٫٨ كم', 'المسافة'),
              const SizedBox(width: 10),
              stat('٣٤٠ ج.م', 'التكلفة'),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
  flex: 5,
  child: button('اطلب الآن', darkBlue, Colors.white, onTap: _sendRequest),
),
              const SizedBox(width: 10),
              Expanded(
                flex: 4,
                child: button('تفاصيل', const Color(0xFFD6E6FA), darkBlue),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'عرض الفنيين الآخرين (٢)',
            style: TextStyle(
              color: accentBlue,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

    Widget buildRequestPanel() {
    final bool sending = requestState == RequestState.sending;
    final bool waiting = requestState == RequestState.waiting;
    final bool accepted = requestState == RequestState.accepted;

    String title;
    String subtitle;
    Widget leading;

    if (sending) {
      title = 'جاري إرسال الطلب';
      subtitle = 'إلى م. أحمد سيد';
      leading = const SizedBox(
        width: 28,
        height: 28,
        child: CircularProgressIndicator(strokeWidth: 3, color: accentBlue),
      );
    } else if (waiting) {
      title = 'في انتظار قبول الفني';
      subtitle = 'متبقي $waitSeconds ثانية';
      leading = const Icon(Icons.hourglass_top, color: accentBlue, size: 30);
    } else {
      title = 'تم قبول طلبك';
      subtitle = 'الفني في الطريق، الوصول خلال ٦ دقائق';
      leading = const Icon(Icons.check_circle, color: Colors.green, size: 34);
    }

    return Container(
      key: ValueKey('request-${requestState.name}'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accepted
                      ? const Color(0xFFDFF5E3)
                      : const Color(0xFFD6E6FA),
                ),
                child: leading,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: darkBlue,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (waiting) ...[
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: waitSeconds / 60,
                minHeight: 6,
                backgroundColor: const Color(0xFFEEF3FB),
                color: accentBlue,
              ),
            ),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: _cancelRequest,
              child: Container(
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFFDECEC),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Text(
                  'إلغاء الطلب',
                  style: TextStyle(
                    color: Color(0xFFD32F2F),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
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
            Expanded(flex: 50, child: buildRadar()),
            Expanded(
              flex: 50,
              child: Container(
                color: darkBlue,
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                child: SafeArea(
                  top: false,
                  child: SingleChildScrollView(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 450),
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.06),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: !found
    ? buildSearchPanel()
    : (requestState == RequestState.idle
        ? buildFoundPanel()
        : buildRequestPanel()),
                    ),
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
class RadarPainterV2 extends CustomPainter {
    final double sweep; // من ٠ إلى ١
  final double pulse; // من ٠ إلى ١
  final double found; // ٠ = بحث، ١ = لقينا فني
  final double approach; // ٠ = مكانه الأصلي، ١ = قريب من المركز

  RadarPainterV2({
    required this.sweep,
    required this.pulse,
    required this.found,
    this.approach = 0,
  });

  static const Color gold = Color(0xFFF5C451);

  // الزاوية بالدرجات ونسبة البعد. أول عنصر هو الفني المختار
  static const List<List<double>> blips = [
    [305, 0.60],
    [130, 0.70],
    [25, 0.80],
    [200, 0.45],
    [75, 0.85],
    [250, 0.30],
  ];

  static const List<String> _digits = ['١', '٢', '٣', '٤'];

  // أرقام المسافات بتتجهز مرة واحدة بدل كل إطار
  static final List<TextPainter> _labels = List.generate(4, (i) {
    final TextPainter tp = TextPainter(
      text: TextSpan(
        text: '${_digits[i]} كم',
        style: TextStyle(
          color: lightBlue2.withValues(alpha: 0.75),
          fontSize: 11,
        ),
      ),
      textDirection: TextDirection.rtl,
    );
    tp.layout();
    return tp;
  });

  static Paint _stroke(double w, Color c) {
    return Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..color = c;
  }

  static Paint _fill(Color c) => Paint()..color = c;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = math.min(size.width, size.height) * 0.33;
    final double dim = 1 - 0.75 * found;

    // الخلفية
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xFF14325F), Color(0xFF0B1B3A), Color(0xFF050E24)],
          stops: [0.0, 0.6, 1.0],
        ).createShader(Rect.fromCircle(center: center, radius: radius * 2.4)),
    );

    // قرص الرادار
    canvas.drawCircle(
      center,
      radius,
      _fill(const Color(0xFF10264D).withValues(alpha: 0.9)),
    );

    // علامات الحلقة الخارجية
    final Paint minorTick = _stroke(1.2, lightBlue2.withValues(alpha: 0.4));
    final Paint majorTick = _stroke(2, lightBlue2.withValues(alpha: 0.7));
    for (int i = 0; i < 72; i++) {
      final double a = i * math.pi / 36;
      final bool major = i % 6 == 0;
      final Offset d = Offset(math.cos(a), math.sin(a));
      canvas.drawLine(
        center + d * (radius + 6),
        center + d * (radius + (major ? 16 : 11)),
        major ? majorTick : minorTick,
      );
    }

    // الدواير
    final Paint ringPaint = _stroke(1.2, lightBlue2.withValues(alpha: 0.35));
    for (int i = 1; i <= 3; i++) {
      canvas.drawCircle(center, radius * i / 4, ringPaint);
    }
    canvas.drawCircle(
      center,
      radius,
      _stroke(1.8, lightBlue2.withValues(alpha: 0.6)),
    );

    // الخطوط المتقاطعة
    final Paint linePaint = _stroke(1, lightBlue2.withValues(alpha: 0.18));
    for (int i = 0; i < 4; i++) {
      final double a = i * math.pi / 4;
      final Offset d = Offset(math.cos(a), math.sin(a)) * radius;
      canvas.drawLine(center - d, center + d, linePaint);
    }

    // أرقام المسافات
    for (int i = 0; i < 4; i++) {
      _labels[i].paint(
        canvas,
        center + Offset(6, radius * (i + 1) / 4 - 14),
      );
    }

    // نبض المركز
    for (int i = 0; i < 2; i++) {
      final double t = (pulse + i * 0.5) % 1.0;
      canvas.drawCircle(
        center,
        radius * t,
        _stroke(2, lightBlue2.withValues(alpha: 0.4 * (1 - t) * dim)),
      );
    }

    // الخط الدوار وذيله
    final double sweepAngle = sweep * 2 * math.pi;
    final Rect circleRect = Rect.fromCircle(center: center, radius: radius);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(sweepAngle);
    canvas.translate(-center.dx, -center.dy);

    const double tail = 80 * math.pi / 180;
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
            lightBlue2.withValues(alpha: 0.6 * dim),
          ],
          transform: const GradientRotation(0),
        ).createShader(circleRect),
    );

    final Offset tip = Offset(center.dx + radius, center.dy);
    canvas.drawLine(
      center,
      tip,
      _stroke(8, lightBlue2.withValues(alpha: 0.18 * dim)),
    );
    canvas.drawLine(
      center,
      tip,
      _stroke(2.5, Colors.white.withValues(alpha: 0.95 * dim)),
    );
    canvas.restore();

    // النقاط
    for (int i = 0; i < blips.length; i++) {
      final List<double> b = blips[i];
      final double angle = b[0] * math.pi / 180;
              final double dist = (i == 0)
          ? b[1] * radius * (1 - 0.8 * approach)
          : b[1] * radius;
      final Offset p =
          center + Offset(math.cos(angle), math.sin(angle)) * dist;

      double diff = (sweepAngle - angle) % (2 * math.pi);
      if (diff < 0) diff += 2 * math.pi;
      final double fade = (1 - diff / (2 * math.pi)).clamp(0.0, 1.0);
      final double alpha = fade * fade;
      final double a = alpha + (0.4 - alpha) * found;

      // موجة اكتشاف لما الخط يعدي على النقطة
      if (diff < 0.9) {
        final double t = diff / 0.9;
        canvas.drawCircle(
          p,
          8 + 18 * t,
          _stroke(1.4, lightBlue2.withValues(alpha: 0.6 * (1 - t) * (1 - found))),
        );
      }

      canvas.drawCircle(p, 10, _fill(lightBlue2.withValues(alpha: 0.22 * a)));
      canvas.drawCircle(p, 4, _fill(Colors.white.withValues(alpha: 0.95 * a)));

      if (i == 0 && found > 0) {
        _drawTarget(canvas, center, p);
      }
    }

    // نقطة المركز
    canvas.drawCircle(center, 12, _fill(lightBlue2.withValues(alpha: 0.25)));
    canvas.drawCircle(center, 5, _fill(Colors.white));
  }

  // الفني المختار: توهج ذهبي وسهم اتجاه ناحيتك
  void _drawTarget(Canvas canvas, Offset center, Offset p) {
    for (int k = 0; k < 2; k++) {
      final double t = (pulse + k * 0.5) % 1.0;
      canvas.drawCircle(
        p,
        12 + 24 * t,
        _stroke(1.6, gold.withValues(alpha: 0.55 * (1 - t) * found)),
      );
    }
    canvas.drawCircle(p, 8 + 6 * found, _fill(gold.withValues(alpha: 0.4 * found)));
    canvas.drawCircle(p, 5.5, _fill(Colors.white.withValues(alpha: found)));

    final Offset dir = (center - p) / (center - p).distance;
    final Offset start = p + dir * 28;
    final Offset end = center - dir * 16;
    final double len = (end - start).distance;
    final Paint dash = _stroke(1.8, gold.withValues(alpha: 0.9 * found));
    for (double s = 0; s < len - 8; s += 8) {
      canvas.drawLine(start + dir * s, start + dir * (s + 4), dash);
    }

    final Offset n = Offset(-dir.dy, dir.dx);
    final Offset base = end - dir * 9;
    final Path head = Path()
      ..moveTo(end.dx, end.dy)
      ..lineTo(base.dx + n.dx * 5, base.dy + n.dy * 5)
      ..lineTo(base.dx - n.dx * 5, base.dy - n.dy * 5)
      ..close();
    canvas.drawPath(head, _fill(gold.withValues(alpha: 0.9 * found)));
  }

    @override
  bool shouldRepaint(covariant RadarPainterV2 old) {
    return old.sweep != sweep ||
        old.pulse != pulse ||
        old.found != found ||
        old.approach != approach;
  }
}
// ============================================================
// الصق كل ده في آخر main.dart (بعد RadarPainterV2)
// ============================================================

// ---------- دوال مساعدة ----------
String arDigits(String input) {
  const western = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
  const eastern = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  String result = input;
  for (int i = 0; i < 10; i++) {
    result = result.replaceAll(western[i], eastern[i]);
  }
  return result.replaceAll('.', '٫');
}

String nowLabel() {
  final DateTime n = DateTime.now();
  int h = n.hour % 12;
  if (h == 0) h = 12;
  final String m = n.minute.toString().padLeft(2, '0');
  return arDigits('$h:$m ${n.hour < 12 ? 'ص' : 'م'}');
}


String dateLabel(DateTime d) {
  const months = [
    'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
    'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
  ];
  return arDigits('${d.day} ${months[d.month - 1]} ${d.year}');
}

class ChatMessage {
  final String text;
  final bool mine;
  final String time;
  const ChatMessage(this.text, this.mine, this.time);
}

// ============================================================
// شاشة تتبع الفني
// ============================================================
class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen>
    with TickerProviderStateMixin {
  late final AnimationController _moveController;
  late final AnimationController _pulseController;
  bool arrived = false;
    

  static const String techName = 'م. أحمد سيد';
  static const int totalMinutes = 6;
  static const double totalKm = 0.8;

  // الرسائل محفوظة هنا عشان تفضل لما تقفل الدردشة وتفتحها تاني
  final List<ChatMessage> messages = [
    ChatMessage('أهلاً، استلمت طلبك وأنا في الطريق إليك', false, nowLabel()),
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();
    // ٣٠ ثانية للمحاكاة بدل ٦ دقائق حقيقية
    _moveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
  setState(() => arrived = true);
}
      });
    _moveController.forward();
  }

  @override
  void dispose() {
    _moveController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  double get progress => Curves.easeInOut.transform(_moveController.value);

  void _openCall() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const CallSheet(name: techName),
    );
  }

  void _openChat() {
    Navigator.push(
      context,
      smoothRoute(ChatScreen(name: techName, messages: messages)),
    );
  }

  void _confirmCancel() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: darkBlue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: const Text(
            'إلغاء الطلب؟',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: const Text(
            'الفني في الطريق إليك، هل تريد إلغاء الطلب فعلاً؟',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('رجوع', style: TextStyle(color: lightBlue2)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pop(context);
              },
              child: const Text(
                'إلغاء الطلب',
                style: TextStyle(color: Color(0xFFE57373)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBackButton() {
    return SafeArea(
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
              border: Border.all(color: whiteAlpha(0.45), width: 1.2),
            ),
            child: const Icon(
              Icons.arrow_back_ios_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildStatusPill() {
  return Align(
    alignment: Alignment.bottomCenter,
    child: Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: arrived
            ? () => Navigator.pushReplacement(
                  context,
                  smoothRoute(const InvoiceScreen(techName: techName)),
                )
            : null,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
          decoration: BoxDecoration(
            color: arrived ? Colors.green : accentBlue,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            arrived ? 'وصل الفني، اضغط للتقييم' : 'الفني في الطريق إليك',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ),
  );
}

  Widget stat(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFEEF3FB),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: darkBlue,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget actionButton(
    IconData icon,
    String label,
    Color bg,
    Color fg,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: fg, size: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: fg,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPanel() {
    final double p = progress;
    final int minutesLeft = arrived ? 0 : (totalMinutes * (1 - p)).ceil();
    final double kmLeft = arrived ? 0 : totalKm * (1 - p);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFD6E6FA),
                ),
                child: const Icon(Icons.person, color: accentBlue, size: 30),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      techName,
                      style: TextStyle(
                        color: darkBlue,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'مقاول بناء · ٤٫٨ ★',
                      style: TextStyle(color: Colors.black54, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: arrived ? 1 : p,
              minHeight: 6,
              backgroundColor: const Color(0xFFEEF3FB),
              color: arrived ? Colors.green : accentBlue,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              stat(arrived ? 'وصل' : arDigits('$minutesLeft د'), 'الوصول'),
              const SizedBox(width: 10),
              stat(arDigits('${kmLeft.toStringAsFixed(1)} كم'), 'المسافة'),
              const SizedBox(width: 10),
              stat('٣٤٠ ج.م', 'التكلفة'),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              actionButton(Icons.call, 'اتصال', darkBlue, Colors.white, _openCall),
              const SizedBox(width: 10),
              actionButton(
                Icons.chat_bubble_rounded,
                'دردشة',
                const Color(0xFFD6E6FA),
                darkBlue,
                _openChat,
              ),
            ],
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: _confirmCancel,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              child: Text(
                'إلغاء الطلب',
                style: TextStyle(
                  color: Color(0xFFD32F2F),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: darkBlue,
        body: AnimatedBuilder(
          animation: Listenable.merge([_moveController, _pulseController]),
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 52,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: RepaintBoundary(
                          child: CustomPaint(
                            painter: TrackingMapPainter(
                              progress: progress,
                              pulse: _pulseController.value,
                            ),
                          ),
                        ),
                      ),
                      buildBackButton(),
                      buildStatusPill(),
                    ],
                  ),
                ),
                Expanded(
                  flex: 48,
                  child: Container(
                    color: darkBlue,
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                    child: SafeArea(
                      top: false,
                      child: SingleChildScrollView(child: buildPanel()),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// ============================================================
// رسم الخريطة
// ============================================================
class TrackingMapPainter extends CustomPainter {
  final double progress; // ٠ إلى ١
  final double pulse; // ٠ إلى ١

  TrackingMapPainter({required this.progress, required this.pulse});

  static const Color gold = Color(0xFFF5C451);

  // خطوط الشوارع كنسب من عرض وطول الخريطة
  static const List<double> xs = [-0.1, 0.15, 0.32, 0.5, 0.65, 0.78, 0.92, 1.1];
  static const List<double> ys = [-0.1, 0.12, 0.25, 0.38, 0.52, 0.66, 0.84, 1.1];

  // مسار الفني: كله على الشوارع. أول نقطة الفني وآخر نقطة العميل
  static const List<Offset> route = [
    Offset(0.15, 0.12),
    Offset(0.15, 0.38),
    Offset(0.50, 0.38),
    Offset(0.50, 0.66),
    Offset(0.78, 0.66),
    Offset(0.78, 0.84),
  ];

  static Paint _stroke(double w, Color c) {
    return Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = c;
  }

  static Paint _fill(Color c) => Paint()..color = c;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    Offset s(Offset o) => Offset(o.dx * w, o.dy * h);

    // الشوارع هي الخلفية، والمباني مربعات فوقها
    canvas.drawRect(Offset.zero & size, _fill(const Color(0xFF1B3A70)));

    const double gap = 8;
    for (int i = 0; i < xs.length - 1; i++) {
      for (int j = 0; j < ys.length - 1; j++) {
        final Rect r = Rect.fromLTRB(
          xs[i] * w + gap,
          ys[j] * h + gap,
          xs[i + 1] * w - gap,
          ys[j + 1] * h - gap,
        );
        final bool park = (i * 3 + j) % 7 == 3;
        canvas.drawRRect(
          RRect.fromRectAndRadius(r, const Radius.circular(8)),
          _fill(park ? const Color(0xFF123B4A) : const Color(0xFF0F2347)),
        );
      }
    }

    // المسار
    final Path path = Path()..moveTo(s(route[0]).dx, s(route[0]).dy);
    for (int i = 1; i < route.length; i++) {
      path.lineTo(s(route[i]).dx, s(route[i]).dy);
    }
    final ui_metric = path.computeMetrics().first;
    final double d = ui_metric.length * progress;

    canvas.drawPath(path, _stroke(7, whiteAlpha(0.10)));
    // الجزء اللي عداه الفني
    canvas.drawPath(ui_metric.extractPath(0, d), _stroke(5, gold.withValues(alpha: 0.45)));
    // الجزء المتبقي
    canvas.drawPath(
      ui_metric.extractPath(d, ui_metric.length),
      _stroke(5, lightBlue2.withValues(alpha: 0.95)),
    );

    // علامة العميل
    final Offset me = s(route.last);
    for (int k = 0; k < 2; k++) {
      final double t = (pulse + k * 0.5) % 1.0;
      canvas.drawCircle(
        me,
        12 + 26 * t,
        _stroke(1.8, accentBlue.withValues(alpha: 0.7 * (1 - t))),
      );
    }
    canvas.drawCircle(me, 14, _fill(Colors.white));
    canvas.drawCircle(me, 9, _fill(accentBlue));

    // علامة الفني
    final tangent = ui_metric.getTangentForOffset(d);
    if (tangent != null) {
      final Offset p = tangent.position;
      for (int k = 0; k < 2; k++) {
        final double t = (pulse + k * 0.5) % 1.0;
        canvas.drawCircle(
          p,
          12 + 22 * t,
          _stroke(1.6, gold.withValues(alpha: 0.6 * (1 - t))),
        );
      }
      canvas.drawCircle(p, 15, _fill(gold.withValues(alpha: 0.35)));
      canvas.drawCircle(p, 10, _fill(gold));
      canvas.drawCircle(p, 4.5, _fill(Colors.white));
    }
  }

  @override
  bool shouldRepaint(covariant TrackingMapPainter old) {
    return old.progress != progress || old.pulse != pulse;
  }
}

// ============================================================
// نافذة الاتصال (محاكاة)
// ============================================================
class CallSheet extends StatefulWidget {
  final String name;

  const CallSheet({super.key, required this.name});

  @override
  State<CallSheet> createState() => _CallSheetState();
}

class _CallSheetState extends State<CallSheet> {
  Timer? _timer;
  int seconds = -3; // السالب يعني لسه بيتصل
  bool muted = false;
  bool speaker = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => seconds++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get timeText {
    final int m = seconds ~/ 60;
    final int s = seconds % 60;
    return arDigits('${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}');
  }

  Widget roundButton(IconData icon, bool active, VoidCallback onTap,
      {Color? color}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 62,
        height: 62,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color ?? (active ? Colors.white : whiteAlpha(0.15)),
        ),
        child: Icon(
          icon,
          size: 28,
          color: color != null
              ? Colors.white
              : (active ? darkBlue : Colors.white),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool connected = seconds >= 0;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
        decoration: const BoxDecoration(
          color: darkBlue,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 84,
                height: 84,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: midNavy,
                ),
                child: const Icon(Icons.person, size: 46, color: Colors.white70),
              ),
              const SizedBox(height: 14),
              Text(
                widget.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              connected
                  ? Text(
                      timeText,
                      style: const TextStyle(color: lightBlue2, fontSize: 16),
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'جاري الاتصال',
                          style: TextStyle(color: lightBlue2, fontSize: 16),
                        ),
                        SizedBox(width: 6),
                        AnimatedDots(),
                      ],
                    ),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  roundButton(
                    muted ? Icons.mic_off : Icons.mic,
                    muted,
                    () => setState(() => muted = !muted),
                  ),
                  roundButton(
                    Icons.call_end,
                    false,
                    () => Navigator.pop(context),
                    color: const Color(0xFFE53935),
                  ),
                  roundButton(
                    Icons.volume_up,
                    speaker,
                    () => setState(() => speaker = !speaker),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// شاشة الدردشة (محاكاة)
// ============================================================
class ChatScreen extends StatefulWidget {
  final String name;
  final List<ChatMessage> messages;

  const ChatScreen({super.key, required this.name, required this.messages});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _input = TextEditingController();
  final ScrollController _scroll = ScrollController();
  bool typing = false;
  int replyIndex = 0;

  static const List<String> replies = [
    'تمام، أنا في الطريق',
    'هوصل خلال دقايق إن شاء الله',
    'ممكن توصفلي العنوان أكتر؟',
    'ماشي، متشكر',
  ];

  List<ChatMessage> get messages => widget.messages;

  @override
  void initState() {
    super.initState();
    _scrollToEnd();
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  void _send() {
    final String text = _input.text.trim();
    if (text.isEmpty) return;
    setState(() {
      messages.add(ChatMessage(text, true, nowLabel()));
      typing = true;
    });
    _input.clear();
    _scrollToEnd();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        typing = false;
        messages.add(
          ChatMessage(replies[replyIndex % replies.length], false, nowLabel()),
        );
        replyIndex++;
      });
      _scrollToEnd();
    });
  }

  Widget bubble(ChatMessage m) {
    final double maxW = MediaQuery.of(context).size.width * 0.75;
    return Align(
      // في RTL: start = اليمين (رسائلي)، end = اليسار (رسائل الفني)
      alignment: m.mine
          ? AlignmentDirectional.centerStart
          : AlignmentDirectional.centerEnd,
      child: Container(
        constraints: BoxConstraints(maxWidth: maxW),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: m.mine ? accentBlue : Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              m.text,
              style: TextStyle(
                color: m.mine ? Colors.white : darkBlue,
                fontSize: 14,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              m.time,
              style: TextStyle(
                color: m.mine ? Colors.white70 : Colors.black45,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget typingBubble() {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: whiteAlpha(0.18),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const AnimatedDots(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: darkBlue,
          iconTheme: const IconThemeData(color: Colors.white),
          centerTitle: true,
          title: Column(
            children: [
              Text(
                widget.name,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              const Text(
                'متصل الآن',
                style: TextStyle(color: lightBlue2, fontSize: 11),
              ),
            ],
          ),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  controller: _scroll,
                  padding: const EdgeInsets.all(16),
                  children: [
                    for (final ChatMessage m in messages) bubble(m),
                    if (typing) typingBubble(),
                  ],
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(28),
                          ),
                          child: TextField(
                            controller: _input,
                            onSubmitted: (_) => _send(),
                            textInputAction: TextInputAction.send,
                            decoration: const InputDecoration(
                              hintText: 'اكتب رسالة...',
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: _send,
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: accentBlue,
                          ),
                          // مقلوب عشان السهم يشاور لليسار في RTL
                          child: const Icon(Icons.send_rounded,
                              color: Colors.white, size: 22),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class TamamHousePainter extends CustomPainter {
  static const Color navy = Color(0xFF042C6B);
  static const Color green = Color(0xFF06B67C);

  @override
  void paint(Canvas canvas, Size size) {
    // الرسم على مساحة ٧٥٧×٦٨٤ (مقاسات الصورة الأصلية) ويتكبّر حسب العرض
    canvas.scale(size.width / 757);
    canvas.translate(-588, -296);

    final Paint outline = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 73
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = navy;

    // السقف
    final Path roof = Path()
      ..moveTo(625, 605)
      ..lineTo(967, 332)
      ..lineTo(1308, 605);
    canvas.drawPath(roof, outline);

    // الحيطان والقاعدة بزوايا مدورة
    final Path walls = Path()
      ..moveTo(689, 580)
      ..lineTo(689, 870)
      ..quadraticBezierTo(689, 943, 763, 943)
      ..lineTo(1169, 943)
      ..quadraticBezierTo(1243, 943, 1243, 870)
      ..lineTo(1243, 580);
    canvas.drawPath(walls, outline);

    // المدخنة
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        const Rect.fromLTRB(1152, 345, 1260, 525),
        topLeft: const Radius.circular(14),
        topRight: const Radius.circular(14),
      ),
      Paint()..color = navy,
    );

    // علامة الصح الخضراء
    final Path check = Path()
      ..moveTo(838, 712)
      ..lineTo(932, 808)
      ..lineTo(1120, 616);
    canvas.drawPath(
      check,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 82
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = green,
    );
  }

  @override
  bool shouldRepaint(covariant TamamHousePainter old) => false;
}

class TamamBrandLogo extends StatelessWidget {
  /// العرض الكلي للشعار
  final double width;

  /// false = البيت بس (للأيقونات الصغيرة)
  final bool showText;

  const TamamBrandLogo({super.key, this.width = 220, this.showText = true});

  @override
  Widget build(BuildContext context) {
    // لو من غير كلمات، البيت ياخد العرض كله
    final double houseWidth = showText ? width * 0.42 : width;

    final Widget house = SizedBox(
      width: houseWidth,
      height: houseWidth * 684 / 757,
      child: CustomPaint(painter: TamamHousePainter()),
    );

    if (!showText) return house;

    return SizedBox(
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          house,
          SizedBox(height: width * 0.03),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text(
              'Tamam',
              style: TextStyle(
                color: TamamHousePainter.navy,
                fontSize: width * 0.2,
                fontWeight: FontWeight.w900,
                letterSpacing: width * 0.004,
                height: 1.1,
              ),
            ),
          ),
          Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              'تمام',
              style: TextStyle(
                color: TamamHousePainter.green,
                fontSize: width * 0.15,
                fontWeight: FontWeight.w800,
                height: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class AccountSettingsScreen extends StatefulWidget {
  const AccountSettingsScreen({super.key});

  @override
  State<AccountSettingsScreen> createState() => _AccountSettingsScreenState();
}

class _AccountSettingsScreenState extends State<AccountSettingsScreen> {
  bool pushNotifications = true;
  bool smsNotifications = false;
  bool biometric = false;
  bool darkMode = true;
  String language = 'العربية';

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 22, 4, 10),
      child: Text(
        text,
        style: const TextStyle(
          color: lightBlue2,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget card(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: whiteAlpha(0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: children),
    );
  }

  Widget divider() => Divider(height: 1, color: whiteAlpha(0.12));

  Widget navRow(IconData icon, String title, {String? value, VoidCallback? onTap}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (value != null)
              Text(
                value,
                style: const TextStyle(color: Colors.white54, fontSize: 13),
              ),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_left, color: Colors.white54, size: 22),
          ],
        ),
      ),
    );
  }

  Widget switchRow(
    IconData icon,
    String title,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.white,
            activeTrackColor: TamamHousePainter.green,
          ),
        ],
      ),
    );
  }

  void showEditSheet(String title, String initial) {
    final TextEditingController c = TextEditingController(text: initial);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
            decoration: const BoxDecoration(
              color: darkBlue,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: TextField(
                    controller: c,
                    decoration: const InputDecoration(border: InputBorder.none),
                  ),
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () => Navigator.pop(ctx),
                  child: Container(
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: accentBlue,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Text(
                      'حفظ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showLanguageSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
          decoration: const BoxDecoration(
            color: darkBlue,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final String l in ['العربية', 'English'])
                ListTile(
                  title: Text(l, style: const TextStyle(color: Colors.white)),
                  trailing: language == l
                      ? const Icon(Icons.check, color: TamamHousePainter.green)
                      : null,
                  onTap: () {
                    setState(() => language = l);
                    Navigator.pop(ctx);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  void confirmDelete() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: darkBlue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: const Text(
            'حذف الحساب؟',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: const Text(
            'سيتم حذف حسابك وكل بياناتك نهائياً ولا يمكن التراجع.',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('رجوع', style: TextStyle(color: lightBlue2)),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'حذف',
                style: TextStyle(color: Color(0xFFE57373)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'إعدادات الحساب',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: darkBlue,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sectionTitle('المعلومات الشخصية'),
                card([
                  navRow(Icons.person, 'الاسم', value: 'سيد موسى',
                      onTap: () => showEditSheet('تعديل الاسم', 'سيد موسى')),
                  divider(),
                  navRow(Icons.phone, 'رقم الهاتف', value: '01000000000',
                      onTap: () => showEditSheet('تعديل رقم الهاتف', '01000000000')),
                  divider(),
                  navRow(Icons.email, 'البريد الإلكتروني',
                      value: 'sayed@tamam.com',
                      onTap: () => showEditSheet('تعديل البريد', 'sayed@tamam.com')),
                  divider(),
                  navRow(Icons.location_on, 'العنوان', value: 'القاهرة، مصر',
                      onTap: () => showEditSheet('تعديل العنوان', 'القاهرة، مصر')),
                ]),
                sectionTitle('الأمان'),
                card([
                  navRow(Icons.lock, 'تغيير كلمة المرور',
                      onTap: () => showEditSheet('كلمة المرور الجديدة', '')),
                  divider(),
                  switchRow(Icons.fingerprint, 'الدخول بالبصمة', biometric,
                      (v) => setState(() => biometric = v)),
                ]),
                sectionTitle('الإشعارات'),
                card([
                  switchRow(Icons.notifications, 'إشعارات التطبيق',
                      pushNotifications,
                      (v) => setState(() => pushNotifications = v)),
                  divider(),
                  switchRow(Icons.sms, 'رسائل SMS', smsNotifications,
                      (v) => setState(() => smsNotifications = v)),
                ]),
                sectionTitle('التفضيلات'),
                card([
                  navRow(Icons.language, 'اللغة',
                      value: language, onTap: showLanguageSheet),
                  divider(),
                  switchRow(Icons.dark_mode, 'الوضع الليلي', darkMode,
                      (v) => setState(() => darkMode = v)),
                ]),
                sectionTitle('الحساب'),
                card([
                  navRow(Icons.delete_forever, 'حذف الحساب',
                      onTap: confirmDelete),
                ]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  // الطريقة الافتراضية: wallet أو card1 أو vodafone أو instapay أو cash
  String selected = 'wallet';

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 22, 4, 10),
      child: Text(
        text,
        style: const TextStyle(
          color: lightBlue2,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget radio(bool on) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: on ? TamamHousePainter.green : Colors.transparent,
        border: Border.all(
          color: on ? TamamHousePainter.green : Colors.white54,
          width: 2,
        ),
      ),
      child: on
          ? const Icon(Icons.check, size: 15, color: Colors.white)
          : null,
    );
  }

  Widget methodRow({
    required String id,
    required IconData icon,
    required String title,
    String? subtitle,
    Color iconBg = accentBlue,
  }) {
    final bool on = selected == id;
    return GestureDetector(
      onTap: () => setState(() => selected = id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: whiteAlpha(on ? 0.2 : 0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: on ? TamamHousePainter.green : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(shape: BoxShape.circle, color: iconBg),
              child: Icon(icon, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (on)
              Container(
                margin: const EdgeInsets.only(left: 10),
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: TamamHousePainter.green.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'الافتراضي',
                  style: TextStyle(
                    color: TamamHousePainter.green,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            radio(on),
          ],
        ),
      ),
    );
  }

  Widget walletCard() {
    final bool on = selected == 'wallet';
    return GestureDetector(
      onTap: () => setState(() => selected = 'wallet'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [accentBlue, midNavy],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: on ? TamamHousePainter.green : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'محفظة تمام',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  ValueListenableBuilder<double>(
  valueListenable: walletBalance,
  builder: (context, v, _) => Text(
    formatMoney(v),
    style: const TextStyle(
      color: Colors.white,
      fontSize: 26,
      fontWeight: FontWeight.bold,
    ),
  ),
),
                  if (on) ...[
                    const SizedBox(height: 8),
                    const Text(
                      'الطريقة الافتراضية',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            radio(on),
          ],
        ),
      ),
    );
  }

  Widget bankCard() {
    final bool on = selected == 'card1';
    return GestureDetector(
      onTap: () => setState(() => selected = 'card1'),
      child: Container(
        width: double.infinity,
        height: 150,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A237E), Color(0xFF3949AB)],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: on ? TamamHousePainter.green : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.contactless, color: Colors.white70),
                const Spacer(),
                const Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    'VISA',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                radio(on),
              ],
            ),
            const Spacer(),
            const Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                '••••  ••••  ••••  4242',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'سيد موسى',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    '08/28',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void showAddSheet() {
    Widget option(IconData icon, String label) {
      return ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: accentBlue,
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        title: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(Icons.chevron_left, color: Colors.white54),
        onTap: () => Navigator.pop(context),
      );
    }

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 28),
          decoration: const BoxDecoration(
            color: darkBlue,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(8, 0, 8, 10),
                child: Text(
                  'إضافة طريقة دفع',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              option(Icons.credit_card, 'كارت بنكي'),
              option(Icons.phone_android, 'محفظة إلكترونية'),
              option(Icons.account_balance, 'حساب بنكي'),
            ],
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
        appBar: AppBar(
          title: const Text(
            'طرق الدفع',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: darkBlue,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sectionTitle('المحفظة'),
                walletCard(),
                sectionTitle('الكروت البنكية'),
                bankCard(),
                sectionTitle('المحافظ الإلكترونية'),
                methodRow(
                  id: 'vodafone',
                  icon: Icons.phone_android,
                  title: 'فودافون كاش',
                  subtitle: '010•••••678',
                  iconBg: const Color(0xFFE53935),
                ),
                methodRow(
                  id: 'instapay',
                  icon: Icons.account_balance,
                  title: 'إنستاباي',
                  subtitle: 'sayed@instapay',
                  iconBg: const Color(0xFF7B1FA2),
                ),
                sectionTitle('أخرى'),
                methodRow(
                  id: 'cash',
                  icon: Icons.payments,
                  title: 'الدفع نقداً',
                  subtitle: 'ادفع للفني عند انتهاء الخدمة',
                  iconBg: const Color(0xFF43A047),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: showAddSheet,
                  child: Container(
                    height: 54,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(27),
                      border: Border.all(color: lightBlue2, width: 1.5),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_rounded, color: lightBlue2),
                        SizedBox(width: 8),
                        Text(
                          'إضافة طريقة دفع جديدة',
                          style: TextStyle(
                            color: lightBlue2,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  int openFaq = -1;

  // رسائل دردشة الدعم محفوظة هنا عشان تفضل لما تقفل الدردشة
  final List<ChatMessage> supportMessages = [
    ChatMessage('أهلاً بك في دعم تمام، كيف نقدر نساعدك؟', false, nowLabel()),
  ];

  static const List<List<String>> faqs = [
    [
      'كيف أطلب خدمة؟',
      'اختر القطاع من الصفحة الرئيسية، ثم حدد الخدمة المطلوبة، وبعدها يبدأ الرادار بالبحث عن أقرب فني متاح لك.',
    ],
    [
      'كيف ألغي طلب؟',
      'تقدر تلغي الطلب من شاشة الانتظار أو من شاشة تتبع الفني بالضغط على "إلغاء الطلب".',
    ],
    [
      'كيف أشحن المحفظة؟',
      'من تبويب "تمام باي" اضغط على "إضافة رصيد"، واختر طريقة الدفع المناسبة لك.',
    ],
    [
      'ما هي طرق الدفع المتاحة؟',
      'المحفظة، الكروت البنكية، فودافون كاش، إنستاباي، أو الدفع نقداً للفني بعد انتهاء الخدمة.',
    ],
    [
      'كيف أقيّم الفني؟',
      'بعد انتهاء الخدمة هتظهر لك شاشة التقييم، تقدر تختار عدد النجوم وتكتب تعليقك.',
    ],
  ];

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 22, 4, 10),
      child: Text(
        text,
        style: const TextStyle(
          color: lightBlue2,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget quickButton(IconData icon, String label, Color bg, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 92,
          decoration: BoxDecoration(
            color: whiteAlpha(0.15),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(shape: BoxShape.circle, color: bg),
                child: Icon(icon, color: Colors.white, size: 22),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget faqItem(int i) {
    final bool open = openFaq == i;
    return GestureDetector(
      onTap: () => setState(() => openFaq = open ? -1 : i),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: whiteAlpha(open ? 0.2 : 0.12),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    faqs[i][0],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: open ? 0.5 : 0,
                  duration: const Duration(milliseconds: 250),
                  child: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: open
                  ? Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        faqs[i][1],
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.6,
                        ),
                      ),
                    )
                  : const SizedBox(width: double.infinity, height: 0),
            ),
          ],
        ),
      ),
    );
  }

  void showReportSheet() {
    Widget option(IconData icon, String label) {
      return ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: accentBlue,
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        title: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(Icons.chevron_left, color: Colors.white54),
        onTap: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم استلام بلاغك، سنتواصل معك قريباً'),
            ),
          );
        },
      );
    }

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 28),
          decoration: const BoxDecoration(
            color: darkBlue,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(8, 0, 8, 10),
                child: Text(
                  'ما نوع المشكلة؟',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              option(Icons.receipt_long, 'مشكلة في طلب'),
              option(Icons.engineering, 'مشكلة مع فني'),
              option(Icons.payments, 'مشكلة في الدفع'),
              option(Icons.bug_report, 'مشكلة في التطبيق'),
            ],
          ),
        ),
      ),
    );
  }

  void openCall() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const CallSheet(name: 'دعم تمام'),
    );
  }

  void openChat() {
    Navigator.push(
      context,
      smoothRoute(ChatScreen(name: 'دعم تمام', messages: supportMessages)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'الدعم والمساعدة',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: darkBlue,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sectionTitle('تواصل معنا'),
                Row(
                  children: [
                    quickButton(Icons.call, 'اتصال', accentBlue, openCall),
                    const SizedBox(width: 10),
                    quickButton(
                      Icons.chat_bubble_rounded,
                      'دردشة',
                      TamamHousePainter.green,
                      openChat,
                    ),
                    const SizedBox(width: 10),
                    quickButton(
                      Icons.message,
                      'واتساب',
                      const Color(0xFF25D366),
                      () {},
                    ),
                  ],
                ),
                sectionTitle('الأسئلة الشائعة'),
                for (int i = 0; i < faqs.length; i++) faqItem(i),
                sectionTitle('الإبلاغ عن مشكلة'),
                GestureDetector(
                  onTap: showReportSheet,
                  child: Container(
                    height: 54,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE57373).withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(27),
                      border: Border.all(
                        color: const Color(0xFFE57373),
                        width: 1.5,
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.flag_rounded, color: Color(0xFFE57373)),
                        SizedBox(width: 8),
                        Text(
                          'الإبلاغ عن مشكلة',
                          style: TextStyle(
                            color: Color(0xFFE57373),
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                sectionTitle('ساعات العمل'),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: whiteAlpha(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.access_time, color: lightBlue2),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'الدعم متاح كل يوم من ٩ ص لـ ١٢ م',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                           fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 
// ============================================================
// تسجيل الدخول
// ============================================================

// بعد نجاح أي طريقة دخول: يفتح StartPage ويمسح اللي قبلها
void goToStart(BuildContext context) {
  Navigator.pushAndRemoveUntil(
    context,
    smoothRoute(const StartPage()),
    (route) => false,
  );
}

// محاكاة الدخول بحساب خارجي: تحميل ثانيتين وبعدها يدخل
void simulateSocialLogin(BuildContext context) {
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Center(
      child: CircularProgressIndicator(color: TamamHousePainter.green),
    ),
  );
  Future.delayed(const Duration(seconds: 2), () {
    if (!context.mounted) return;
    Navigator.pop(context);
    goToStart(context);
  });
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Widget loginButton({
    required IconData icon,
    required String label,
    required Color bg,
    required Color fg,
    required VoidCallback onTap,
    Color? border,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(27),
          border: border != null ? Border.all(color: border, width: 1.5) : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: fg, size: 24),
            Expanded(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: fg,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 24),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 30, 24, 20),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const TamamBrandLogo(width: 130),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'أهلاً بك في تمام',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'سجّل دخولك للمتابعة',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 32),
                  loginButton(
                    icon: Icons.phone_android,
                    label: 'المتابعة برقم الموبايل',
                    bg: TamamHousePainter.green,
                    fg: Colors.white,
                    onTap: () => Navigator.push(
                      context,
                      smoothRoute(const PhoneLoginScreen()),
                    ),
                  ),
                  loginButton(
                    icon: Icons.email_outlined,
                    label: 'المتابعة بالبريد الإلكتروني',
                    bg: accentBlue,
                    fg: Colors.white,
                    onTap: () => Navigator.push(
                      context,
                      smoothRoute(const EmailLoginScreen()),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(child: Container(height: 1, color: whiteAlpha(0.25))),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'أو',
                          style: TextStyle(color: Colors.white54, fontSize: 13),
                        ),
                      ),
                      Expanded(child: Container(height: 1, color: whiteAlpha(0.25))),
                    ],
                  ),
                  const SizedBox(height: 18),
                  loginButton(
                    icon: Icons.apple,
                    label: 'المتابعة بحساب أبل',
                    bg: Colors.white,
                    fg: Colors.black,
                    onTap: () => simulateSocialLogin(context),
                  ),
                  loginButton(
                    icon: Icons.g_mobiledata,
                    label: 'المتابعة بحساب جوجل',
                    bg: Colors.transparent,
                    fg: Colors.white,
                    border: Colors.white54,
                    onTap: () => simulateSocialLogin(context),
                  ),
                  loginButton(
                    icon: Icons.facebook,
                    label: 'المتابعة بفيسبوك',
                    bg: const Color(0xFF1877F2),
                    fg: Colors.white,
                    onTap: () => simulateSocialLogin(context),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'بالمتابعة أنت توافق على الشروط والأحكام وسياسة الخصوصية',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 11,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}   
// ---------- الدخول برقم الموبايل ----------
class PhoneLoginScreen extends StatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends State<PhoneLoginScreen> {
  final TextEditingController _phone = TextEditingController();
  bool valid = false;

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'رقم الموبايل',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: darkBlue,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                const Text(
                  'ما هو رقم موبايلك؟',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'سنرسل لك كود تحقق على هذا الرقم',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Row(
                      children: [
                        const Text(
                          '+20',
                          style: TextStyle(
                            color: darkBlue,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(width: 1, height: 28, color: Colors.black26),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _phone,
                            keyboardType: TextInputType.phone,
                            maxLength: 11,
                            onChanged: (v) =>
                                setState(() => valid = v.length == 11),
                            decoration: const InputDecoration(
                              hintText: '01000000000',
                              border: InputBorder.none,
                              counterText: '',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: valid
                      ? () => Navigator.push(
                            context,
                            smoothRoute(OtpScreen(phone: _phone.text)),
                          )
                      : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 54,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: valid ? TamamHousePainter.green : whiteAlpha(0.15),
                      borderRadius: BorderRadius.circular(27),
                    ),
                    child: Text(
                      'إرسال الكود',
                      style: TextStyle(
                        color: valid ? Colors.white : Colors.white54,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------- كود التحقق ----------
class OtpScreen extends StatefulWidget {
  final String phone;

  const OtpScreen({super.key, required this.phone});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController _code = TextEditingController();
  final FocusNode _focus = FocusNode();
  Timer? _timer;
  int resendSeconds = 30;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (resendSeconds > 0) setState(() => resendSeconds--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onChanged(String v) {
    setState(() {});
    if (v.length == 4) {
      FocusScope.of(context).unfocus();
      Future.delayed(const Duration(milliseconds: 400), () {
        if (!mounted) return;
        goToStart(context);
      });
    }
  }

  Widget box(int i) {
    final String text = _code.text;
    final bool filled = i < text.length;
    final bool current = i == text.length;
    return Container(
      width: 62,
      height: 70,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: whiteAlpha(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: current ? TamamHousePainter.green : Colors.transparent,
          width: 2,
        ),
      ),
      child: Text(
        filled ? arDigits(text[i]) : '',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'كود التحقق',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: darkBlue,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 10),
                const Text(
                  'أدخل الكود المرسل',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'أرسلنا كود من ٤ أرقام إلى ${arDigits(widget.phone)}',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 28),
                GestureDetector(
                  onTap: () => _focus.requestFocus(),
                  child: Stack(
                    children: [
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (int i = 0; i < 4; i++) ...[
                              box(i),
                              if (i < 3) const SizedBox(width: 12),
                            ],
                          ],
                        ),
                      ),
                      // حقل مخفي بياخد الكتابة
                      Positioned.fill(
                        child: Opacity(
                          opacity: 0,
                          child: TextField(
                            controller: _code,
                            focusNode: _focus,
                            autofocus: true,
                            keyboardType: TextInputType.number,
                            maxLength: 4,
                            onChanged: _onChanged,
                            decoration:
                                const InputDecoration(counterText: ''),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                resendSeconds > 0
                    ? Text(
                        arDigits('إعادة الإرسال بعد $resendSeconds ثانية'),
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 13,
                        ),
                      )
                    : GestureDetector(
                        onTap: () => setState(() => resendSeconds = 30),
                        child: const Text(
                          'إعادة إرسال الكود',
                          style: TextStyle(
                            color: lightBlue2,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------- الدخول بالبريد الإلكتروني ----------
class EmailLoginScreen extends StatefulWidget {
  const EmailLoginScreen({super.key});

  @override
  State<EmailLoginScreen> createState() => _EmailLoginScreenState();
}

class _EmailLoginScreenState extends State<EmailLoginScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _pass = TextEditingController();
  bool hidePass = true;

  bool get valid => _email.text.contains('@') && _pass.text.length >= 6;

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  Widget field({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
    Widget? suffix,
    TextInputType? type,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: darkBlue),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: obscure,
              keyboardType: type,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
              ),
            ),
          ),
          if (suffix != null) suffix,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'البريد الإلكتروني',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: darkBlue,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                const Text(
                  'سجّل دخولك',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'أدخل بريدك وكلمة المرور',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 28),
                field(
                  controller: _email,
                  hint: 'البريد الإلكتروني',
                  icon: Icons.email_outlined,
                  type: TextInputType.emailAddress,
                ),
                field(
                  controller: _pass,
                  hint: 'كلمة المرور',
                  icon: Icons.lock_outline,
                  obscure: hidePass,
                  suffix: GestureDetector(
                    onTap: () => setState(() => hidePass = !hidePass),
                    child: Icon(
                      hidePass ? Icons.visibility_off : Icons.visibility,
                      color: Colors.black45,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: valid ? () => goToStart(context) : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 54,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: valid ? TamamHousePainter.green : whiteAlpha(0.15),
                      borderRadius: BorderRadius.circular(27),
                    ),
                    child: Text(
                      'تسجيل الدخول',
                      style: TextStyle(
                        color: valid ? Colors.white : Colors.white54,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Center(
                  child: Text(
                    'نسيت كلمة المرور؟',
                    style: TextStyle(
                      color: lightBlue2,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class RatingScreen extends StatefulWidget {
  final String techName;

  const RatingScreen({super.key, required this.techName});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  int stars = 0;
  final Set<String> tags = {};
  final TextEditingController _comment = TextEditingController();

  static const List<String> tagOptions = [
    'ملتزم بالموعد',
    'شغل نظيف',
    'تعامل محترم',
    'سعر مناسب',
    'سرعة في الإنجاز',
    'خبرة عالية',
  ];

  static const List<String> starLabels = [
    'اضغط على النجوم للتقييم',
    'سيئ جداً',
    'سيئ',
    'مقبول',
    'جيد',
    'ممتاز',
  ];

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  void _goHome() {
    Navigator.pushAndRemoveUntil(
      context,
      smoothRoute(const MainPage()),
      (route) => false,
    );
  }

  void _submit() {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: darkBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Column(
            children: [
              Icon(Icons.check_circle,
                  color: TamamHousePainter.green, size: 54),
              SizedBox(height: 10),
              Text(
                'شكراً لك',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: const Text(
            'تم إرسال تقييمك بنجاح',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  _goHome();
                },
                child: const Text(
                  'العودة للرئيسية',
                  style: TextStyle(
                    color: lightBlue2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget tagChip(String label) {
    final bool on = tags.contains(label);
    return GestureDetector(
      onTap: () => setState(() {
        if (on) {
          tags.remove(label);
        } else {
          tags.add(label);
        }
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: on ? accentBlue : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: on ? accentBlue : Colors.white54,
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: on ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool canSubmit = stars > 0;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'تقييم الخدمة',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: darkBlue,
          automaticallyImplyLeading: false,
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 6),
                Container(
                  width: 90,
                  height: 90,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: midNavy,
                  ),
                  child: const Icon(Icons.person,
                      size: 50, color: Colors.white70),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.techName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'كيف كانت تجربتك مع الفني؟',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 22),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (int i = 1; i <= 5; i++)
                        GestureDetector(
                          onTap: () => setState(() => stars = i),
                          child: AnimatedScale(
                            scale: i <= stars ? 1.1 : 1.0,
                            duration: const Duration(milliseconds: 200),
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              child: Icon(
                                i <= stars
                                    ? Icons.star_rounded
                                    : Icons.star_outline_rounded,
                                size: 48,
                                color: i <= stars
                                    ? const Color(0xFFF5C451)
                                    : Colors.white38,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  starLabels[stars],
                  style: TextStyle(
                    color: stars > 0
                        ? const Color(0xFFF5C451)
                        : Colors.white54,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                Align(
                  alignment: Alignment.centerRight,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [for (final String t in tagOptions) tagChip(t)],
                  ),
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TextField(
                    controller: _comment,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'اكتب تعليقك (اختياري)',
                      border: InputBorder.none,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                GestureDetector(
                  onTap: canSubmit ? _submit : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 54,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: canSubmit
                          ? TamamHousePainter.green
                          : whiteAlpha(0.15),
                      borderRadius: BorderRadius.circular(27),
                    ),
                    child: Text(
                      'إرسال التقييم',
                      style: TextStyle(
                        color: canSubmit ? Colors.white : Colors.white54,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: _goHome,
                  child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'تخطي',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// ============================================================
// تمام باي: الرصيد والمعاملات
// ============================================================
final ValueNotifier<double> walletBalance = ValueNotifier<double>(10000.50);

class WalletTx {
  final String title;
  final double amount;
  final String time;
  final String? tech;
  final String kind; // 'wallet' أو 'service'
  final String pay; // 'wallet' أو 'cash'
  final DateTime date;

  WalletTx(
    this.title,
    this.amount,
    this.time, {
    this.tech,
    this.kind = 'wallet',
    this.pay = 'wallet',
    DateTime? date,
  }) : date = date ?? DateTime.now();
}

final ValueNotifier<List<WalletTx>> walletTxs =
    ValueNotifier<List<WalletTx>>([]);

String formatMoney(double v) {
  final List<String> parts = v.toStringAsFixed(2).split('.');
  final String whole = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (m) => ',',
  );
  return '$whole.${parts[1]} ج.م.';
}

class AddBalanceScreen extends StatefulWidget {
  const AddBalanceScreen({super.key});

  @override
  State<AddBalanceScreen> createState() => _AddBalanceScreenState();
}

class _AddBalanceScreenState extends State<AddBalanceScreen> {
  final TextEditingController _amount = TextEditingController();
  String method = 'card1';
  bool loading = false;

  static const List<int> quick = [100, 200, 500, 1000];
  static const List<List<String>> methods = [
    ['card1', 'كارت بنكي', 'VISA •••• 4242'],
    ['vodafone', 'فودافون كاش', '010•••••678'],
    ['instapay', 'إنستاباي', 'sayed@instapay'],
  ];
  static const Map<String, IconData> methodIcons = {
    'card1': Icons.credit_card,
    'vodafone': Icons.phone_android,
    'instapay': Icons.account_balance,
  };

  double get value => double.tryParse(_amount.text.trim()) ?? 0;
  bool get valid => value > 0 && !loading;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _confirm() {
    if (!valid) return;
    FocusScope.of(context).unfocus();
    setState(() => loading = true);
    final double added = value;

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      walletBalance.value += added;
      walletTxs.value = [
        WalletTx('إضافة رصيد', added, nowLabel()),
        ...walletTxs.value,
      ];
      setState(() => loading = false);
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            backgroundColor: darkBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            title: const Column(
              children: [
                Icon(Icons.check_circle,
                    color: TamamHousePainter.green, size: 54),
                SizedBox(height: 10),
                Text(
                  'تمت الإضافة',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            content: Text(
              'تمت إضافة ${formatMoney(added)} إلى محفظتك',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70),
            ),
            actions: [
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'تمام',
                    style: TextStyle(
                      color: lightBlue2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget quickChip(int q) {
    final bool on = _amount.text == '$q';
    return GestureDetector(
      onTap: () => setState(() => _amount.text = '$q'),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: on ? accentBlue : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: on ? accentBlue : Colors.white54,
            width: 1.5,
          ),
        ),
        child: Text(
          '$q',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget methodRow(List<String> m) {
    final bool on = method == m[0];
    return GestureDetector(
      onTap: () => setState(() => method = m[0]),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: whiteAlpha(on ? 0.2 : 0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: on ? TamamHousePainter.green : Colors.transparent,
            width: 1.5,
          ),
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
              child: Icon(methodIcons[m[0]], color: Colors.white, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    m[1],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    m[2],
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (on)
              const Icon(Icons.check_circle, color: TamamHousePainter.green),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'إضافة رصيد',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: darkBlue,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'المبلغ',
                  style: TextStyle(
                    color: lightBlue2,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _amount,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (_) => setState(() {}),
                          style: const TextStyle(
                            color: darkBlue,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                          decoration: const InputDecoration(
                            hintText: '0',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      const Text(
                        'ج.م.',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [for (final int q in quick) quickChip(q)],
                ),
                const SizedBox(height: 26),
                const Text(
                  'طريقة الدفع',
                  style: TextStyle(
                    color: lightBlue2,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                for (final List<String> m in methods) methodRow(m),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: valid ? _confirm : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 54,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: valid
                          ? TamamHousePainter.green
                          : whiteAlpha(0.15),
                      borderRadius: BorderRadius.circular(27),
                    ),
                    child: loading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'تأكيد الإضافة',
                            style: TextStyle(
                              color: valid ? Colors.white : Colors.white54,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// ============================================================
// التحويل
// ============================================================
class TransferScreen extends StatefulWidget {
  final String? initialPhone;

  const TransferScreen({super.key, this.initialPhone});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _amount = TextEditingController();
  bool loading = false;
    @override
  void initState() {
    super.initState();
    if (widget.initialPhone != null) _phone.text = widget.initialPhone!;
  }

  double get value => double.tryParse(_amount.text.trim()) ?? 0;
  bool get phoneOk => _phone.text.length == 11;
  bool get enough => value <= walletBalance.value;
  bool get valid => phoneOk && value > 0 && enough && !loading;

  @override
  void dispose() {
    _phone.dispose();
    _amount.dispose();
    super.dispose();
  }

  Future<void> _askConfirm() async {
    if (!valid) return;
    FocusScope.of(context).unfocus();
    final double sent = value;
    final String to = _phone.text;

    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: darkBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text(
            'تأكيد التحويل',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: Text(
            'هل تريد تحويل ${formatMoney(sent)} إلى ${arDigits(to)}؟',
            style: const TextStyle(color: Colors.white70, height: 1.6),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('رجوع', style: TextStyle(color: lightBlue2)),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text(
                'تأكيد',
                style: TextStyle(
                  color: TamamHousePainter.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (ok == true) _send(sent, to);
  }

  void _send(double sent, String to) {
    setState(() => loading = true);

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      walletBalance.value -= sent;
      walletTxs.value = [
        WalletTx('تحويل إلى ${arDigits(to)}', -sent, nowLabel()),
        ...walletTxs.value,
      ];
      setState(() => loading = false);

      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            backgroundColor: darkBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            title: const Column(
              children: [
                Icon(Icons.check_circle,
                    color: TamamHousePainter.green, size: 54),
                SizedBox(height: 10),
                Text(
                  'تم التحويل',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            content: Text(
              'تم تحويل ${formatMoney(sent)} بنجاح',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70),
            ),
            actions: [
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'تمام',
                    style: TextStyle(
                      color: lightBlue2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool showError = value > 0 && !enough;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تحويل', style: TextStyle(color: Colors.white)),
          centerTitle: true,
          backgroundColor: darkBlue,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: whiteAlpha(0.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Text(
                        'رصيدك الحالي',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const Spacer(),
                      ValueListenableBuilder<double>(
                        valueListenable: walletBalance,
                        builder: (context, v, _) => Text(
                          formatMoney(v),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'رقم المستلم',
                  style: TextStyle(
                    color: lightBlue2,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Row(
                      children: [
                        const Icon(Icons.person, color: darkBlue),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _phone,
                            keyboardType: TextInputType.phone,
                            maxLength: 11,
                            onChanged: (_) => setState(() {}),
                            decoration: const InputDecoration(
                              hintText: '01000000000',
                              border: InputBorder.none,
                              counterText: '',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'المبلغ',
                  style: TextStyle(
                    color: lightBlue2,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: showError
                          ? const Color(0xFFE57373)
                          : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _amount,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (_) => setState(() {}),
                          style: const TextStyle(
                            color: darkBlue,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                          decoration: const InputDecoration(
                            hintText: '0',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      const Text(
                        'ج.م.',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                if (showError) ...[
                  const SizedBox(height: 8),
                  const Text(
                    'الرصيد غير كافٍ',
                    style: TextStyle(
                      color: Color(0xFFE57373),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
                const SizedBox(height: 28),
                GestureDetector(
                  onTap: valid ? _askConfirm : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 54,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: valid
                          ? TamamHousePainter.green
                          : whiteAlpha(0.15),
                      borderRadius: BorderRadius.circular(27),
                    ),
                    child: loading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'متابعة',
                            style: TextStyle(
                              color: valid ? Colors.white : Colors.white54,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// ============================================================
// التحويل السريع: جهات محفوظة
// ============================================================
class QuickContact {
  final String name;
  final String phone;
  const QuickContact(this.name, this.phone);
}

final ValueNotifier<List<QuickContact>> quickContacts =
    ValueNotifier<List<QuickContact>>([]);

class QuickTransferRow extends StatelessWidget {
  const QuickTransferRow({super.key});

  static const List<Color> colors = [
    accentBlue,
    Color(0xFF7B1FA2),
    Color(0xFF43A047),
    Color(0xFFE57C23),
  ];

  void showAddSheet(BuildContext context) {
    if (quickContacts.value.length >= 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('وصلت للحد الأقصى (٤ جهات)')),
      );
      return;
    }

    final TextEditingController nameC = TextEditingController();
    final TextEditingController phoneC = TextEditingController();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final bool ok =
              nameC.text.trim().isNotEmpty && phoneC.text.length == 11;

          Widget field(
            TextEditingController c,
            String hint,
            IconData icon, {
            TextInputType? type,
            int? maxLength,
          }) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Icon(icon, color: darkBlue),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: c,
                      keyboardType: type,
                      maxLength: maxLength,
                      onChanged: (_) => setSheet(() {}),
                      decoration: InputDecoration(
                        hintText: hint,
                        border: InputBorder.none,
                        counterText: '',
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return Directionality(
            textDirection: TextDirection.rtl,
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
                decoration: const BoxDecoration(
                  color: darkBlue,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'إضافة جهة تحويل',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    field(nameC, 'الاسم', Icons.person),
                    field(
                      phoneC,
                      'رقم الموبايل (١١ رقم)',
                      Icons.phone,
                      type: TextInputType.phone,
                      maxLength: 11,
                    ),
                    const SizedBox(height: 4),
                    GestureDetector(
                      onTap: ok
                          ? () {
                              quickContacts.value = [
                                ...quickContacts.value,
                                QuickContact(nameC.text.trim(), phoneC.text),
                              ];
                              Navigator.pop(ctx);
                            }
                          : null,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        height: 50,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color:
                              ok ? TamamHousePainter.green : whiteAlpha(0.15),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          'حفظ',
                          style: TextStyle(
                            color: ok ? Colors.white : Colors.white54,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget emptyCircle() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: whiteAlpha(0.15),
        border: Border.all(color: Colors.white54, width: 1.5),
      ),
    );
  }

  Widget slot(BuildContext context, List<QuickContact> list, int i) {
    if (i >= list.length) {
      return SizedBox(width: 60, child: Center(child: emptyCircle()));
    }
    final QuickContact c = list[i];
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        smoothRoute(TransferScreen(initialPhone: c.phone)),
      ),
      child: SizedBox(
        width: 60,
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors[i],
              ),
              child: Text(
                c.name.substring(0, 1),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              c.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<QuickContact>>(
      valueListenable: quickContacts,
      builder: (context, list, _) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (int i = 0; i < 4; i++) slot(context, list, i),
            GestureDetector(
              onTap: () => showAddSheet(context),
              child: SizedBox(
                width: 60,
                child: Center(
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: whiteAlpha(0.15),
                      border: Border.all(color: Colors.white54, width: 1.5),
                    ),
                    child: const Icon(Icons.add, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
  }
  // ============================================================
// كل المعاملات
// ============================================================
class AllTransactionsScreen extends StatefulWidget {
  const AllTransactionsScreen({super.key});

  @override
  State<AllTransactionsScreen> createState() => _AllTransactionsScreenState();
}

class _AllTransactionsScreenState extends State<AllTransactionsScreen> {
  int filter = 0; // 0 الكل، 1 الإضافات، 2 التحويلات

  Widget filterChip(String label, int index) {
    final bool selected = filter == index;
    return GestureDetector(
      onTap: () => setState(() => filter = index),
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

  Widget tile(WalletTx t) {
    final bool incoming = t.amount >= 0;
    return Container(
      height: 64,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: whiteAlpha(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: incoming ? accentBlue : const Color(0xFFE57373),
            ),
            child: Icon(
              incoming ? Icons.add : Icons.arrow_upward,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  t.time,
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            '${incoming ? '+' : '-'}${formatMoney(t.amount.abs())}',
            style: TextStyle(
              color: incoming
                  ? TamamHousePainter.green
                  : const Color(0xFFE57373),
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'كل المعاملات',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: darkBlue,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: ValueListenableBuilder<List<WalletTx>>(
            valueListenable: walletTxs,
            builder: (context, all, _) {
              final List<WalletTx> shown = all.where((t) {
  if (t.kind == 'service' && t.pay == 'cash') return false;
  if (filter == 1) return t.amount >= 0;
  if (filter == 2) return t.amount < 0;
  return true;
}).toList();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                    child: Row(
                      children: [
                        filterChip('الكل', 0),
                        const SizedBox(width: 10),
                        filterChip('الإضافات', 1),
                        const SizedBox(width: 10),
                        filterChip('التحويلات', 2),
                      ],
                    ),
                  ),
                  Expanded(
                    child: shown.isEmpty
                        ? const Center(
                            child: Text(
                              'لا توجد معاملات بعد',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 15,
                              ),
                            ),
                          )
                        : ListView(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                            children: [for (final WalletTx t in shown) tile(t)],
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
// ============================================================
// فاتورة الخدمة
// ============================================================
class InvoiceScreen extends StatefulWidget {
  final String techName;

  const InvoiceScreen({super.key, required this.techName});

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  static const double price = 340;
  static const String serviceName = 'المقاول العام ومقاول البناء';

  String method = 'wallet';
  bool loading = false;

  @override
  void initState() {
    super.initState();
    // لو الرصيد مش كفاية نبدأ بالدفع نقداً
    if (walletBalance.value < price) method = 'cash';
  }

  bool get enough => walletBalance.value >= price;
  bool get canPay => !loading && (method == 'cash' || enough);

  void _pay() {
    if (!canPay) return;
    setState(() => loading = true);

    Future.delayed(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      if (method == 'wallet') walletBalance.value -= price;
      walletTxs.value = [
        WalletTx(
          serviceName,
          -price,
          nowLabel(),
          tech: widget.techName,
          kind: 'service',
          pay: method,
        ),
        ...walletTxs.value,
      ];
      Navigator.pushReplacement(
        context,
        smoothRoute(RatingScreen(techName: widget.techName)),
      );
    });
  }

  Widget line(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.black54, fontSize: 14),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.left,
              style: TextStyle(
                color: darkBlue,
                fontSize: bold ? 18 : 14,
                fontWeight: bold ? FontWeight.bold : FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget methodRow({
    required String id,
    required IconData icon,
    required String title,
    required String subtitle,
    bool disabled = false,
  }) {
    final bool on = method == id;
    return GestureDetector(
      onTap: disabled || loading ? null : () => setState(() => method = id),
      child: Opacity(
        opacity: disabled ? 0.5 : 1,
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: whiteAlpha(on ? 0.2 : 0.12),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: on ? TamamHousePainter.green : Colors.transparent,
              width: 1.5,
            ),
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
                child: Icon(icon, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: disabled
                            ? const Color(0xFFE57373)
                            : Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              if (on)
                const Icon(Icons.check_circle, color: TamamHousePainter.green),
            ],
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
        appBar: AppBar(
          title: const Text(
            'فاتورة الخدمة',
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: darkBlue,
          automaticallyImplyLeading: false,
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: navyBackground,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      line('الخدمة', serviceName),
                      line('الفني', widget.techName),
                      line('التاريخ', dateLabel(DateTime.now())),
                      const Divider(height: 22),
                      line('الإجمالي', formatMoney(price), bold: true),
                    ],
                  ),
                ),
                const SizedBox(height: 26),
                const Text(
                  'طريقة الدفع',
                  style: TextStyle(
                    color: lightBlue2,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                ValueListenableBuilder<double>(
                  valueListenable: walletBalance,
                  builder: (context, bal, _) {
                    final bool ok = bal >= price;
                    return methodRow(
                      id: 'wallet',
                      icon: Icons.account_balance_wallet,
                      title: 'محفظة تمام',
                      subtitle: ok
                          ? 'الرصيد: ${formatMoney(bal)}'
                          : 'الرصيد غير كافٍ (${formatMoney(bal)})',
                      disabled: !ok,
                    );
                  },
                ),
                methodRow(
                  id: 'cash',
                  icon: Icons.payments,
                  title: 'الدفع نقداً',
                  subtitle: 'ادفع للفني الآن',
                ),
                const SizedBox(height: 18),
                GestureDetector(
                  onTap: canPay ? _pay : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 54,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color:
                          canPay ? TamamHousePainter.green : whiteAlpha(0.15),
                      borderRadius: BorderRadius.circular(27),
                    ),
                    child: loading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'تأكيد الدفع',
                            style: TextStyle(
                              color: canPay ? Colors.white : Colors.white54,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// ============================================================
// البحث في الخدمات
// ============================================================
class SearchHit {
  final String name; // اسم الخدمة
  final String path; // المسار: القطاع - الفرع
  final String key; // مثل '0-0-0' (قطاع-فرعي-ثالث) أو '1-0-0-2' للمستوى الرابع

  const SearchHit(this.name, this.path, this.key);
}

// توحيد الحروف العربية عشان البحث ما يتأثرش بالهمزات والتشكيل
String normalizeAr(String input) {
  return input
      .replaceAll(RegExp(r'[\u064B-\u0652\u0640]'), '')
      .replaceAll(RegExp(r'[أإآ]'), 'ا')
      .replaceAll('ة', 'ه')
      .replaceAll('ى', 'ي')
      .toLowerCase()
      .trim();
}

List<SearchHit> searchServices(String query) {
  final String q = normalizeAr(query);
  if (q.isEmpty) return [];

  final List<SearchHit> hits = [];

  for (int s = 0; s < SectorPageState.craftSectors.length; s++) {
    for (int i = 0; i < SectorPageState.subLevel[s].length; i++) {
      final List<String> thirds = SectorPageState.thirdLevel[s][i];
      final String path =
          '${SectorPageState.craftSectors[s]} - ${SectorPageState.subLevel[s][i]}';

      for (int t = 0; t < thirds.length; t++) {
        final String key = '$s-$i-$t';

        if (normalizeAr(thirds[t]).contains(q)) {
          hits.add(SearchHit(thirds[t], path, key));
        }

        final List<String>? fourths = SectorPageState.fourthLevel[key];
        if (fourths != null) {
          for (int f = 0; f < fourths.length; f++) {
            if (normalizeAr(fourths[f]).contains(q)) {
              hits.add(SearchHit(fourths[f], '$path - ${thirds[t]}', '$key-$f'));
            }
          }
        }
      }
    }
  }
  return hits;
}
