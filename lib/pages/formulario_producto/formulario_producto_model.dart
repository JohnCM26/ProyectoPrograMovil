import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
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
  FocusNode? txtStockFocusNode;
  TextEditingController? txtStockTextController;
  String? Function(BuildContext, String?)? txtStockTextControllerValidator;
  bool isDataUploading_imagenSubida = false;
  FFUploadedFile uploadedLocalFile_imagenSubida =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_imagenSubida = '';

  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  ProductosRow? insertarProducto;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  InventarioRow? insertarInventario;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtNombreFocusNode?.dispose();
    txtNombreTextController?.dispose();

    txtPrecioFocusNode?.dispose();
    txtPrecioTextController?.dispose();

    txtStockFocusNode?.dispose();
    txtStockTextController?.dispose();
  }
}
