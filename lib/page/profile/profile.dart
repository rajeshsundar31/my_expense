import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:semippu/component/BottomNav.dart';
import 'package:semippu/page/dashboard/dashboard.dart';
import 'package:semippu/page/dashboard/dashboard_view_model.dart';
import 'package:semippu/page/expense/expense.dart';
import 'package:semippu/page/landing.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final int _index = 2;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1B3A),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(height: 140),
          _profileImageContainer(),
          _ProfileText(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: _profileCardContainer(),
          ),
          Padding(padding: const EdgeInsets.all(8.0), child: _profileButton()),
          SizedBox(height: 150),
        ],
      ),
      bottomNavigationBar: LiquidGlassNavBar(
        currentIndex: _index,
        onTap: (i) async {
          if (i == 1) {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddExpensePage()),
            );

            // Expense added -> reload the list from the API
            if (result != null && context.mounted) {
              context.read<DashboardViewModel>().fetchExpenseList();
            }
          } else if (i == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DashboardPage()),
            );
          }
        },
        items: const [
          LiquidNavItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home_rounded,
            label: 'Home',
          ),
          LiquidNavItem(icon: Icons.add_rounded, label: 'Expense'),
          LiquidNavItem(
            icon: Icons.receipt_long_outlined,
            activeIcon: Icons.receipt_long_rounded,
            label: 'Transaction',
          ),
        ],
      ),
    );
  }

  Widget _profileImageContainer() {
    return Container(
      // color: const Color.fromARGB(255, 190, 63, 54),
      height: 140,
      width: 140,
      child: CircleAvatar(child: Icon(Icons.person)),
    );
  }

  Widget _ProfileText() {
    return Column(
      children: [
        Text(
          "Hi Rajesh",
          style: TextStyle(
            color: Color(0xFFF4F5FB),
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _profileCardContainer() {
    return Container(
      // color: const Color.fromARGB(255, 190, 63, 54),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(28)),
        color: Color(0xFFF4F5FB),
      ),
      height: 140,
      width: 400,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8.0, left: 20),
            child: Text(
              "Transactions",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w200),
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, left: 20),
            child: Text(
              "Profile Details",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w200),
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, left: 20),
            child: Text(
              "User Info",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w200),
            ),
          ),
        ],
      ),
    );
  }

  SizedBox _profileButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LandingPage()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFF4F5FB),
          foregroundColor: Colors.white,
          elevation: 6,
          // shadowColor: _primary.withAlpha(120),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout, color: Color.fromARGB(255, 0, 2, 14)),
            Text(
              'Log Out',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color.fromARGB(255, 0, 2, 14),
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.arrow_forward_rounded, size: 20),
          ],
        ),
      ),
    );
  }
}
