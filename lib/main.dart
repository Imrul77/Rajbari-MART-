import 'dart:async';
import 'package:flutter/material.dart';
import 'package:file_picker_android/file_picker_android.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RajbariMartApp());
}

class RajbariMartApp extends StatelessWidget {
  const RajbariMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RAJBARI MART',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1457B8)),
        useMaterial3: true,
      ),
      home: const ShopWebView(),
    );
  }
}

class ShopWebView extends StatefulWidget {
  const ShopWebView({super.key});

  @override
  State<ShopWebView> createState() => _ShopWebViewState();
}

class _ShopWebViewState extends State<ShopWebView> {
  late final WebViewController controller;
  int progress = 0;
  bool failed = false;
  final FilePickerAndroid androidPicker = FilePickerAndroid();

  static final Uri shopUri = Uri.parse('https://rajbarimart.floot.app');

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFFF7F9FC))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (value) => setState(() => progress = value),
          onPageStarted: (_) => setState(() { failed = false; progress = 0; }),
          onPageFinished: (_) => setState(() => progress = 100),
          onWebResourceError: (error) {
            if (error.isForMainFrame == true) setState(() => failed = true);
          },
          onNavigationRequest: (request) async {
            final uri = Uri.tryParse(request.url);
            if (uri == null) return NavigationDecision.prevent;
            if (uri.scheme == 'http' || uri.scheme == 'https') {
              return NavigationDecision.navigate;
            }
            if (uri.scheme == 'tel' || uri.scheme == 'mailto' ||
                uri.scheme == 'sms' || uri.scheme == 'whatsapp') {
              await launchUrl(uri, mode: LaunchMode.externalApplication);
            }
            return NavigationDecision.prevent;
          },
        ),
      )
      ;
    unawaited(_configureFilePicker());
    controller.loadRequest(shopUri);
  }

  Future<void> _configureFilePicker() async {
    if (controller.platform is AndroidWebViewController) {
      final android = controller.platform as AndroidWebViewController;
      await android.setAllowFileAccess(true);
      await android.setAllowContentAccess(true);
      await android.setOnShowFileSelector((params) async {
        if (params.mode == FileSelectorMode.save) return <String>[];
        return androidPicker.pickFile(
          openMultiple: params.mode == FileSelectorMode.openMultiple,
          acceptTypes: params.acceptTypes,
        );
      });
    }
  }

  Future<bool> _handleBack() async {
    if (await controller.canGoBack()) {
      await controller.goBack();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          final navigator = Navigator.of(context);
          final shouldExit = await _handleBack();
          if (!mounted) return;
          if (shouldExit) navigator.maybePop();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F9FC),
        body: SafeArea(
          child: Stack(
            children: [
              WebViewWidget(controller: controller),
              if (progress < 100 && !failed)
                Align(
                  alignment: Alignment.topCenter,
                  child: LinearProgressIndicator(
                    value: progress == 0 ? null : progress / 100,
                    minHeight: 3,
                    color: const Color(0xFF1457B8),
                    backgroundColor: Colors.white,
                  ),
                ),
              if (failed)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.wifi_off_rounded, size: 54, color: Color(0xFF1457B8)),
                        const SizedBox(height: 14),
                        const Text(
                          'ইন্টারনেট সংযোগ পাওয়া যাচ্ছে না',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        const Text('ইন্টারনেট চালু করে আবার চেষ্টা করুন।'),
                        const SizedBox(height: 18),
                        FilledButton.icon(
                          onPressed: () => controller.loadRequest(shopUri),
                          icon: const Icon(Icons.refresh),
                          label: const Text('আবার চেষ্টা করুন'),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
