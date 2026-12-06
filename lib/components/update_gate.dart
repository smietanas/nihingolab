import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../services/update_service.dart';

class UpdateGate extends StatefulWidget {
  const UpdateGate({super.key, required this.child});

  static final ValueNotifier<int> checkRequested = ValueNotifier<int>(0);

  static void requestCheck() => checkRequested.value++;

  final Widget child;

  @override
  State<UpdateGate> createState() => _UpdateGateState();
}

class _UpdateGateState extends State<UpdateGate> {
  bool _checked = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    UpdateGate.checkRequested.addListener(_onRequested);
  }

  void _onRequested() {
    _checked = false;
    unawaited(_check());
  }

  @override
  void dispose() {
    UpdateGate.checkRequested.removeListener(_onRequested);
    super.dispose();
  }

  Future<void> _check() async {
    if (_checked || !kReleaseMode) return;
    _checked = true;

    final info = await checkForUpdate();
    if (!mounted || info == null) return;

    bool? update;
    try {
      update = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => AlertDialog(
        title: const Text('Dostępna aktualizacja'),
        content: Text(
          'Nowa wersja ${info.version} jest gotowa. '
          'Pobierz ją i zainstaluj, aby zachować swoje dane.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Później'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Aktualizuj'),
          ),
        ],
      ),
    );
    } catch (_) {
      return;
    }

    if (update == true) {
      await _download(info.url);
    }
  }

  Future<void> _download(String url) async {
    setState(() => _busy = true);
    try {
      await downloadAndInstall(url);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Nie udało się pobrać aktualizacji: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (_busy)
          const Positioned.fill(
            child: ColoredBox(
              color: Color(0x55000000),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }
}
