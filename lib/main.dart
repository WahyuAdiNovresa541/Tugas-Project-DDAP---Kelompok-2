import 'package:flutter/material.dart';

void main() {
  runApp(const SiantikApp());
}

//  TEMA WARNA
const kGreen = Color(0xFF1A9E8F);
const kGreenDark = Color(0xFF0D7A6E);
const kNavy = Color(0xFF1B3A5C);
const kOrange = Color(0xFFFF6B35);
const kBg = Color(0xFFF4F6F8);
const kCard = Colors.white;

ThemeData siantikTheme() => ThemeData(
  fontFamily: 'Poppins',
  colorScheme: const ColorScheme.light(
    primary: kGreen,
    secondary: kOrange,
    surface: kBg,
  ),
  scaffoldBackgroundColor: kBg,
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: kOrange,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      minimumSize: const Size(double.infinity, 48),
      textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: kGreen, width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  ),
);

//  ROOT APP
class SiantikApp extends StatelessWidget {
  const SiantikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIANTIK',
      theme: siantikTheme(),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (_) => const RegisterScreen(),
        '/login': (_) => const LoginScreen(),
        '/dashboard': (_) => const DashboardUserScreen(),
        '/booking': (_) => const BookingScreen(),
        '/ticket': (_) => const TicketScreen(),
        '/status': (_) => const StatusAntreanScreen(),
        '/notifikasi': (_) => const NotifikasiScreen(),
        '/riwayat': (_) => const RiwayatScreen(),
        '/petugas': (_) => const DashboardPetugasScreen(),
        '/petugas-open': (_) => const DashboardPetugasOpenScreen(),
      },
    );
  }
}

// WIDGETS
class SiantikHeader extends StatelessWidget {
  final double height;
  const SiantikHeader({super.key, this.height = 200});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _BottomCurveClipper(),
      child: Container(
        height: height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [kGreen, kGreenDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'SIANTIK',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Sistem Informasi Antrian Kependudukan',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 11,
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

class _BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path()
      ..lineTo(0, size.height - 40)
      ..quadraticBezierTo(
        size.width / 2,
        size.height + 20,
        size.width,
        size.height - 40,
      )
      ..lineTo(size.width, 0)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(_) => false;
}

class GreenButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color? color;
  const GreenButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? kGreen,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }
}

Widget _fieldLabel(String label) => Padding(
  padding: const EdgeInsets.only(bottom: 6, top: 12),
  child: Text(
    label,
    style: const TextStyle(
      fontWeight: FontWeight.w600,
      color: kNavy,
      fontSize: 13,
    ),
  ),
);

AppBar siantikAppBar(
  BuildContext context,
  String title, {
  List<Widget>? actions,
}) => AppBar(
  backgroundColor: kGreen,
  foregroundColor: Colors.white,
  title: Text(
    title,
    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
  ),
  elevation: 0,
  actions: actions,
);

//  1. REGISTER SCREEN
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SiantikHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  _fieldLabel('Nama Lengkap'),
                  TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Tuliskan Nama Lengkap',
                    ),
                  ),
                  _fieldLabel('Email'),
                  TextField(
                    controller: _emailCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Tuliskan Email dengan @gmail.com',
                    ),
                  ),
                  _fieldLabel('Nomor HP'),
                  TextField(
                    controller: _phoneCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Tuliskan nomor HP dengan awalan +62',
                    ),
                  ),
                  _fieldLabel('Password'),
                  TextField(
                    controller: _passCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(
                      hintText: 'Minimal 8 sampai 10 karakter',
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/dashboard'),
                    child: const Text('DAFTAR'),
                  ),
                  const SizedBox(height: 14),
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/login'),
                      child: RichText(
                        text: const TextSpan(
                          text: 'Sudah punya akun? ',
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                          children: [
                            TextSpan(
                              text: 'Login',
                              style: TextStyle(
                                color: kGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/petugas'),
                      child: const Text(
                        'Khusus petugas: Login',
                        style: TextStyle(color: kNavy, fontSize: 12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//  2. LOGIN SCREEN
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SiantikHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _fieldLabel('Email'),
                  const TextField(
                    decoration: InputDecoration(
                      hintText: 'Tuliskan Email dengan @gmail.com',
                    ),
                  ),
                  _fieldLabel('Nomor HP'),
                  const TextField(
                    decoration: InputDecoration(
                      hintText: 'Tuliskan nomor HP dengan awalan +62',
                    ),
                  ),
                  _fieldLabel('Password'),
                  const TextField(
                    obscureText: true,
                    decoration: InputDecoration(hintText: 'Masukkan Password'),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/dashboard'),
                    child: const Text('MASUK'),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text(
                        'Belum punya akun? Daftar',
                        style: TextStyle(
                          color: kGreen,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//  3. DASHBOARD USER
class DashboardUserScreen extends StatelessWidget {
  const DashboardUserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header
          ClipPath(
            clipper: _BottomCurveClipper(),
            child: Container(
              height: 210,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [kGreen, kGreenDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'SIANTIK',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 3,
                                ),
                              ),
                              Text(
                                'Sistem Informasi Antrian Kependudukan',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                          const CircleAvatar(
                            radius: 22,
                            backgroundColor: Colors.white24,
                            child: Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 26,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Halo, Choi San 👋',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Selamat datang di SIANTIK',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Button
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  _DashboardCard(
                    icon: Icons.queue,
                    title: 'BUAT ANTREAN',
                    subtitle: 'Daftarkan antrean kependudukan Anda',
                    color: kGreen,
                    onTap: () => Navigator.pushNamed(context, '/booking'),
                  ),
                  const SizedBox(height: 16),
                  _DashboardCard(
                    icon: Icons.search,
                    title: 'CEK ANTREAN',
                    subtitle: 'Pantau status antrean Anda',
                    color: kNavy,
                    onTap: () => Navigator.pushNamed(context, '/status'),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _SmallCard(
                          icon: Icons.notifications_outlined,
                          label: 'Notifikasi',
                          onTap: () =>
                              Navigator.pushNamed(context, '/notifikasi'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _SmallCard(
                          icon: Icons.history,
                          label: 'Riwayat',
                          onTap: () => Navigator.pushNamed(context, '/riwayat'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final Color color;
  final VoidCallback onTap;
  const _DashboardCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.35),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 36),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white60,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _SmallCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: kCard,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: kGreen, size: 30),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                color: kNavy,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//  4. BOOKING SCREEN (Kalender + Jam)
class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int _selectedDay = 9;
  String? _selectedTime;

  final List<String> _times = [
    '08.45', '09.00', '09.30', '10.00', '10.30', '11.00', '14.30', '15.00',
  ];
  // Simulate full slots
  final Set<String> _fullSlots = {'09.30', '15.00'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: siantikAppBar(context, 'Buat Antrean'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User info
            _infoCard(),
            const SizedBox(height: 20),
            // lokasi office atau kantor
            _sectionTitle('Pilih Lokasi Kantor'),
            const SizedBox(height: 8),
            _officeCard(
              'Perkantoran Terpadu Gedung A, Jl. Mayjen Sungkono, Arjowinangun, Kec. Kedungkandang, Kota Malang.',
            ),
            const SizedBox(height: 20),
            // kalender
            _sectionTitle('2024 May'),
            const SizedBox(height: 8),
            _CalendarWidget(
              selectedDay: _selectedDay,
              onDaySelected: (d) => setState(() => _selectedDay = d),
            ),
            const SizedBox(height: 20),
            // Time slots
            _sectionTitle('Pilih Waktu Antrean'),
            const SizedBox(height: 4),
            _warningBox(),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _times.map((t) {
                final isFull = _fullSlots.contains(t);
                final isSelected = _selectedTime == t;
                return GestureDetector(
                  onTap: isFull
                      ? null
                      : () => setState(() => _selectedTime = t),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isFull
                          ? Colors.red.shade100
                          : isSelected
                          ? kGreen
                          : Colors.white,
                      border: Border.all(
                        color: isFull
                            ? Colors.red
                            : isSelected
                            ? kGreen
                            : Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      t,
                      style: TextStyle(
                        color: isFull
                            ? Colors.red
                            : isSelected
                            ? Colors.white
                            : kNavy,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
            Text(
              '* waktu berwarna merah tidak dapat dipilih karena kuota sudah terpenuhi.',
              style: TextStyle(color: Colors.red.shade400, fontSize: 11),
            ),
            const SizedBox(height: 28),
            GreenButton(
              label: 'Lanjutkan',
              onPressed: () => Navigator.pushNamed(context, '/ticket'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _infoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Info Pengguna',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: kGreen,
              fontSize: 13,
            ),
          ),
          SizedBox(height: 8),
          _InfoRow(label: 'Nama Lengkap', value: 'Choi San'),
          _InfoRow(label: 'NIK', value: '39 834 8 34 834'),
          _InfoRow(
            label: 'Alamat',
            value:
                'Perkantoran Terpadu Gedung A, Jl. Mayjen Sungkono, Arjowinangun, Kec. Kedungkandang, Kota Malang.',
          ),
        ],
      ),
    );
  }

  Widget _officeCard(String address) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: kGreen),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: kGreen, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              address,
              style: const TextStyle(fontSize: 12, color: kNavy),
            ),
          ),
          const Icon(Icons.check_circle, color: kGreen, size: 18),
        ],
      ),
    );
  }

  Widget _warningBox() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: const Text(
        'Perhatian\nJam tunggu berlaku 30 menit. Jika pemohon gagal memenuhi kehadiran pada jam yang ditentukan, maka pemohon tidak akan bisa mengajukan permohonan dokumen apapun dalam kurun waktu 60 hari.',
        style: TextStyle(fontSize: 11, color: Color(0xFF7A5C00)),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label, value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 11),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: kNavy,
                fontWeight: FontWeight.w600,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _sectionTitle(String t) => Text(
  t,
  style: const TextStyle(
    fontWeight: FontWeight.bold,
    color: kNavy,
    fontSize: 14,
  ),
);

class _CalendarWidget extends StatelessWidget {
  final int selectedDay;
  final ValueChanged<int> onDaySelected;
  const _CalendarWidget({
    required this.selectedDay,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    const headers = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
    final blanks = 2;
    final totalDays = 31;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: headers
                .map(
                  (h) => Text(
                    h,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              childAspectRatio: 1,
            ),
            itemCount: blanks + totalDays,
            itemBuilder: (_, i) {
              if (i < blanks) return const SizedBox();
              final day = i - blanks + 1;
              final isSelected = day == selectedDay;
              return GestureDetector(
                onTap: () => onDaySelected(day),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? kGreen : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$day',
                    style: TextStyle(
                      color: isSelected ? Colors.white : kNavy,
                      fontSize: 12,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

//  5. TICKET SCREEN (QR Code)
class TicketScreen extends StatelessWidget {
  const TicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [kGreen, kGreenDark],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    Column(
                      children: const [
                        Text(
                          'SIANTIK',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 20,
                            letterSpacing: 3,
                          ),
                        ),
                        Text(
                          'Sistem Informasi Antrian Kependudukan',
                          style: TextStyle(color: Colors.white70, fontSize: 9),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const SizedBox(width: 24),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: Container(
                    margin: const EdgeInsets.all(28),
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: kOrange.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Text(
                            'Nomor Antrean',
                            style: TextStyle(
                              color: kOrange,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          '(A) - 004',
                          style: TextStyle(
                            color: kNavy,
                            fontSize: 42,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: kGreen.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'KTP · Senin, 9 Mei · 08.45',
                            style: TextStyle(
                              color: kGreen,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        // QR posisi tempat
                        Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade300,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(child: _QrCodeWidget()),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Tunjukkan kode berikut ke petugas pada 08.45',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey, fontSize: 11),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: GreenButton(
                                label: 'KONFIRMASI',
                                onPressed: () =>
                                    Navigator.pushNamed(context, '/status'),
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
      ),
    );
  }
}

class _QrCodeWidget extends StatelessWidget {
  const _QrCodeWidget();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: const Size(120, 120), painter: _QrPainter());
  }
}

class _QrPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = kNavy;
    final cell = size.width / 10;

    // Simulasi QR
    final pattern = [
      [1, 1, 1, 1, 1, 1, 1, 0, 1, 0],
      [1, 0, 0, 0, 0, 0, 1, 0, 0, 1],
      [1, 0, 1, 1, 1, 0, 1, 0, 1, 0],
      [1, 0, 1, 1, 1, 0, 1, 1, 0, 1],
      [1, 0, 1, 1, 1, 0, 1, 0, 1, 0],
      [1, 0, 0, 0, 0, 0, 1, 1, 0, 1],
      [1, 1, 1, 1, 1, 1, 1, 0, 1, 0],
      [0, 0, 0, 0, 0, 0, 0, 1, 0, 1],
      [1, 0, 1, 1, 0, 1, 1, 0, 1, 0],
      [0, 1, 0, 0, 1, 0, 0, 1, 0, 1],
    ];

    for (int r = 0; r < 10; r++) {
      for (int c = 0; c < 10; c++) {
        if (pattern[r][c] == 1) {
          canvas.drawRect(
            Rect.fromLTWH(c * cell + 1, r * cell + 1, cell - 2, cell - 2),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

//  6. STATUS ANTREAN SCREEN
class StatusAntreanScreen extends StatefulWidget {
  const StatusAntreanScreen({super.key});
  @override
  State<StatusAntreanScreen> createState() => _StatusAntreanScreenState();
}

class _StatusAntreanScreenState extends State<StatusAntreanScreen> {
  bool _docUploaded = false;
  int _step = 0; // 0=menunggu, 1=proses, 2=selesai

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: siantikAppBar(
        context,
        'Status Antrean',
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () =>
                Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Data pengguna
            _sectionTitle('Data Pengguna'),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: kCard,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.07),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: const [
                  _InfoRow(label: 'Nama Lengkap', value: 'Choi San'),
                  _InfoRow(label: 'NIK', value: '392837482374834'),
                  _InfoRow(
                    label: 'Tempat, Tgl Lahir',
                    value: 'Surabaya, 10/7/1999',
                  ),
                  _InfoRow(label: 'Layanan', value: 'Perekaman KTP'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Dokumen Lampiran
            _sectionTitle('Dokumen Lampiran'),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: kCard,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: _docUploaded
                  ? Row(
                      children: [
                        const Icon(
                          Icons.picture_as_pdf,
                          color: Colors.red,
                          size: 28,
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Kartu Keluarga (KK)',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: kNavy,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              'kk_choisan_.pdf  1.2 MB',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        const Icon(Icons.check_circle, color: kGreen, size: 20),
                      ],
                    )
                  : GestureDetector(
                      onTap: () => setState(() => _docUploaded = true),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 1.5,
                            style: BorderStyle.solid,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: const [
                            Icon(
                              Icons.upload_file,
                              color: Colors.grey,
                              size: 32,
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Silakan unggah dokumen Anda di sini.',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
            const SizedBox(height: 20),
            // Nomor antrean
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [kGreen, kGreenDark]),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: kGreen.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'NOMOR ANTRIAN ANDA',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'A-004',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 4,
                    ),
                  ),
                  const Text(
                    'KTP · Senin, 4 Mei · 08.45',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 14),
                  // Tahapan proses
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StepItem(
                        label: 'Menunggu',
                        active: _step >= 0,
                        done: _step > 0,
                      ),
                      _StepDivider(active: _step > 0),
                      _StepItem(
                        label: 'Dalam Proses',
                        active: _step >= 1,
                        done: _step > 1,
                      ),
                      _StepDivider(active: _step > 1),
                      _StepItem(
                        label: 'Selesai',
                        active: _step >= 2,
                        done: _step > 2,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (!_docUploaded)
                    const Text(
                      'Unggah dokumen terlebih dahulu agar estimasi waktu terlihat',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white60, fontSize: 10),
                    )
                  else
                    Column(
                      children: const [
                        Text(
                          'Nomor Antrian saat ini: A-001',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Estimasi Waktu: ~15 mnt',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (_step < 2)
              GreenButton(
                label: _step == 0 ? 'Simulasi: Dipanggil' : 'Simulasi: Selesai',
                onPressed: () => setState(() => _step++),
                color: kOrange,
              ),
          ],
        ),
      ),
    );
  }
}

class _StepItem extends StatelessWidget {
  final String label;
  final bool active, done;
  const _StepItem({
    required this.label,
    required this.active,
    required this.done,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 10,
          backgroundColor: done
              ? Colors.white
              : active
              ? Colors.white
              : Colors.white30,
          child: done ? const Icon(Icons.check, size: 12, color: kGreen) : null,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : Colors.white38,
            fontSize: 9,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _StepDivider extends StatelessWidget {
  final bool active;
  const _StepDivider({required this.active});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 2,
        color: active ? Colors.white : Colors.white30,
      ),
    );
  }
}

//  7. NOTIFIKASI SCREEN
class NotifikasiScreen extends StatelessWidget {
  const NotifikasiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: siantikAppBar(context, 'Notifikasi'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _NotifTile(
            icon: Icons.check_circle,
            color: kGreen,
            title: 'Antrian A-004 berhasil dikonfirmasi',
            subtitle: 'Senin, 4 Mei · Sesi Pagi · KTP · 08:45',
          ),
          _NotifTile(
            icon: Icons.warning_amber,
            color: kOrange,
            title: 'Segera! 2 nomor lagi sebelum Anda dipanggil',
            subtitle: 'Antrian aktif: A-002 · 09:05',
          ),
          _NotifTile(
            icon: Icons.info_outline,
            color: Colors.blueGrey,
            title: 'Perubahan jadwal: Sesi Sore ditutup hari ini',
            subtitle: 'Info operasional · 07:30',
          ),
          _NotifTile(
            icon: Icons.info_outline,
            color: Colors.blueGrey,
            title: 'Layanan KTP dibuka kembali mulai Senin',
            subtitle: 'Info operasional · Kemarin',
          ),
        ],
      ),
    );
  }
}

class _NotifTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title, subtitle;
  const _NotifTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: color.withValues(alpha: 0.15),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: kNavy,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//  8. RIWAYAT SCREEN
class RiwayatScreen extends StatelessWidget {
  const RiwayatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'no': 'A-001', 'dur': '10 menit'},
      {'no': 'A-002', 'dur': '28 menit'},
      {'no': 'A-003', 'dur': '42 menit'},
      {'no': 'A-004', 'dur': '54 menit'},
    ];
    return Scaffold(
      appBar: siantikAppBar(context, 'Riwayat'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: _sectionTitle('Riwayat Kunjungan'),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final item = items[i];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: kCard,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: kGreen.withValues(alpha: 0.1),
                        child: Text(
                          item['no']!.split('-')[1],
                          style: const TextStyle(
                            color: kGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['no']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: kNavy,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            'Durasi antrian: ${item['dur']}',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Icon(Icons.check_circle, color: kGreen, size: 22),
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
}

//  9. DASHBOARD PETUGAS (Closed)
class DashboardPetugasScreen extends StatelessWidget {
  const DashboardPetugasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: siantikAppBar(
        context,
        'Dashboard Petugas',
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false),
            child: const Text(
              'LOG OUT',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats row
            Row(
              children: [
                _StatCard(label: 'Total Antrian', value: '--', color: kNavy),
                const SizedBox(width: 12),
                _StatCard(label: 'Sudah Dilayani', value: '--', color: kGreen),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _StatCard(label: 'Menunggu', value: '--', color: Colors.orange),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/petugas-open'),
                    child: Container(
                      height: 80,
                      decoration: BoxDecoration(
                        color: kGreen,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Text(
                          'BUKA\nAntrian',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _sectionTitle('Daftar Antrian Hari Ini'),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: kCard,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Buka antrian terlebih dahulu.',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//  10. DASHBOARD PETUGAS (Open)
class DashboardPetugasOpenScreen extends StatefulWidget {
  const DashboardPetugasOpenScreen({super.key});
  @override
  State<DashboardPetugasOpenScreen> createState() =>
      _DashboardPetugasOpenState();
}

class _DashboardPetugasOpenState extends State<DashboardPetugasOpenScreen> {
  final int _current = 4;
  final int _total = 32;
  int _served = 3;

  final List<Map<String, String>> _queue = [
    {
      'no': '001',
      'name': 'Gatot Ambatukam',
      'nik': '319999999999946',
      'doc': 'Akta',
      'status': 'Selesai',
    },
    {
      'no': '004',
      'name': 'Choi San',
      'nik': '392837482374834',
      'doc': 'KTP',
      'status': 'Dipanggil',
    },
    {
      'no': '005',
      'name': 'Ahmad Sahroni',
      'nik': '313937482374835',
      'doc': 'KK',
      'status': 'Menunggu',
    },
    {
      'no': '006',
      'name': 'Rusdi Ngawi',
      'nik': '319999999999935',
      'doc': 'Akta',
      'status': 'Menunggu',
    },
  ];

  void _callNext() {
    setState(() {
      for (var q in _queue) {
        if (q['status'] == 'Dipanggil') q['status'] = 'Selesai';
      }
      for (var q in _queue) {
        if (q['status'] == 'Menunggu') {
          q['status'] = 'Dipanggil';
          _served++;
          break;
        }
      }
    });
  }

  Color _statusColor(String s) {
    switch (s) {
      case 'Dipanggil':
        return kOrange;
      case 'Selesai':
        return kGreen;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final calledQueue = _queue
        .where((q) => q['status'] == 'Dipanggil')
        .toList();
    final currentCalled = calledQueue.isNotEmpty ? calledQueue.first : null;

    return Scaffold(
      appBar: siantikAppBar(
        context,
        'Dashboard Petugas',
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false),
            child: const Text(
              'LOG OUT',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Currently called banner
            if (currentCalled != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: kOrange,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: kOrange.withValues(alpha: 0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'A-${currentCalled['no']} · ${currentCalled['name']} - ${currentCalled['doc']}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'SEDANG DIPANGGIL',
                      style: TextStyle(
                        color: Colors.white70,
                        letterSpacing: 2,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            // row start
            Row(
              children: [
                _StatCard(
                  label: 'Total Antrian',
                  value: '$_total',
                  color: kNavy,
                ),
                const SizedBox(width: 12),
                _StatCard(
                  label: 'Sudah Dilayani',
                  value: '$_served',
                  color: kGreen,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _StatCard(
                  label: 'Menunggu',
                  value: '${_total - _served}',
                  color: Colors.orange,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: _callNext,
                    child: Container(
                      height: 80,
                      decoration: BoxDecoration(
                        color: kGreen,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: kGreen.withValues(alpha: 0.4),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          'Panggil\nBerikutnya',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _sectionTitle('Daftar Antrian Hari Ini'),
            const SizedBox(height: 8),
            ..._queue.map(
              (q) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: kCard,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: _statusColor(
                        q['status']!,
                      ).withValues(alpha: 0.15),
                      child: Text(
                        q['no']!,
                        style: TextStyle(
                          color: _statusColor(q['status']!),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            q['name']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: kNavy,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            '${q['nik']} · ${q['doc']}',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _statusColor(
                          q['status']!,
                        ).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        q['status']!,
                        style: TextStyle(
                          color: _statusColor(q['status']!),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label, value;
  final Color color;
  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: kCard,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w900,
                fontSize: 28,
              ),
            ),
            Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
