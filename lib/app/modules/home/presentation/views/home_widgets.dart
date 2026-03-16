import 'package:flutter/material.dart';
import 'package:machine_test/app/modules/home/presentation/views/widgets/input_text_field.dart';
import 'package:machine_test/app/theme/app_colors.dart';
import '../../../../theme/styles.dart';
import '../../data/models/field_model.dart';

class HomeWidgets {
  Widget getHomeWidgets({
    required Fields? field,
    required Function({required dynamic value}) onValueChange,
  }) {
    Widget widget = SizedBox.shrink();
    String type = field?.type ?? "";

    switch (type) {
      case "text":
        widget = Text(
          field?.label ?? "",
          style: TextStyle(
            color: Color(
              int.tryParse(
                    field?.stype?.color?.replaceAll("#", "0xFF") ?? "",
                  ) ??
                  0,
            ),
            fontSize: double.tryParse(field?.stype?.size ?? "") ?? 14,
          ),
        );
        break;
      case "email":
        widget = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            headerWidget(label: field?.label ?? ""),
            const SizedBox(height: 8),
            InputTextField(
              hintText: field?.label ?? "",
              keyboardType: TextInputType.emailAddress,
              onChanged: (value) {
                onValueChange(value: value);
              },
            ),
          ],
        );
        break;
      case "dropdown":
        widget = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            headerWidget(label: field?.label ?? ""),
            const SizedBox(height: 8),
            DropdownMenu<String>(
              width: double.infinity,
              initialSelection: field?.fieldValue,
              hintText: field?.label ?? "",
              textStyle: Styles.tsWhiteRegular14(),
              dropdownMenuEntries:
                  field?.values?.map((item) {
                    return DropdownMenuEntry<String>(value: item, label: item);
                  }).toList() ??
                  [],
              onSelected: (value) {
                onValueChange(value: value);
              },
              inputDecorationTheme: InputDecorationTheme(
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.greyDA, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.greyDA, width: 1.5),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        );
        break;
      case "checkbox":
        widget = GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            onValueChange(value: !(field?.fieldValue ?? false));
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox(
                value: field?.fieldValue ?? false,
                onChanged: (value) {
                  onValueChange(value: value);
                },
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: const VisualDensity(
                  horizontal: -4,
                ),
              ),
              const SizedBox(width: 20),
              Text(field?.label ?? "", style: Styles.tsWhiteRegular14()),
            ],
          ),
        );
        break;
    }
    return widget;
  }

  Widget headerWidget({required String label}) {
    return Text(label, style: Styles.tsGreyCCRegular12());
  }
}
