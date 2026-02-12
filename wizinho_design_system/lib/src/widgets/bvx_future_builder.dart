import 'package:flutter/material.dart';

/// ## BvxFutureBuilder
///
/// ### FutureBuilder customizado para reduzir o espaço e falicilat o consumo de Apis dentro da telas.
///
/// É um Widget customizado que vai facilitar o consumo de Futures dentro da tela.
///
/// Obrigatorio somente o onComplete e reduz os espaços dos switchs para cado estado da conexão
class BvxFutureBuilder<T> extends StatelessWidget {
  final Future<T> future;
  final T? initialData;
  final Function(BuildContext context, T? data) onComplete;
  final Function(BuildContext context)? onLoading;
  final Function(BuildContext context)? onActivate;
  final Function(BuildContext context)? onEmpty;
  final Function(BuildContext context, Object? onError)? onError;

  const BvxFutureBuilder(
      {super.key,
      required this.future,
      required this.onComplete,
      this.onError,
      this.onLoading,
      this.onActivate,
      this.initialData,
      this.onEmpty});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: future,
      initialData: initialData,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          if (onError != null) {
            return onError!(context, snapshot.error);
          }
        }

        switch (snapshot.connectionState) {
          case ConnectionState.none:
            return Container();

          case ConnectionState.active:
            if (onActivate != null) {
              return onActivate!(context);
            } else {
              return const Center(
                child: Text("Sua conexão está ativa"),
              );
            }

          case ConnectionState.waiting:
            if (onLoading != null) {
              return onLoading!(context);
            } else {
              return Container(
                color: Colors.white,
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }

          case ConnectionState.done:
            if (snapshot.hasData) {
              return onComplete(context, snapshot.data);
            } else {
              if (onEmpty != null) {
                return onEmpty!(context);
              } else {
                return const Center(
                  child: Text("Vazio"),
                );
              }
            }
        }
      },
    );
  }
}
