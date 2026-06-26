// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interview_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InterviewService)
final interviewServiceProvider = InterviewServiceProvider._();

final class InterviewServiceProvider
    extends $NotifierProvider<InterviewService, void> {
  InterviewServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interviewServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$interviewServiceHash();

  @$internal
  @override
  InterviewService create() => InterviewService();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$interviewServiceHash() => r'526ff1b023392584a9bd0d43918d44bbc669cf5e';

abstract class _$InterviewService extends $Notifier<void> {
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
