import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import 'detalle_pedido_widget.dart' show DetallePedidoWidget;
import 'package:flutter/material.dart';

class DetallePedidoModel extends FlutterFlowModel<DetallePedidoWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - actualizarEstadoPedido] action in Button widget.
  bool? estadoActualizado;
  Completer<List<PedidosRow>>? requestCompleter;
  // Stores action output result for [Custom Action - actualizarEstadoPedido] action in Button widget.
  bool? pedidoListo;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Additional helper methods.
  Future waitForRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
