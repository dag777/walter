// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signal_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SignalService)
final signalServiceProvider = SignalServiceProvider._();

final class SignalServiceProvider
    extends $NotifierProvider<SignalService, void> {
  SignalServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signalServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signalServiceHash();

  @$internal
  @override
  SignalService create() => SignalService();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$signalServiceHash() => r'5c90b31ffe6ef76dd0d9fbf8526f9a20ecd9a85b';

abstract class _$SignalService extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
