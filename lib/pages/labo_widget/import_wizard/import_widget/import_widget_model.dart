import '/components/soumission_section_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'import_widget_widget.dart' show ImportWidgetWidget;
import 'package:flutter/material.dart';

class ImportWidgetModel extends FlutterFlowModel<ImportWidgetWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDown widget.
  String? dropDownValue1;
  FormFieldController<String>? dropDownValueController1;
  // State field(s) for DropDown widget.
  String? dropDownValue2;
  FormFieldController<String>? dropDownValueController2;
  // State field(s) for DropDown widget.
  String? dropDownValue3;
  FormFieldController<String>? dropDownValueController3;
  // State field(s) for DropDown widget.
  String? dropDownValue4;
  FormFieldController<String>? dropDownValueController4;
  // State field(s) for DropDown widget.
  String? dropDownValue5;
  FormFieldController<String>? dropDownValueController5;
  // Model for SoumissionSection component.
  late SoumissionSectionModel soumissionSectionModel;
  String? selectedFileName;

  @override
  void initState(BuildContext context) {
    soumissionSectionModel =
        createModel(context, () => SoumissionSectionModel());
  }

  @override
  void dispose() {
    soumissionSectionModel.dispose();
  }
}
