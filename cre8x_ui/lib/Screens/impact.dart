import 'package:cre8x_ui/Const/color_const.dart';
import 'package:cre8x_ui/Screens/custom_bottombar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OceanGuardImpactScreen extends StatefulWidget {
  const OceanGuardImpactScreen({super.key});

  @override
  State<OceanGuardImpactScreen> createState() => _OceanGuardImpactScreenState();
}

class _OceanGuardImpactScreenState extends State<OceanGuardImpactScreen> {
  @override
  Widget build(BuildContext context) {
    return BottomNavWrapper(
      currentIndex: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF8F9FA),
          elevation: 0,
          automaticallyImplyLeading: false,
          title: const Text(
            'Impact',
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              // Your Impact Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: ColorConst.sBackground,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Your Impact',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: ColorConst.primaryText,
                          ),
                        ),
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.brown[300],
                          child: Image.asset(
                            'assets/boz.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Every drop counts! Your efforts are making a difference for our oceans.',
                      style: TextStyle(
                        fontSize: 14,
                        color: ColorConst.secondaryText,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Text(
                          '75% Complete',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF666666),
                          ),
                        ),
                        const Spacer(),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: 0.75,
                      backgroundColor: ColorConst.buttonhover,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        ColorConst.placeHolderText,
                      ),
                      minHeight: 6,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Celebration Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F2FD),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Image.asset('assets/gem.png', fit: BoxFit.contain),
                    const SizedBox(height: 16),
                    Text(
                      'Fantastic work! You completed \'Support sustainable seafood\'!',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: ColorConst.primaryText,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: ColorConst.pureWhite,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Celebrate your Impact',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: ColorConst.primaryText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Action Cards
              _buildActionCard(
                icon: 'assets/coffee10.png',
                title: 'Reduce plastic use today',
                description:
                    'Opt for reusable bags, bottles, and containers to minimize plastic waste.',
                progress: 0.75,
                progressText: '75% Complete',
                badgeText: null,
                badgeColor: null,
                iconColor: ColorConst.placeHolderText,
                backgroundColor: Colors.white,
              ),

              const SizedBox(height: 12),

              _buildActionCard(
                icon: 'assets/coffee11.png',
                title: 'Participate in a local cleanup',
                description:
                    'Join community efforts to remove litter from beaches and waterways.',
                progress: null,
                progressText: null,
                badgeText: 'In Progress',
                badgeColor: ColorConst.buttonhover,
                iconColor: const Color(0xFF1976D2),
                backgroundColor: Colors.white,
              ),

              const SizedBox(height: 12),

              _buildActionCard(
                icon: 'assets/coffee12.png',
                title: 'Support sustainable seafood',
                description:
                    'Choose seafood caught or farmed in environmentally responsible ways.',
                progress: null,
                progressText: null,
                badgeText: 'Completed',
                badgeColor: const Color(0xFF62B289),
                iconColor: const Color(0xFF00BCD4),
                backgroundColor: Colors.white,
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required String icon,
    required String title,
    required String description,
    required Color iconColor,
    required Color backgroundColor,
    double? progress,
    String? progressText,
    String? badgeText,
    Color? badgeColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Image.asset(icon),

          const SizedBox(width: 16),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: ColorConst.primaryText,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: ColorConst.secondaryText,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 12),

                // Progress or Badge
                if (progress != null && progressText != null) ...[
                  Row(
                    children: [
                      Text(
                        progressText,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[600],
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          // color: const Color(0xFFE3F2FD),
                          border: Border.all(color: ColorConst.placeHolderText),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'View Details',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: ColorConst.primaryText,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: ColorConst.buttonhover,
                    valueColor: AlwaysStoppedAnimation<Color>(iconColor),
                    minHeight: 4,
                  ),
                ] else if (badgeText != null && badgeColor != null) ...[
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: badgeColor.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          badgeText,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color:
                                badgeText == 'Completed'
                                    ? Colors.white
                                    : ColorConst.secondaryText,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          // color: const Color(0xFFE3F2FD),
                          border: Border.all(color: ColorConst.placeHolderText),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'View Details',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: ColorConst.primaryText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
