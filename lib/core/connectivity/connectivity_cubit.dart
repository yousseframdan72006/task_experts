import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class ConnectivityState {
  const ConnectivityState();
}

class ConnectivityUnknown extends ConnectivityState {
  const ConnectivityUnknown();
}

class ConnectivityOnline extends ConnectivityState {
  const ConnectivityOnline();
}

class ConnectivityOffline extends ConnectivityState {
  const ConnectivityOffline();
}

class ConnectivityCubit extends Cubit<ConnectivityState> {
  final Connectivity _connectivity;
  StreamSubscription<List<ConnectivityResult>>? _sub;

  ConnectivityCubit({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity(),
        super(const ConnectivityUnknown()) {
    _init();
  }

  Future<void> _init() async {
    final current = await _connectivity.checkConnectivity();
    _emitFromResults(current);

    _sub = _connectivity.onConnectivityChanged.listen(_emitFromResults);
  }

  void _emitFromResults(List<ConnectivityResult> results) {
    final isOnline = results.any((r) => r != ConnectivityResult.none);
    emit(isOnline ? const ConnectivityOnline() : const ConnectivityOffline());
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}

