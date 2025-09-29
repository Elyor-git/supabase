import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_test_app/core/extensions/font_extension.dart';
import 'package:supabase_test_app/core/extensions/string_extension.dart';
import 'package:supabase_test_app/core/extensions/text_extension.dart';
import 'package:supabase_test_app/core/theme/app_theme.dart';
import 'package:supabase_test_app/core/widgets/button.dart';
import 'package:supabase_test_app/core/widgets/secondary_button.dart';
import 'package:supabase_test_app/core/widgets/textfield.dart';
import 'package:supabase_test_app/feature/add_job/domain/model/enums/create_job_enums.dart';
import 'package:supabase_test_app/feature/add_job/presentation/bloc/add_job_bloc.dart';
import 'package:supabase_test_app/feature/add_job/presentation/widgets/title_input.dart';


class AddJobView extends StatelessWidget {
  AddJobView({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<AddJobBloc>();
    return Scaffold(
      backgroundColor: context.colors.secondary,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16).copyWith(top: 16),
          child: Form(
            key: _formKey,
            child: BlocConsumer<AddJobBloc, AddJobState>(
              listener: (_, state) {
                if (state.success) {
                  if (context.canPop()) {
                    context.pop();
                  }
                }
                if (state.errorMessage != null) {
                  Fluttertoast.showToast(msg: state.errorMessage!);
                  bloc.add(AddJobEvent.clearError());
                }
              },
              builder: (_, state) {
                return Column(
                  spacing: 12,
                  children: [
                    _HeaderTitle(),
                    _JobTitleInput(state: state, bloc: bloc),
                    _CompanyNameInput(state: state, bloc: bloc),
                    _LocationInput(state: state, bloc: bloc),
                    _WorkFormatInput(state: state, bloc: bloc),
                    _JobDescriptionInput(state: state, bloc: bloc),
                    _SalaryRangeInput(state: state, bloc: bloc),
                    _ActionButtons(formKey: _formKey, state: state, bloc: bloc),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return 'Create Job Post'
        .s(32)
        .w(TypeWeight.bold)
        .c(context.colors.onPrimary);
  }
}

class _JobTitleInput extends StatelessWidget {
  final AddJobState state;
  final AddJobBloc bloc;

  const _JobTitleInput({required this.state, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return TitleInput(
      title: 'Job Title',
      inputWidget: CustomTextField(
        context: context,
        hintText: 'e.g. Senior Software Engineer',
        onChanged: (value) {
          if (value.isNotEmpty) {
            bloc.add(
              AddJobEvent.updateJobModel(state.jobModel.copyWith(title: value)),
            );
          }
        },
        validator: (value) =>
            (value == null || value.isEmpty) ? "Field is required" : null,
      ),
    );
  }
}

class _CompanyNameInput extends StatelessWidget {
  final AddJobState state;
  final AddJobBloc bloc;

  const _CompanyNameInput({required this.state, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return TitleInput(
      title: 'Company Name',
      inputWidget: CustomTextField(
        context: context,
        hintText: 'e.g. Your Company Name',
        onChanged: (value) {
          if (value.isNotEmpty) {
            bloc.add(
              AddJobEvent.updateJobModel(
                state.jobModel.copyWith(postedByDisplayName: value),
              ),
            );
          }
        },
        validator: (value) =>
            (value == null || value.isEmpty) ? "Field is required" : null,
      ),
    );
  }
}

class _LocationInput extends StatelessWidget {
  final AddJobState state;
  final AddJobBloc bloc;

  const _LocationInput({required this.state, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return TitleInput(
      title: 'Location',
      inputWidget: CustomTextField(
        context: context,
        hintText: 'City State',
        onChanged: (value) {
          if (value.isNotEmpty) {
            bloc.add(
              AddJobEvent.updateJobModel(
                state.jobModel.copyWith(location: value),
              ),
            );
          }
        },
        validator: (value) =>
            (value == null || value.isEmpty) ? "Field is required" : null,
      ),
    );
  }
}

class _WorkFormatInput extends StatelessWidget {
  final AddJobState state;
  final AddJobBloc bloc;

  const _WorkFormatInput({required this.state, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return TitleInput(
      title: 'Employment Type',
      inputWidget: Row(
        children: EmploymentType.values.map((format) {
          return Row(
            children: [
              RadioGroup<EmploymentType>(
                groupValue: state.jobModel.employmentType,
                onChanged: (value) {
                  if (value != null) {
                    bloc.add(
                      AddJobEvent.updateJobModel(
                        state.jobModel.copyWith(employmentType: value),
                      ),
                    );
                  }
                },
                child: Radio<EmploymentType>(value: format),
              ),
              format.name
                  .firstUpperToLower()
                  .s(14)
                  .w(TypeWeight.semiBold)
                  .c(context.colors.onPrimary),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _JobDescriptionInput extends StatelessWidget {
  final AddJobState state;
  final AddJobBloc bloc;

  const _JobDescriptionInput({required this.state, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return TitleInput(
      title: 'Job Description',
      inputWidget: CustomTextField(
        context: context,
        maxLines: 3,
        hintText: 'Describe the role, responsibilities, and requirements...',
        onChanged: (value) {
          if (value.isNotEmpty) {
            bloc.add(
              AddJobEvent.updateJobModel(
                state.jobModel.copyWith(description: value),
              ),
            );
          }
        },
        validator: (value) =>
            (value == null || value.isEmpty) ? "Field is required" : null,
      ),
    );
  }
}

class _SalaryRangeInput extends StatelessWidget {
  final AddJobState state;
  final AddJobBloc bloc;

  const _SalaryRangeInput({required this.state, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return TitleInput(
      title: 'Salary range',
      inputWidget: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: context.colors.surface,
          border: Border.all(color: context.colors.stroke),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          spacing: 6,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    context: context,
                    hintText: 'Min',
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        bloc.add(
                          AddJobEvent.updateJobModel(
                            state.jobModel.copyWith(
                              salaryMin: int.parse(value),
                            ),
                          ),
                        );
                      }
                    },
                    validator: (value) => (value == null || value.isEmpty)
                        ? "Field is required"
                        : null,
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: CustomTextField(
                    context: context,
                    hintText: 'Max',
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        bloc.add(
                          AddJobEvent.updateJobModel(
                            state.jobModel.copyWith(
                              salaryMax: int.parse(value),
                            ),
                          ),
                        );
                      }
                    },
                    validator: (value) => (value == null || value.isEmpty)
                        ? "Field is required"
                        : null,
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                PopupMenuButton<SalaryRangeCurrency>(
                  onSelected: (value) {
                    bloc.add(
                      AddJobEvent.updateJobModel(
                        state.jobModel.copyWith(currency: value),
                      ),
                    );
                  },
                  itemBuilder: (context) => SalaryRangeCurrency.values
                      .map(
                        (valute) => PopupMenuItem<SalaryRangeCurrency>(
                          value: valute,
                          child: valute.name.toUpperCase().s(14),
                        ),
                      )
                      .toList(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: state.jobModel.currency.name.toUpperCase().s(14),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final AddJobState state;
  final AddJobBloc bloc;

  const _ActionButtons({
    required this.formKey,
    required this.state,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SecondaryButton(onPressed: () => context.pop(), text: 'Cancel'),
        Button(
          loading: state.loading,
          onPressed: () {
            if (formKey.currentState!.validate()) {
              bloc.add(AddJobEvent.createJob());
            }
          },
          text: 'Save',
        ),
      ],
    );
  }
}
