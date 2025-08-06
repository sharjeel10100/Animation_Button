import 'dart:ui';
import 'package:animated_button/animated_button.dart';
import 'package:flutter/material.dart';

class ButtonDemo extends StatefulWidget {
  @override
  State<ButtonDemo> createState() => _ButtonDemoState();
}

class _ButtonDemoState extends State<ButtonDemo> {
  double _scale = 1.0;

  void _animateTap() async {
    setState(() => _scale = 0.94);
    await Future.delayed(const Duration(milliseconds: 100));
    setState(() => _scale = 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[500],
      appBar: AppBar(
        title: Text('Modern Button Collection'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black87,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // ✅ 1. Glass Morphism Button with Animation
              GestureDetector(
                onTap: () {
                  _animateTap();
                  print("Glass Button Pressed");
                },
                child: AnimatedScale(
                  scale: _scale,
                  duration: const Duration(milliseconds: 100),
                  curve: Curves.easeOut,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.8,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                            child: Container(
                              width: double.infinity,
                              height: double.infinity,
                              color: Colors.white.withOpacity(0.2),
                            ),
                          ),
                        ),
                        const Center(
                          child: Text(
                            'GLASS BUTTON',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 2. Neomorphic Button
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AnimatedButton(
                  onPressed: () {},
                  width: 250,
                  height: 60,
                  color: Colors.grey[50] ?? Colors.white,
                  duration: 150,
                  borderRadius: 12,
                  shadowDegree: ShadowDegree.dark,
                  enabled: true,
                  child: Text(
                    'NEOMORPHIC',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 3. Gradient Wave Button
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: AnimatedButton(
                  onPressed: () {},
                  width: 220,
                  height: 70,
                  color: Colors.transparent,
                  duration: 300,
                  borderRadius: 20,
                  shadowDegree: ShadowDegree.light,
                  enabled: true,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple, Colors.blue],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        'GRADIENT WAVE',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 4. Floating Action Button
              Transform.translate(
                offset: Offset(0, -10),
                child: AnimatedButton(
                  onPressed: () {},
                  width: 70,
                  height: 70,
                  color: Colors.redAccent,
                  duration: 100,
                  borderRadius: 35,
                  shadowDegree: ShadowDegree.dark,
                  enabled: true,
                  child: Icon(Icons.favorite, color: Colors.white, size: 30),
                ),
              ),

              const SizedBox(height: 20),

              // 5. Minimal Outline Button
              AnimatedButton(
                onPressed: () {},
                width: 200,
                height: 50,
                color: Colors.transparent,
                duration: 180,
                borderRadius: 8,
                shadowDegree: ShadowDegree.light,
                enabled: true,
                child: Text(
                  'MINIMAL OUTLINE',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 6. 3D Press Effect Button
              Transform(
                transform: Matrix4.identity()..rotateZ(-0.05),
                child: AnimatedButton(
                  onPressed: () {},
                  width: 240,
                  height: 60,
                  color: Colors.orange.shade700,
                  duration: 250,
                  borderRadius: 12,
                  shadowDegree: ShadowDegree.dark,
                  enabled: true,
                  child: Text(
                    '3D EFFECT',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 2,
                          offset: Offset(1, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 7. Toggle Switch Style
              Container(
                width: 120,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey[500],
                  borderRadius: BorderRadius.circular(25),
                ),
                child: AnimatedButton(
                  onPressed: () {},
                  width: 50,
                  height: 50,
                  color: Colors.deepPurple,
                  duration: 300,
                  borderRadius: 25,
                  shadowDegree: ShadowDegree.light,
                  enabled: true,
                  child: Icon(Icons.power_settings_new, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
