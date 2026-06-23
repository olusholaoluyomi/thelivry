import 'package:flutter/material.dart';

enum ToastType { success, error, info, warning }

class ToastService {
  static final ToastService _instance = ToastService._internal();
  factory ToastService() => _instance;
  ToastService._internal();

  final List<_ToastJob> _queue = [];
  bool _isShowing = false;
  OverlayEntry? _currentEntry;

  void show({
    required BuildContext context,
    required String message,
    ToastType type = ToastType.info,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
    bool persistent = false,
  }) {
    _queue.add(_ToastJob(
      context: context,
      message: message,
      type: type,
      duration: duration,
      actionLabel: actionLabel,
      onAction: onAction,
      persistent: persistent,
    ));
    _processQueue();
  }

  void _processQueue() {
    if (_isShowing || _queue.isEmpty) return;

    final job = _queue.removeAt(0);
    _isShowing = true;

    _currentEntry = OverlayEntry(
      builder: (_) => _ToastWidget(
        job: job,
        onDismiss: _hideCurrent,
      ),
    );
    // Prefer inserting into the rootNavigator's overlay to avoid null Overlay
    // when using a Navigator key context or contexts above Overlay widgets.
    final overlay = Navigator.of(job.context, rootNavigator: true).overlay;
    if (overlay != null) {
      overlay.insert(_currentEntry!);
    } else {
      // As a fallback (very early app lifecycle), retry briefly once Overlay is built
      _isShowing = false;
      Future.delayed(const Duration(milliseconds: 50), _processQueue);
    }
  }

  void _hideCurrent() {
    _currentEntry?.remove();
    _currentEntry = null;
    _isShowing = false;
    Future.delayed(const Duration(milliseconds: 100), _processQueue);
  }
}

class _ToastJob {
  final BuildContext context;
  final String message;
  final ToastType type;
  final Duration duration;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool persistent;

  _ToastJob({
    required this.context,
    required this.message,
    required this.type,
    required this.duration,
    this.actionLabel,
    this.onAction,
    required this.persistent,
  });
}

class _ToastWidget extends StatefulWidget {
  final _ToastJob job;
  final VoidCallback onDismiss;

  const _ToastWidget({
    required this.job,
    required this.onDismiss,
  });

  @override
  State<_ToastWidget> createState() => _ToastWidgetState();
}

class _ToastWidgetState extends State<_ToastWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));
    _animation = Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();

    if (!widget.job.persistent) {
      Future.delayed(widget.job.duration, () {
        if (mounted) {
          _controller.reverse().then((_) => widget.onDismiss());
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bgColor = _getBackgroundColor(widget.job.type, colorScheme);
    final icon = _getIcon(widget.job.type);

    return Positioned(
      top: 52,
      left: 16,
      right: 16,
      child: SlideTransition(
        position: _animation,
        child: Material(
          elevation: 6,
          borderRadius: BorderRadius.circular(12),
          color: bgColor,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(widget.job.message,
                      style: const TextStyle(color: Colors.white)),
                ),
                if (widget.job.actionLabel != null &&
                    widget.job.onAction != null)
                  TextButton(
                    onPressed: () {
                      widget.job.onAction!();
                      widget.onDismiss();
                    },
                    child: Text(widget.job.actionLabel!,
                        style: const TextStyle(color: Colors.white)),
                  ),
                if (widget.job.persistent)
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: widget.onDismiss,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getBackgroundColor(ToastType type, ColorScheme scheme) {
    switch (type) {
      case ToastType.success:
        return Colors.green.shade600;
      case ToastType.error:
        return Colors.red.shade600;
      case ToastType.warning:
        return Colors.orange.shade700;
      case ToastType.info:
        return Colors.blueGrey.shade700;
    }
  }

  IconData _getIcon(ToastType type) {
    switch (type) {
      case ToastType.success:
        return Icons.check_circle_outline;
      case ToastType.error:
        return Icons.error_outline;
      case ToastType.warning:
        return Icons.warning_amber_rounded;
      case ToastType.info:
        return Icons.info_outline;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

// ToastService().show(
//   context: context,
//   message: "Saved successfully!",
//   type: ToastType.success,
// );

// ToastService().show(
//   context: context,
//   message: "Unable to connect",
//   type: ToastType.error,
//   persistent: true,
//   actionLabel: "Retry",
//   onAction: () {
//     // Retry logic
//   },
// );
