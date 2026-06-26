// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Draft {

 String get id;@TimestampConverter() DateTime get createdAt; String get thesis; String get quote; List<String> get hooks;@JsonKey(name: 'x_draft') String get xDraft;@JsonKey(name: 'linkedin_draft') String get linkedinDraft;@JsonKey(name: 'alt_angles') List<String> get altAngles; String get pillar;@JsonKey(name: 'suggested_post_time') String get suggestedPostTime; String get status;// 'drafted' | 'edited' | 'published'
@JsonKey(name: 'published_link') String? get publishedLink; String get userId;
/// Create a copy of Draft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DraftCopyWith<Draft> get copyWith => _$DraftCopyWithImpl<Draft>(this as Draft, _$identity);

  /// Serializes this Draft to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Draft&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.thesis, thesis) || other.thesis == thesis)&&(identical(other.quote, quote) || other.quote == quote)&&const DeepCollectionEquality().equals(other.hooks, hooks)&&(identical(other.xDraft, xDraft) || other.xDraft == xDraft)&&(identical(other.linkedinDraft, linkedinDraft) || other.linkedinDraft == linkedinDraft)&&const DeepCollectionEquality().equals(other.altAngles, altAngles)&&(identical(other.pillar, pillar) || other.pillar == pillar)&&(identical(other.suggestedPostTime, suggestedPostTime) || other.suggestedPostTime == suggestedPostTime)&&(identical(other.status, status) || other.status == status)&&(identical(other.publishedLink, publishedLink) || other.publishedLink == publishedLink)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,thesis,quote,const DeepCollectionEquality().hash(hooks),xDraft,linkedinDraft,const DeepCollectionEquality().hash(altAngles),pillar,suggestedPostTime,status,publishedLink,userId);

@override
String toString() {
  return 'Draft(id: $id, createdAt: $createdAt, thesis: $thesis, quote: $quote, hooks: $hooks, xDraft: $xDraft, linkedinDraft: $linkedinDraft, altAngles: $altAngles, pillar: $pillar, suggestedPostTime: $suggestedPostTime, status: $status, publishedLink: $publishedLink, userId: $userId)';
}


}

/// @nodoc
abstract mixin class $DraftCopyWith<$Res>  {
  factory $DraftCopyWith(Draft value, $Res Function(Draft) _then) = _$DraftCopyWithImpl;
@useResult
$Res call({
 String id,@TimestampConverter() DateTime createdAt, String thesis, String quote, List<String> hooks,@JsonKey(name: 'x_draft') String xDraft,@JsonKey(name: 'linkedin_draft') String linkedinDraft,@JsonKey(name: 'alt_angles') List<String> altAngles, String pillar,@JsonKey(name: 'suggested_post_time') String suggestedPostTime, String status,@JsonKey(name: 'published_link') String? publishedLink, String userId
});




}
/// @nodoc
class _$DraftCopyWithImpl<$Res>
    implements $DraftCopyWith<$Res> {
  _$DraftCopyWithImpl(this._self, this._then);

  final Draft _self;
  final $Res Function(Draft) _then;

/// Create a copy of Draft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? thesis = null,Object? quote = null,Object? hooks = null,Object? xDraft = null,Object? linkedinDraft = null,Object? altAngles = null,Object? pillar = null,Object? suggestedPostTime = null,Object? status = null,Object? publishedLink = freezed,Object? userId = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,thesis: null == thesis ? _self.thesis : thesis // ignore: cast_nullable_to_non_nullable
as String,quote: null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as String,hooks: null == hooks ? _self.hooks : hooks // ignore: cast_nullable_to_non_nullable
as List<String>,xDraft: null == xDraft ? _self.xDraft : xDraft // ignore: cast_nullable_to_non_nullable
as String,linkedinDraft: null == linkedinDraft ? _self.linkedinDraft : linkedinDraft // ignore: cast_nullable_to_non_nullable
as String,altAngles: null == altAngles ? _self.altAngles : altAngles // ignore: cast_nullable_to_non_nullable
as List<String>,pillar: null == pillar ? _self.pillar : pillar // ignore: cast_nullable_to_non_nullable
as String,suggestedPostTime: null == suggestedPostTime ? _self.suggestedPostTime : suggestedPostTime // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,publishedLink: freezed == publishedLink ? _self.publishedLink : publishedLink // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Draft].
extension DraftPatterns on Draft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Draft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Draft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Draft value)  $default,){
final _that = this;
switch (_that) {
case _Draft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Draft value)?  $default,){
final _that = this;
switch (_that) {
case _Draft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @TimestampConverter()  DateTime createdAt,  String thesis,  String quote,  List<String> hooks, @JsonKey(name: 'x_draft')  String xDraft, @JsonKey(name: 'linkedin_draft')  String linkedinDraft, @JsonKey(name: 'alt_angles')  List<String> altAngles,  String pillar, @JsonKey(name: 'suggested_post_time')  String suggestedPostTime,  String status, @JsonKey(name: 'published_link')  String? publishedLink,  String userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Draft() when $default != null:
return $default(_that.id,_that.createdAt,_that.thesis,_that.quote,_that.hooks,_that.xDraft,_that.linkedinDraft,_that.altAngles,_that.pillar,_that.suggestedPostTime,_that.status,_that.publishedLink,_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @TimestampConverter()  DateTime createdAt,  String thesis,  String quote,  List<String> hooks, @JsonKey(name: 'x_draft')  String xDraft, @JsonKey(name: 'linkedin_draft')  String linkedinDraft, @JsonKey(name: 'alt_angles')  List<String> altAngles,  String pillar, @JsonKey(name: 'suggested_post_time')  String suggestedPostTime,  String status, @JsonKey(name: 'published_link')  String? publishedLink,  String userId)  $default,) {final _that = this;
switch (_that) {
case _Draft():
return $default(_that.id,_that.createdAt,_that.thesis,_that.quote,_that.hooks,_that.xDraft,_that.linkedinDraft,_that.altAngles,_that.pillar,_that.suggestedPostTime,_that.status,_that.publishedLink,_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @TimestampConverter()  DateTime createdAt,  String thesis,  String quote,  List<String> hooks, @JsonKey(name: 'x_draft')  String xDraft, @JsonKey(name: 'linkedin_draft')  String linkedinDraft, @JsonKey(name: 'alt_angles')  List<String> altAngles,  String pillar, @JsonKey(name: 'suggested_post_time')  String suggestedPostTime,  String status, @JsonKey(name: 'published_link')  String? publishedLink,  String userId)?  $default,) {final _that = this;
switch (_that) {
case _Draft() when $default != null:
return $default(_that.id,_that.createdAt,_that.thesis,_that.quote,_that.hooks,_that.xDraft,_that.linkedinDraft,_that.altAngles,_that.pillar,_that.suggestedPostTime,_that.status,_that.publishedLink,_that.userId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Draft implements Draft {
  const _Draft({required this.id, @TimestampConverter() required this.createdAt, required this.thesis, required this.quote, required final  List<String> hooks, @JsonKey(name: 'x_draft') required this.xDraft, @JsonKey(name: 'linkedin_draft') required this.linkedinDraft, @JsonKey(name: 'alt_angles') required final  List<String> altAngles, required this.pillar, @JsonKey(name: 'suggested_post_time') required this.suggestedPostTime, required this.status, @JsonKey(name: 'published_link') this.publishedLink, required this.userId}): _hooks = hooks,_altAngles = altAngles;
  factory _Draft.fromJson(Map<String, dynamic> json) => _$DraftFromJson(json);

@override final  String id;
@override@TimestampConverter() final  DateTime createdAt;
@override final  String thesis;
@override final  String quote;
 final  List<String> _hooks;
@override List<String> get hooks {
  if (_hooks is EqualUnmodifiableListView) return _hooks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hooks);
}

@override@JsonKey(name: 'x_draft') final  String xDraft;
@override@JsonKey(name: 'linkedin_draft') final  String linkedinDraft;
 final  List<String> _altAngles;
@override@JsonKey(name: 'alt_angles') List<String> get altAngles {
  if (_altAngles is EqualUnmodifiableListView) return _altAngles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_altAngles);
}

@override final  String pillar;
@override@JsonKey(name: 'suggested_post_time') final  String suggestedPostTime;
@override final  String status;
// 'drafted' | 'edited' | 'published'
@override@JsonKey(name: 'published_link') final  String? publishedLink;
@override final  String userId;

/// Create a copy of Draft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DraftCopyWith<_Draft> get copyWith => __$DraftCopyWithImpl<_Draft>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DraftToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Draft&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.thesis, thesis) || other.thesis == thesis)&&(identical(other.quote, quote) || other.quote == quote)&&const DeepCollectionEquality().equals(other._hooks, _hooks)&&(identical(other.xDraft, xDraft) || other.xDraft == xDraft)&&(identical(other.linkedinDraft, linkedinDraft) || other.linkedinDraft == linkedinDraft)&&const DeepCollectionEquality().equals(other._altAngles, _altAngles)&&(identical(other.pillar, pillar) || other.pillar == pillar)&&(identical(other.suggestedPostTime, suggestedPostTime) || other.suggestedPostTime == suggestedPostTime)&&(identical(other.status, status) || other.status == status)&&(identical(other.publishedLink, publishedLink) || other.publishedLink == publishedLink)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,thesis,quote,const DeepCollectionEquality().hash(_hooks),xDraft,linkedinDraft,const DeepCollectionEquality().hash(_altAngles),pillar,suggestedPostTime,status,publishedLink,userId);

@override
String toString() {
  return 'Draft(id: $id, createdAt: $createdAt, thesis: $thesis, quote: $quote, hooks: $hooks, xDraft: $xDraft, linkedinDraft: $linkedinDraft, altAngles: $altAngles, pillar: $pillar, suggestedPostTime: $suggestedPostTime, status: $status, publishedLink: $publishedLink, userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$DraftCopyWith<$Res> implements $DraftCopyWith<$Res> {
  factory _$DraftCopyWith(_Draft value, $Res Function(_Draft) _then) = __$DraftCopyWithImpl;
@override @useResult
$Res call({
 String id,@TimestampConverter() DateTime createdAt, String thesis, String quote, List<String> hooks,@JsonKey(name: 'x_draft') String xDraft,@JsonKey(name: 'linkedin_draft') String linkedinDraft,@JsonKey(name: 'alt_angles') List<String> altAngles, String pillar,@JsonKey(name: 'suggested_post_time') String suggestedPostTime, String status,@JsonKey(name: 'published_link') String? publishedLink, String userId
});




}
/// @nodoc
class __$DraftCopyWithImpl<$Res>
    implements _$DraftCopyWith<$Res> {
  __$DraftCopyWithImpl(this._self, this._then);

  final _Draft _self;
  final $Res Function(_Draft) _then;

/// Create a copy of Draft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? thesis = null,Object? quote = null,Object? hooks = null,Object? xDraft = null,Object? linkedinDraft = null,Object? altAngles = null,Object? pillar = null,Object? suggestedPostTime = null,Object? status = null,Object? publishedLink = freezed,Object? userId = null,}) {
  return _then(_Draft(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,thesis: null == thesis ? _self.thesis : thesis // ignore: cast_nullable_to_non_nullable
as String,quote: null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as String,hooks: null == hooks ? _self._hooks : hooks // ignore: cast_nullable_to_non_nullable
as List<String>,xDraft: null == xDraft ? _self.xDraft : xDraft // ignore: cast_nullable_to_non_nullable
as String,linkedinDraft: null == linkedinDraft ? _self.linkedinDraft : linkedinDraft // ignore: cast_nullable_to_non_nullable
as String,altAngles: null == altAngles ? _self._altAngles : altAngles // ignore: cast_nullable_to_non_nullable
as List<String>,pillar: null == pillar ? _self.pillar : pillar // ignore: cast_nullable_to_non_nullable
as String,suggestedPostTime: null == suggestedPostTime ? _self.suggestedPostTime : suggestedPostTime // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,publishedLink: freezed == publishedLink ? _self.publishedLink : publishedLink // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
