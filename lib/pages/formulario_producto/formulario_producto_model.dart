import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'formulario_producto_widget.dart' show FormularioProductoWidget;
import 'package:flutter/material.dart';

class FormularioProductoModel
    extends FlutterFlowModel<FormularioProductoWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for txtNombre widget.
  FocusNode? txtNombreFocusNode;
  TextEditingController? txtNombreTextController;
  String? Function(BuildContext, String?)? txtNombreTextControllerValidator;
  // State field(s) for txtPrecio widget.
  FocusNode? txtPrecioFocusNode;
  TextEditingController? txtPrecioTextController;
  String? Function(BuildContext, String?)? txtPrecioTextControllerValidator;
  // State field(s) for txtStock widget.
  FocusNode? txtStockFocusNode1;
  TextEditingController? txtStockTextController1;
  String? Function(BuildContext, String?)? txtStockTextController1Validator;
  // State field(s) for txtStock widget.
  FocusNode? txtStockFocusNode2;
  TextEditingController? txtStockTextController2;
  String? Function(BuildContext, String?)? txtStockTextController2Validator;
  // State field(s) for txtStock widget.
  FocusNode? txtStockFocusNode3;
  TextEditingController? txtStockTextController3;
  String? Function(BuildContext, String?)? txtStockTextController3Validator;
  // State field(s) for DropDown widget.
  int? dropDownValue;
  FormFieldController<int>? dropDownValueController;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  ProductosRow? salidaProducto1;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  ProductosRow? salidaProducto2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtNombreFocusNode?.dispose();
    txtNombreTextController?.dispose();

    txtPrecioFocusNode?.dispose();
    txtPrecioTextController?.dispose();

    txtStockFocusNode1?.dispose();
    txtStockTextController1?.dispose();

    txtStockFocusNode2?.dispose();
    txtStockTextController2?.dispose();

    txtStockFocusNode3?.dispose();
    txtStockTextController3?.dispose();
  }
}
