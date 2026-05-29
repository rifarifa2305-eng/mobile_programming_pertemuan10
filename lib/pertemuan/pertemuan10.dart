import 'package:flutter/material.dart';

class Pertemuan10Page extends StatelessWidget {
  const Pertemuan10Page({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xfff6f9fc),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: Color(0xff1e293b),
              size: 20,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'Explore Tabs',
            style: TextStyle(
              color: Color(0xff1e293b),
              fontWeight: FontWeight.bold,
              fontSize: 20,
              letterSpacing: 0.5,
            ),
          ),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: Color(0xff4f46e5),
            unselectedLabelColor: Color(0xff94a3b8),
            indicatorSize: TabBarIndicatorSize.label,
            labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            unselectedLabelStyle: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
            indicator: UnderlineTabIndicator(
              borderSide: BorderSide(width: 4, color: Color(0xff4f46e5)),
              insets: EdgeInsets.symmetric(horizontal: 16),
            ),
            tabs: [
              Tab(
                icon: Padding(
                  padding: EdgeInsets.only(bottom: 4),
                  child: Icon(Icons.space_dashboard_rounded, size: 24),
                ),
                text: "Home",
              ),
              Tab(
                icon: Padding(
                  padding: EdgeInsets.only(bottom: 4),
                  child: Icon(Icons.account_circle_rounded, size: 24),
                ),
                text: "Profile",
              ),
              Tab(
                icon: Padding(
                  padding: EdgeInsets.only(bottom: 4),
                  child: Icon(Icons.tune_rounded, size: 24),
                ),
                text: "Settings",
              ),
            ],
          ),
        ),
        // PERBAIKAN: Hapus kata 'const' di depan TabBarView jika anak-anaknya bukan const murni
        body: const TabBarView(
          children: [
            TabContentCard(
              title: "Welcome Back, Chief!",
              subtitle:
                  "Manage your daily progress and monitor application performance right from this dashboard tab.",
              icon: Icons.space_dashboard_rounded,
              gradientColors: [Color(0xff4f46e5), Color(0xff7c3aed)],
            ),
            TabContentCard(
              title: "User Profile Overview",
              subtitle:
                  "View your personal synchronization, linked credentials, security protocols, and student progress status.",
              icon: Icons.account_circle_rounded,
              gradientColors: [Color(0xff06b6d4), Color(0xff3b82f6)],
            ),
            TabContentCard(
              title: "System Preferences",
              subtitle:
                  "Tune up application behaviors, toggle core integrations, interface themes, and system configurations.",
              icon: Icons.tune_rounded,
              gradientColors: [Color(0xfff59e0b), Color(0xffef4444)],
            ),
          ],
        ),
      ),
    );
  }
}

class TabContentCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradientColors;

  const TabContentCard({
    super.key, // Tambahkan super.key untuk best practice
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Center(
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(
            maxHeight: 380,
          ), // Gunakan constraints agar lebih aman
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              colors: gradientColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: gradientColors[0].withOpacity(0.35),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -50,
                top: -50,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 50, color: gradientColors[0]),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
