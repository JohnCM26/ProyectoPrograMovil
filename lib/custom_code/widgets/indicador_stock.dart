// Automatic FlutterFlow imports
import '/flutter_flow/ff_builtin_enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class IndicadorStock extends StatefulWidget {
  const IndicadorStock({
    super.key,
    this.width,
    this.height,
    required this.cantidad,
  });

  final double? width;
  final double? height;
  final int cantidad;

  @override
  State<IndicadorStock> createState() => _IndicadorStockState();
}

class _IndicadorStockState extends State<IndicadorStock> {
  @override
  Widget build(BuildContext context) {
    final disponible = widget.cantidad > 0;

    final color = disponible ? Colors.green.shade700 : Colors.red.shade700;

    return Container(
      width: widget.width,
      height: widget.height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        disponible
            ? 'Disponible: ${widget.cantidad} unidades'
            : 'Sin existencias',
        style: TextStyle(
          color: color,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
// Set your widget name, define your parameter, and then add the
// boilerplate code using the `</>` button on the right!
