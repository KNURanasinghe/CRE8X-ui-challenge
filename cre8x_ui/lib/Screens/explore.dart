import 'package:cre8x_ui/Const/color_const.dart';
import 'package:cre8x_ui/Screens/custom_bottombar.dart';
import 'package:flutter/material.dart';

class OceanGuardExploreScreen extends StatefulWidget {
  const OceanGuardExploreScreen({super.key});

  @override
  State<OceanGuardExploreScreen> createState() =>
      _OceanGuardExploreScreenState();
}

class _OceanGuardExploreScreenState extends State<OceanGuardExploreScreen> {
  @override
  Widget build(BuildContext context) {
    return BottomNavWrapper(
      currentIndex: 1,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF8F9FA),
          elevation: 0,
          centerTitle: true,
          automaticallyImplyLeading: false,
          title: const Text(
            'Explore',
            style: TextStyle(
              color: Color(0xFF2C3E50),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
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

              // Explore Topics Section
              Text(
                'Explore Topics',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: ColorConst.primaryText,
                ),
              ),
              const SizedBox(height: 16),

              // Topics Grid
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
                children: [
                  _buildTopicCard(
                    icon: 'assets/coffee.png',
                    title: 'Marine Life',
                    subtitle: 'Discover ocean organisms',
                    color: ColorConst.sBackground,
                    iconColor: const Color(0xFF1976D2),
                  ),
                  _buildTopicCard(
                    icon: 'assets/coffee1.png',
                    title: 'Siren Reefs',
                    subtitle: 'Ecosystems in danger',
                    color: ColorConst.sBackground,
                    iconColor: const Color(0xFF388E3C),
                  ),
                  _buildTopicCard(
                    icon: 'assets/coffee2.png',
                    title: 'Ocean',
                    subtitle: 'Protecting our blue planet',
                    color: ColorConst.sBackground,
                    iconColor: const Color(0xFF1976D2),
                  ),
                  _buildTopicCard(
                    icon: 'assets/coffee3.png',
                    title: 'Deep Sea',
                    subtitle: 'Mysteries unveiled',
                    color: ColorConst.sBackground,
                    iconColor: const Color(0xFF388E3C),
                  ),
                  _buildTopicCard(
                    icon: 'assets/coffee4.png',
                    title: 'Coastal',
                    subtitle: 'Mangroves and shores',
                    color: ColorConst.sBackground,
                    iconColor: const Color(0xFF1976D2),
                  ),
                  _buildTopicCard(
                    icon: 'assets/coffee5.png',
                    title: 'Sea Turtles',
                    subtitle: 'Journey of a lifetime',
                    color: ColorConst.sBackground,
                    iconColor: const Color(0xFF388E3C),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Latest Insights Section
              const Text(
                'Latest Insights',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2C3E50),
                ),
              ),
              const SizedBox(height: 16),

              _buildInsightCard(
                image: 'assets/News1.png',
                title: 'Fire Silent Loss',
                description:
                    'Climate change is altering coral reef ecosystems around the world.',
                timeAgo: 'Research • 2 hours ago',
              ),

              const SizedBox(height: 12),

              _buildInsightCard(
                image: 'assets/News2.png',
                title: 'Humpback Whales',
                description:
                    'Scientists are tracking the migration patterns of these majestic creatures.',
                timeAgo: 'Mammals • 1 day ago',
              ),

              const SizedBox(height: 12),

              _buildInsightCard(
                image: 'assets/News3.png',
                title: 'The Plastic Tide',
                description:
                    'A detailed dive look at plastic pollution and its marine ecosystems.',
                timeAgo: 'Campaign • 2 days ago',
              ),

              const SizedBox(height: 12),

              _buildInsightCard(
                image: 'assets/News4.png',
                title: 'Sea Turtle Nesting Season',
                description:
                    'Learn about the annual nesting season for loggerhead turtles.',
                timeAgo: 'Wildlife • 3 days ago',
              ),

              const SizedBox(height: 12),

              _buildInsightCard(
                image: 'assets/Insights1.png',
                title: 'Warming and Coastline',
                description:
                    'How warming oceans destroy ecosystems and coastlines.',
                timeAgo: 'Research • 1 week ago',
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopicCard({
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
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              // color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(icon, fit: BoxFit.contain),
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
            style: TextStyle(
              fontSize: 12,
              color: ColorConst.secondaryText,
              height: 1.3,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildInsightCard({
    required String image,
    required String title,
    required String description,
    required String timeAgo,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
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
          // Image thumbnail
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 60,
              height: 60,
              color: Colors.blue[100], // Placeholder color
              child:
                  image.isEmpty
                      ? const Icon(Icons.image, color: Colors.grey, size: 30)
                      :
                      // Replace with actual image:
                      Image.asset(image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 12),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: ColorConst.primaryText,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: ColorConst.secondaryText,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  timeAgo,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[500],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Action icon
          Container(
            padding: const EdgeInsets.all(8),
            child: Icon(
              Icons.bookmark_border,
              color: Colors.grey[400],
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
