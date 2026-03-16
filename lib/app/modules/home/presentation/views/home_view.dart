import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:machine_test/app/data/values/strings.dart';
import 'package:machine_test/app/modules/home/data/models/field_model.dart';
import 'package:machine_test/app/modules/home/presentation/bloc/home_bloc.dart';
import 'package:machine_test/app/modules/home/presentation/bloc/home_event.dart';
import 'package:machine_test/app/modules/home/presentation/bloc/home_state.dart';
import 'package:machine_test/app/modules/home/presentation/views/home_widgets.dart';
import 'package:machine_test/app/theme/app_colors.dart';
import 'package:machine_test/utils/helper/string_extension.dart';
import 'package:machine_test/widgets/common_widget.dart';
import 'package:machine_test/widgets/custom_button.dart';

import '../../../../theme/styles.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late FieldModel fieldModel;
  Map<String, dynamic> fieldJson = {
    "fields": [
      {
        "type": "text",
        "label": "Name",
        "stype": {"color": "#FFFFFF", "size": "12"},
      },
      {"type": "email", "label": "Email"},
      {
        "type": "dropdown",
        "label": "Country",
        "values": ["India", "USA", "UK"],
      },
      {"type": "checkbox", "label": "Accept Terms"},
    ],
  };

  @override
  void initState() {
    super.initState();
    init();
  }

  void init() {
    fieldModel = FieldModel.fromJson(fieldJson);
    context.read<HomeBloc>().add(OnSetFieldList(fieldsList: fieldModel.fields));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonWidget.customAppBar(
        title: Strings.dynamicForm,
        titleStyle: Styles.tsWhiteRegular14(),
        centerTitle: true,
        backgroundColor: Theme.of(context).primaryColor,
      ),
      bottomSheet: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return Container(
            color: AppColors.black22,
            padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: CustomButton(
              onTap: () {
                showFormValuesDialog(
                  context: context,
                  fields: state.fieldsList,
                );
              },
              buttonText: Strings.submit,
            ),
          );
        },
      ),
      backgroundColor: AppColors.black22,
      body: bodyWidget(),
    );
  }

  Widget bodyWidget() {
    return SafeArea(
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            itemCount: state.fieldsList?.length ?? 0,
            separatorBuilder: (context, index) {
              return SizedBox(height: 30);
            },
            itemBuilder: (context, index) {
              Fields? field = state.fieldsList?[index];
              return HomeWidgets().getHomeWidgets(
                field: field,
                onValueChange: ({required dynamic value}) {
                  Fields? data = field?.copyWith(fieldValue: value);
                  context.read<HomeBloc>().add(
                    OnUpdateField(field: data, index: index),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  void showFormValuesDialog({
    required BuildContext context,
    required List<Fields?>? fields,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(Strings.formValues),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children:
                  fields?.map((field) {
                    return Visibility(
                      visible: field?.type != "text",
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                field?.label ?? "",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                (field?.fieldValue?.toString().isEmpty ?? true)
                                    ? Strings.notFilled
                                    : field?.fieldValue
                                            ?.toString()
                                            .capitalize() ??
                                        "",
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList() ??
                  [],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(Strings.close),
            ),
          ],
        );
      },
    );
  }
}
