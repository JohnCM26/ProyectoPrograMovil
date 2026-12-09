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

class EstadoPedidoBadge extends StatefulWidget {
  const EstadoPedidoBadge({
    super.key,
    this.width,
    this.height,
    required this.estado,
  });

  final double? width;
  final double? height;
  final String estado;

  @override
  State<EstadoPedidoBadge> createState() => _EstadoPedidoBadgeState();
}

class _EstadoPedidoBadgeState extends State<EstadoPedidoBadge> {
  @override
  Widget build(BuildContext context) {
    Color color;

    switch (widget.estado) {
      case 'Pendiente':
        color = Colors.orange;
        break;
      case 'En preparación':
        color = Colors.blue;
        break;
      case 'Listo':
        color = Colors.green;
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      width: widget.width,
      height: widget.height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Text(
        widget.estado,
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
