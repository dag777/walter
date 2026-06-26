// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Signal {

 String get id; String get type;// 'url' | 'text' | 'screenshot' | 'voice' | 'mixed'
 String? get source; String? get url;@JsonKey(name: 'raw_text') String? get rawText;@JsonKey(name: 'storage_paths') List<String>? get storagePaths;@JsonKey(name: 'ai_summary') String? get aiSummary;@JsonKey(name: 'ai_topics') List<String>? get aiTopics;@JsonKey(name: 'ai_relevance_score') double? get aiRelevanceScore;@TimestampConverter() DateTime get createdAt; String get status;// 'new' | 'used' | 'archived'
 String get userId;
/// Create a copy of Signal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignalCopyWith<Signal> get copyWith => _$SignalCopyWithImpl<Signal>(this as Signal, _$identity);

  /// Serializes this Signal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Signal&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.source, source) || other.source == source)&&(identical(other.url, url) || other.url == url)&&(identical(other.rawText, rawText) || other.rawText == rawText)&&const DeepCollectionEquality().equals(other.storagePaths, storagePaths)&&(identical(other.aiSummary, aiSummary) || other.aiSummary == aiSummary)&&const DeepCollectionEquality().equals(other.aiTopics, aiTopics)&&(identical(other.aiRelevanceScore, aiRelevanceScore) || other.aiRelevanceScore == aiRelevanceScore)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,source,url,rawText,const DeepCollectionEquality().hash(storagePaths),aiSummary,const DeepCollectionEquality().hash(aiTopics),aiRelevanceScore,createdAt,status,userId);

@override
String toString() {
  return 'Signal(id: $id, type: $type, source: $source, url: $url, rawText: $rawText, storagePaths: $storagePaths, aiSummary: $aiSummary, aiTopics: $aiTopics, aiRelevanceScore: $aiRelevanceScore, createdAt: $createdAt, status: $status, userId: $userId)';
}


}

/// @nodoc
abstract mixin class $SignalCopyWith<$Res>  {
  factory $SignalCopyWith(Signal value, $Res Function(Signal) _then) = _$SignalCopyWithImpl;
@useResult
$Res call({
 String id, String type, String? source, String? url,@JsonKey(name: 'raw_text') String? rawText,@JsonKey(name: 'storage_paths') List<String>? storagePaths,@JsonKey(name: 'ai_summary') String? aiSummary,@JsonKey(name: 'ai_topics') List<String>? aiTopics,@JsonKey(name: 'ai_relevance_score') double? aiRelevanceScore,@TimestampConverter() DateTime createdAt, String status, String userId
});




}
/// @nodoc
class _$SignalCopyWithImpl<$Res>
    implements $SignalCopyWith<$Res> {
  _$SignalCopyWithImpl(this._self, this._then);

  final Signal _self;
  final $Res Function(Signal) _then;

/// Create a copy of Signal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? source = freezed,Object? url = freezed,Object? rawText = freezed,Object? storagePaths = freezed,Object? aiSummary = freezed,Object? aiTopics = freezed,Object? aiRelevanceScore = freezed,Object? createdAt = null,Object? status = null,Object? userId = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,rawText: freezed == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String?,storagePaths: freezed == storagePaths ? _self.storagePaths : storagePaths // ignore: cast_nullable_to_non_nullable
as List<String>?,aiSummary: freezed == aiSummary ? _self.aiSummary : aiSummary // ignore: cast_nullable_to_non_nullable
as String?,aiTopics: freezed == aiTopics ? _self.aiTopics : aiTopics // ignore: cast_nullable_to_non_nullable
as List<String>?,aiRelevanceScore: freezed == aiRelevanceScore ? _self.aiRelevanceScore : aiRelevanceScore // ignore: cast_nullable_to_non_nullable
as double?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Signal].
extension SignalPatterns on Signal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Signal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Signal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Signal value)  $default,){
final _that = this;
switch (_that) {
case _Signal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Signal value)?  $default,){
final _that = this;
switch (_that) {
case _Signal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  String? source,  String? url, @JsonKey(name: 'raw_text')  String? rawText, @JsonKey(name: 'storage_paths')  List<String>? storagePaths, @JsonKey(name: 'ai_summary')  String? aiSummary, @JsonKey(name: 'ai_topics')  List<String>? aiTopics, @JsonKey(name: 'ai_relevance_score')  double? aiRelevanceScore, @TimestampConverter()  DateTime createdAt,  String status,  String userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Signal() when $default != null:
return $default(_that.id,_that.type,_that.source,_that.url,_that.rawText,_that.storagePaths,_that.aiSummary,_that.aiTopics,_that.aiRelevanceScore,_that.createdAt,_that.status,_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  String? source,  String? url, @JsonKey(name: 'raw_text')  String? rawText, @JsonKey(name: 'storage_paths')  List<String>? storagePaths, @JsonKey(name: 'ai_summary')  String? aiSummary, @JsonKey(name: 'ai_topics')  List<String>? aiTopics, @JsonKey(name: 'ai_relevance_score')  double? aiRelevanceScore, @TimestampConverter()  DateTime createdAt,  String status,  String userId)  $default,) {final _that = this;
switch (_that) {
case _Signal():
return $default(_that.id,_that.type,_that.source,_that.url,_that.rawText,_that.storagePaths,_that.aiSummary,_that.aiTopics,_that.aiRelevanceScore,_that.createdAt,_that.status,_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  String? source,  String? url, @JsonKey(name: 'raw_text')  String? rawText, @JsonKey(name: 'storage_paths')  List<String>? storagePaths, @JsonKey(name: 'ai_summary')  String? aiSummary, @JsonKey(name: 'ai_topics')  List<String>? aiTopics, @JsonKey(name: 'ai_relevance_score')  double? aiRelevanceScore, @TimestampConverter()  DateTime createdAt,  String status,  String userId)?  $default,) {final _that = this;
switch (_that) {
case _Signal() when $default != null:
return $default(_that.id,_that.type,_that.source,_that.url,_that.rawText,_that.storagePaths,_that.aiSummary,_that.aiTopics,_that.aiRelevanceScore,_that.createdAt,_that.status,_that.userId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Signal implements Signal {
  const _Signal({required this.id, required this.type, this.source, this.url, @JsonKey(name: 'raw_text') this.rawText, @JsonKey(name: 'storage_paths') final  List<String>? storagePaths, @JsonKey(name: 'ai_summary') this.aiSummary, @JsonKey(name: 'ai_topics') final  List<String>? aiTopics, @JsonKey(name: 'ai_relevance_score') this.aiRelevanceScore, @TimestampConverter() required this.createdAt, required this.status, required this.userId}): _storagePaths = storagePaths,_aiTopics = aiTopics;
  factory _Signal.fromJson(Map<String, dynamic> json) => _$SignalFromJson(json);

@override final  String id;
@override final  String type;
// 'url' | 'text' | 'screenshot' | 'voice' | 'mixed'
@override final  String? source;
@override final  String? url;
@override@JsonKey(name: 'raw_text') final  String? rawText;
 final  List<String>? _storagePaths;
@override@JsonKey(name: 'storage_paths') List<String>? get storagePaths {
  final value = _storagePaths;
  if (value == null) return null;
  if (_storagePaths is EqualUnmodifiableListView) return _storagePaths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'ai_summary') final  String? aiSummary;
 final  List<String>? _aiTopics;
@override@JsonKey(name: 'ai_topics') List<String>? get aiTopics {
  final value = _aiTopics;
  if (value == null) return null;
  if (_aiTopics is EqualUnmodifiableListView) return _aiTopics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'ai_relevance_score') final  double? aiRelevanceScore;
@override@TimestampConverter() final  DateTime createdAt;
@override final  String status;
// 'new' | 'used' | 'archived'
@override final  String userId;

/// Create a copy of Signal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignalCopyWith<_Signal> get copyWith => __$SignalCopyWithImpl<_Signal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Signal&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.source, source) || other.source == source)&&(identical(other.url, url) || other.url == url)&&(identical(other.rawText, rawText) || other.rawText == rawText)&&const DeepCollectionEquality().equals(other._storagePaths, _storagePaths)&&(identical(other.aiSummary, aiSummary) || other.aiSummary == aiSummary)&&const DeepCollectionEquality().equals(other._aiTopics, _aiTopics)&&(identical(other.aiRelevanceScore, aiRelevanceScore) || other.aiRelevanceScore == aiRelevanceScore)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,source,url,rawText,const DeepCollectionEquality().hash(_storagePaths),aiSummary,const DeepCollectionEquality().hash(_aiTopics),aiRelevanceScore,createdAt,status,userId);

@override
String toString() {
  return 'Signal(id: $id, type: $type, source: $source, url: $url, rawText: $rawText, storagePaths: $storagePaths, aiSummary: $aiSummary, aiTopics: $aiTopics, aiRelevanceScore: $aiRelevanceScore, createdAt: $createdAt, status: $status, userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$SignalCopyWith<$Res> implements $SignalCopyWith<$Res> {
  factory _$SignalCopyWith(_Signal value, $Res Function(_Signal) _then) = __$SignalCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, String? source, String? url,@JsonKey(name: 'raw_text') String? rawText,@JsonKey(name: 'storage_paths') List<String>? storagePaths,@JsonKey(name: 'ai_summary') String? aiSummary,@JsonKey(name: 'ai_topics') List<String>? aiTopics,@JsonKey(name: 'ai_relevance_score') double? aiRelevanceScore,@TimestampConverter() DateTime createdAt, String status, String userId
});




}
/// @nodoc
class __$SignalCopyWithImpl<$Res>
    implements _$SignalCopyWith<$Res> {
  __$SignalCopyWithImpl(this._self, this._then);

  final _Signal _self;
  final $Res Function(_Signal) _then;

/// Create a copy of Signal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? source = freezed,Object? url = freezed,Object? rawText = freezed,Object? storagePaths = freezed,Object? aiSummary = freezed,Object? aiTopics = freezed,Object? aiRelevanceScore = freezed,Object? createdAt = null,Object? status = null,Object? userId = null,}) {
  return _then(_Signal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,rawText: freezed == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String?,storagePaths: freezed == storagePaths ? _self._storagePaths : storagePaths // ignore: cast_nullable_to_non_nullable
as List<String>?,aiSummary: freezed == aiSummary ? _self.aiSummary : aiSummary // ignore: cast_nullable_to_non_nullable
as String?,aiTopics: freezed == aiTopics ? _self._aiTopics : aiTopics // ignore: cast_nullable_to_non_nullable
as List<String>?,aiRelevanceScore: freezed == aiRelevanceScore ? _self.aiRelevanceScore : aiRelevanceScore // ignore: cast_nullable_to_non_nullable
as double?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
