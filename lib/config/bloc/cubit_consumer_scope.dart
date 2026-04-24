/*
 * @Author: Modacher Mahmud Rafi
 * @Date: 2026-04-25 02:21:22
 * @Email: work.rafi.mahmud@gmail.com
 */
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'safe_cubit.dart';

class CubitConsumerScope<T extends SafeCubit<S>, S> extends StatelessWidget {
  const CubitConsumerScope({required this.create, required this.builder, super.key, this.listener});
  final T Function() create;
  final void Function(BuildContext context, S state)? listener;
  final Widget Function(BuildContext context, T cubit, S state) builder;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<T>(
      create: (_) => create(),
      child: BlocConsumer<T, S>(
        listener: (context, state) {
          if (listener != null) listener!(context, state);
        },
        builder: (context, state) {
          final cubit = context.read<T>();
          return builder(context, cubit, state);
        },
      ),
    );
  }
}
