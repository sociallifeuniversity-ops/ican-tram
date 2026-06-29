import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

// Bang mau vo, lay theo Tram
const clay = Color(0xFFC75B39);
const sand = Color(0xFFF4ECE2);
const ink = Color(0xFF2B2117);
const muted = Color(0xFF9A8F7D);

// Dia chi Tram. Vo chi mo Tram theo che do phan khu qua tham so ?view=
const base = 'https://tram.sociallife.vn';

void main() => runApp(const IcanApp());

class IcanApp extends StatelessWidget {
  const IcanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ICAN',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: sand,
        colorScheme: ColorScheme.fromSeed(seedColor: clay),
      ),
      home: const VoMan(),
    );
  }
}

// Mot khu = mot nut o thanh duoi, ung voi mot ?view= cua Tram
class Khu {
  final String nhan;
  final String ma;
  final IconData icon;
  const Khu(this.nhan, this.ma, this.icon);
}

const danhSach = <Khu>[
  Khu('Trang chu', 'nhiet', Icons.home_outlined),
  Khu('Tien ich do thi', 'tienich', Icons.location_on_outlined),
  Khu('So cuu', 'socuu', Icons.medical_services_outlined),
  Khu('Canh bao rui ro', 'ruiro', Icons.warning_amber_outlined),
];

class VoMan extends StatefulWidget {
  const VoMan({super.key});

  @override
  State<VoMan> createState() => _VoManState();
}

class _VoManState extends State<VoMan> {
  late final WebViewController dieuKhien;
  int chon = 0;

  @override
  void initState() {
    super.initState();
    final c = WebViewController();
    c.setJavaScriptMode(JavaScriptMode.unrestricted);
    c.setBackgroundColor(sand);
    c.loadRequest(Uri.parse('$base/?view=${danhSach[0].ma}'));

    // Tren Android, cho phep trang web hoi xin vi tri (de Tram tim diem gan)
    if (c.platform is AndroidWebViewController) {
      final a = c.platform as AndroidWebViewController;
      a.setGeolocationPermissionsPromptCallbacks(
        onShowPrompt: (request) async =>
            const GeolocationPermissionsResponse(allow: true, retain: true),
        onHidePrompt: () {},
      );
    }

    dieuKhien = c;
  }

  void moKhu(int i) {
    setState(() => chon = i);
    dieuKhien.loadRequest(Uri.parse('$base/?view=${danhSach[i].ma}'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: clay,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'ICAN',
          style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.5),
        ),
      ),
      body: SafeArea(child: WebViewWidget(controller: dieuKhien)),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: chon,
        onTap: moKhu,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: clay,
        unselectedItemColor: muted,
        backgroundColor: Colors.white,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: danhSach
            .map((k) => BottomNavigationBarItem(icon: Icon(k.icon), label: k.nhan))
            .toList(),
      ),
    );
  }
}
