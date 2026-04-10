// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MealItemModel _$MealItemModelFromJson(Map<String, dynamic> json) {
  return _MealItemModel.fromJson(json);
}

/// @nodoc
mixin _$MealItemModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'food_name')
  String get foodName => throw _privateConstructorUsedError;
  @JsonKey(name: 'portion_grams')
  double get portionGrams => throw _privateConstructorUsedError;
  @JsonKey(name: 'portion_description')
  String? get portionDescription => throw _privateConstructorUsedError;
  double get calories => throw _privateConstructorUsedError;
  double get protein => throw _privateConstructorUsedError;
  double get carbohydrates => throw _privateConstructorUsedError;
  double get fat => throw _privateConstructorUsedError;
  double get fiber => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  @JsonKey(name: 'confidence_score')
  double? get confidenceScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;

  /// Serializes this MealItemModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MealItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealItemModelCopyWith<MealItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealItemModelCopyWith<$Res> {
  factory $MealItemModelCopyWith(
          MealItemModel value, $Res Function(MealItemModel) then) =
      _$MealItemModelCopyWithImpl<$Res, MealItemModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'food_name') String foodName,
      @JsonKey(name: 'portion_grams') double portionGrams,
      @JsonKey(name: 'portion_description') String? portionDescription,
      double calories,
      double protein,
      double carbohydrates,
      double fat,
      double fiber,
      String source,
      @JsonKey(name: 'confidence_score') double? confidenceScore,
      @JsonKey(name: 'created_at') String createdAt});
}

/// @nodoc
class _$MealItemModelCopyWithImpl<$Res, $Val extends MealItemModel>
    implements $MealItemModelCopyWith<$Res> {
  _$MealItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? foodName = null,
    Object? portionGrams = null,
    Object? portionDescription = freezed,
    Object? calories = null,
    Object? protein = null,
    Object? carbohydrates = null,
    Object? fat = null,
    Object? fiber = null,
    Object? source = null,
    Object? confidenceScore = freezed,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      foodName: null == foodName
          ? _value.foodName
          : foodName // ignore: cast_nullable_to_non_nullable
              as String,
      portionGrams: null == portionGrams
          ? _value.portionGrams
          : portionGrams // ignore: cast_nullable_to_non_nullable
              as double,
      portionDescription: freezed == portionDescription
          ? _value.portionDescription
          : portionDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      calories: null == calories
          ? _value.calories
          : calories // ignore: cast_nullable_to_non_nullable
              as double,
      protein: null == protein
          ? _value.protein
          : protein // ignore: cast_nullable_to_non_nullable
              as double,
      carbohydrates: null == carbohydrates
          ? _value.carbohydrates
          : carbohydrates // ignore: cast_nullable_to_non_nullable
              as double,
      fat: null == fat
          ? _value.fat
          : fat // ignore: cast_nullable_to_non_nullable
              as double,
      fiber: null == fiber
          ? _value.fiber
          : fiber // ignore: cast_nullable_to_non_nullable
              as double,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      confidenceScore: freezed == confidenceScore
          ? _value.confidenceScore
          : confidenceScore // ignore: cast_nullable_to_non_nullable
              as double?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MealItemModelImplCopyWith<$Res>
    implements $MealItemModelCopyWith<$Res> {
  factory _$$MealItemModelImplCopyWith(
          _$MealItemModelImpl value, $Res Function(_$MealItemModelImpl) then) =
      __$$MealItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'food_name') String foodName,
      @JsonKey(name: 'portion_grams') double portionGrams,
      @JsonKey(name: 'portion_description') String? portionDescription,
      double calories,
      double protein,
      double carbohydrates,
      double fat,
      double fiber,
      String source,
      @JsonKey(name: 'confidence_score') double? confidenceScore,
      @JsonKey(name: 'created_at') String createdAt});
}

/// @nodoc
class __$$MealItemModelImplCopyWithImpl<$Res>
    extends _$MealItemModelCopyWithImpl<$Res, _$MealItemModelImpl>
    implements _$$MealItemModelImplCopyWith<$Res> {
  __$$MealItemModelImplCopyWithImpl(
      _$MealItemModelImpl _value, $Res Function(_$MealItemModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MealItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? foodName = null,
    Object? portionGrams = null,
    Object? portionDescription = freezed,
    Object? calories = null,
    Object? protein = null,
    Object? carbohydrates = null,
    Object? fat = null,
    Object? fiber = null,
    Object? source = null,
    Object? confidenceScore = freezed,
    Object? createdAt = null,
  }) {
    return _then(_$MealItemModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      foodName: null == foodName
          ? _value.foodName
          : foodName // ignore: cast_nullable_to_non_nullable
              as String,
      portionGrams: null == portionGrams
          ? _value.portionGrams
          : portionGrams // ignore: cast_nullable_to_non_nullable
              as double,
      portionDescription: freezed == portionDescription
          ? _value.portionDescription
          : portionDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      calories: null == calories
          ? _value.calories
          : calories // ignore: cast_nullable_to_non_nullable
              as double,
      protein: null == protein
          ? _value.protein
          : protein // ignore: cast_nullable_to_non_nullable
              as double,
      carbohydrates: null == carbohydrates
          ? _value.carbohydrates
          : carbohydrates // ignore: cast_nullable_to_non_nullable
              as double,
      fat: null == fat
          ? _value.fat
          : fat // ignore: cast_nullable_to_non_nullable
              as double,
      fiber: null == fiber
          ? _value.fiber
          : fiber // ignore: cast_nullable_to_non_nullable
              as double,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      confidenceScore: freezed == confidenceScore
          ? _value.confidenceScore
          : confidenceScore // ignore: cast_nullable_to_non_nullable
              as double?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MealItemModelImpl implements _MealItemModel {
  const _$MealItemModelImpl(
      {required this.id,
      @JsonKey(name: 'food_name') required this.foodName,
      @JsonKey(name: 'portion_grams') required this.portionGrams,
      @JsonKey(name: 'portion_description') this.portionDescription,
      required this.calories,
      required this.protein,
      required this.carbohydrates,
      required this.fat,
      required this.fiber,
      required this.source,
      @JsonKey(name: 'confidence_score') this.confidenceScore,
      @JsonKey(name: 'created_at') required this.createdAt});

  factory _$MealItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MealItemModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'food_name')
  final String foodName;
  @override
  @JsonKey(name: 'portion_grams')
  final double portionGrams;
  @override
  @JsonKey(name: 'portion_description')
  final String? portionDescription;
  @override
  final double calories;
  @override
  final double protein;
  @override
  final double carbohydrates;
  @override
  final double fat;
  @override
  final double fiber;
  @override
  final String source;
  @override
  @JsonKey(name: 'confidence_score')
  final double? confidenceScore;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;

  @override
  String toString() {
    return 'MealItemModel(id: $id, foodName: $foodName, portionGrams: $portionGrams, portionDescription: $portionDescription, calories: $calories, protein: $protein, carbohydrates: $carbohydrates, fat: $fat, fiber: $fiber, source: $source, confidenceScore: $confidenceScore, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.foodName, foodName) ||
                other.foodName == foodName) &&
            (identical(other.portionGrams, portionGrams) ||
                other.portionGrams == portionGrams) &&
            (identical(other.portionDescription, portionDescription) ||
                other.portionDescription == portionDescription) &&
            (identical(other.calories, calories) ||
                other.calories == calories) &&
            (identical(other.protein, protein) || other.protein == protein) &&
            (identical(other.carbohydrates, carbohydrates) ||
                other.carbohydrates == carbohydrates) &&
            (identical(other.fat, fat) || other.fat == fat) &&
            (identical(other.fiber, fiber) || other.fiber == fiber) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.confidenceScore, confidenceScore) ||
                other.confidenceScore == confidenceScore) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      foodName,
      portionGrams,
      portionDescription,
      calories,
      protein,
      carbohydrates,
      fat,
      fiber,
      source,
      confidenceScore,
      createdAt);

  /// Create a copy of MealItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealItemModelImplCopyWith<_$MealItemModelImpl> get copyWith =>
      __$$MealItemModelImplCopyWithImpl<_$MealItemModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MealItemModelImplToJson(
      this,
    );
  }
}

abstract class _MealItemModel implements MealItemModel {
  const factory _MealItemModel(
      {required final String id,
      @JsonKey(name: 'food_name') required final String foodName,
      @JsonKey(name: 'portion_grams') required final double portionGrams,
      @JsonKey(name: 'portion_description') final String? portionDescription,
      required final double calories,
      required final double protein,
      required final double carbohydrates,
      required final double fat,
      required final double fiber,
      required final String source,
      @JsonKey(name: 'confidence_score') final double? confidenceScore,
      @JsonKey(name: 'created_at')
      required final String createdAt}) = _$MealItemModelImpl;

  factory _MealItemModel.fromJson(Map<String, dynamic> json) =
      _$MealItemModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'food_name')
  String get foodName;
  @override
  @JsonKey(name: 'portion_grams')
  double get portionGrams;
  @override
  @JsonKey(name: 'portion_description')
  String? get portionDescription;
  @override
  double get calories;
  @override
  double get protein;
  @override
  double get carbohydrates;
  @override
  double get fat;
  @override
  double get fiber;
  @override
  String get source;
  @override
  @JsonKey(name: 'confidence_score')
  double? get confidenceScore;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;

  /// Create a copy of MealItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealItemModelImplCopyWith<_$MealItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
