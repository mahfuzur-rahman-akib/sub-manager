import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/domain/enum/billing_cycle.dart';
import 'package:flutter_clean_architecture/domain/enum/payment_method.dart';
import 'package:flutter_clean_architecture/domain/enum/subscription_category.dart';
import 'package:flutter_clean_architecture/presentation/screen/add_subscription/cubits/add_subscription_cubit.dart';
import 'package:flutter_clean_architecture/presentation/screen/home/cubits/subscription_cubit.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constant.dart';
import '../../../l10n/l10n.dart';
import '../../theme/base/theme_extension.dart';
import '../../theme/text/app_text.dart';
import '../../widgets/buttons/_primary_button.dart';

class AddSubscriptionPortraitView extends StatefulWidget {
  const AddSubscriptionPortraitView({super.key});

  @override
  State<AddSubscriptionPortraitView> createState() =>
      _AddSubscriptionPortraitViewState();
}

class _AddSubscriptionPortraitViewState
    extends State<AddSubscriptionPortraitView> {
  late final TextEditingController _nameController;
  late final TextEditingController _amountController;
  late final TextEditingController _notesController;

  static const List<Color> _presetColors = [
    Colors.red,
    Colors.pink,
    Colors.purple,
    Colors.deepPurple,
    Colors.indigo,
    Colors.blue,
    Colors.lightBlue,
    Colors.cyan,
    Colors.teal,
    Colors.green,
    Colors.lightGreen,
    Colors.orange,
    Colors.deepOrange,
    Colors.brown,
  ];

  @override
  void initState() {
    super.initState();
    final state = context.read<AddSubscriptionCubit>().state;
    _nameController = TextEditingController(text: state.name);
    _amountController = TextEditingController(
      text: state.amount > 0 ? state.amount.toString() : '',
    );
    _notesController = TextEditingController(text: state.notes ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        title: AppText.titleLargeBold(
          context.read<AddSubscriptionCubit>().state.isEditing
              ? context.l10n.editSubscription
              : context.l10n.addSubscription,
        ),
      ),
      body: BlocConsumer<AddSubscriptionCubit, AddSubscriptionState>(
        listenWhen: (prev, curr) => prev.status != curr.status,
        listener: (context, state) {
          if (state.status.isSuccess) {
            context.read<SubscriptionCubit>().loadSubscriptions();
            context.maybePop();
          } else if (state.status.isInvalid) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: AppText.bodyMedium(
                  context.l10n.pleaseFillAllFields,
                  color: context.colors.onError,
                ),
                backgroundColor: context.colors.error,
              ),
            );
          }
        },
        buildWhen: (prev, curr) =>
            prev.category != curr.category ||
            prev.billingCycle != curr.billingCycle ||
            prev.startDate != curr.startDate ||
            prev.paymentMethod != curr.paymentMethod ||
            prev.colorValue != curr.colorValue ||
            prev.status != curr.status ||
            prev.currency != curr.currency,
        builder: (context, state) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                AppConstant.horizontalGap16,
                AppConstant.horizontalGap16,
                AppConstant.horizontalGap16,
                AppConstant.verticalGap16 * 2,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFieldLabel(context, context.l10n.name),
                  TextFormField(
                    controller: _nameController,
                    onChanged: context
                        .read<AddSubscriptionCubit>()
                        .onNameChanged,
                    decoration: InputDecoration(
                      hintText: context.l10n.subscriptionNameHint,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstant.borderRadius12,
                        ),
                      ),
                    ),
                  ),
                  Gap(AppConstant.verticalGap16),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, context.l10n.amount),
                            TextFormField(
                              controller: _amountController,
                              keyboardType: TextInputType.number,
                              onChanged: (v) => context
                                  .read<AddSubscriptionCubit>()
                                  .onAmountChanged(double.tryParse(v) ?? 0),
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppConstant.borderRadius12,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Gap(AppConstant.horizontalGap16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, context.l10n.currency),
                            Container(
                              height: 56,
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(
                                horizontal: AppConstant.horizontalGap12,
                              ),
                              decoration: BoxDecoration(
                                color: context.colors.surface,
                                border: Border.all(
                                  color: context.colors.border,
                                ),
                                borderRadius: BorderRadius.circular(
                                  AppConstant.borderRadius12,
                                ),
                              ),
                              alignment: Alignment.centerLeft,
                              child: AppText.bodyMedium(
                                state.currency,
                                color: context.colors.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Gap(AppConstant.verticalGap16),
                  _buildFieldLabel(context, context.l10n.category),
                  DropdownButtonFormField<SubscriptionCategory>(
                    value: state.category,
                    onChanged: (v) => context
                        .read<AddSubscriptionCubit>()
                        .onCategoryChanged(v!),
                    items: SubscriptionCategory.values.map((c) {
                      return DropdownMenuItem(
                        value: c,
                        child: AppText.bodyMedium(c.label),
                      );
                    }).toList(),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstant.borderRadius12,
                        ),
                      ),
                    ),
                  ),
                  Gap(AppConstant.verticalGap16),
                  _buildFieldLabel(context, context.l10n.billingCycle),
                  DropdownButtonFormField<BillingCycle>(
                    value: state.billingCycle,
                    onChanged: (v) => context
                        .read<AddSubscriptionCubit>()
                        .onBillingCycleChanged(v!),
                    items: BillingCycle.values.map((c) {
                      return DropdownMenuItem(
                        value: c,
                        child: AppText.bodyMedium(c.label),
                      );
                    }).toList(),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstant.borderRadius12,
                        ),
                      ),
                    ),
                  ),
                  Gap(AppConstant.verticalGap16),
                  _buildFieldLabel(context, context.l10n.startDate),
                  InkWell(
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: state.startDate ?? DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (date != null) {
                        context.read<AddSubscriptionCubit>().onStartDateChanged(
                          date,
                        );
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppConstant.horizontalGap12,
                        vertical: AppConstant.verticalGap16,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: context.colors.border),
                        borderRadius: BorderRadius.circular(
                          AppConstant.borderRadius12,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText.bodyMedium(
                            state.startDate != null
                                ? DateFormat.yMMMd().format(state.startDate!)
                                : context.l10n.selectDate,
                            color: context.colors.onSurface,
                          ),
                          Icon(
                            Icons.calendar_today,
                            color: context.colors.onSurface,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Gap(AppConstant.verticalGap16),
                  _buildFieldLabel(context, context.l10n.paymentMethod),
                  DropdownButtonFormField<PaymentMethod>(
                    value: state.paymentMethod,
                    onChanged: (v) => context
                        .read<AddSubscriptionCubit>()
                        .onPaymentMethodChanged(v!),
                    items: PaymentMethod.values.map((m) {
                      return DropdownMenuItem(
                        value: m,
                        child: AppText.bodyMedium(m.label),
                      );
                    }).toList(),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstant.borderRadius12,
                        ),
                      ),
                    ),
                  ),
                  Gap(AppConstant.verticalGap16),
                  _buildFieldLabel(context, context.l10n.selectColor),
                  SizedBox(
                    height: 48,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _presetColors.length,
                      separatorBuilder: (_, _) =>
                          Gap(AppConstant.horizontalGap12),
                      itemBuilder: (context, index) {
                        final color = _presetColors[index];
                        final isSelected = state.colorValue == color.value;
                        return GestureDetector(
                          onTap: () => context
                              .read<AddSubscriptionCubit>()
                              .onColorChanged(color.value),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: isSelected
                                  ? Border.all(
                                      color: context.colors.onSurface,
                                      width: 2,
                                    )
                                  : null,
                            ),
                            child: isSelected
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 20,
                                  )
                                : null,
                          ),
                        );
                      },
                    ),
                  ),
                  Gap(AppConstant.verticalGap16),
                  _buildFieldLabel(context, context.l10n.notes),
                  TextFormField(
                    controller: _notesController,
                    onChanged: context
                        .read<AddSubscriptionCubit>()
                        .onNotesChanged,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: context.l10n.notes,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstant.borderRadius12,
                        ),
                      ),
                    ),
                  ),
                  Gap(AppConstant.verticalGap20),
                  PrimaryButton(
                    onPressed: () =>
                        context.read<AddSubscriptionCubit>().save(),
                    title: context.l10n.save,
                    backgroundColor: context.colors.primary,
                    titleColor: context.colors.onPrimary,
                    size: Size(double.infinity, AppConstant.buttonHeight56),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFieldLabel(BuildContext context, String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppConstant.verticalGap8),
      child: AppText.bodyMediumBold(label, color: context.colors.onSurface),
    );
  }
}
