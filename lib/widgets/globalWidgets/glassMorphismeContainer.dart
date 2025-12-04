import 'package:flutter/material.dart';
import 'package:flutter_glass_morphism/flutter_glass_morphism.dart';

class GlassMorphWidget extends StatelessWidget {
  final Widget? child;

  const GlassMorphWidget({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color.fromARGB(120, 255, 255, 255),
          width: 0.8,
        ),
      ),
      child: GlassMorphismContainer(
        tintColor: const Color.fromARGB(112, 0, 0, 0),
        blurIntensity: 20,
        borderRadius: BorderRadius.circular(24),
        child: child ?? Container(),
      ),
    );
  }
}
