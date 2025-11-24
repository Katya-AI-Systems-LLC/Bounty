import 'package:flutter/material.dart';

/// Виджет с шейдерной маской
class ShaderMaskWidget extends StatelessWidget {
  final Widget child;
  final ShaderCallback shaderCallback;
  final BlendMode blendMode;

  const ShaderMaskWidget({
    super.key,
    required this.child,
    required this.shaderCallback,
    this.blendMode = BlendMode.srcIn,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: shaderCallback,
      blendMode: blendMode,
      child: child,
    );
  }
}

