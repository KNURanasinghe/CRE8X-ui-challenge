import 'package:cre8x_ui/Const/color_const.dart';
import 'package:cre8x_ui/Screens/custom_bottombar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OceanGuardHomeScreen extends StatefulWidget {
  const OceanGuardHomeScreen({super.key});

  @override
  State<OceanGuardHomeScreen> createState() => _OceanGuardHomeScreenState();
}

class _OceanGuardHomeScreenState extends State<OceanGuardHomeScreen> {
  final int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BottomNavWrapper(
      currentIndex: 0,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF8F9FA),
          elevation: 0,
          title: Text(
            'Ocean Guard',
            style: GoogleFonts.inter(
              color: ColorConst.primaryText,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          centerTitle: true,
          automaticallyImplyLeading: false,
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

              // Daily Eco-Tips Section
              const Text(
                'Daily Eco-Tips',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: ColorConst.primaryText,
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _buildEcoTipCard(
                      icon: 'assets/Component19.png',
                      title: 'Bring Reusable Bottle',
                      subtitle: 'Reduce plastic waste daily.',
                      color: ColorConst.sBackground,
                      iconColor: const Color(0xFF1976D2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildEcoTipCard(
                      icon: 'assets/Component20.png',
                      title: 'Support Local Marine',
                      subtitle: 'Share your catches found.',
                      color: ColorConst.sBackground,
                      iconColor: const Color(0xFF7B1FA2),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // News & Facts Section
              const Text(
                'News & Facts',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2C3E50),
                ),
              ),
              const SizedBox(height: 16),

              _buildNewsCard(
                image: 'assets/News1.png',
                text: '2 hours ago',
                title: 'New Coral Reef Restoration Project',
                category: 'Research',
                categoryColor: ColorConst.buttonhover,
              ),

              const SizedBox(height: 12),

              _buildNewsCard(
                image: 'assets/News2.png',
                title: 'Global Campaign Aims to End Ocean Plastic',
                text: '2 hours ago',
                category: 'Campaign',
                categoryColor: ColorConst.buttonhover,
              ),

              const SizedBox(height: 12),

              _buildNewsCard(
                image: 'assets/News3.png',
                text: 'Yesterday',
                title: 'Sea Turtle Nesting Season Sees Record Numbers',
                category: 'Wildlife',
                categoryColor: ColorConst.buttonhover,
              ),

              const SizedBox(height: 12),

              _buildNewsCard(
                image: 'assets/News4.png',
                text: '3 days ago',
                title: 'Innovations in Shipping Reduce Carbon Emissions',
                category: 'Technology',
                categoryColor: ColorConst.buttonhover,
              ),

              const SizedBox(height: 32),

              // Current Challenges Section
              Text(
                'Current Challenges',
                style: GoogleFonts.inter(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: ColorConst.primaryText,
                ),
              ),
              const SizedBox(height: 16),

              _buildChallengeCard(
                title: 'Beach Cleanup Event - Sep 25',
                location: 'Join volunteers to remove waste from beaches.',
                details: 'Details: Every plaza cleaned',
                image: 'assets/challange1.png',
                buttonText: 'Join',
                buttonColor: ColorConst.sBackground,
              ),

              const SizedBox(height: 12),

              _buildChallengeCard(
                title: 'Protect Marine Life Campaign - Oct 10',
                location:
                    'Help raise awareness for endangered species and support sustainable fishing practices.',
                details: '',
                image: 'assets/challange2.png',
                buttonText: 'Join',
                buttonColor: ColorConst.sBackground,
              ),

              const SizedBox(height: 12),

              _buildChallengeCard(
                title: 'Ocean Data Collection Drive',
                location:
                    'Contribute to data collection by recording temperature and marine species.',
                details: '',
                image: 'assets/challange3.png',
                buttonText: 'Join',
                buttonColor: ColorConst.sBackground,
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEcoTipCard({
    required String icon,
    required String title,
    required String subtitle,
    required Color color,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: ColorConst.buttonhover,
            child: Image.asset(icon),
          ),
          const SizedBox(height: 12),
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
            subtitle,
            style: TextStyle(fontSize: 12, color: ColorConst.secondaryText),
          ),
        ],
      ),
    );
  }

  Widget _buildNewsCard({
    required String image,
    required String title,
    required String category,
    required Color categoryColor,
    required String text,
  }) {
    return Container(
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
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              bottomLeft: Radius.circular(12),
            ),
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                color: Colors.blue[100],
              ),
              // Placeholder color
              child:
                  image.isEmpty
                      ? const Icon(Icons.image, color: Colors.grey, size: 40)
                      //  Replace with actual image:
                      : Image.asset(image, fit: BoxFit.cover),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: ColorConst.primaryText,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    text,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: ColorConst.primaryText,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: FractionalOffset.bottomRight,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: categoryColor,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: ColorConst.primaryText,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChallengeCard({
    required String title,
    required String location,
    required String image,
    required String details,
    required String buttonText,
    required Color buttonColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.white.withOpacity(0.5),
            BlendMode.modulate,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: ColorConst.primaryText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      location,
                      style: const TextStyle(
                        fontSize: 12,
                        color: ColorConst.secondaryText,
                      ),
                    ),
                    if (details.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        details,
                        style: const TextStyle(
                          fontSize: 12,
                          color: ColorConst.secondaryText,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: buttonColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    buttonText,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: ColorConst.primaryText,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
