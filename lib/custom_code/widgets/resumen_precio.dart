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

class ResumenPrecio extends StatefulWidget {
  const ResumenPrecio({
    super.key,
    this.width,
    this.height,
    required this.total,
  });

  final double? width;
  final double? height;
  final double total;

  @override
  State<ResumenPrecio> createState() => _ResumenPrecioState();
}

class _ResumenPrecioState extends State<ResumenPrecio> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Total del pedido',
            style: TextStyle(
              color: Color(0xFF921717),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            formatNumber(
              widget.total,
              formatType: FormatType.custom,
              format: '₡#,##0.00',
              locale: 'en_US',
            ),
            style: const TextStyle(
              color: Color(0xFF921717),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
// Set your widget name, define your parameter, and then add the
// boilerplate code using the `</>` button on the right!
