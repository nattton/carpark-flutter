import 'dart:async';

import 'package:carpark/config/constants.dart';
import 'package:carpark/domain/models/member_model.dart';
import 'package:carpark/domain/models/response_model.dart';
import 'package:carpark/domain/models/vehicle_model.dart';
import 'package:carpark/routing/routes.dart';
import 'package:carpark/ui/core/app_radio_group.dart';
import 'package:carpark/ui/features/member/view_models/member_list_viewmodel.dart';
import 'package:carpark/ui/features/member/view_models/member_viewmodel.dart';
import 'package:carpark/ui/features/member/views/vehicle_form_widget.dart';
import 'package:carpark/ui/features/member/views/vehicle_header_card.dart';
import 'package:carpark/ui/features/member/views/vehicle_list_card.dart';
import 'package:carpark/utils/result.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

class MemberScreen extends ConsumerStatefulWidget {
  const new({required this.memberId, super.key});

  final int memberId;

  @override
  ConsumerState<MemberScreen> createState() => _MemberScreenState();
}

class _MemberScreenState extends ConsumerState<MemberScreen> {
  late final MemberListViewModel _memberListNotifier;

  @override
  void initState() {
    super.initState();
    _memberListNotifier = ref.read(memberListViewModelProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final result = await ref
          .read(memberViewModelProvider.notifier)
          .getMember(widget.memberId);
      if (result is Error<MemberModel> && mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('ไม่สามารถดึงข้อมูลได้')));
        context.pop();
      }
    });
  }

  @override
  void dispose() {
    unawaited(Future<void>(_memberListNotifier.getMemberList));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isRunning = ref.watch(
      memberViewModelProvider.select((state) => state.isLoading),
    );
    final memberIdState = ref.watch(
      memberViewModelProvider.select((state) => state.memberId),
    );

    if (isRunning) return const Center(child: CircularProgressIndicator());

    return Scaffold(
      appBar: AppBar(title: const Text('แก้ไขข้อมูลสมาชิก')),
      body: Column(
          children: [
            const SizedBox(height: 10),
            Table(
              columnWidths: const <int, TableColumnWidth>{
                0: FlexColumnWidth(),
                1: FlexColumnWidth(),
              },
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              children: const <TableRow>[
                TableRow(
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: MemberNameFieldWidget(),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: MemberTelephoneFieldWidget(),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: MemberTypeRadioWidget(),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: MemberStatusRadioWidget(),
                    ),
                  ],
                ),
              ],
            ),
            if (memberIdState > 0)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Center(
                      child: ElevatedButton(
                        onPressed: _onUpdateMember,
                        child: const Text('บันทึกข้อมูล'),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                        onPressed: _onNewVehicle,
                        child: const Text('สร้างทะเบียนรถ'),
                      ),
                    ),
                  ),
                ],
              ),
            if (memberIdState == 0)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Center(
                      child: ElevatedButton(
                        onPressed: _onCreateMember,
                        child: const Text('สร้างข้อมูลสมาชิก'),
                      ),
                    ),
                  ),
                ],
              ),
            const VehicleHeaderCard(),
            Expanded(
              child: VehiclesListViewWidget(onTapVehicle: _onEditVehicle),
            ),
          ],
        ),
    );
  }

  Future<void> _onCreateMember() async {
    final result = await ref
        .read(memberViewModelProvider.notifier)
        .createMember();
    if (!mounted) return;
    switch (result) {
      case Ok<MemberModel>():
        context.pop();
        await context.push(Routes.memberWithId(result.value.id));
      case Error<MemberModel>():
        _showCreateError();
    }
  }

  Future<void> _onUpdateMember() async {
    final result = await ref
        .read(memberViewModelProvider.notifier)
        .updateMember();
    if (!mounted) return;
    switch (result) {
      case Ok<ResponseModel>():
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('บันทึกข้อมูลเรียบร้อย')));
        await ref
            .read(memberViewModelProvider.notifier)
            .getMember(widget.memberId);
      case Error<ResponseModel>():
        _showUpdateError();
    }
  }

  Future<void> _onNewVehicle() async {
    ref.read(memberViewModelProvider.notifier).startNewVehicle();
    await Alert(
      context: context,
      title: 'สร้างทะเบียนรถ',
      content: const VehicleFormWidget(),
      buttons: [
        DialogButton(
          onPressed: _onCreateVehicle,
          child: const Text(
            'สร้าง',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ],
    ).show();
  }

  Future<void> _onEditVehicle(VehicleModel vehicle) async {
    ref.read(memberViewModelProvider.notifier).startEditVehicle(vehicle);
    await Alert(
      context: context,
      title: 'แก้ไขทะเบียนรถ',
      content: const VehicleFormWidget(),
      buttons: [
        DialogButton(
          onPressed: _onUpdateVehicle,
          child: const Text(
            'บันทึก',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
        DialogButton(
          color: Colors.red,
          onPressed: () => alertDelete(context),
          child: const Text(
            'ลบ',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ],
    ).show();
  }

  Future<void> _onCreateVehicle() async {
    final result = await ref
        .read(memberViewModelProvider.notifier)
        .createVehicle();
    if (!mounted) return;
    switch (result) {
      case Ok<ResponseModel>():
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('บันทึกข้อมูลเรียบร้อย')));
        GoRouter.of(context).pop();
      case Error<ResponseModel>():
        _showCreateError();
    }
  }

  Future<void> _onUpdateVehicle() async {
    final result = await ref
        .read(memberViewModelProvider.notifier)
        .updateVehicle();
    if (!mounted) return;
    switch (result) {
      case Ok<ResponseModel>():
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('บันทึกข้อมูลเรียบร้อย')));
        context.pop();
      case Error<ResponseModel>():
        _showUpdateError();
    }
  }

  Future<void> _onDeleteVehicle(int vehicleId) async {
    final result = await ref
        .read(memberViewModelProvider.notifier)
        .deleteVehicle(vehicleId);
    if (!mounted) return;
    switch (result) {
      case Ok<void>():
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('ลบข้อมูลเรียบร้อย')));
        context.pop();
      case Error<void>():
        _showDeleteError();
    }
  }

  void _showCreateError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('ไม่สามารถสร้างข้อมูลได้ ลองใหม่อีกครั้ง')),
    );
  }

  void _showUpdateError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('ไม่สามารถบันทึกข้อมูลได้ ลองใหม่อีกครั้ง')),
    );
  }

  void _showDeleteError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('ไม่สามารถลบข้อมูลได้ ลองใหม่อีกครั้ง')),
    );
  }

  Future<void> alertDelete(BuildContext context) async {
    final vehicle = ref.read(memberViewModelProvider).vehicleEditing;
    if (vehicle == null) return;
    await Alert(
      context: context,
      type: AlertType.warning,
      title: 'ยืนยัน การลบทะเบียน',
      desc: 'คุณต้องการลบทะเบียน : ${vehicle.plateNumber} ใช่หรือไม่',
      buttons: [
        DialogButton(
          color: Colors.red,
          onPressed: () {
            GoRouter.of(context).pop();
            if (vehicle.id != null) {
              unawaited(_onDeleteVehicle(vehicle.id!));
            }
          },
          child: const Text(
            'ลบ',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
        DialogButton(
          onPressed: () => GoRouter.of(context).pop(),
          child: const Text(
            'ไม่',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ],
    ).show();
  }
}

class MemberNameFieldWidget extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<MemberNameFieldWidget> createState() =>
      _MemberNameFieldWidgetState();
}

class _MemberNameFieldWidgetState extends ConsumerState<MemberNameFieldWidget> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: ref.read(memberViewModelProvider).name,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<String>(
      memberViewModelProvider.select((state) => state.name),
      (_, next) {
        if (_controller.text != next) {
          _controller.text = next;
        }
      },
    );

    return TextFormField(
      controller: _controller,
      autocorrect: false,
      keyboardType: TextInputType.name,
      decoration: InputDecoration(
        labelText: 'Name',
        suffixIcon: const Icon(Icons.account_circle),
        contentPadding: const EdgeInsets.all(20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onChanged: (value) {
        ref.read(memberViewModelProvider.notifier).setName(value);
      },
    );
  }
}

class MemberTelephoneFieldWidget extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<MemberTelephoneFieldWidget> createState() =>
      _MemberTelephoneFieldWidgetState();
}

class _MemberTelephoneFieldWidgetState
    extends ConsumerState<MemberTelephoneFieldWidget> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: ref.read(memberViewModelProvider).telephone,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<String>(
      memberViewModelProvider.select((state) => state.telephone),
      (_, next) {
        if (_controller.text != next) {
          _controller.text = next;
        }
      },
    );

    return TextFormField(
      controller: _controller,
      autocorrect: false,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        labelText: 'Tel.',
        suffixIcon: const Icon(Icons.phone),
        contentPadding: const EdgeInsets.all(20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onChanged: (value) {
        ref.read(memberViewModelProvider.notifier).setTelephone(value);
      },
    );
  }
}

class MemberTypeRadioWidget extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final memberType = ref.watch(
      memberViewModelProvider.select((state) => state.type),
    );
    return AppRadioGroup<String>(
      decoration: InputDecoration(
        labelText: 'Type',
        contentPadding: const EdgeInsets.all(20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      groupValue: memberType,
      options: kMemberTypeList
          .map((lang) => AppRadioOption(value: lang))
          .toList(growable: false),
      onChanged: (value) {
        if (value != null) {
          ref.read(memberViewModelProvider.notifier).setType(value);
        }
      },
    );
  }
}

class MemberStatusRadioWidget extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(
      memberViewModelProvider.select((state) => state.status),
    );
    return AppRadioGroup<String>(
      decoration: InputDecoration(
        labelText: 'Status',
        contentPadding: const EdgeInsets.all(20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      groupValue: status,
      options: kStatusList
          .map((lang) => AppRadioOption(value: lang))
          .toList(growable: false),
      onChanged: (value) {
        if (value != null) {
          ref.read(memberViewModelProvider.notifier).setStatus(value);
        }
      },
    );
  }
}

class VehiclesListViewWidget extends ConsumerWidget {
  const new({required this.onTapVehicle, super.key});

  final void Function(VehicleModel) onTapVehicle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicles = ref.watch(
      memberViewModelProvider.select((state) => state.vehicles),
    );
    return ListView.builder(
      itemCount: vehicles.length,
      itemBuilder: (context, index) {
        return VehicleListCard(
          vehicle: vehicles[index],
          onTap: () => onTapVehicle(vehicles[index]),
        );
      },
    );
  }
}
