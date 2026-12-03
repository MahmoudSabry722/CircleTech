import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/datasources/scanner_local_data_source.dart';

abstract class PublicScannerState {}

class PublicScannerInitial extends PublicScannerState {
  final int remainingTries;
  PublicScannerInitial(this.remainingTries);
}

class PublicScannerTryConsumed extends PublicScannerState {
  final int remainingTries;
  PublicScannerTryConsumed(this.remainingTries);
}

class PublicScannerLimitExceeded extends PublicScannerState {}

class PublicScannerCubit extends Cubit<PublicScannerState> {
  final ScannerLocalDataSource _localDataSource;

  PublicScannerCubit(this._localDataSource) : super(PublicScannerInitial(3)) {
    loadTries();
  }

  Future<void> loadTries() async {
    final tries = await _localDataSource.getRemainingTries();
    emit(PublicScannerInitial(tries));
  }

  Future<void> consumeTryAndScan() async {
    final currentTries = await _localDataSource.getRemainingTries();

    if (currentTries > 0) {
      final newTries = currentTries - 1;
      await _localDataSource.saveRemainingTries(newTries);

      if (newTries > 0) {
        emit(PublicScannerTryConsumed(newTries));
      } else {
        emit(PublicScannerLimitExceeded());
      }
    } else {
      emit(PublicScannerLimitExceeded());
    }
  }
}