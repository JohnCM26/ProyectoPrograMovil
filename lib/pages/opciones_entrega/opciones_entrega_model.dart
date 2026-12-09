import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'opciones_entrega_widget.dart' show OpcionesEntregaWidget;
import 'package:flutter/material.dart';

class OpcionesEntregaModel extends FlutterFlowModel<OpcionesEntregaWidget> {
  ///  Local state fields for this page.

  String tipoEntrega = 'Sin seleccionar';

  ///  State fields for stateful widgets in this page.

  // State field(s) for txtDireccion widget.
  FocusNode? txtDireccionFocusNode;
  TextEditingController? txtDireccionTextController;
  String? Function(BuildContext, String?)? txtDireccionTextControllerValidator;
  // Stores action output result for [Custom Action - registrarPedido] action in Button widget.
  int? pedidoGenerado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtDireccionFocusNode?.dispose();
    txtDireccionTextController?.dispose();
  }
}
