import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyBCAApp());
}


class UserAccount {
  static const String name = 'Budi Santoso';
  static const String email = 'budi.santoso@email.com';
  static const String noRekening = '1234-5678-90';
  static const String jenisRekening = 'BCA Tahapan';
  static const String cabang = 'Surabaya Tunjungan';
  static const String telepon = '+62 812-3456-7890';
  static const String alamat = 'Jl. Raya Darmo No. 25, SBY';
  static const double saldo = 8450000;
  static const double limitTransfer = 50000000;
}

class TransaksiModel {
  final String nama;
  final String tanggal;
  final double jumlah;
  final bool isCredit;
  final IconData icon;

  const TransaksiModel({
    required this.nama,
    required this.tanggal,
    required this.jumlah,
    required this.isCredit,
    required this.icon,
  });
}

class KontakModel {
  final String nama;
  final String noRek;
  final String bank;
  final String waktu;

  const KontakModel({
    required this.nama,
    required this.noRek,
    required this.bank,
    required this.waktu,
  });
}


class MyBCAApp extends StatelessWidget {
  const MyBCAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'myBCA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF003d7a),
          primary: const Color(0xFF003d7a),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF003d7a),
          foregroundColor: Colors.white,
          elevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Color(0xFF003d7a),
            statusBarIconBrightness: Brightness.light,
          ),
        ),
      ),
      home: const MainScreen(),
    );
  }
}


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    MutasiPage(),
    QRISPage(),
    InvestasiPage(),
    ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF003d7a),
        unselectedItemColor: Colors.grey,
        selectedFontSize: 10,
        unselectedFontSize: 10,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), activeIcon: Icon(Icons.receipt_long), label: 'Mutasi'),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code_2_outlined), activeIcon: Icon(Icons.qr_code_2), label: 'QRIS'),
          BottomNavigationBarItem(icon: Icon(Icons.trending_up_outlined), activeIcon: Icon(Icons.trending_up), label: 'Investasi'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}


class BCAAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final List<Widget>? actions;

  const BCAAppBar({
    super.key,
    required this.title,
    this.showBack = true,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      backgroundColor: const Color(0xFF003d7a),
      foregroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: showBack,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _saldoVisible = false;

  void _goTo(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: CustomScrollView(
        slivers: [
          
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF003d7a), Color(0xFF0056b3)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'myBCA',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.5,
                            ),
                          ),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.notifications_outlined, color: Colors.white),
                                onPressed: () => _goTo(const NotifikasiPage()),
                              ),
                              IconButton(
                                icon: const Icon(Icons.person_outline, color: Colors.white),
                                onPressed: () => _goTo(const ProfilPage()),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Saldo Rekening',
                                    style: TextStyle(color: Colors.white70, fontSize: 12)),
                                GestureDetector(
                                  onTap: () => setState(() => _saldoVisible = !_saldoVisible),
                                  child: Icon(
                                    _saldoVisible ? Icons.visibility_off : Icons.visibility,
                                    color: Colors.white70,
                                    size: 18,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _saldoVisible
                                  ? 'Rp ${_formatRupiah(UserAccount.saldo)}'
                                  : 'Rp ••••••••',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'No. Rek: ${UserAccount.noRekening} | ${UserAccount.jenisRekening}',
                              style: const TextStyle(color: Colors.white60, fontSize: 11),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                _balanceButton('Mutasi', Icons.receipt_long, () => _goTo(const MutasiPage())),
                                const SizedBox(width: 8),
                                _balanceButton('Transfer', Icons.send, () => _goTo(const TransferPage())),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Layanan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 4,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 8,
                    children: [
                      _menuItem(Icons.send_rounded, 'Transfer', const Color(0xFFE8F4FF), () => _goTo(const TransferPage())),
                      _menuItem(Icons.receipt_long, 'Pembayaran', const Color(0xFFFFF3E0), () => _goTo(const PembayaranPage())),
                      _menuItem(Icons.phone_android, 'Top Up\n& Pulsa', const Color(0xFFE8F5E9), () => _goTo(const TopUpPage())),
                      _menuItem(Icons.bar_chart, 'Mutasi', const Color(0xFFFCE4EC), () => _goTo(const MutasiPage())),
                      _menuItem(Icons.trending_up, 'Investasi', const Color(0xFFF3E5F5), () => _goTo(const InvestasiPage())),
                      _menuItem(Icons.account_balance, 'Deposito', const Color(0xFFE0F7FA), () => _goTo(const DepositoPage())),
                      _menuItem(Icons.monetization_on, 'Pinjaman', const Color(0xFFFFF8E1), () => _goTo(const PinjamanPage())),
                      _menuItem(Icons.more_horiz, 'Lainnya', const Color(0xFFF5F5F5), () => _goTo(const LainnyaPage())),
                    ],
                  ),
                ],
              ),
            ),
          ),

          
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Promo & Penawaran',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 140,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _promoCard('Cashback 20%', 'Bayar tagihan di BCA', Icons.card_giftcard,
                            const Color(0xFF003d7a), const Color(0xFF0056b3)),
                        _promoCard('Belanja Hemat', 'Diskon hingga 50%', Icons.shopping_cart,
                            const Color(0xFFf5a623), const Color(0xFFe8870c)),
                        _promoCard('Travel Reward', 'Poin 2x tiket pesawat', Icons.flight,
                            const Color(0xFF2e7d32), const Color(0xFF43a047)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _balanceButton(String label, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 14),
            const SizedBox(width: 4),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(IconData icon, String label, Color bgColor, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(icon, color: const Color(0xFF003d7a), size: 24),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: Color(0xFF555555), fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _promoCard(String title, String sub, IconData icon, Color c1, Color c2) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(colors: [c1, c2]),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white, size: 32),
            const Spacer(),
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 2),
            Text(sub, style: const TextStyle(color: Colors.white70, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}


class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BCAAppBar(title: 'Profil Saya', showBack: false),
      backgroundColor: const Color(0xFFF0F2F5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF003d7a), Color(0xFF0056b3)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 44,
                    backgroundColor: Colors.white,
                    child: Text(
                      UserAccount.name.substring(0, 2).toUpperCase(),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF003d7a),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(UserAccount.name,
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Text(UserAccount.email,
                      style: TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),

            const SizedBox(height: 16),

            
            _infoCard([
              _infoRow('No. Rekening', UserAccount.noRekening),
              _infoRow('Jenis Rekening', UserAccount.jenisRekening),
              _infoRow('Cabang', UserAccount.cabang),
              _infoRow('Telepon', UserAccount.telepon),
              _infoRow('Alamat', UserAccount.alamat),
              _infoRow('Status KTP', '✓ Terverifikasi', valueColor: Colors.green),
              _infoRow('Limit Transfer', 'Rp ${_formatRupiah(UserAccount.limitTransfer)}/hari'),
            ]),

            const SizedBox(height: 12),

            
            _menuCard(context, [
              _menuRow(context, Icons.lock_outline, 'Ganti PIN', () => _showSnack(context, 'Fitur Ganti PIN')),
              _menuRow(context, Icons.key_outlined, 'Ganti Password', () => _showSnack(context, 'Fitur Ganti Password')),
              _menuRow(context, Icons.notifications_outlined, 'Notifikasi', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotifikasiPage()))),
              _menuRow(context, Icons.help_outline, 'Bantuan & CS', () => _showSnack(context, 'Hubungi BCA: 1500888'), isLast: false),
              _menuRow(context, Icons.logout, 'Keluar', () => _showLogoutDialog(context), color: Colors.red, isLast: true),
            ]),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(List<Widget> rows) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
      ),
      child: Column(children: rows),
    );
  }

  Widget _menuCard(BuildContext context, List<Widget> rows) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
      ),
      child: Column(children: rows),
    );
  }

  Widget _infoRow(String key, String value, {Color? valueColor}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFF5F5F5)))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(key, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(value, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: valueColor ?? const Color(0xFF1A1A2E))),
        ],
      ),
    );
  }

  Widget _menuRow(BuildContext context, IconData icon, String label, VoidCallback onTap, {Color? color, bool isLast = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: isLast ? null : const Border(bottom: BorderSide(color: Color(0xFFF5F5F5))),
        ),
        child: Row(
          children: [
            Icon(icon, color: color ?? const Color(0xFF003d7a), size: 20),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: color ?? const Color(0xFF1A1A2E)))),
            Icon(Icons.chevron_right, color: Colors.grey.shade400, size: 18),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Keluar'),
        content: const Text('Apakah Anda yakin ingin keluar dari akun?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () { Navigator.pop(context); _showSnack(context, 'Berhasil keluar'); },
            child: const Text('Keluar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}


class TransferPage extends StatefulWidget {
  const TransferPage({super.key});

  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _rekController = TextEditingController();
  final _namaController = TextEditingController();
  final _jumlahController = TextEditingController();
  final _catatanController = TextEditingController();

  final List<KontakModel> _recent = const [
    KontakModel(nama: 'Siti Rahayu', noRek: '0987-6543-21', bank: 'BCA', waktu: 'Kemarin'),
    KontakModel(nama: 'Ahmad Fauzi', noRek: '1122-3344-55', bank: 'BCA', waktu: '3 hari lalu'),
    KontakModel(nama: 'PT Maju Jaya', noRek: '5544-3322-11', bank: 'BCA', waktu: '1 minggu lalu'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _rekController.dispose();
    _namaController.dispose();
    _jumlahController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  void _doTransfer() {
    if (_rekController.text.isEmpty || _jumlahController.text.isEmpty) {
      _showSnack(context, 'Harap isi No. Rekening dan Jumlah Transfer');
      return;
    }
    final jumlah = double.tryParse(_jumlahController.text) ?? 0;
    if (jumlah <= 0) { _showSnack(context, 'Jumlah tidak valid'); return; }
    if (jumlah > UserAccount.saldo) { _showSnack(context, 'Saldo tidak mencukupi'); return; }

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 56),
            const SizedBox(height: 12),
            const Text('Transfer Berhasil!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _summaryRow('Ke', _namaController.text.isEmpty ? 'Penerima' : _namaController.text),
            _summaryRow('Rekening', _rekController.text),
            _summaryRow('Jumlah', 'Rp ${_formatRupiah(jumlah)}'),
            _summaryRow('Keterangan', _catatanController.text.isEmpty ? '-' : _catatanController.text),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF003d7a),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () { Navigator.pop(context); _clearForm(); },
                child: const Text('Selesai', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _clearForm() {
    _rekController.clear();
    _namaController.clear();
    _jumlahController.clear();
    _catatanController.clear();
  }

  Widget _summaryRow(String key, String val) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(key, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(val, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BCAAppBar(title: 'Transfer Dana'),
      backgroundColor: const Color(0xFFF0F2F5),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF003d7a),
            child: TabBar(
              controller: _tabController,
              indicatorColor: Colors.white,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              tabs: const [Tab(text: 'Antar BCA'), Tab(text: 'Bank Lain'), Tab(text: 'Virtual Acct')],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _inputField('No. Rekening Tujuan', 'Masukkan no. rekening', _rekController, TextInputType.number),
                        const SizedBox(height: 12),
                        _inputField('Nama Penerima', 'Nama akan muncul otomatis', _namaController, TextInputType.name),
                        const SizedBox(height: 12),
                        _inputField('Jumlah Transfer (Rp)', 'Rp 0', _jumlahController, TextInputType.number),
                        const SizedBox(height: 12),
                        _inputField('Berita / Keterangan', 'Opsional', _catatanController, TextInputType.text),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF003d7a),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: _doTransfer,
                            icon: const Icon(Icons.send, color: Colors.white, size: 18),
                            label: const Text('Lanjutkan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text('Transfer Terakhir', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 10),
                  ..._recent.map((k) => _recentItem(k)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField(String label, String hint, TextEditingController ctrl, TextInputType type) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 6),
        TextField(
          controller: ctrl,
          keyboardType: type,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFF003d7a), width: 1.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _recentItem(KontakModel k) {
    return GestureDetector(
      onTap: () { setState(() { _rekController.text = k.noRek; _namaController.text = k.nama; }); },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: const Color(0xFFE8F4FF),
              child: Text(k.nama[0], style: const TextStyle(color: Color(0xFF003d7a), fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(k.nama, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  Text('${k.bank} · ${k.noRek}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Text(k.waktu, style: const TextStyle(color: Colors.grey, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}


class MutasiPage extends StatefulWidget {
  const MutasiPage({super.key});

  @override
  State<MutasiPage> createState() => _MutasiPageState();
}

class _MutasiPageState extends State<MutasiPage> {
  int _filter = 0;

  final List<TransaksiModel> _transactions = const [
    TransaksiModel(nama: 'Transfer Masuk - Ahmad', tanggal: '23 Mar 2026 · 10:24', jumlah: 500000, isCredit: true, icon: Icons.arrow_downward),
    TransaksiModel(nama: 'Pembayaran Listrik PLN', tanggal: '22 Mar 2026 · 09:15', jumlah: 275000, isCredit: false, icon: Icons.bolt),
    TransaksiModel(nama: 'Top Up GoPay', tanggal: '21 Mar 2026 · 14:30', jumlah: 100000, isCredit: false, icon: Icons.phone_android),
    TransaksiModel(nama: 'Gaji Maret 2026', tanggal: '20 Mar 2026 · 08:00', jumlah: 5000000, isCredit: true, icon: Icons.work),
    TransaksiModel(nama: 'Transfer ke Siti Rahayu', tanggal: '19 Mar 2026 · 16:45', jumlah: 800000, isCredit: false, icon: Icons.send),
    TransaksiModel(nama: 'Tagihan Internet', tanggal: '18 Mar 2026 · 11:00', jumlah: 299000, isCredit: false, icon: Icons.wifi),
    TransaksiModel(nama: 'Refund Tokopedia', tanggal: '17 Mar 2026 · 15:20', jumlah: 125000, isCredit: true, icon: Icons.replay),
    TransaksiModel(nama: 'Belanja Supermarket', tanggal: '16 Mar 2026 · 19:00', jumlah: 450000, isCredit: false, icon: Icons.shopping_cart),
  ];

  List<TransaksiModel> get filtered {
    if (_filter == 1) return _transactions.where((t) => t.isCredit).toList();
    if (_filter == 2) return _transactions.where((t) => !t.isCredit).toList();
    return _transactions;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BCAAppBar(title: 'Riwayat Mutasi', showBack: false),
      backgroundColor: const Color(0xFFF0F2F5),
      body: Column(
        children: [
          
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF003d7a), Color(0xFF0056b3)]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Saldo saat ini', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    Text('Rp ${_formatRupiah(UserAccount.saldo)}',
                        style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
                const Icon(Icons.credit_card, color: Colors.white54, size: 36),
              ],
            ),
          ),
          
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6)],
            ),
            child: Row(
              children: [
                _filterTab('Semua', 0),
                _filterTab('Masuk', 1),
                _filterTab('Keluar', 2),
              ],
            ),
          ),
          const SizedBox(height: 12),
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final t = filtered[i];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: t.isCredit ? const Color(0xFFE8F5E9) : const Color(0xFFFCE4EC),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(t.icon, color: t.isCredit ? Colors.green.shade700 : Colors.red.shade700, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.nama, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                            Text(t.tanggal, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                          ],
                        ),
                      ),
                      Text(
                        '${t.isCredit ? '+' : '-'}${_formatRupiah(t.jumlah)}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: t.isCredit ? Colors.green.shade700 : Colors.red.shade700,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterTab(String label, int index) {
    final isActive = _filter == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _filter = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF003d7a) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isActive ? Colors.white : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}


class PembayaranPage extends StatelessWidget {
  const PembayaranPage({super.key});

  static const List<Map<String, dynamic>> _items = [
    {'icon': Icons.bolt, 'label': 'Listrik PLN', 'sub': 'Bayar tagihan listrik', 'color': Color(0xFFFFF3E0)},
    {'icon': Icons.water_drop, 'label': 'PDAM / Air', 'sub': 'Bayar tagihan air', 'color': Color(0xFFE8F4FF)},
    {'icon': Icons.wifi, 'label': 'Internet', 'sub': 'IndiHome, Biznet, dll', 'color': Color(0xFFE8F5E9)},
    {'icon': Icons.local_hospital, 'label': 'BPJS', 'sub': 'Kesehatan & TK', 'color': Color(0xFFFCE4EC)},
    {'icon': Icons.shopping_bag, 'label': 'E-Commerce', 'sub': 'Shopee, Tokopedia', 'color': Color(0xFFF3E5F5)},
    {'icon': Icons.tv, 'label': 'TV Kabel', 'sub': 'MNC, Indovision', 'color': Color(0xFFE0F7FA)},
    {'icon': Icons.school, 'label': 'Pendidikan', 'sub': 'SPP, Uang sekolah', 'color': Color(0xFFFFF8E1)},
    {'icon': Icons.phone, 'label': 'Telepon', 'sub': 'Telkom, PSTN', 'color': Color(0xFFF5F5F5)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BCAAppBar(title: 'Pembayaran'),
      backgroundColor: const Color(0xFFF0F2F5),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Kategori Tagihan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2.8,
              ),
              itemCount: _items.length,
              itemBuilder: (context, i) {
                final item = _items[i];
                return GestureDetector(
                  onTap: () => _showPaymentDialog(context, item['label']),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6)],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(color: item['color'], borderRadius: BorderRadius.circular(8)),
                          child: Icon(item['icon'], color: const Color(0xFF003d7a), size: 18),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(item['label'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                              Text(item['sub'], style: const TextStyle(color: Colors.grey, fontSize: 10)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showPaymentDialog(BuildContext context, String label) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Bayar $label'),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'ID Pelanggan', border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF003d7a)),
            onPressed: () { Navigator.pop(context); if (ctrl.text.isNotEmpty) _showSnack(context, 'Pembayaran $label berhasil!'); },
            child: const Text('Bayar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}


class TopUpPage extends StatefulWidget {
  const TopUpPage({super.key});

  @override
  State<TopUpPage> createState() => _TopUpPageState();
}

class _TopUpPageState extends State<TopUpPage> {
  int _selectedProvider = -1;
  int _selectedAmount = -1;
  final _phoneController = TextEditingController();

  static const List<Map<String, dynamic>> _providers = [
    {'icon': Icons.signal_cellular_alt, 'name': 'Telkomsel', 'color': Color(0xFFFFE0E0)},
    {'icon': Icons.signal_cellular_alt_2_bar, 'name': 'Indosat', 'color': Color(0xFFE8F4FF)},
    {'icon': Icons.signal_cellular_alt_1_bar, 'name': 'XL / Axis', 'color': Color(0xFFF3E5F5)},
    {'icon': Icons.account_balance_wallet, 'name': 'GoPay', 'color': Color(0xFFE8F5E9)},
    {'icon': Icons.account_balance_wallet, 'name': 'OVO', 'color': Color(0xFFF3E5F5)},
    {'icon': Icons.account_balance_wallet, 'name': 'DANA', 'color': Color(0xFFE8F4FF)},
  ];

  static const List<String> _amounts = ['10.000', '25.000', '50.000', '100.000', '150.000', '200.000'];

  void _doTopup() {
    if (_selectedProvider == -1) { _showSnack(context, 'Pilih provider'); return; }
    if (_phoneController.text.isEmpty) { _showSnack(context, 'Masukkan nomor HP'); return; }
    if (_selectedAmount == -1) { _showSnack(context, 'Pilih nominal'); return; }

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 56),
            const SizedBox(height: 12),
            const Text('Top Up Berhasil!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _row('Provider', _providers[_selectedProvider]['name']),
            _row('Nomor', _phoneController.text),
            _row('Nominal', 'Rp ${_amounts[_selectedAmount]}'),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF003d7a),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Selesai', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String key, String val) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(key, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      Text(val, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BCAAppBar(title: 'Top Up & Pulsa'),
      backgroundColor: const Color(0xFFF0F2F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Pilih Provider', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 1.1,
              ),
              itemCount: _providers.length,
              itemBuilder: (_, i) {
                final p = _providers[i];
                final selected = _selectedProvider == i;
                return GestureDetector(
                  onTap: () => setState(() => _selectedProvider = i),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selected ? const Color(0xFF003d7a) : Colors.transparent,
                        width: 2,
                      ),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(p['icon'], color: const Color(0xFF003d7a), size: 28),
                        const SizedBox(height: 6),
                        Text(p['name'], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Nomor Tujuan', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: 'Masukkan nomor HP',
                      prefixIcon: const Icon(Icons.phone, color: Color(0xFF003d7a)),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFF003d7a), width: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text('Pilih Nominal', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(_amounts.length, (i) {
                final selected = _selectedAmount == i;
                return GestureDetector(
                  onTap: () => setState(() => _selectedAmount = i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: selected ? const Color(0xFFE8F4FF) : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected ? const Color(0xFF003d7a) : const Color(0xFFE0E0E0),
                        width: selected ? 1.5 : 1,
                      ),
                    ),
                    child: Text(
                      'Rp ${_amounts[i]}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                        color: selected ? const Color(0xFF003d7a) : const Color(0xFF555555),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF003d7a),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _doTopup,
                icon: const Icon(Icons.shopping_cart_checkout, color: Colors.white),
                label: const Text('Beli Sekarang', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class InvestasiPage extends StatelessWidget {
  const InvestasiPage({super.key});

  static const List<Map<String, dynamic>> _products = [
    {'icon': Icons.bar_chart, 'name': 'Reksa Dana', 'sub': 'Mulai Rp 10.000', 'return': '+8.5%', 'color': Color(0xFFE8F4FF)},
    {'icon': Icons.trending_up, 'name': 'Saham', 'sub': 'Pasar Modal Indonesia', 'return': '+12.3%', 'color': Color(0xFFE8F5E9)},
    {'icon': Icons.description, 'name': 'Obligasi / SBN', 'sub': 'Aman, dijamin negara', 'return': '+6.8%', 'color': Color(0xFFFFF3E0)},
    {'icon': Icons.star, 'name': 'Emas', 'sub': 'Investasi logam mulia', 'return': '+9.2%', 'color': Color(0xFFFFF8E1)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BCAAppBar(title: 'Investasi', showBack: false),
      backgroundColor: const Color(0xFFF0F2F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Portfolio Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF003d7a), Color(0xFF0056b3)]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total Portofolio', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  const SizedBox(height: 4),
                  const Text('Rp 12.500.000', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text('↑ +5.2% bulan ini', style: TextStyle(color: Color(0xFFA5D6A7), fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Align(alignment: Alignment.centerLeft, child: Text('Produk Investasi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
            const SizedBox(height: 10),
            ..._products.map((p) => GestureDetector(
              onTap: () => _showSnack(context, '${p['name']} - Imbal hasil ${p['return']} p.a'),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(color: p['color'], borderRadius: BorderRadius.circular(12)),
                      child: Icon(p['icon'], color: const Color(0xFF003d7a), size: 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(p['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        Text(p['sub'], style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      ]),
                    ),
                    Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text(p['return'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF2E7D32))),
                      const Text('p.a', style: TextStyle(color: Colors.grey, fontSize: 11)),
                    ]),
                  ],
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}


class DepositoPage extends StatelessWidget {
  const DepositoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BCAAppBar(title: 'Deposito'),
      backgroundColor: const Color(0xFFF0F2F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF0F6E56), Color(0xFF1D9E75)]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Total Deposito Aktif', style: TextStyle(color: Colors.white70, fontSize: 12)),
                const Text('Rp 25.000.000', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                const Text('3 deposito berjalan', style: TextStyle(color: Colors.white60, fontSize: 12)),
              ]),
            ),
            const SizedBox(height: 16),
            const Align(alignment: Alignment.centerLeft, child: Text('Deposito Saya', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
            const SizedBox(height: 10),
            _depositoCard('Deposito 1', 'Rp 10.000.000', '6 Bulan', '4.5%', '15 Sep 2026'),
            _depositoCard('Deposito 2', 'Rp 15.000.000', '12 Bulan', '5.0%', '1 Jan 2027'),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF003d7a),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _showSnack(context, 'Form Buka Deposito Baru'),
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text('Buka Deposito Baru', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _depositoCard(String title, String amount, String tenor, String rate, String jatuhTempo) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
      ),
      child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(20)),
            child: const Text('Aktif', style: TextStyle(color: Color(0xFF2E7D32), fontSize: 11, fontWeight: FontWeight.bold)),
          ),
        ]),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('$amount · $tenor', style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text('$rate p.a', style: const TextStyle(color: Color(0xFF003d7a), fontWeight: FontWeight.bold, fontSize: 13)),
        ]),
        const SizedBox(height: 4),
        Align(alignment: Alignment.centerLeft, child: Text('Jatuh tempo: $jatuhTempo', style: const TextStyle(color: Colors.grey, fontSize: 12))),
      ]),
    );
  }
}


class PinjamanPage extends StatelessWidget {
  const PinjamanPage({super.key});

  static const List<Map<String, dynamic>> _loans = [
    {'icon': Icons.credit_card, 'name': 'KTA BCA', 'sub': 'Kredit Tanpa Agunan', 'detail': 'Bunga mulai 0.5%/bulan', 'color': Color(0xFFE8F4FF)},
    {'icon': Icons.home, 'name': 'KPR BCA', 'sub': 'Kredit Pemilikan Rumah', 'detail': 'Cicilan ringan 20 tahun', 'color': Color(0xFFE8F5E9)},
    {'icon': Icons.directions_car, 'name': 'KKB BCA', 'sub': 'Kredit Kendaraan Bermotor', 'detail': 'DP mulai 20%', 'color': Color(0xFFFFF3E0)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BCAAppBar(title: 'Pinjaman'),
      backgroundColor: const Color(0xFFF0F2F5),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Produk Pinjaman', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 12),
            ..._loans.map((l) => GestureDetector(
              onTap: () => _showSnack(context, '${l['name']}: ${l['detail']}'),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
                ),
                child: Row(children: [
                  Container(
                    width: 52, height: 52,
                    decoration: BoxDecoration(color: l['color'], borderRadius: BorderRadius.circular(12)),
                    child: Icon(l['icon'], color: const Color(0xFF003d7a), size: 26),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(l['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    Text(l['sub'], style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 4),
                    Text(l['detail'], style: const TextStyle(color: Color(0xFF003d7a), fontWeight: FontWeight.w600, fontSize: 12)),
                  ])),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ]),
              ),
            )),
          ],
        ),
      ),
    );
  }
}


class NotifikasiPage extends StatelessWidget {
  const NotifikasiPage({super.key});

  static const List<Map<String, dynamic>> _notifs = [
    {'title': 'Transfer Masuk Berhasil', 'body': 'Dana Rp 500.000 dari Ahmad Fauzi telah masuk ke rekening Anda.', 'time': 'Hari ini, 10:24', 'read': false},
    {'title': 'Pembayaran Listrik Sukses', 'body': 'Tagihan PLN bulan Maret 2026 sebesar Rp 275.000 berhasil dibayar.', 'time': 'Kemarin, 09:15', 'read': false},
    {'title': 'Promo Cashback 20%', 'body': 'Dapatkan cashback 20% untuk pembayaran tagihan hingga 31 Maret 2026.', 'time': '21 Mar 2026', 'read': true},
    {'title': 'Login Berhasil', 'body': 'Akun Anda berhasil masuk dari perangkat baru di Surabaya.', 'time': '20 Mar 2026, 08:00', 'read': true},
    {'title': 'Gaji Masuk', 'body': 'Gaji Maret 2026 sebesar Rp 5.000.000 telah masuk ke rekening Anda.', 'time': '20 Mar 2026, 07:58', 'read': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BCAAppBar(title: 'Notifikasi'),
      backgroundColor: const Color(0xFFF0F2F5),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _notifs.length,
        itemBuilder: (_, i) {
          final n = _notifs[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: n['read'] ? Colors.white : const Color(0xFFF0F6FF),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
            ),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                width: 10, height: 10,
                margin: const EdgeInsets.only(top: 5, right: 10),
                decoration: BoxDecoration(
                  color: n['read'] ? Colors.grey.shade300 : const Color(0xFF003d7a),
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(n['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 3),
                Text(n['body'], style: const TextStyle(color: Colors.grey, fontSize: 12, height: 1.4)),
                const SizedBox(height: 4),
                Text(n['time'], style: const TextStyle(color: Colors.grey, fontSize: 11)),
              ])),
            ]),
          );
        },
      ),
    );
  }
}


class QRISPage extends StatelessWidget {
  const QRISPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BCAAppBar(title: 'QRIS', showBack: false),
      backgroundColor: const Color(0xFFF0F2F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20)],
              ),
              child: Column(
                children: [
                  
                  Container(
                    width: 220, height: 220,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: const Color(0xFF003d7a), width: 3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: CustomPaint(painter: QRCodePainter()),
                  ),
                  const SizedBox(height: 16),
                  const Text(UserAccount.name,
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1A1A2E))),
                  const Text('BCA · ${UserAccount.noRekening}',
                      style: TextStyle(color: Colors.grey, fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Tunjukkan QR ini ke kasir untuk pembayaran',
                style: TextStyle(color: Colors.grey, fontSize: 13), textAlign: TextAlign.center),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF003d7a),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => _showSnack(context, 'Membuka kamera untuk scan QR'),
                    icon: const Icon(Icons.camera_alt, color: Colors.white),
                    label: const Text('Scan QR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF003d7a), width: 1.5),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => _showSnack(context, 'QR Code berhasil disimpan ke galeri'),
                    icon: const Icon(Icons.download, color: Color(0xFF003d7a)),
                    label: const Text('Simpan QR', style: TextStyle(color: Color(0xFF003d7a), fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


class QRCodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF003d7a);
    final white = Paint()..color = Colors.white;
    final s = size.width;
    final b = s / 20;


    canvas.drawRect(Rect.fromLTWH(0, 0, s, s), white);


    _drawCorner(canvas, paint, white, 0, 0, b);
    _drawCorner(canvas, paint, white, s - 7 * b, 0, b);
    _drawCorner(canvas, paint, white, 0, s - 7 * b, b);


    final dots = [
      [8, 1], [10, 1], [8, 3], [9, 3], [11, 3], [8, 5], [12, 1],
      [14, 1], [16, 1], [14, 3], [15, 3], [1, 8], [3, 8], [5, 8],
      [1, 10], [3, 10], [1, 12], [3, 12], [5, 12],
      [8, 8], [10, 8], [12, 8], [9, 9], [11, 9], [8, 10], [12, 10],
      [8, 12], [10, 12], [14, 8], [16, 8], [18, 8], [15, 10], [17, 10],
      [14, 12], [16, 12], [8, 14], [10, 14], [12, 14], [9, 16], [11, 16],
      [8, 18], [10, 18], [12, 18],
    ];
    for (final d in dots) {
      canvas.drawRect(Rect.fromLTWH(d[0] * b, d[1] * b, b - 1, b - 1), paint);
    }


    final logoPaint = Paint()..color = const Color(0xFF003d7a);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(s / 2, s / 2), width: 3 * b, height: 3 * b), Radius.circular(b / 2)),
      logoPaint,
    );
    final tp = TextPainter(
      text: const TextSpan(text: 'BCA', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(s / 2 - tp.width / 2, s / 2 - tp.height / 2));
  }

  void _drawCorner(Canvas canvas, Paint dark, Paint light, double x, double y, double b) {
    canvas.drawRect(Rect.fromLTWH(x, y, 7 * b, 7 * b), dark);
    canvas.drawRect(Rect.fromLTWH(x + b, y + b, 5 * b, 5 * b), light);
    canvas.drawRect(Rect.fromLTWH(x + 2 * b, y + 2 * b, 3 * b, 3 * b), dark);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


class LainnyaPage extends StatelessWidget {
  const LainnyaPage({super.key});

  static const List<Map<String, dynamic>> _items = [
    {'icon': Icons.security, 'label': 'Asuransi', 'color': Color(0xFFFCE4EC)},
    {'icon': Icons.star, 'label': 'Emas', 'color': Color(0xFFFFF8E1)},
    {'icon': Icons.flight, 'label': 'Tiket Pesawat', 'color': Color(0xFFE8F4FF)},
    {'icon': Icons.hotel, 'label': 'Hotel', 'color': Color(0xFFE0F7FA)},
    {'icon': Icons.volunteer_activism, 'label': 'Donasi', 'color': Color(0xFFE8F5E9)},
    {'icon': Icons.sports_esports, 'label': 'Voucher Game', 'color': Color(0xFFF3E5F5)},
    {'icon': Icons.local_parking, 'label': 'Parkir', 'color': Color(0xFFFFF3E0)},
    {'icon': Icons.chat_bubble_outline, 'label': 'Bantuan & CS', 'color': Color(0xFFF5F5F5)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BCAAppBar(title: 'Layanan Lainnya'),
      backgroundColor: const Color(0xFFF0F2F5),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, mainAxisSpacing: 12, crossAxisSpacing: 8,
          ),
          itemCount: _items.length,
          itemBuilder: (_, i) {
            final item = _items[i];
            return GestureDetector(
              onTap: () => _showSnack(context, '${item['label']} - Segera hadir'),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 52, height: 52,
                    decoration: BoxDecoration(color: item['color'], shape: BoxShape.circle),
                    child: Icon(item['icon'], color: const Color(0xFF003d7a), size: 24),
                  ),
                  const SizedBox(height: 6),
                  Text(item['label'], style: const TextStyle(fontSize: 10, color: Color(0xFF555555), fontWeight: FontWeight.w500), textAlign: TextAlign.center),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}


String _formatRupiah(double value) {
  final str = value.toStringAsFixed(0);
  final result = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    if (i > 0 && (str.length - i) % 3 == 0) result.write('.');
    result.write(str[i]);
  }
  return result.toString();
}

void _showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: const Color(0xFF003d7a),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      duration: const Duration(seconds: 2),
    ),
  );
}
