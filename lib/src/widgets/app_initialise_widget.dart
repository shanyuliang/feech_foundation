import 'package:flutter/widgets.dart';
import 'package:signals_flutter/signals_flutter.dart';

import '../signals/app_initialise_signal.dart';

class AppInitialiseWidget extends SignalStatefulWidget {
  final List<FutureSignal> initialiseList;
  final int minWaitDurationInMilliseconds;
  final bool inOrder;
  final bool debugLogDiagnostics;
  final Widget Function(BuildContext context) loadedChild;
  final Widget Function(BuildContext context)? loadingChild;
  final Widget Function(BuildContext context)? loadErrorChild;
  final VoidCallback? onLoading;
  final VoidCallback? onLoadError;
  final VoidCallback? onLoaded;

  const AppInitialiseWidget({
    super.key,
    this.initialiseList = const [],
    this.minWaitDurationInMilliseconds = 0,
    this.inOrder = false,
    required this.loadedChild,
    this.loadingChild,
    this.loadErrorChild,
    this.onLoading,
    this.onLoadError,
    this.onLoaded,
    this.debugLogDiagnostics = false,
  });

  @override
  State<StatefulWidget> createState() => _AppInitialiseWidgetState();
}

class _AppInitialiseWidgetState extends State<AppInitialiseWidget> {
  late final AppInitialiseSignal appInitialiseSignal;
  @override
  void initState() {
    super.initState();
    appInitialiseSignal = AppInitialiseSignal(
      initialiseList: widget.initialiseList,
      minWaitDurationInMilliseconds: widget.minWaitDurationInMilliseconds,
      inOrder: widget.inOrder,
      debugLogDiagnostics: widget.debugLogDiagnostics,
    );
  }

  @override
  Widget build(BuildContext context) {
    return appInitialiseSignal.value.map(
      data: (_) {
        widget.onLoaded?.call();
        return widget.loadedChild.call(context);
      },
      error: (_, _) {
        widget.onLoadError?.call();
        return widget.loadErrorChild?.call(context) ?? const SizedBox.shrink();
      },
      loading: () {
        widget.onLoading?.call();
        return widget.loadingChild?.call(context) ?? const SizedBox.shrink();
      },
    );
  }
}
