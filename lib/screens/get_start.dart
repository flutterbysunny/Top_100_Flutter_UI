import 'package:flutter/material.dart';

import 'my_home_ui.dart';

class GetStartScreen extends StatefulWidget {
  const GetStartScreen({super.key});

  @override
  State<GetStartScreen> createState() => _GetStartScreenState();
}

class _GetStartScreenState extends State<GetStartScreen>
    with SingleTickerProviderStateMixin {
  double _dragOffset = 0;
  bool _isDragging = false;
  late AnimationController _arrowController;

  @override
  void initState() {
    super.initState();
    _arrowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _arrowController.dispose();
    super.dispose();
  }

  void _onGetStarted() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MyHomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF0A2A2A),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            buildBackgroundImage(),
            buildGradientOverlay(),
            buildBottomSection(context)
           
          ],
        ),
      ),
    );
  }

  // Background Image Widget
  Widget buildBackgroundImage() {
    return Positioned.fill(
      child: Image.network(
        'https://i.pinimg.com/736x/04/ac/7d/04ac7d1062ff4285e7b4f98ff8828af1.jpg',
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: const Color(0xFF0A2A2A),
            child: const Center(
              child: Icon(
                Icons.chair,
                size: 100,
                color: Colors.white24,
              ),
            ),
          );
        },
      ),
    );
  }

  // Gradient Overlay Widget
  Widget buildGradientOverlay() {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF0A2A2A).withValues(alpha: 0.3),
              const Color(0xFF0A2A2A).withValues(alpha: 0.6),
              const Color(0xFF0A2A2A),
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
      ),
    );
  }

  // Bottom Section with Text and Button
  Widget buildBottomSection(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 60),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitleText(),
            const SizedBox(height: 40),
            _buildDraggableButton(context),
          ],
        ),
      ),
    );
  }

  // Title Text Widget
  Widget _buildTitleText() {
    return RichText(
      textAlign: TextAlign.center,
      text: const TextSpan(
        style: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w300,
          color: Colors.white70,
          height: 1.2,
        ),
        children: [
          TextSpan(text: 'Transform Your\nHome with '),
          TextSpan(
            text: 'Elegance!',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // Draggable Get Started Button
  Widget _buildDraggableButton(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final maxDrag = screenWidth * 0.7;

    return GestureDetector(
      onHorizontalDragStart: (details) {
        setState(() {
          _isDragging = true;
          _dragOffset = 0;
        });
      },
      onHorizontalDragUpdate: (details) {
        setState(() {
          _dragOffset += details.delta.dx;
          _dragOffset = _dragOffset.clamp(0.0, maxDrag);
        });
      },
      onHorizontalDragEnd: (details) {
        if (_dragOffset > maxDrag * 0.7) {
          _onGetStarted();
        }
        setState(() {
          _isDragging = false;
          _dragOffset = 0;
        });
      },
      onTap: () {
        if (!_isDragging) {
          _onGetStarted();
        }
      },
      child: Stack(
        children: [
          _buildButtonTrack(),
          _buildDraggableIcon(),
          if (_isDragging && _dragOffset > 0) _buildProgressIndicator(),
        ],
      ),
    );
  }

  // Button Background Track
  Widget _buildButtonTrack() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          const SizedBox(width: 60),
          _buildButtonText(),
          _buildAnimatedArrows(),
        ],
      ),
    );
  }

  // Button Text
  Widget _buildButtonText() {
    return const Expanded(
      child: Text(
        'Get Started',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Colors.white,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  // Animated Arrows
  Widget _buildAnimatedArrows() {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: AnimatedBuilder(
        animation: _arrowController,
        builder: (context, child) {
          return Row(
            children: [
              _buildArrow(0.3 + _arrowController.value * 0.3),
              _buildArrow(0.5 + _arrowController.value * 0.3),
              _buildArrow(1.0),
            ],
          );
        },
      ),
    );
  }

  // Single Arrow
  Widget _buildArrow(double opacity) {
    return Transform.translate(
      offset: Offset(_arrowController.value * 10 - 10, 0),
      child: Icon(
        Icons.keyboard_arrow_right,
        color: Colors.white.withValues(alpha: opacity),
        size: 24,
      ),
    );
  }

  // Draggable Icon
  Widget _buildDraggableIcon() {
    return AnimatedPositioned(
      duration: _isDragging
          ? Duration.zero
          : const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      left: _dragOffset,
      child: Container(
        height: 60,
        width: 60,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.25),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.4),
            width: 1,
          ),
        ),
        child: const Icon(
          Icons.view_in_ar_rounded,
          color: Colors.white,
          size: 24,
        ),
      ),
    );
  }

  // Progress Indicator
  Widget _buildProgressIndicator() {
    return Positioned(
      left: 0,
      child: Container(
        height: 60,
        width: _dragOffset + 60,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0.1),
              Colors.white.withValues(alpha: 0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
  }
}