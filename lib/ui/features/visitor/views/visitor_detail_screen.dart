import 'package:carpark/config/constants.dart';
import 'package:carpark/domain/models/visitor_model.dart';
import 'package:carpark/ui/features/visitor/view_models/visitor_detail_viewmodel.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class VisitorDetailScreen extends ConsumerWidget {
  const new({required this.visitorId, super.key});

  final int visitorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visitorAsync = ref.watch(visitorDetailViewModelProvider(visitorId));

    ref.listen<AsyncValue<VisitorModel>>(
      visitorDetailViewModelProvider(visitorId),
      (_, next) async {
        if (next.isLoading) {
          await EasyLoading.show(status: 'loading...');
        } else {
          await EasyLoading.dismiss();
        }
      },
    );

    final visitor = visitorAsync.value ?? VisitorModel.empty();

    return visitor.id > 0
        ? Scaffold(
            appBar: AppBar(
              title: Text('ผู้ติดต่อ เวลาเข้า : ${visitor.dateTimeFormat()}'),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: <Widget>[
                    if (visitor.photoUrl() != '')
                      Image.network(
                        visitor.photoUrl(),
                        errorBuilder: (_, _, _) =>
                            const Icon(size: 120, Icons.face),
                      )
                    else
                      const SizedBox(),
                    Text(
                      'เลขประจำตัวประชาชน : ${visitor.idCard!}',
                      style: kContentStyle,
                    ),
                    Text(
                      'ชื่อไทย : ${visitor.thaiName!}',
                      style: kContentStyle,
                    ),
                    Text(
                      'English Name : ${visitor.engName!}',
                      style: kContentStyle,
                    ),
                    Text('เพศ : ${visitor.gender!}', style: kContentStyle),
                    Text(
                      'วันเกิด : ${visitor.birthdate!}',
                      style: kContentStyle,
                    ),
                    Text('ที่อยู่ : ${visitor.address!}', style: kContentStyle),
                    const SizedBox(height: 10),
                    for (final image in visitor.visitorImages!)
                      Image.network(
                        image.imageUrl(),
                        errorBuilder: (_, _, _) =>
                            const Icon(size: 120, Icons.broken_image),
                      ),
                    if (visitor.gateLog?.captureImage != null &&
                        visitor.gateLog!.captureImage!.isNotEmpty)
                      Image.network(
                        visitor.gateLog!.captureImageUrl(),
                        errorBuilder: (_, _, _) =>
                            const Icon(size: 120, Icons.broken_image),
                      )
                    else
                      const SizedBox(),
                    if (visitor.gateLogOut?.captureImage != null &&
                        visitor.gateLogOut!.captureImage!.isNotEmpty)
                      Image.network(
                        visitor.gateLogOut!.captureImageUrl(),
                        errorBuilder: (_, _, _) =>
                            const Icon(size: 120, Icons.broken_image),
                      )
                    else
                      const SizedBox(),
                  ],
                ),
              ),
            ),
          )
        : const SizedBox();
  }
}
