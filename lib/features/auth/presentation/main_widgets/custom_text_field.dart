import 'package:flutter/material.dart';

enum InputFieldState {
  normal,
  focused,
  error,
  disabled,
}

class CustomTextField extends StatefulWidget {
  final String label;
  final String? placeholder;
  final String? supportingText;
  final InputFieldState state;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final TextInputType? keyboardType;
  final int? maxLines;

  const CustomTextField({
    super.key,
    required this.label,
    this.placeholder,
    this.supportingText,
    this.state = InputFieldState.normal,
    this.controller,
    this.onChanged,
    this.enabled = true,
    this.keyboardType,
    this.maxLines = 1,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() => setState(() => _isFocused = _focusNode.hasFocus));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  InputFieldState get _state {
    if (!widget.enabled) return InputFieldState.disabled;
    if (widget.state == InputFieldState.error) return InputFieldState.error;
    if (_isFocused) return InputFieldState.focused;
    return InputFieldState.normal;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;

    final borderColor = switch (_state) {
      InputFieldState.focused => colors.primary,
      InputFieldState.error => colors.error,
      InputFieldState.disabled => colors.surfaceContainerHighest,
      _ => colors.outline,
    };

    final labelColor = switch (_state) {
      InputFieldState.focused => colors.primary,
      InputFieldState.error => colors.error,
      InputFieldState.disabled => colors.onSurfaceVariant,
      _ => colors.onSurface,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            widget.label,
            style: textTheme.labelSmall?.copyWith(color: labelColor),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: widget.enabled ? colors.surface : colors.surfaceContainer,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: 1.5),
          ),
          child: TextField(
            controller: widget.controller,
            focusNode: _focusNode,
            enabled: widget.enabled,
            onChanged: widget.onChanged,
            keyboardType: widget.keyboardType,
            maxLines: widget.maxLines,
            style: textTheme.bodyMedium?.copyWith(
              color: widget.enabled 
                  ? colors.onSurface 
                  : colors.onSurface,
            ),
            decoration: InputDecoration(
              hintText: widget.placeholder,
              hintStyle: textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              border: InputBorder.none,
            ),
          ),
        ),
        if (widget.supportingText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 16),
            child: Text(
              widget.supportingText!,
              style: textTheme.bodySmall?.copyWith(
                color: _state == InputFieldState.error 
                  ? colors.error 
                  : colors.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}