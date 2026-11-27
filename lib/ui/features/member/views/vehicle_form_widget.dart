import 'package:carpark/ui/features/member/view_models/member_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class VehicleFormWidget extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicle = ref.watch(
      memberViewModelProvider.select((state) => state.vehicleEditing),
    );
    final notifier = ref.read(memberViewModelProvider.notifier);

    return Column(
      children: [
        const SizedBox(height: 8),
        TextFormField(
          initialValue: vehicle?.plateNumber ?? '',
          autocorrect: false,
          keyboardType: TextInputType.name,
          decoration: InputDecoration(
            labelText: 'เลขทะเบียน',
            suffixIcon: const Icon(Icons.text_format),
            contentPadding: const EdgeInsets.all(20),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onChanged: (value) {
            notifier.updateVehicleEditing(
              (v) => v.copyWith(plateNumber: value),
            );
          },
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: vehicle?.resemble ?? '',
          autocorrect: false,
          keyboardType: TextInputType.name,
          decoration: InputDecoration(
            labelText: 'เลขทะเบียนที่คล้าย',
            suffixIcon: const Icon(Icons.text_format),
            contentPadding: const EdgeInsets.all(20),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onChanged: (value) {
            notifier.updateVehicleEditing((v) => v.copyWith(resemble: value));
          },
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: vehicle?.plateProvince ?? '',
          autocorrect: false,
          keyboardType: TextInputType.name,
          decoration: InputDecoration(
            labelText: 'จังหวัด',
            suffixIcon: const Icon(Icons.text_fields),
            contentPadding: const EdgeInsets.all(20),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onChanged: (value) {
            notifier.updateVehicleEditing(
              (v) => v.copyWith(plateProvince: value),
            );
          },
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: vehicle?.brand ?? '',
          autocorrect: false,
          keyboardType: TextInputType.name,
          decoration: InputDecoration(
            labelText: 'ยี่ห้อ',
            suffixIcon: const Icon(Icons.text_fields),
            contentPadding: const EdgeInsets.all(20),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onChanged: (value) {
            notifier.updateVehicleEditing((v) => v.copyWith(brand: value));
          },
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: vehicle?.color ?? '',
          autocorrect: false,
          keyboardType: TextInputType.name,
          decoration: InputDecoration(
            labelText: 'สี',
            suffixIcon: const Icon(Icons.text_fields),
            contentPadding: const EdgeInsets.all(20),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onChanged: (value) {
            notifier.updateVehicleEditing((v) => v.copyWith(color: value));
          },
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: vehicle?.telephone ?? '',
          autocorrect: false,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: 'โทร.',
            suffixIcon: const Icon(Icons.phone),
            contentPadding: const EdgeInsets.all(20),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onChanged: (value) {
            notifier.updateVehicleEditing((v) => v.copyWith(telephone: value));
          },
        ),
      ],
    );
  }
}
