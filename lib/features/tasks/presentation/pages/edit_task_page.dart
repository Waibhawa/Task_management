import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/icon_constants.dart';
import 'package:taskmanagement/core/widgets/custom_button.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_event.dart';
import 'package:taskmanagement/features/tasks/presentation/bloc/task_state.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/delete_confirmation_dialog.dart';
import 'package:taskmanagement/features/tasks/presentation/widgets/task_action_snackbar.dart';

class EditTaskPage extends StatefulWidget {
  final String taskId;

  const EditTaskPage({
    Key? key,
    required this.taskId,
  }) : super(key: key);

  @override
  State<EditTaskPage> createState() => _EditTaskPageState();
}

class _EditTaskPageState extends State<EditTaskPage> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _dueDateController;

  TaskPriorityEntity _selectedPriority = TaskPriorityEntity.high;
  TaskStatusEntity _selectedStatus = TaskStatusEntity.pending;
  bool _showSuccessBanner = false;
  String _titleError = '';
  String _dueDateError = '';

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
    _dueDateController = TextEditingController();
    _populateForm();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _dueDateController.dispose();
    super.dispose();
  }

  void _populateForm() {
    final state = context.read<TaskBloc>().state;
    final task = state.tasks.firstWhere(
      (t) => t.id == widget.taskId,
      orElse: () => null as dynamic,
    ) as Task?;

    if (task != null) {
      _titleController.text = task.title;
      _descriptionController.text = task.description;
      _dueDateController.text = _formatDate(task.dueDate);
      _selectedPriority = task.priority;
      _selectedStatus = task.status;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}/${date.year}';
  }

  DateTime? _parseDate(String dateStr) {
    try {
      final parts = dateStr.split('/');
      if (parts.length != 3) return null;
      return DateTime(
        int.parse(parts[2]),
        int.parse(parts[0]),
        int.parse(parts[1]),
      );
    } catch (e) {
      return null;
    }
  }

  bool _validateForm() {
    setState(() {
      _titleError = _titleController.text.trim().isEmpty ? TextStrings.taskTitleError : '';
      _dueDateError = _dueDateController.text.isEmpty ? TextStrings.dueDateError : '';
    });
    return _titleError.isEmpty && _dueDateError.isEmpty;
  }

  void _onSaveChanges() {
    if (!_validateForm()) return;

    final state = context.read<TaskBloc>().state;
    final originalTask = state.tasks.firstWhere(
      (t) => t.id == widget.taskId,
      orElse: () => null as dynamic,
    ) as Task?;

    if (originalTask == null) return;

    final updatedTask = originalTask.copyWith(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      priority: _selectedPriority,
      status: _selectedStatus,
      dueDate: _parseDate(_dueDateController.text) ?? originalTask.dueDate,
    );

    context.read<TaskBloc>().add(UpdateTaskEvent(updatedTask));

    // Show success snackbar
    showTaskActionSnackbar(
      context,
      actionType: TaskActionType.edited,
    );
    
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        Navigator.pop(context);
      }
    });
  }

  void _onCancel() {
    Navigator.pop(context);
  }

  void _onDelete() {
    final state = context.read<TaskBloc>().state;
    final task = state.tasks.firstWhere(
      (t) => t.id == widget.taskId,
      orElse: () => null as dynamic,
    ) as Task?;

    if (task != null) {
      showDeleteConfirmationDialog(
        context,
        task: task,
        onConfirm: () {
          Navigator.pop(context);
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      appBar: AppBar(
        backgroundColor: LightColors.background,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: SafeArea(
        child: BlocBuilder<TaskBloc, TaskState>(
          builder: (context, state) {
            final task = state.tasks.firstWhere(
              (t) => t.id == widget.taskId,
              orElse: () => null as dynamic,
            ) as Task?;

            if (task == null) {
              return const Center(child: Text('Task not found'));
            }

            final taskIndex = state.tasks.indexOf(task) + 1;

            return Column(
              children: [
                _buildTopHeader(taskIndex),
                if (_showSuccessBanner) ...[
                  _buildSuccessBanner(),
                  const SizedBox(height: 16),
                ],
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                      child: _buildFormCard(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: _buildActionButtons(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  /// Build Top Header
  Widget _buildTopHeader(int taskIndex) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        HeaderStyles.paddingH,
        HeaderStyles.paddingTop,
        HeaderStyles.paddingH,
        HeaderStyles.paddingBottom,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: _onCancel,
                child: Container(
                  width: HeaderStyles.backButtonSize,
                  height: HeaderStyles.backButtonSize,
                  decoration: BoxDecoration(
                    color: HeaderStyles.backButtonBgColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: HeaderStyles.backButtonBorderColor,
                      width: HeaderStyles.backButtonBorderWidth,
                    ),
                  ),
                  child: const Icon(
                    AppIcons.back,
                    size: HeaderStyles.backButtonIconSize,
                    color: HeaderStyles.backButtonIconColor,
                  ),
                ),
              ),
              const SizedBox(width: HeaderStyles.titleStackGap),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${TextStrings.taskNumber} #${taskIndex.toString().padLeft(2, '0')}',
                    style: const TextStyle(
                      fontFamily: 'Instrument Sans',
                      fontSize: HeaderStyles.eyebrowFontSize,
                      fontWeight: FontWeight.w700,
                      height: HeaderStyles.eyebrowLineHeight,
                      letterSpacing: HeaderStyles.eyebrowLetterSpacing,
                      color: HeaderStyles.eyebrowColor,
                    ),
                  ),
                  SizedBox(height: HeaderStyles.eyebrowTopGap),
                  Text(
                    TextStrings.editTaskPage,
                    style: const TextStyle(
                      fontFamily: 'Space Grotesk',
                      fontSize: HeaderStyles.pageTitleFontSize,
                      fontWeight: FontWeight.w600,
                      height: HeaderStyles.pageTitleLineHeight,
                      letterSpacing: HeaderStyles.pageTitleLetterSpacing,
                      color: HeaderStyles.pageTitleColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          GestureDetector(
            onTap: _onDelete,
            child: Container(
              width: HeaderStyles.deleteButtonSize,
              height: HeaderStyles.deleteButtonSize,
              decoration: BoxDecoration(
                color: HeaderStyles.deleteButtonBgColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                AppIcons.delete,
                size: HeaderStyles.deleteButtonIconSize,
                color: HeaderStyles.deleteButtonIconColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build Success Banner
  Widget _buildSuccessBanner() {
    return Container(
      margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
      padding: const EdgeInsets.symmetric(
        horizontal: SuccessBannerStyles.paddingH,
        vertical: SuccessBannerStyles.paddingV,
      ),
      decoration: BoxDecoration(
        color: SuccessBannerStyles.backgroundColor,
        borderRadius: BorderRadius.circular(SuccessBannerStyles.borderRadius),
      ),
      child: Row(
        children: [
          Icon(
            AppIcons.checkCircle,
            size: SuccessBannerStyles.iconSize,
            color: SuccessBannerStyles.iconColor,
          ),
          const SizedBox(width: SuccessBannerStyles.gap),
          Text(
            TextStrings.changesSaved,
            style: const TextStyle(
              fontFamily: 'Instrument Sans',
              fontSize: SuccessBannerStyles.fontSize,
              fontWeight: FontWeight.w600,
              color: SuccessBannerStyles.textColor,
            ),
          ),
        ],
      ),
    );
  }

  /// Build Form Card
  Widget _buildFormCard() {
    return Container(
      margin: const EdgeInsets.only(top: 16, bottom: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFCBD5E1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitleField(),
          const SizedBox(height: FormFieldStyles.fieldGap),
          _buildDescriptionField(),
          const SizedBox(height: FormFieldStyles.fieldGap),
          _buildPrioritySelector(),
          const SizedBox(height: FormFieldStyles.fieldGap),
          _buildDueDateField(),
          const SizedBox(height: FormFieldStyles.fieldGap),
          _buildStatusSelector(),
        ],
      ),
    );
  }

  /// Build Title Field
  Widget _buildTitleField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              TextStrings.taskTitleLabel,
              style: const TextStyle(
                fontFamily: 'Instrument Sans',
                fontSize: FormFieldStyles.labelFontSize,
                fontWeight: FontWeight.w600,
                color: FormFieldStyles.labelTextColor,
              ),
            ),
            const Text(
              ' *',
              style: TextStyle(
                color: FormFieldStyles.requiredAsteriskColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: FormFieldStyles.labelBottomGap),
        TextField(
          controller: _titleController,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(FormFieldStyles.inputBorderRadius),
              borderSide: const BorderSide(
                color: FormFieldStyles.inputBorderColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(FormFieldStyles.inputBorderRadius),
              borderSide: const BorderSide(
                color: FormFieldStyles.inputFocusBorderColor,
              ),
            ),
            filled: true,
            fillColor: FormFieldStyles.inputBgColor,
            contentPadding: const EdgeInsets.all(FormFieldStyles.inputPadding),
            isDense: true,
          ),
          style: const TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: FormFieldStyles.inputFontSize,
            color: FormFieldStyles.inputTextColor,
          ),
        ),
        if (_titleError.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            _titleError,
            style: const TextStyle(
              fontFamily: 'Instrument Sans',
              fontSize: FormFieldStyles.errorFontSize,
              color: FormFieldStyles.errorTextColor,
            ),
          ),
        ],
      ],
    );
  }

  /// Build Description Field
  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          TextStrings.descriptionLabel,
          style: const TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: FormFieldStyles.labelFontSize,
            fontWeight: FontWeight.w600,
            color: FormFieldStyles.labelTextColor,
          ),
        ),
        const SizedBox(height: FormFieldStyles.labelBottomGap),
        TextField(
          controller: _descriptionController,
          minLines: FormFieldStyles.textareaMinLines,
          maxLines: FormFieldStyles.textareaMinLines,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(FormFieldStyles.inputBorderRadius),
              borderSide: const BorderSide(
                color: FormFieldStyles.inputBorderColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(FormFieldStyles.inputBorderRadius),
              borderSide: const BorderSide(
                color: FormFieldStyles.inputFocusBorderColor,
              ),
            ),
            filled: true,
            fillColor: FormFieldStyles.inputBgColor,
            contentPadding: const EdgeInsets.all(FormFieldStyles.inputPadding),
            isDense: true,
          ),
          style: const TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: FormFieldStyles.textareaFontSize,
            color: FormFieldStyles.inputTextColor,
          ),
        ),
      ],
    );
  }

  /// Build Priority Selector
  Widget _buildPrioritySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          TextStrings.priorityLabel,
          style: const TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: FormFieldStyles.labelFontSize,
            fontWeight: FontWeight.w600,
            color: FormFieldStyles.labelTextColor,
          ),
        ),
        const SizedBox(height: FormFieldStyles.labelBottomGap),
        Row(
          children: [
            Expanded(
              child: _buildPriorityButton('Low', TaskPriorityEntity.low),
            ),
            const SizedBox(width: SelectorStyles.buttonGap),
            Expanded(
              child: _buildPriorityButton('Medium', TaskPriorityEntity.medium),
            ),
            const SizedBox(width: SelectorStyles.buttonGap),
            Expanded(
              child: _buildPriorityButton('High', TaskPriorityEntity.high),
            ),
          ],
        ),
      ],
    );
  }

  /// Build Priority Button
  Widget _buildPriorityButton(String label, TaskPriorityEntity priority) {
    final isSelected = _selectedPriority == priority;
    final bgColor = isSelected && priority == TaskPriorityEntity.high
        ? SelectorStyles.priorityHighBgColor
        : (isSelected ? SelectorStyles.selectedBgColor : SelectorStyles.unselectedBgColor);
    final borderColor = isSelected && priority == TaskPriorityEntity.high
        ? SelectorStyles.priorityHighBorderColor
        : (isSelected ? SelectorStyles.selectedBorderColor : SelectorStyles.unselectedBorderColor);
    final textColor = isSelected && priority == TaskPriorityEntity.high
        ? SelectorStyles.priorityHighTextColor
        : (isSelected ? SelectorStyles.selectedTextColor : SelectorStyles.unselectedTextColor);

    return GestureDetector(
      onTap: () => setState(() => _selectedPriority = priority),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: SelectorStyles.buttonPaddingH,
          vertical: SelectorStyles.buttonPaddingV,
        ),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(SelectorStyles.buttonBorderRadius),
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: SelectorStyles.buttonFontSize,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  /// Build Due Date Field
  Widget _buildDueDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              TextStrings.dueDate,
              style: const TextStyle(
                fontFamily: 'Instrument Sans',
                fontSize: FormFieldStyles.labelFontSize,
                fontWeight: FontWeight.w600,
                color: FormFieldStyles.labelTextColor,
              ),
            ),
            const Text(
              ' *',
              style: TextStyle(
                color: FormFieldStyles.requiredAsteriskColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: FormFieldStyles.labelBottomGap),
        TextField(
          controller: _dueDateController,
          readOnly: true,
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: _parseDate(_dueDateController.text) ?? DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime(2100),
            );
            if (picked != null) {
              _dueDateController.text = _formatDate(picked);
            }
          },
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(FormFieldStyles.inputBorderRadius),
              borderSide: const BorderSide(
                color: FormFieldStyles.inputBorderColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(FormFieldStyles.inputBorderRadius),
              borderSide: const BorderSide(
                color: FormFieldStyles.inputFocusBorderColor,
              ),
            ),
            filled: true,
            fillColor: FormFieldStyles.inputBgColor,
            contentPadding: const EdgeInsets.all(FormFieldStyles.inputPadding),
            isDense: true,
            suffixIcon: const Icon(AppIcons.calendar),
          ),
          style: const TextStyle(
            fontFamily: 'Space Mono',
            fontSize: FormFieldStyles.inputFontSize,
            fontWeight: FontWeight.w600,
            color: FormFieldStyles.inputTextColor,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        if (_dueDateError.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            _dueDateError,
            style: const TextStyle(
              fontFamily: 'Instrument Sans',
              fontSize: FormFieldStyles.errorFontSize,
              color: FormFieldStyles.errorTextColor,
            ),
          ),
        ],
      ],
    );
  }

  /// Build Status Selector
  Widget _buildStatusSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          TextStrings.statusLabel,
          style: const TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: FormFieldStyles.labelFontSize,
            fontWeight: FontWeight.w600,
            color: FormFieldStyles.labelTextColor,
          ),
        ),
        const SizedBox(height: FormFieldStyles.labelBottomGap),
        Row(
          children: [
            Expanded(
              child: _buildStatusButton('Pending', TaskStatusEntity.pending),
            ),
            const SizedBox(width: SelectorStyles.buttonGap),
            Expanded(
              child: _buildStatusButton('Completed', TaskStatusEntity.completed),
            ),
          ],
        ),
      ],
    );
  }

  /// Build Status Button
  Widget _buildStatusButton(String label, TaskStatusEntity status) {
    final isSelected = _selectedStatus == status;
    final bgColor = isSelected ? SelectorStyles.selectedBgColor : SelectorStyles.unselectedBgColor;
    final borderColor = isSelected ? SelectorStyles.selectedBorderColor : SelectorStyles.unselectedBorderColor;
    final textColor = isSelected ? SelectorStyles.selectedTextColor : SelectorStyles.unselectedTextColor;

    return GestureDetector(
      onTap: () => setState(() => _selectedStatus = status),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: SelectorStyles.buttonPaddingH,
          vertical: SelectorStyles.buttonPaddingV,
        ),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(SelectorStyles.buttonBorderRadius),
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: SelectorStyles.buttonFontSize,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  /// Build Action Buttons
  Widget _buildActionButtons() {
    return Column(
      children: [
        PrimaryActionButton(
          label: TextStrings.saveChanges,
          icon: Icons.save,
          onPressed: _onSaveChanges,
        ),
        const SizedBox(height: 8),
        SecondaryButton(
          label: TextStrings.cancelChanges,
          onPressed: _onCancel,
        ),
      ],
    );
  }
}
