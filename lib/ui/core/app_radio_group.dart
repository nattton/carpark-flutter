import 'package:material_ui/material_ui.dart';

class AppRadioOption<T> {
  const new({required this.value, this.child});

  final T value;
  final Widget? child;
}

class AppRadioGroup<T> extends StatelessWidget {
  const new({
    required this.options,
    required this.groupValue,
    required this.onChanged,
    this.decoration = const InputDecoration(),
    super.key,
  });

  final List<AppRadioOption<T>> options;
  final T? groupValue;
  final ValueChanged<T?> onChanged;
  final InputDecoration decoration;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: decoration,
      child: RadioGroup<T>(
        groupValue: groupValue,
        onChanged: onChanged,
        child: Wrap(
          spacing: 8,
          runSpacing: 4,
          children: options
              .map(
                (option) => InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => onChanged(option.value),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Radio<T>(value: option.value),
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: option.child ?? Text(option.value.toString()),
                      ),
                    ],
                  ),
                ),
              )
              .toList(growable: false),
        ),
      ),
    );
  }
}
