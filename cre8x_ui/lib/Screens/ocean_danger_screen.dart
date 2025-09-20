import 'package:cre8x_ui/Const/color_const.dart';
import 'package:cre8x_ui/Screens/onboarding_flow.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';

class OceanDangerScreen extends StatefulWidget {
  const OceanDangerScreen({super.key});

  @override
  State<OceanDangerScreen> createState() => _OceanDangerScreenState();
}

class _OceanDangerScreenState extends State<OceanDangerScreen>
    with TickerProviderStateMixin {
  late VideoPlayerController _videoController;
  late AnimationController _textAnimationController;
  late AnimationController _slideAnimationController;

  late Animation<double> _textFadeAnimation;
  late Animation<Offset> _textSlideAnimation;
  late Animation<double> _slideFadeAnimation;
  late Animation<Offset> _slideSlideAnimation;

  bool _isVideoInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
    _initializeAnimations();
  }

  void _initializeVideo() async {
    // Initialize video from assets
    _videoController = VideoPlayerController.asset('assets/0919.mp4');

    await _videoController.initialize();

    // Set video properties
    _videoController.setVolume(0.0); // Mute the video
    _videoController.setLooping(true); // Loop the video

    setState(() {
      _isVideoInitialized = true;
    });

    // Start playing the video
    _videoController.play();

    // Start animations after video starts
    _startAnimations();
  }

  void _initializeAnimations() {
    _textAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _slideAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _textFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textAnimationController, curve: Curves.easeOut),
    );

    _textSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _textAnimationController,
        curve: Curves.easeOutCubic,
      ),
    );

    _slideFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _slideAnimationController, curve: Curves.easeOut),
    );

    _slideSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 1.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _slideAnimationController,
        curve: Curves.easeOutCubic,
      ),
    );
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _textAnimationController.forward();

    await Future.delayed(const Duration(milliseconds: 600));
    _slideAnimationController.forward();
  }

  void _navigateToNextScreen() {
    // Handle slide to discover action with smooth transition
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder:
            (context, animation, secondaryAnimation) =>
                const OnboardingFlowScreen(),
        transitionDuration: const Duration(milliseconds: 500),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // Slide transition from right to left
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;

          var tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    );
  }

  void _onHorizontalDragEnd(DragEndDetails details) {
    // Check if the swipe was fast enough and in the right direction
    if (details.primaryVelocity != null) {
      // Swipe left to go to next screen (negative velocity)
      if (details.primaryVelocity! < -500) {
        _navigateToNextScreen();
      }
      // You can also add swipe right logic here if needed
      // if (details.primaryVelocity! > 500) {
      //   // Navigate back or perform other action
      // }
    }
  }

  @override
  void dispose() {
    _videoController.dispose();
    _textAnimationController.dispose();
    _slideAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: GestureDetector(
        onHorizontalDragEnd: _onHorizontalDragEnd,
        child: Stack(
          children: [
            // Background Video
            if (_isVideoInitialized)
              Positioned.fill(
                child: AspectRatio(
                  aspectRatio: _videoController.value.aspectRatio,
                  child: VideoPlayer(_videoController),
                ),
              )
            else
              // Fallback background while video loads
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF87CEEB), Color(0xFF4682B4)],
                  ),
                ),
              ),

            // Dark overlay for better text readability
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xffF0FCFE).withOpacity(0.4),
                    Color(0xffF0FCFE).withOpacity(0.6),
                  ],
                ),
              ),
            ),

            // Main Content
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  children: [
                    SizedBox(height: screenHeight * 0.45),

                    // Main text content
                    AnimatedBuilder(
                      animation: _textAnimationController,
                      builder: (context, child) {
                        return SlideTransition(
                          position: _textSlideAnimation,
                          child: FadeTransition(
                            opacity: _textFadeAnimation,
                            child: Column(
                              children: [
                                Text(
                                  'Our Oceans Are in\nDanger',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 28,
                                    color: ColorConst.primaryText,
                                    fontWeight: FontWeight.bold,
                                    height: 1.2,
                                    letterSpacing: screenWidth * 0.0005,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  'Over 8 million tons of plastic enter oceans \nannually.',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    color: ColorConst.primaryText,
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const Spacer(flex: 3),

                    // Slide to Discover
                    AnimatedBuilder(
                      animation: _slideAnimationController,
                      builder: (context, child) {
                        return SlideTransition(
                          position: _slideSlideAnimation,
                          child: FadeTransition(
                            opacity: _slideFadeAnimation,
                            child: Column(
                              children: [
                                // Swipe indicator
                                // Container(
                                //   padding: const EdgeInsets.symmetric(
                                //     horizontal: 16,
                                //     vertical: 8,
                                //   ),
                                //   decoration: BoxDecoration(
                                //     color: Colors.white.withOpacity(0.2),
                                //     borderRadius: BorderRadius.circular(20),
                                //   ),
                                //   child: Text(
                                //     'Swipe left or tap to continue',
                                //     style: GoogleFonts.inter(
                                //       fontSize: 12,
                                //       color: ColorConst.secondaryText,
                                //       fontWeight: FontWeight.w300,
                                //     ),
                                //   ),
                                // ),
                                // const SizedBox(height: 16),

                                // Slide to Discover button
                                GestureDetector(
                                  onTap: _navigateToNextScreen,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 20,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.keyboard_arrow_right,
                                          color: ColorConst.secondaryText,
                                          size: 20,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          'Slide to Discover',
                                          style: GoogleFonts.inter(
                                            fontSize: 16,
                                            color: ColorConst.secondaryText,
                                            fontWeight: FontWeight.w400,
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
                      },
                    ),

                    const SizedBox(height: 40),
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
