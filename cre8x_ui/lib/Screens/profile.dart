import 'package:cre8x_ui/Const/color_const.dart';
import 'package:cre8x_ui/Screens/custom_bottombar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OceanGuardProfileScreen extends StatefulWidget {
  const OceanGuardProfileScreen({super.key});

  @override
  State<OceanGuardProfileScreen> createState() =>
      _OceanGuardProfileScreenState();
}

class _OceanGuardProfileScreenState extends State<OceanGuardProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return BottomNavWrapper(
      currentIndex: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF8F9FA),
          elevation: 0,
          automaticallyImplyLeading: false,
          title: const Text(
            'Profile',
            style: TextStyle(
              color: Color(0xFF2C3E50),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: SizedBox(
                height: 18,
                child: Image.asset('assets/Vector(4).png', fit: BoxFit.contain),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // Profile Section
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.transparent,
                child: Image.asset(
                  'assets/coffee13.png',
                  fit: BoxFit.cover,
                  width: 76,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'John Smith',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: ColorConst.primaryText,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Colombo, Sri Lanka',
                style: TextStyle(fontSize: 14, color: ColorConst.secondaryText),
              ),

              const SizedBox(height: 32),

              // Your Eco Impact Section
              Container(
                width: double.infinity,
                alignment: Alignment.centerLeft,
                child: const Text(
                  'Your Eco Impact',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: ColorConst.primaryText,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              _buildImpactCard(
                icon: 'assets/coffee14.png',
                title: 'Eco-Actions Completed',
                value: '85%',
                progress: 0.85,
                iconColor: ColorConst.placeHolderText,
              ),

              const SizedBox(height: 12),

              _buildImpactCard(
                icon: 'assets/coffee4.png',
                title: 'Challenges Joined',
                value: '6/10',
                progress: 0.6,
                iconColor: ColorConst.placeHolderText,
              ),

              const SizedBox(height: 12),

              _buildImpactCard(
                icon: 'assets/coffee11.png',
                title: 'Plastic-Free Days',
                value: '15 days',
                progress: 0.3,
                iconColor: ColorConst.placeHolderText,
              ),

              const SizedBox(height: 32),

              // Milestone Badges Section
              Container(
                width: double.infinity,
                alignment: Alignment.centerLeft,
                child: Text(
                  'Milestone Badges',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: ColorConst.primaryText,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _buildBadgeCard(
                      icon: 'assets/coffee1.png',
                      title: 'Plastic Warrior',
                      subtitle: 'Unlocked 2023',
                      badgeColor: const Color(0xFF00BCD4),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildBadgeCard(
                      icon: 'assets/coffee.png',
                      title: 'Ocean Protector',
                      subtitle: 'Jan 2024',
                      badgeColor: const Color(0xFF1976D2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildBadgeCard(
                      icon: 'assets/coffee2.png',
                      title: 'Eco Explorer',
                      subtitle: 'MAY 2024',
                      badgeColor: const Color(0xFF4CAF50),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Upcoming Milestones Section
              Container(
                width: double.infinity,
                alignment: Alignment.centerLeft,
                child: Text(
                  'Upcoming Milestones',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: ColorConst.primaryText,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMilestoneItem('Achieve 50 plastic-free days'),
                  const SizedBox(height: 12),
                  _buildMilestoneItem('Complete 10 Ocean Cleanups'),
                ],
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImpactCard({
    required String icon,
    required String title,
    required String value,
    required double progress,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(icon),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: ColorConst.primaryText,
                      ),
                    ),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: ColorConst.primaryText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: ColorConst.buttonhover,
                  valueColor: AlwaysStoppedAnimation<Color>(iconColor),
                  minHeight: 6,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadgeCard({
    required String icon,
    required String title,
    required String subtitle,
    required Color badgeColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F4FD),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Image.asset(icon),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: ColorConst.primaryText,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 10, color: ColorConst.secondaryText),
          ),
        ],
      ),
    );
  }

  Widget _buildMilestoneItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 6),
          width: 4,
          height: 4,
          decoration: const BoxDecoration(
            color: Color(0xFF666666),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: ColorConst.primaryText,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
