import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const Color purple = Color(0xFF25004D);
const Color deepPurple = Color(0xFF14002F);
const Color gold = Color(0xFFFFC928);
const String developerWhatsApp = '201113375050';

void main() => runApp(const BabaLabshApp());

class BabaLabshApp extends StatelessWidget {
  const BabaLabshApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'صانع تطبيقات بابا لبش',
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Roboto',
          colorScheme: ColorScheme.fromSeed(seedColor: purple),
          scaffoldBackgroundColor: deepPurple,
        ),
        home: const LockScreen(),
      );
}

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});
  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  final _pin = TextEditingController();
  String? _error;

  void _unlock() {
    if (_pin.text == '2242') {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      setState(() => _error = 'كلمة المرور غير صحيحة');
      _pin.clear();
    }
  }

  Future<void> _contactDeveloper() async {
    final uri = Uri.parse('https://wa.me/$developerWhatsApp?text=${Uri.encodeComponent('مرحباً، أحتاج كلمة مرور تطبيق بابا لبش')}');
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication) && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذر فتح واتساب. تأكد من تثبيته أو جرّب مرة أخرى.')),
      );
    }
  }

  @override
  void dispose() { _pin.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Icon(Icons.workspace_premium, color: gold, size: 76),
                  const SizedBox(height: 12),
                  const Text('صانع تطبيقات', style: TextStyle(color: gold, fontSize: 28, fontWeight: FontWeight.bold)),
                  const Text('{بابا لبش}', style: TextStyle(color: gold, fontSize: 34, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 10),
                  const Text('أهلاً وسهلاً بك', style: TextStyle(color: Colors.white, fontSize: 20)),
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(color: purple, borderRadius: BorderRadius.circular(24), border: Border.all(color: gold, width: 1.5)),
                    child: Column(children: [
                      const Icon(Icons.lock_outline, color: gold, size: 42),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _pin,
                        keyboardType: TextInputType.number,
                        obscureText: true,
                        maxLength: 4,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white, fontSize: 24, letterSpacing: 12),
                        decoration: InputDecoration(
                          counterText: '', hintText: 'أدخل كلمة المرور', hintStyle: const TextStyle(color: Colors.white70, letterSpacing: 0, fontSize: 15),
                          filled: true, fillColor: deepPurple,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        onSubmitted: (_) => _unlock(),
                      ),
                      if (_error != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(_error!, style: const TextStyle(color: Colors.redAccent))),
                      const SizedBox(height: 12),
                      SizedBox(width: double.infinity, child: FilledButton(onPressed: _unlock, style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: deepPurple), child: const Text('فتح التطبيق'))),
                    ]),
                  ),
                  const SizedBox(height: 22),
                  OutlinedButton.icon(
                    onPressed: _contactDeveloper,
                    icon: const Icon(Icons.chat, color: Colors.white),
                    label: const Text('التواصل مع المطور للحصول على كلمة المرور', textAlign: TextAlign.center),
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: gold), padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14)),
                  ),
                  const SizedBox(height: 12),
                  const Text('اسحب لأعلى لفتح التطبيق بعد إدخال كلمة المرور', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ),
        ),
      );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _zipName;
  Future<void> _pickZip() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['zip'], withData: false);
    if (result == null) return;
    setState(() => _zipName = result.files.single.name);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('صانع تطبيقات {بابا لبش}'), backgroundColor: purple, foregroundColor: gold),
        body: ListView(padding: const EdgeInsets.all(18), children: [
          Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [purple, Color(0xFF6500A8)]), borderRadius: BorderRadius.circular(22), border: Border.all(color: gold)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('مرحباً بك في عالم التطبيقات', style: TextStyle(color: gold, fontSize: 22, fontWeight: FontWeight.bold)), SizedBox(height: 8), Text('ارفع مشروعك المضغوط ZIP لتجهيزه للبناء بعد إعداد خدمة البناء السحابي.', style: TextStyle(color: Colors.white))]),),
          const SizedBox(height: 18),
          _ActionTile(icon: Icons.upload_file, title: 'رفع مشروع ZIP', subtitle: _zipName ?? 'اختر ملف مشروع من هاتفك', onTap: _pickZip),
          const SizedBox(height: 12),
          const _ActionTile(icon: Icons.account_circle_outlined, title: 'حسابات المستخدمين', subtitle: 'يتطلب إعداد خدمة الحسابات المشتركة قبل تفعيل التسجيل الحقيقي.'),
          const SizedBox(height: 12),
          const _ActionTile(icon: Icons.construction, title: 'متابعة البناء', subtitle: 'يتطلب ربط خادم البناء بحساب GitHub.'),
          const SizedBox(height: 12),
          const _ActionTile(icon: Icons.download, title: 'تحميل APK', subtitle: 'ستظهر ملفات APK بعد اكتمال ربط خدمة البناء.'),
          const SizedBox(height: 20),
          const Text('ملاحظة: اختيار ملف ZIP يعمل محلياً. البناء السحابي والحسابات والتنزيل لم تُفعّل بعد، لأنها تحتاج إعداد خادم مشترك ومفاتيح الخدمة الحقيقية.', style: TextStyle(color: Colors.white70, height: 1.5)),
        ]),
      );
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  const _ActionTile({required this.icon, required this.title, required this.subtitle, this.onTap});
  @override
  Widget build(BuildContext context) => Card(color: purple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: gold, width: .7)), child: ListTile(onTap: onTap, contentPadding: const EdgeInsets.all(14), leading: Icon(icon, color: gold, size: 34), title: Text(title, style: const TextStyle(color: gold, fontWeight: FontWeight.bold)), subtitle: Text(subtitle, style: const TextStyle(color: Colors.white70)), trailing: onTap == null ? const Icon(Icons.lock_outline, color: Colors.white38) : const Icon(Icons.chevron_right, color: gold)));
}
