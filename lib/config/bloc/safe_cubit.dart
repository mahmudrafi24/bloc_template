/*
 * @Author: Modacher Mahmud Rafi
 * @Date: 2026-04-25 02:21:22
 * @Email: work.rafi.mahmud@gmail.com
 */
import 'package:core_kit/utils/app_log.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SafeCubit<State> extends Cubit<State> {
  SafeCubit(super.initialState);

  @override
  void emit(State state) {
    if (!isClosed) {
      super.emit(state);
    } else {
      AppLogger.warning('Cubit is closed, cannot emit state.', tag: 'Safe Cubit');
    }
  }
}
