import 'package:flutter/material.dart';

class CustomSelectItem<T> {
  final T value;
  final String label;
  final Widget? icon;

  const CustomSelectItem({
    required this.value,
    required this.label,
    this.icon,
  });
}

class CustomSelect<T> extends StatefulWidget {
  final String? label;
  final List<CustomSelectItem<T>> items;
  final T? selectedValue;
  final ValueChanged<T?>? onChanged;
  final String? placeholder;
  final bool enabled;

  const CustomSelect({
    super.key,
    this.label,
    required this.items,
    this.selectedValue,
    this.onChanged,
    this.placeholder,
    this.enabled = true,
  });

  @override
  State<CustomSelect<T>> createState() => _CustomSelectState<T>();
}

class _CustomSelectState<T> extends State<CustomSelect<T>> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isOpen = false;

  void _toggleDropdown() {
    if (!widget.enabled) return;
    
    if (_isOpen) {
      _closeDropdown();
    } else {
      _openDropdown();
    }
  }

  void _openDropdown() {
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
    setState(() => _isOpen = true);
  }

  void _closeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    setState(() => _isOpen = false);
  }

  OverlayEntry _createOverlayEntry() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);

    return OverlayEntry(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _closeDropdown,
        child: Stack(
          children: [
            Positioned(
              left: offset.dx,
              top: offset.dy + size.height + 4,
              width: size.width,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0, size.height + 4),
                child: Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    constraints: const BoxConstraints(maxHeight: 300),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Theme.of(context).colorScheme.outline,
                        width: 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        shrinkWrap: true,
                        itemCount: widget.items.length,
                        itemBuilder: (context, index) {
                          final item = widget.items[index];
                          final isSelected = item.value == widget.selectedValue;

                          return _SelectMenuItem(
                            item: item,
                            isSelected: isSelected,
                            onTap: () {
                              widget.onChanged?.call(item.value);
                              _closeDropdown();
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _closeDropdown();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;

    final selectedItem = widget.items.cast<CustomSelectItem<T>?>().firstWhere(
          (item) => item?.value == widget.selectedValue,
          orElse: () => null,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              widget.label!,
              style: textTheme.labelSmall?.copyWith(
                color: colors.primary,
              ),
            ),
          ),
        CompositedTransformTarget(
          link: _layerLink,
          child: GestureDetector(
            onTap: _toggleDropdown,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: widget.enabled ? colors.surface : colors.surfaceContainer,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isOpen ? colors.primary : colors.outline,
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  if (selectedItem?.icon != null) ...[
                    selectedItem!.icon!,
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: Text(
                      selectedItem?.label ?? widget.placeholder ?? '',
                      style: textTheme.bodyMedium?.copyWith(
                        color: selectedItem != null
                            ? colors.onSurface
                            : colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Icon(
                    _isOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: colors.onSurfaceVariant,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SelectMenuItem<T> extends StatelessWidget {
  final CustomSelectItem<T> item;
  final bool isSelected;
  final VoidCallback onTap;

  const _SelectMenuItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        color: isSelected ? colors.primary : Colors.transparent,
        child: Row(
          children: [
            if (item.icon != null) ...[
              item.icon!,
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Text(
                item.label,
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.onSurface,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check,
                color: colors.primary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}