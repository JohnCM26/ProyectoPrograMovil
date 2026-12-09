import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'actualizar_stock_widget.dart' show ActualizarStockWidget;
import 'package:flutter/material.dart';

class ActualizarStockModel extends FlutterFlowModel<ActualizarStockWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
