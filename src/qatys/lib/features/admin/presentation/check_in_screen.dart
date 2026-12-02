import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/format/date_format.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/l10n.dart';
import '../domain/admin_models.dart';
import 'admin_providers.dart';

/// The camera view of the door: calls `onCode` with the text of each QR
/// code it reads. A provider, so widget tests run without a camera.
typedef ScannerViewBuilder =
    Widget Function(BuildContext context, void Function(String code) onCode);

final scannerViewProvider = Provider<ScannerViewBuilder>(
  (ref) =>
      (context, onCode) => _CameraScanner(onCode: onCode),
);

/// FR-06 in the phone: the organiser scans the QR ticket on a student's
/// screen (or types the 6-character code) and sees at once whether to let
/// them in. Each accepted ticket counts towards attendance; a ticket used
/// twice shows whose it is and when it was used.
class CheckInScreen extends ConsumerStatefulWidget {
  const CheckInScreen({required this.event, super.key});

  final AdminEvent event;

  @override
  ConsumerState<CheckInScreen> createState() => _CheckInScreenState();
}

sealed class _Outcome {
  const _Outcome();
}

class _Accepted extends _Outcome {
  const _Accepted(this.checkIn);
  final CheckIn checkIn;
}

class _Refused extends _Outcome {
  const _Refused(this.title, this.detail);
  final String title;
  final String? detail;
}

class _CheckInScreenState extends ConsumerState<CheckInScreen> {
  final _code = TextEditingController();
  _Outcome? _outcome;
  bool _busy = false;
  late int _attended = widget.event.attendedCount;
  late int _confirmed = widget.event.confirmedCount;

  /// The same QR stays in front of the camera for a while: it is sent once,
  /// and again only after a pause.
  String? _lastCode;
  DateTime? _lastAt;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _onScanned(String code) {
    final now = DateTime.now();
    if (_busy) return;
    if (code == _lastCode &&
        _lastAt != null &&
        now.difference(_lastAt!) < const Duration(seconds: 4)) {
      return;
    }
    _lastCode = code;
    _lastAt = now;
    unawaited(_submit(code));
  }

  Future<void> _submit(String raw) async {
    final ticket = raw.trim();
    if (ticket.isEmpty || _busy) return;
    final t = context.l10n;
    setState(() => _busy = true);
    _Outcome outcome;
    try {
      final result = await ref
          .read(adminRepositoryProvider)
          .checkIn(widget.event.id, ticket);
      _attended = result.attendedCount;
      _confirmed = result.confirmedCount;
      outcome = _Accepted(result);
      _code.clear();
      unawaited(HapticFeedback.mediumImpact());
    } on AdminException catch (e) {
      outcome = _refusal(t, e);
      unawaited(HapticFeedback.heavyImpact());
    } on Object catch (e) {
      outcome = _Refused(adminErrorText(t, e), null);
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _outcome = outcome;
    });
    refreshAdmin(ref, eventId: widget.event.id);
  }

  _Refused _refusal(AppLocalizations t, AdminException e) => switch (e.code) {
    'already_checked_in' => _Refused(
      t.admCheckAlready,
      t.admCheckAlreadyDetail(
        e.studentName ?? '—',
        e.checkedInAt == null ? '—' : formatTime(e.checkedInAt!),
      ),
    ),
    'invalid_ticket' => _Refused(t.admCheckInvalid, t.admCheckInvalidDetail),
    'ticket_other_event' => _Refused(
      t.admCheckOtherEvent,
      t.admCheckOtherEventDetail,
    ),
    'ticket_not_confirmed' => _Refused(
      t.admCheckNotConfirmed,
      t.admCheckNotConfirmedDetail,
    ),
    'check_in_not_open' => _Refused(
      t.admCheckNotOpen,
      e.opensAt == null ? null : t.admCheckOpensAt(formatDateTime(e.opensAt!)),
    ),
    'check_in_closed' => _Refused(t.admCheckClosed, null),
    _ => _Refused(adminErrorText(t, e), null),
  };

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final theme = Theme.of(context);
    final scanner = ref.watch(scannerViewProvider);
    final progress = _confirmed == 0 ? 0.0 : _attended / _confirmed;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.admCheckInTitle),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(28),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              widget.event.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppTheme.radius),
              child: AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ColoredBox(
                      color: Colors.black,
                      child: scanner(context, _onScanned),
                    ),
                    const IgnorePointer(child: _ScanFrame()),
                    if (_busy)
                      const ColoredBox(
                        color: Colors.black38,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            _OutcomeCard(outcome: _outcome),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.admAttendedOf(_attended, _confirmed),
                      key: const ValueKey('check-in-count'),
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress.clamp(0.0, 1.0),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(t.admCheckManual, style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const ValueKey('check-in-code'),
                    controller: _code,
                    textCapitalization: TextCapitalization.characters,
                    autocorrect: false,
                    enableSuggestions: false,
                    maxLength: 200,
                    decoration: InputDecoration(
                      hintText: t.admCheckCodeHint,
                      counterText: '',
                      prefixIcon: const Icon(Icons.keyboard),
                    ),
                    onSubmitted: _submit,
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  key: const ValueKey('check-in-submit'),
                  onPressed: _busy ? null : () => _submit(_code.text),
                  child: Text(t.admCheckButton),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OutcomeCard extends StatelessWidget {
  const _OutcomeCard({required this.outcome});

  final _Outcome? outcome;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final theme = Theme.of(context);
    final (color, icon, title, detail) = switch (outcome) {
      null => (
        theme.colorScheme.surfaceContainerHighest,
        Icons.qr_code_scanner,
        t.admCheckIdle,
        t.admCheckIdleDetail,
      ),
      _Accepted(:final checkIn) => (
        const Color(0xFF1B8A3A),
        Icons.check_circle,
        checkIn.fullName,
        '${t.admCheckWelcome} · ${checkIn.email}',
      ),
      _Refused(:final title, :final detail) => (
        AppTheme.urgent,
        Icons.cancel,
        title,
        detail,
      ),
    };
    final onColor = outcome == null
        ? theme.colorScheme.onSurfaceVariant
        : Colors.white;
    return AnimatedContainer(
      key: const ValueKey('check-in-outcome'),
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppTheme.radius),
      ),
      child: Row(
        children: [
          Icon(icon, color: onColor, size: 36),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: onColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (detail != null) ...[
                  const SizedBox(height: 2),
                  Text(detail, style: TextStyle(color: onColor)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Corners of the area to hold the ticket in.
class _ScanFrame extends StatelessWidget {
  const _ScanFrame();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(48),
    child: DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white70, width: 3),
        borderRadius: BorderRadius.circular(20),
      ),
    ),
  );
}

/// The phone's back camera reading QR codes only.
class _CameraScanner extends StatefulWidget {
  const _CameraScanner({required this.onCode});

  final void Function(String code) onCode;

  @override
  State<_CameraScanner> createState() => _CameraScannerState();
}

class _CameraScannerState extends State<_CameraScanner> {
  final _controller = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
    // Repeats are filtered by the screen (4 s), so a ticket can be retried.
    detectionSpeed: DetectionSpeed.normal,
  );

  @override
  void dispose() {
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return Stack(
      fit: StackFit.expand,
      children: [
        MobileScanner(
          controller: _controller,
          onDetect: (capture) {
            for (final code in capture.barcodes) {
              final text = code.rawValue;
              if (text != null && text.isNotEmpty) {
                widget.onCode(text);
                return;
              }
            }
          },
          errorBuilder: (context, error) => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.no_photography,
                    color: Colors.white,
                    size: 40,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    error.errorCode == MobileScannerErrorCode.permissionDenied
                        ? t.admCameraDenied
                        : t.admCameraError,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          right: 8,
          bottom: 8,
          child: ValueListenableBuilder(
            valueListenable: _controller,
            builder: (context, state, _) => IconButton.filledTonal(
              tooltip: t.admTorch,
              onPressed: state.torchState == TorchState.unavailable
                  ? null
                  : _controller.toggleTorch,
              icon: Icon(
                state.torchState == TorchState.on
                    ? Icons.flash_on
                    : Icons.flash_off,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
