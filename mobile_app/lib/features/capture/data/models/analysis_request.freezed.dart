// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analysis_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AnalysisRequest _$AnalysisRequestFromJson(Map<String, dynamic> json) {
  return _AnalysisRequest.fromJson(json);
}

/// @nodoc
mixin _$AnalysisRequest {
  String get category => throw _privateConstructorUsedError;
  @JsonKey(name: 'meal_date')
  String get mealDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'meal_time')
  String get mealTime => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this AnalysisRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalysisRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalysisRequestCopyWith<AnalysisRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalysisRequestCopyWith<$Res> {
  factory $AnalysisRequestCopyWith(
          AnalysisRequest value, $Res Function(AnalysisRequest) then) =
      _$AnalysisRequestCopyWithImpl<$Res, AnalysisRequest>;
  @useResult
  $Res call(
      {String category,
      @JsonKey(name: 'meal_date') String mealDate,
      @JsonKey(name: 'meal_time') String mealTime,
      String? name,
      String? notes});
}

/// @nodoc
class _$AnalysisRequestCopyWithImpl<$Res, $Val extends AnalysisRequest>
    implements $AnalysisRequestCopyWith<$Res> {
  _$AnalysisRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalysisRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? mealDate = null,
    Object? mealTime = null,
    Object? name = freezed,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      mealDate: null == mealDate
          ? _value.mealDate
          : mealDate // ignore: cast_nullable_to_non_nullable
              as String,
      mealTime: null == mealTime
          ? _value.mealTime
          : mealTime // ignore: cast_nullable_to_non_nullable
              as String,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AnalysisRequestImplCopyWith<$Res>
    implements $AnalysisRequestCopyWith<$Res> {
  factory _$$AnalysisRequestImplCopyWith(_$AnalysisRequestImpl value,
          $Res Function(_$AnalysisRequestImpl) then) =
      __$$AnalysisRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String category,
      @JsonKey(name: 'meal_date') String mealDate,
      @JsonKey(name: 'meal_time') String mealTime,
      String? name,
      String? notes});
}

/// @nodoc
class __$$AnalysisRequestImplCopyWithImpl<$Res>
    extends _$AnalysisRequestCopyWithImpl<$Res, _$AnalysisRequestImpl>
    implements _$$AnalysisRequestImplCopyWith<$Res> {
  __$$AnalysisRequestImplCopyWithImpl(
      _$AnalysisRequestImpl _value, $Res Function(_$AnalysisRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of AnalysisRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? mealDate = null,
    Object? mealTime = null,
    Object? name = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$AnalysisRequestImpl(
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      mealDate: null == mealDate
          ? _value.mealDate
          : mealDate // ignore: cast_nullable_to_non_nullable
              as String,
      mealTime: null == mealTime
          ? _value.mealTime
          : mealTime // ignore: cast_nullable_to_non_nullable
              as String,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalysisRequestImpl implements _AnalysisRequest {
  const _$AnalysisRequestImpl(
      {required this.category,
      @JsonKey(name: 'meal_date') required this.mealDate,
      @JsonKey(name: 'meal_time') required this.mealTime,
      this.name,
      this.notes});

  factory _$AnalysisRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalysisRequestImplFromJson(json);

  @override
  final String category;
  @override
  @JsonKey(name: 'meal_date')
  final String mealDate;
  @override
  @JsonKey(name: 'meal_time')
  final String mealTime;
  @override
  final String? name;
  @override
  final String? notes;

  @override
  String toString() {
    return 'AnalysisRequest(category: $category, mealDate: $mealDate, mealTime: $mealTime, name: $name, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalysisRequestImpl &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.mealDate, mealDate) ||
                other.mealDate == mealDate) &&
            (identical(other.mealTime, mealTime) ||
                other.mealTime == mealTime) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, category, mealDate, mealTime, name, notes);

  /// Create a copy of AnalysisRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalysisRequestImplCopyWith<_$AnalysisRequestImpl> get copyWith =>
      __$$AnalysisRequestImplCopyWithImpl<_$AnalysisRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalysisRequestImplToJson(
      this,
    );
  }
}

abstract class _AnalysisRequest implements AnalysisRequest {
  const factory _AnalysisRequest(
      {required final String category,
      @JsonKey(name: 'meal_date') required final String mealDate,
      @JsonKey(name: 'meal_time') required final String mealTime,
      final String? name,
      final String? notes}) = _$AnalysisRequestImpl;

  factory _AnalysisRequest.fromJson(Map<String, dynamic> json) =
      _$AnalysisRequestImpl.fromJson;

  @override
  String get category;
  @override
  @JsonKey(name: 'meal_date')
  String get mealDate;
  @override
  @JsonKey(name: 'meal_time')
  String get mealTime;
  @override
  String? get name;
  @override
  String? get notes;

  /// Create a copy of AnalysisRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalysisRequestImplCopyWith<_$AnalysisRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
