import 'package:flutter/material.dart';

void main() {
  runApp(const SpaIDApp());
}

class SpaIDApp extends StatelessWidget {
  const SpaIDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SpaID',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF3F6FF),
        fontFamily: 'Poppins',
        colorScheme: const ColorScheme.light(
          primary: Color(0xFFE11D79),
          secondary: Color(0xFF1D4ED8),
          surface: Color(0xFFFFFFFF),
          background: Color(0xFFF3F6FF),
        ),
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomeTab(),
    Center(child: Text('Payments', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)))),
    Center(child: Text('Cards', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)))),
    Center(child: Text('Profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)))),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 22, offset: const Offset(0, 10)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: const Color(0xFFE11D79),
            unselectedItemColor: const Color(0xFF1D4ED8),
            backgroundColor: Colors.white,
            showUnselectedLabels: true,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.send_rounded), label: 'Pay'),
              BottomNavigationBarItem(icon: Icon(Icons.credit_card_rounded), label: 'Cards'),
              BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  _HomeHeader(),
                  SizedBox(height: 20),
                  _SearchBar(),
                  SizedBox(height: 20),
                  _AccountCard(),
                  SizedBox(height: 20),
                  _ActionTiles(),
                  SizedBox(height: 20),
                  _FeaturedCards(),
                  SizedBox(height: 20),
                  _QuickLinks(),
                  SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Hello Anaya', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
              SizedBox(height: 6),
              Text('Black, pink, and blue power.', style: TextStyle(fontSize: 14, color: Color(0xFF64748B))),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: const Color(0xFF1D4ED8).withOpacity(0.12), blurRadius: 16, offset: const Offset(0, 10)),
            ],
          ),
          child: const Icon(Icons.notifications_none_rounded, color: Color(0xFFE11D79), size: 24),
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFCBD5E1)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 18, offset: const Offset(0, 10)),
        ],
      ),
      child: Row(
        children: const [
          Icon(Icons.search, color: Color(0xFFE11D79)),
          SizedBox(width: 12),
          Expanded(
            child: Text('Search payments, offers, accounts', style: TextStyle(color: Color(0xFF64748B), fontSize: 15)),
          ),
          Icon(Icons.filter_list, color: Color(0xFF1D4ED8)),
        ],
      ),
    );
  }
}

class _AccountCard extends StatelessWidget {
  const _AccountCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.14), blurRadius: 28, offset: const Offset(0, 18)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.account_balance_wallet_rounded, color: Color(0xFFE11D79), size: 30),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Text('Pay to bank account', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
              ),
            ],
          ),
          const SizedBox(height: 26),
          const Text('₹ 1,74,520', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 6),
          const Text('Available balance', style: TextStyle(fontSize: 13, color: Color(0xFF94A3B8))),
          const SizedBox(height: 22),
          Row(
            children: const [
              _MiniStats(label: 'Received', value: '₹ 25,000', color: Color(0xFF1D4ED8)),
              SizedBox(width: 12),
              _MiniStats(label: 'Pending', value: '₹ 3,560', color: Color(0xFFE11D79)),
            ],
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE11D79),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Send money', style: TextStyle(fontSize: 16, color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _MiniStats extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MiniStats({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 8)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: color.withOpacity(0.95), fontSize: 12, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(value, style: const TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class _ActionTiles extends StatelessWidget {
  const _ActionTiles();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(child: _ActionTile(label: 'Refer a friend', icon: Icons.person_add_alt_rounded, color: Color(0xFFFFFFFF), iconColor: Color(0xFFE11D79))),
        SizedBox(width: 12),
        Expanded(child: _ActionTile(label: 'Pay with wallet', icon: Icons.wallet_travel_rounded, color: Color(0xFFFFFFFF), iconColor: Color(0xFF1D4ED8))),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Color iconColor;

  const _ActionTile({required this.label, required this.icon, required this.color, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 16, offset: const Offset(0, 10)),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0F172A)))),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFFE11D79)),
        ],
      ),
    );
  }
}

class _FeaturedCards extends StatelessWidget {
  const _FeaturedCards();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: const [
            Expanded(child: _PromoCard(title: '2.53% plus GST', subtitle: 'Low fees for transfers', buttonLabel: 'Pay', color: Color(0xFF1E293B), icon: Icons.airline_stops_rounded, iconColor: Color(0xFFE11D79))),
            SizedBox(width: 12),
            Expanded(child: _PromoCard(title: 'Travel deals', subtitle: 'Smart rewards for trips', buttonLabel: 'Book', color: Color(0xFF1E293B), icon: Icons.flight_takeoff_rounded, iconColor: Color(0xFF1D4ED8))),
          ],
        ),
      ],
    );
  }
}

class _PromoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonLabel;
  final Color color;
  final IconData icon;
  final Color iconColor;

  const _PromoCard({required this.title, required this.subtitle, required this.buttonLabel, required this.color, required this.icon, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: const Color(0xFF334155)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: const Color(0xFF111827),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: iconColor, size: 26),
          ),
          const SizedBox(height: 18),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 8),
          const Text('Latest offers for smart users', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13)),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE11D79),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text(buttonLabel, style: const TextStyle(fontSize: 14, color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _QuickLinks extends StatelessWidget {
  const _QuickLinks();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(child: _SmallActionCard(label: 'Add Card', icon: Icons.add_card_rounded, color: Color(0xFFFFFFFF), iconColor: Color(0xFFE11D79))),
        SizedBox(width: 12),
        Expanded(child: _SmallActionCard(label: 'Bill payments', icon: Icons.receipt_long_rounded, color: Color(0xFFFFFFFF), iconColor: Color(0xFF1D4ED8))),
      ],
    );
  }
}

class _SmallActionCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Color iconColor;

  const _SmallActionCard({required this.label, required this.icon, required this.color, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 16, offset: const Offset(0, 10)),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F172A)))),
          const Icon(Icons.arrow_forward_ios_rounded, size: 18, color: Color(0xFFE11D79)),
        ],
      ),
    );
  }
}
