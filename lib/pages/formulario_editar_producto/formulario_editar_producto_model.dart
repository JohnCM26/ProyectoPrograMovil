import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'formulario_editar_producto_widget.dart'
    show FormularioEditarProductoWidget;
import 'package:flutter/material.dart';

class FormularioEditarProductoModel
    extends FlutterFlowModel<FormularioEditarProductoWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for txtNombre widget.
  FocusNode? txtNombreFocusNode;
  TextEditingController? txtNombreTextController;
  String? Function(BuildContext, String?)? txtNombreTextControllerValidator;
  // State field(s) for txtPrecio widget.
  FocusNode? txtPrecioFocusNode1;
  TextEditingController? txtPrecioTextController1;
  String? Function(BuildContext, String?)? txtPrecioTextController1Validator;
  // State field(s) for txtPrecio widget.
  FocusNode? txtPrecioFocusNode2;
  TextEditingController? txtPrecioTextController2;
  String? Function(BuildContext, String?)? txtPrecioTextController2Validator;
  // State field(s) for txtStock widget.
  FocusNode? txtStockFocusNode;
  TextEditingController? txtStockTextController;
  String? Function(BuildContext, String?)? txtStockTextControllerValidator;
  // State field(s) for DropDown widget.
  int? dropDownValue;
  FormFieldController<int>? dropDownValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtNombreFocusNode?.dispose();
    txtNombreTextController?.dispose();

    txtPrecioFocusNode1?.dispose();
    txtPrecioTextController1?.dispose();

    txtPrecioFocusNode2?.dispose();
    txtPrecioTextController2?.dispose();

    txtStockFocusNode?.dispose();
    txtStockTextController?.dispose();
  }
}
