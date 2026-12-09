import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'registro_widget.dart' show RegistroWidget;
import 'package:flutter/material.dart';

class RegistroModel extends FlutterFlowModel<RegistroWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldEmail widget.
  FocusNode? textFieldEmailFocusNode;
  TextEditingController? textFieldEmailTextController;
  String? Function(BuildContext, String?)?
      textFieldEmailTextControllerValidator;
  // State field(s) for TextFieldPassword widget.
  late FocusNode textFieldPasswordPasswordVisibilityFocusNode;
  FocusNode? textFieldPasswordFocusNode;
  TextEditingController? textFieldPasswordTextController;
  late bool textFieldPasswordVisibility;
  String? Function(BuildContext, String?)?
      textFieldPasswordTextControllerValidator;
  // State field(s) for TextFieldConfirm widget.
  late FocusNode textFieldConfirmPasswordVisibilityFocusNode;
  FocusNode? textFieldConfirmFocusNode;
  TextEditingController? textFieldConfirmTextController;
  late bool textFieldConfirmVisibility;
  String? Function(BuildContext, String?)?
      textFieldConfirmTextControllerValidator;

  @override
  void initState(BuildContext context) {
    textFieldPasswordPasswordVisibilityFocusNode = FocusNode();
    textFieldPasswordVisibility = false;
    textFieldConfirmPasswordVisibilityFocusNode = FocusNode();
    textFieldConfirmVisibility = false;
  }

  @override
  void dispose() {
    textFieldEmailFocusNode?.dispose();
    textFieldEmailTextController?.dispose();

    textFieldPasswordFocusNode?.dispose();
    textFieldPasswordTextController?.dispose();
    textFieldPasswordPasswordVisibilityFocusNode.dispose();
    textFieldConfirmFocusNode?.dispose();
    textFieldConfirmTextController?.dispose();
    textFieldConfirmPasswordVisibilityFocusNode.dispose();
  }
}
