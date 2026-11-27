import 'dart:async';
import 'dart:io';

import 'package:carpark/routing/routes.dart';
import 'package:carpark/ui/features/member/view_models/member_list_viewmodel.dart';
import 'package:carpark/ui/features/member/views/member_header_card.dart';
import 'package:carpark/ui/features/member/views/member_list_view.dart';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class MemberListScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<MemberListScreen> createState() => _MemberListScreenState();
}

class _MemberListScreenState extends ConsumerState<MemberListScreen> {
  final _filterController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(ref.read(memberListViewModelProvider.notifier).getMemberList());
    });
  }

  @override
  void dispose() {
    _filterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: TextField(
                  controller: _filterController,
                  autocorrect: false,
                  onChanged: (value) => ref
                      .read(memberListViewModelProvider.notifier)
                      .setFilter(value),
                  decoration: InputDecoration(
                    labelText: 'Search',
                    suffixIcon: GestureDetector(
                      onTap: () {
                        _filterController.clear();
                        ref
                            .read(memberListViewModelProvider.notifier)
                            .setFilter('');
                      },
                      child: const Icon(Icons.clear),
                    ),
                    contentPadding: const EdgeInsets.all(20),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),
            IconButton(
              onPressed: () => context.push(Routes.memberWithId(0)),
              icon: const Icon(Icons.person_add),
              tooltip: 'สร้างสมาชิกใหม่',
            ),
            IconButton(
              onPressed: onPressedExportMember,
              icon: const Icon(Icons.download),
              tooltip: 'Export Member',
            ),
          ],
        ),
        const MemberHeaderCard(),
        const Expanded(child: MemberListView()),
      ],
    );
  }

  Excel generateExcel() {
    final members = ref.read(memberListViewModelProvider).members;
    final excel = Excel.createExcel();
    final sheetObject = excel['Sheet1'];

    var currentRow = 0;
    final columnName = <CellValue>[
      TextCellValue('id'),
      TextCellValue('name'),
      TextCellValue('telephone'),
      TextCellValue('type'),
      TextCellValue('status'),
      TextCellValue('vehicleId'),
      TextCellValue('plateNumber'),
      TextCellValue('resemble'),
      TextCellValue('plateProvince'),
      TextCellValue('brand'),
      TextCellValue('color'),
      TextCellValue('telephone'),
    ];
    sheetObject.insertRowIterables(columnName, currentRow);
    final cellStyle = CellStyle(
      backgroundColorHex: ExcelColor.fromHexString('#C4D9C3'),
      bold: true,
    );
    for (var i = 0; i < columnName.length; i++) {
      sheetObject
              .cell(
                CellIndex.indexByColumnRow(
                  columnIndex: i,
                  rowIndex: currentRow,
                ),
              )
              .cellStyle =
          cellStyle;
    }

    for (var i = 0; i < members.length; i++) {
      currentRow++;
      final m = members[i];
      final dataList = <CellValue>[
        TextCellValue(m.id.toString()),
        TextCellValue(m.name!),
        TextCellValue(m.telephone!),
        TextCellValue(m.type!),
        TextCellValue(m.status!),
      ];
      sheetObject.insertRowIterables(dataList, currentRow);
      for (var j = 0; j < m.vehicles!.length; j++) {
        if (j > 0) {
          currentRow++;
        }
        final v = m.vehicles?[j];
        final vehicleList = <CellValue>[
          TextCellValue(v!.id.toString()),
          TextCellValue(v.plateNumber!),
          TextCellValue(v.resemble!),
          TextCellValue(v.plateProvince!),
          TextCellValue(v.brand!),
          TextCellValue(v.color!),
          TextCellValue(v.telephone!),
        ];
        sheetObject.insertRowIterables(
          vehicleList,
          currentRow,
          startingColumn: 5,
        );
      }
    }
    return excel;
  }

  Future<void> onPressedExportMember() async {
    final dateTime = DateFormat('yyyy-MM-dd_HH-mm').format(DateTime.now());
    final outputFile = await FilePicker.saveFile(
      dialogTitle: 'Please select an output file:',
      fileName: 'member_list_$dateTime.xlsx',
    );

    if (outputFile != null) {
      final file = File(outputFile);
      await file.writeAsBytes(generateExcel().encode()!);
    }
  }
}
