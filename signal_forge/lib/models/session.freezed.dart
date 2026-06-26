// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Session {

 String get id;@TimestampConverter() DateTime get createdAt;@JsonKey(name: 'topic_focus') String get topicFocus;@JsonKey(name: 'primary_question') String get primaryQuestion;@JsonKey(name: 'followup_question') String? get followupQuestion;@JsonKey(name: 'question_audio_path') String? get questionAudioPath;@JsonKey(name: 'answer_audio_path') String? get answerAudioPath; String? get transcript;@JsonKey(name: 'linked_signal_ids') List<String> get linkedSignalIds;@JsonKey(name: 'outputs_draft_id') String? get outputsDraftId; String get userId;
/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionCopyWith<Session> get copyWith => _$SessionCopyWithImpl<Session>(this as Session, _$identity);

  /// Serializes this Session to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Session&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.topicFocus, topicFocus) || other.topicFocus == topicFocus)&&(identical(other.primaryQuestion, primaryQuestion) || other.primaryQuestion == primaryQuestion)&&(identical(other.followupQuestion, followupQuestion) || other.followupQuestion == followupQuestion)&&(identical(other.questionAudioPath, questionAudioPath) || other.questionAudioPath == questionAudioPath)&&(identical(other.answerAudioPath, answerAudioPath) || other.answerAudioPath == answerAudioPath)&&(identical(other.transcript, transcript) || other.transcript == transcript)&&const DeepCollectionEquality().equals(other.linkedSignalIds, linkedSignalIds)&&(identical(other.outputsDraftId, outputsDraftId) || other.outputsDraftId == outputsDraftId)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,topicFocus,primaryQuestion,followupQuestion,questionAudioPath,answerAudioPath,transcript,const DeepCollectionEquality().hash(linkedSignalIds),outputsDraftId,userId);

@override
String toString() {
  return 'Session(id: $id, createdAt: $createdAt, topicFocus: $topicFocus, primaryQuestion: $primaryQuestion, followupQuestion: $followupQuestion, questionAudioPath: $questionAudioPath, answerAudioPath: $answerAudioPath, transcript: $transcript, linkedSignalIds: $linkedSignalIds, outputsDraftId: $outputsDraftId, userId: $userId)';
}


}

/// @nodoc
abstract mixin class $SessionCopyWith<$Res>  {
  factory $SessionCopyWith(Session value, $Res Function(Session) _then) = _$SessionCopyWithImpl;
@useResult
$Res call({
 String id,@TimestampConverter() DateTime createdAt,@JsonKey(name: 'topic_focus') String topicFocus,@JsonKey(name: 'primary_question') String primaryQuestion,@JsonKey(name: 'followup_question') String? followupQuestion,@JsonKey(name: 'question_audio_path') String? questionAudioPath,@JsonKey(name: 'answer_audio_path') String? answerAudioPath, String? transcript,@JsonKey(name: 'linked_signal_ids') List<String> linkedSignalIds,@JsonKey(name: 'outputs_draft_id') String? outputsDraftId, String userId
});




}
/// @nodoc
class _$SessionCopyWithImpl<$Res>
    implements $SessionCopyWith<$Res> {
  _$SessionCopyWithImpl(this._self, this._then);

  final Session _self;
  final $Res Function(Session) _then;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? topicFocus = null,Object? primaryQuestion = null,Object? followupQuestion = freezed,Object? questionAudioPath = freezed,Object? answerAudioPath = freezed,Object? transcript = freezed,Object? linkedSignalIds = null,Object? outputsDraftId = freezed,Object? userId = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,topicFocus: null == topicFocus ? _self.topicFocus : topicFocus // ignore: cast_nullable_to_non_nullable
as String,primaryQuestion: null == primaryQuestion ? _self.primaryQuestion : primaryQuestion // ignore: cast_nullable_to_non_nullable
as String,followupQuestion: freezed == followupQuestion ? _self.followupQuestion : followupQuestion // ignore: cast_nullable_to_non_nullable
as String?,questionAudioPath: freezed == questionAudioPath ? _self.questionAudioPath : questionAudioPath // ignore: cast_nullable_to_non_nullable
as String?,answerAudioPath: freezed == answerAudioPath ? _self.answerAudioPath : answerAudioPath // ignore: cast_nullable_to_non_nullable
as String?,transcript: freezed == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as String?,linkedSignalIds: null == linkedSignalIds ? _self.linkedSignalIds : linkedSignalIds // ignore: cast_nullable_to_non_nullable
as List<String>,outputsDraftId: freezed == outputsDraftId ? _self.outputsDraftId : outputsDraftId // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Session].
extension SessionPatterns on Session {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Session value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Session() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Session value)  $default,){
final _that = this;
switch (_that) {
case _Session():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Session value)?  $default,){
final _that = this;
switch (_that) {
case _Session() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @TimestampConverter()  DateTime createdAt, @JsonKey(name: 'topic_focus')  String topicFocus, @JsonKey(name: 'primary_question')  String primaryQuestion, @JsonKey(name: 'followup_question')  String? followupQuestion, @JsonKey(name: 'question_audio_path')  String? questionAudioPath, @JsonKey(name: 'answer_audio_path')  String? answerAudioPath,  String? transcript, @JsonKey(name: 'linked_signal_ids')  List<String> linkedSignalIds, @JsonKey(name: 'outputs_draft_id')  String? outputsDraftId,  String userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Session() when $default != null:
return $default(_that.id,_that.createdAt,_that.topicFocus,_that.primaryQuestion,_that.followupQuestion,_that.questionAudioPath,_that.answerAudioPath,_that.transcript,_that.linkedSignalIds,_that.outputsDraftId,_that.userId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @TimestampConverter()  DateTime createdAt, @JsonKey(name: 'topic_focus')  String topicFocus, @JsonKey(name: 'primary_question')  String primaryQuestion, @JsonKey(name: 'followup_question')  String? followupQuestion, @JsonKey(name: 'question_audio_path')  String? questionAudioPath, @JsonKey(name: 'answer_audio_path')  String? answerAudioPath,  String? transcript, @JsonKey(name: 'linked_signal_ids')  List<String> linkedSignalIds, @JsonKey(name: 'outputs_draft_id')  String? outputsDraftId,  String userId)  $default,) {final _that = this;
switch (_that) {
case _Session():
return $default(_that.id,_that.createdAt,_that.topicFocus,_that.primaryQuestion,_that.followupQuestion,_that.questionAudioPath,_that.answerAudioPath,_that.transcript,_that.linkedSignalIds,_that.outputsDraftId,_that.userId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @TimestampConverter()  DateTime createdAt, @JsonKey(name: 'topic_focus')  String topicFocus, @JsonKey(name: 'primary_question')  String primaryQuestion, @JsonKey(name: 'followup_question')  String? followupQuestion, @JsonKey(name: 'question_audio_path')  String? questionAudioPath, @JsonKey(name: 'answer_audio_path')  String? answerAudioPath,  String? transcript, @JsonKey(name: 'linked_signal_ids')  List<String> linkedSignalIds, @JsonKey(name: 'outputs_draft_id')  String? outputsDraftId,  String userId)?  $default,) {final _that = this;
switch (_that) {
case _Session() when $default != null:
return $default(_that.id,_that.createdAt,_that.topicFocus,_that.primaryQuestion,_that.followupQuestion,_that.questionAudioPath,_that.answerAudioPath,_that.transcript,_that.linkedSignalIds,_that.outputsDraftId,_that.userId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Session implements Session {
  const _Session({required this.id, @TimestampConverter() required this.createdAt, @JsonKey(name: 'topic_focus') required this.topicFocus, @JsonKey(name: 'primary_question') required this.primaryQuestion, @JsonKey(name: 'followup_question') this.followupQuestion, @JsonKey(name: 'question_audio_path') this.questionAudioPath, @JsonKey(name: 'answer_audio_path') this.answerAudioPath, this.transcript, @JsonKey(name: 'linked_signal_ids') required final  List<String> linkedSignalIds, @JsonKey(name: 'outputs_draft_id') this.outputsDraftId, required this.userId}): _linkedSignalIds = linkedSignalIds;
  factory _Session.fromJson(Map<String, dynamic> json) => _$SessionFromJson(json);

@override final  String id;
@override@TimestampConverter() final  DateTime createdAt;
@override@JsonKey(name: 'topic_focus') final  String topicFocus;
@override@JsonKey(name: 'primary_question') final  String primaryQuestion;
@override@JsonKey(name: 'followup_question') final  String? followupQuestion;
@override@JsonKey(name: 'question_audio_path') final  String? questionAudioPath;
@override@JsonKey(name: 'answer_audio_path') final  String? answerAudioPath;
@override final  String? transcript;
 final  List<String> _linkedSignalIds;
@override@JsonKey(name: 'linked_signal_ids') List<String> get linkedSignalIds {
  if (_linkedSignalIds is EqualUnmodifiableListView) return _linkedSignalIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_linkedSignalIds);
}

@override@JsonKey(name: 'outputs_draft_id') final  String? outputsDraftId;
@override final  String userId;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionCopyWith<_Session> get copyWith => __$SessionCopyWithImpl<_Session>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Session&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.topicFocus, topicFocus) || other.topicFocus == topicFocus)&&(identical(other.primaryQuestion, primaryQuestion) || other.primaryQuestion == primaryQuestion)&&(identical(other.followupQuestion, followupQuestion) || other.followupQuestion == followupQuestion)&&(identical(other.questionAudioPath, questionAudioPath) || other.questionAudioPath == questionAudioPath)&&(identical(other.answerAudioPath, answerAudioPath) || other.answerAudioPath == answerAudioPath)&&(identical(other.transcript, transcript) || other.transcript == transcript)&&const DeepCollectionEquality().equals(other._linkedSignalIds, _linkedSignalIds)&&(identical(other.outputsDraftId, outputsDraftId) || other.outputsDraftId == outputsDraftId)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,topicFocus,primaryQuestion,followupQuestion,questionAudioPath,answerAudioPath,transcript,const DeepCollectionEquality().hash(_linkedSignalIds),outputsDraftId,userId);

@override
String toString() {
  return 'Session(id: $id, createdAt: $createdAt, topicFocus: $topicFocus, primaryQuestion: $primaryQuestion, followupQuestion: $followupQuestion, questionAudioPath: $questionAudioPath, answerAudioPath: $answerAudioPath, transcript: $transcript, linkedSignalIds: $linkedSignalIds, outputsDraftId: $outputsDraftId, userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$SessionCopyWith<$Res> implements $SessionCopyWith<$Res> {
  factory _$SessionCopyWith(_Session value, $Res Function(_Session) _then) = __$SessionCopyWithImpl;
@override @useResult
$Res call({
 String id,@TimestampConverter() DateTime createdAt,@JsonKey(name: 'topic_focus') String topicFocus,@JsonKey(name: 'primary_question') String primaryQuestion,@JsonKey(name: 'followup_question') String? followupQuestion,@JsonKey(name: 'question_audio_path') String? questionAudioPath,@JsonKey(name: 'answer_audio_path') String? answerAudioPath, String? transcript,@JsonKey(name: 'linked_signal_ids') List<String> linkedSignalIds,@JsonKey(name: 'outputs_draft_id') String? outputsDraftId, String userId
});




}
/// @nodoc
class __$SessionCopyWithImpl<$Res>
    implements _$SessionCopyWith<$Res> {
  __$SessionCopyWithImpl(this._self, this._then);

  final _Session _self;
  final $Res Function(_Session) _then;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? topicFocus = null,Object? primaryQuestion = null,Object? followupQuestion = freezed,Object? questionAudioPath = freezed,Object? answerAudioPath = freezed,Object? transcript = freezed,Object? linkedSignalIds = null,Object? outputsDraftId = freezed,Object? userId = null,}) {
  return _then(_Session(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,topicFocus: null == topicFocus ? _self.topicFocus : topicFocus // ignore: cast_nullable_to_non_nullable
as String,primaryQuestion: null == primaryQuestion ? _self.primaryQuestion : primaryQuestion // ignore: cast_nullable_to_non_nullable
as String,followupQuestion: freezed == followupQuestion ? _self.followupQuestion : followupQuestion // ignore: cast_nullable_to_non_nullable
as String?,questionAudioPath: freezed == questionAudioPath ? _self.questionAudioPath : questionAudioPath // ignore: cast_nullable_to_non_nullable
as String?,answerAudioPath: freezed == answerAudioPath ? _self.answerAudioPath : answerAudioPath // ignore: cast_nullable_to_non_nullable
as String?,transcript: freezed == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as String?,linkedSignalIds: null == linkedSignalIds ? _self._linkedSignalIds : linkedSignalIds // ignore: cast_nullable_to_non_nullable
as List<String>,outputsDraftId: freezed == outputsDraftId ? _self.outputsDraftId : outputsDraftId // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
