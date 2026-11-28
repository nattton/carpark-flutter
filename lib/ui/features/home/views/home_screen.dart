import 'dart:async';
import 'dart:io';

import 'package:carpark/config/app_config_provider.dart';
import 'package:carpark/config/constants.dart';
import 'package:carpark/ui/features/auth/logout/view_models/logout_viewmodel.dart';
import 'package:carpark/ui/features/gate_log/views/gate_log_screen.dart';
import 'package:carpark/ui/features/gateway/views/entrance_screen.dart';
import 'package:carpark/ui/features/gateway/views/exit_screen.dart';
import 'package:carpark/ui/features/home/view_models/home_viewmodel.dart';
import 'package:carpark/ui/features/home/view_models/last_gate_viewmodel.dart';
import 'package:carpark/ui/features/live_player/view_models/live_player_viewmodel.dart';
import 'package:carpark/ui/features/member/views/member_list_screen.dart';
import 'package:carpark/ui/features/registered_user/views/page/registered_user_list_screen.dart';
import 'package:carpark/ui/features/registered_user/views/page/registered_user_not_check_out_screen.dart';
import 'package:carpark/ui/features/report/views/report_screen.dart';
import 'package:carpark/ui/features/setting/views/setting_screen.dart';
import 'package:carpark/ui/features/user/views/user_screen.dart';
import 'package:carpark/ui/features/visitor/views/visitor_screen.dart';
import 'package:easy_sidemenu/easy_sidemenu.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
// Needed for third-party packages still using legacy flutter/material.dart
// (e.g. easy_sidemenu) inside the route's LookupBoundary.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as material;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _log = Logger('HomeScreen');

  late WebSocket channel;

  PageController page = PageController();
  SideMenuController sideMenu = SideMenuController();

  String getWsUrl() {
    final currentHost = AppConfigProvider().getCurrentHost();
    return '$currentHost/ws'.replaceAll('http', 'ws');
  }

  Future<void> initWebSocketChannelConnection() async {
    final channel = WebSocketChannel.connect(Uri.parse(getWsUrl()));
    channel.stream.listen((streamData) {
      _log.info(streamData);
      ref
          .read(lastGateViewmodelProvider.notifier)
          .setLastGateFromJson(streamData as String);
    });
  }

  Future<void> initWebSocketConnection() async {
    _log.info('conecting...');
    channel = await connectWs();
    _log.info('socket connection initializied');
    await channel.done.then((dynamic _) => _onDisconnected());
    broadcastNotifications();
  }

  void broadcastNotifications() {
    channel.listen(
      (streamData) {
        _log.info(streamData);
        ref
            .read(lastGateViewmodelProvider.notifier)
            .setLastGateFromJson(streamData as String);
      },
      onDone: () {
        _log.info('conecting aborted');
        unawaited(initWebSocketConnection());
      },
      onError: (Exception e) {
        _log.info('Server error: $e');
        unawaited(initWebSocketConnection());
      },
    );
  }

  Future<WebSocket> connectWs() async {
    try {
      return await WebSocket.connect(getWsUrl());
    } on Exception catch (e) {
      _log.warning('Error! can not connect WS connectWs $e');
      await Future<void>.delayed(const Duration(milliseconds: 5000));
      return await connectWs();
    }
  }

  void _onDisconnected() {
    unawaited(initWebSocketConnection());
  }

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      unawaited(initWebSocketChannelConnection());
    } else {
      unawaited(initWebSocketConnection());
    }

    sideMenu.addListener(() {
      page.jumpToPage(sideMenu.currentIndex);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(ref.read(lastGateViewmodelProvider.notifier).getLastGate());
      if (!kIsWeb) {
        unawaited(ref.read(livePlayerViewmodelProvider.notifier).getCamera());
      }
    });
  }

  void selectedPage(String page) {
    switch (page) {
      case 'ENTRANCE':
        unawaited(ref.read(lastGateViewmodelProvider.notifier).getGateIn());
        if (!kIsWeb) {
          unawaited(
            ref.read(livePlayerViewmodelProvider.notifier).playEntrance(),
          );
        }
      case 'EXIT':
        unawaited(ref.read(lastGateViewmodelProvider.notifier).getGateOut());
        if (!kIsWeb) {
          unawaited(ref.read(livePlayerViewmodelProvider.notifier).playExit());
        }
      default:
        if (!kIsWeb) {
          unawaited(ref.read(livePlayerViewmodelProvider.notifier).stopAll());
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = ref.watch(homeViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: kColorPrimary,
        title: Text(title, style: const TextStyle(color: Colors.white)),
        automaticallyImplyLeading: false,
      ),
      body: material.Material(
        type: material.MaterialType.transparency,
        child: Row(
          children: [
            SideMenu(
              controller: sideMenu,
              theme: const SideMenuThemeData(
                displayMode: SideMenuDisplayMode.compact,
                openWidth: 60,
                compactWidth: 60,
                hoverColor: Colors.blue,
                selectedColor: Colors.lightBlue,
                selectedTitleStyle: TextStyle(color: Colors.white),
                selectedIconColor: Colors.white,
              ),
              items: [
                SideMenuItem(
                  title: 'ทางเข้า',
                  onTap: (page, _) {
                    ref
                        .read(homeViewModelProvider.notifier)
                        .setTitle('ทางเข้า');
                    selectedPage('ENTRANCE');
                    sideMenu.goTo(page);
                  },
                  icon: const Icon(Icons.door_front_door_outlined),
                  tooltipContent: 'ทางเข้า',
                ),
                SideMenuItem(
                  title: 'ทางออก',
                  onTap: (page, _) {
                    ref.read(homeViewModelProvider.notifier).setTitle('ทางออก');
                    selectedPage('EXIT');
                    sideMenu.goTo(page);
                  },
                  icon: const Icon(Icons.door_back_door_outlined),
                  tooltipContent: 'ทางออก',
                ),
                SideMenuItem(
                  title: 'ผู้ติดต่อ',
                  onTap: (page, _) {
                    ref
                        .read(homeViewModelProvider.notifier)
                        .setTitle('รายชื่อผู้ติดต่อ');
                    selectedPage('VISITOR');
                    sideMenu.goTo(page);
                  },
                  icon: const Icon(Icons.badge),
                ),
                SideMenuItem(
                  title: 'บันทึกผู้ติดต่อลงทะเบียน',
                  onTap: (page, _) {
                    ref
                        .read(homeViewModelProvider.notifier)
                        .setTitle('บันทึกผู้ติดต่อลงทะเบียน');
                    selectedPage('REGISTERED_USER_NOT_CHECK_OUT');
                    sideMenu.goTo(page);
                  },
                  icon: const Icon(Icons.badge),
                ),
                SideMenuItem(
                  title: 'บันทึกเข้า-ออก',
                  onTap: (page, _) {
                    ref
                        .read(homeViewModelProvider.notifier)
                        .setTitle('บันทึกเข้า-ออก');
                    selectedPage('LOG');
                    sideMenu.goTo(page);
                  },
                  icon: const Icon(Icons.commute),
                ),
                SideMenuItem(
                  title: 'สมาชิก',
                  onTap: (page, _) {
                    ref
                        .read(homeViewModelProvider.notifier)
                        .setTitle('รายชื่อสมาชิก');
                    selectedPage('MEMBER');
                    sideMenu.goTo(page);
                  },
                  icon: const Icon(Icons.person_search),
                ),
                SideMenuItem(
                  title: 'ผู้ติดต่อลงทะเบียน',
                  onTap: (page, _) {
                    ref
                        .read(homeViewModelProvider.notifier)
                        .setTitle('รายชื่อผู้ติดต่อลงทะเบียน');
                    selectedPage('REGISTERED_USER');
                    sideMenu.goTo(page);
                  },
                  icon: const Icon(Icons.person_search),
                ),
                SideMenuItem(
                  title: 'รายงาน',
                  onTap: (page, _) {
                    ref.read(homeViewModelProvider.notifier).setTitle('รายงาน');
                    selectedPage('REPORT');
                    sideMenu.goTo(page);
                  },
                  icon: const Icon(Icons.summarize),
                ),
                SideMenuItem(
                  title: 'ตั้งค่า',
                  onTap: (page, _) {
                    ref
                        .read(homeViewModelProvider.notifier)
                        .setTitle('ตั้งค่า');
                    selectedPage('SETTING');
                    sideMenu.goTo(page);
                  },
                  icon: const Icon(Icons.settings),
                ),
                SideMenuItem(
                  title: 'ผู้ใช้งาน',
                  onTap: (page, _) {
                    ref
                        .read(homeViewModelProvider.notifier)
                        .setTitle('รายชื่อผู้ใช้งาน');
                    selectedPage('USER');
                    sideMenu.goTo(page);
                  },
                  icon: const Icon(Icons.supervisor_account_rounded),
                ),
                SideMenuItem(
                  title: 'ออกโปรแกรม',
                  icon: const Icon(Icons.exit_to_app),
                  onTap: (page, _) {
                    selectedPage('LOGOUT');
                    unawaited(
                      ref.read(logoutViewModelProvider.notifier).logout(),
                    );
                  },
                ),
              ],
            ),
            Expanded(
              child: PageView(
                controller: page,
                children: [
                  const ColoredBox(
                    color: Colors.white,
                    child: EntranceScreen(),
                  ),
                  ColoredBox(color: Colors.white, child: ExitScreen.page),
                  const ColoredBox(color: Colors.white, child: VisitorScreen()),
                  ColoredBox(
                    color: Colors.white,
                    child: RegisteredUserNotCheckOutScreen.page,
                  ),
                  const ColoredBox(color: Colors.white, child: GateLogScreen()),
                  const ColoredBox(
                    color: Colors.white,
                    child: MemberListScreen(),
                  ),
                  ColoredBox(
                    color: Colors.white,
                    child: RegisteredUserListScreen.page,
                  ),
                  const ColoredBox(color: Colors.white, child: ReportScreen()),
                  const ColoredBox(color: Colors.white, child: SettingScreen()),
                  const ColoredBox(color: Colors.white, child: UserScreen()),
                  const ColoredBox(
                    color: Colors.white,
                    child: Center(
                      child: Text('Exit', style: TextStyle(fontSize: 35)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
