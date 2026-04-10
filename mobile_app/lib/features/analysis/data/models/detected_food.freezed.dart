// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detected_food.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DetectedFood _$DetectedFoodFromJson(Map<String, dynamic> json) {
  return _DetectedFood.fromJson(json);
}

/// @nodoc
mixin _$DetectedFood {
  @JsonKey(name: 'food_name')
  String get foodName => throw _privateConstructorUsedError;
  @JsonKey(name: 'food_name_normalized')
  String get foodNameNormalized => throw _privateConstructorUsedError;
  @JsonKey(name: 'portion_grams')
  double get portionGrams => throw _privateConstructorUsedError;
  @JsonKey(name: 'portion_description')
  String? get portionDescription => throw _privateConstructorUsedError;
  double get calories => throw _privateConstructorUsedError;
  double get protein => throw _privateConstructorUsedError;
  double get carbohydrates => throw _privateConstructorUsedError;
  double get fat => throw _privateConstructorUsedError;
  double get fiber => throw _privateConstructorUsedError;
  @JsonKey(name: 'calories_per_100g')
  double get caloriesPer100g => throw _privateConstructorUsedError;
  @JsonKey(name: 'protein_per_100g')
  double get proteinPer100g => throw _privateConstructorUsedError;
  @JsonKey(name: 'carbohydrates_per_100g')
  double get carbohydratesPer100g => throw _privateConstructorUsedError;
  @JsonKey(name: 'fat_per_100g')
  double get fatPer100g => throw _privateConstructorUsedError;
  @JsonKey(name: 'fiber_per_100g')
  double get fiberPer100g => throw _privateConstructorUsedError;
  @JsonKey(name: 'confidence_score')
  double get confidenceScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'bounding_box')
  Map<String, dynamic>? get boundingBox => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this DetectedFood to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DetectedFood
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DetectedFoodCopyWith<DetectedFood> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DetectedFoodCopyWith<$Res> {
  factory $DetectedFoodCopyWith(
          DetectedFood value, $Res Function(DetectedFood) then) =
      _$DetectedFoodCopyWithImpl<$Res, DetectedFood>;
  @useResult
  $Res call(
      {@JsonKey(name: 'food_name') String foodName,
      @JsonKey(name: 'food_name_normalized') String foodNameNormalized,
      @JsonKey(name: 'portion_grams') double portionGrams,
      @JsonKey(name: 'portion_description') String? portionDescription,
      double calories,
      double protein,
      double carbohydrates,
      double fat,
      double fiber,
      @JsonKey(name: 'calories_per_100g') double caloriesPer100g,
      @JsonKey(name: 'protein_per_100g') double proteinPer100g,
      @JsonKey(name: 'carbohydrates_per_100g') double carbohydratesPer100g,
      @JsonKey(name: 'fat_per_100g') double fatPer100g,
      @JsonKey(name: 'fiber_per_100g') double fiberPer100g,
      @JsonKey(name: 'confidence_score') double confidenceScore,
      @JsonKey(name: 'bounding_box') Map<String, dynamic>? boundingBox,
      Map<String, dynamic>? metadata});
}

/// @nodoc
class _$DetectedFoodCopyWithImpl<$Res, $Val extends DetectedFood>
    implements $DetectedFoodCopyWith<$Res> {
  _$DetectedFoodCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DetectedFood
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? foodName = null,
    Object? foodNameNormalized = null,
    Object? portionGrams = null,
    Object? portionDescription = freezed,
    Object? calories = null,
    Object? protein = null,
    Object? carbohydrates = null,
    Object? fat = null,
    Object? fiber = null,
    Object? caloriesPer100g = null,
    Object? proteinPer100g = null,
    Object? carbohydratesPer100g = null,
    Object? fatPer100g = null,
    Object? fiberPer100g = null,
    Object? confidenceScore = null,
    Object? boundingBox = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_value.copyWith(
      foodName: null == foodName
          ? _value.foodName
          : foodName // ignore: cast_nullable_to_non_nullable
              as String,
      foodNameNormalized: null == foodNameNormalized
          ? _value.foodNameNormalized
          : foodNameNormalized // ignore: cast_nullable_to_non_nullable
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
      caloriesPer100g: null == caloriesPer100g
          ? _value.caloriesPer100g
          : caloriesPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      proteinPer100g: null == proteinPer100g
          ? _value.proteinPer100g
          : proteinPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      carbohydratesPer100g: null == carbohydratesPer100g
          ? _value.carbohydratesPer100g
          : carbohydratesPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      fatPer100g: null == fatPer100g
          ? _value.fatPer100g
          : fatPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      fiberPer100g: null == fiberPer100g
          ? _value.fiberPer100g
          : fiberPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      confidenceScore: null == confidenceScore
          ? _value.confidenceScore
          : confidenceScore // ignore: cast_nullable_to_non_nullable
              as double,
      boundingBox: freezed == boundingBox
          ? _value.boundingBox
          : boundingBox // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DetectedFoodImplCopyWith<$Res>
    implements $DetectedFoodCopyWith<$Res> {
  factory _$$DetectedFoodImplCopyWith(
          _$DetectedFoodImpl value, $Res Function(_$DetectedFoodImpl) then) =
      __$$DetectedFoodImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'food_name') String foodName,
      @JsonKey(name: 'food_name_normalized') String foodNameNormalized,
      @JsonKey(name: 'portion_grams') double portionGrams,
      @JsonKey(name: 'portion_description') String? portionDescription,
      double calories,
      double protein,
      double carbohydrates,
      double fat,
      double fiber,
      @JsonKey(name: 'calories_per_100g') double caloriesPer100g,
      @JsonKey(name: 'protein_per_100g') double proteinPer100g,
      @JsonKey(name: 'carbohydrates_per_100g') double carbohydratesPer100g,
      @JsonKey(name: 'fat_per_100g') double fatPer100g,
      @JsonKey(name: 'fiber_per_100g') double fiberPer100g,
      @JsonKey(name: 'confidence_score') double confidenceScore,
      @JsonKey(name: 'bounding_box') Map<String, dynamic>? boundingBox,
      Map<String, dynamic>? metadata});
}

/// @nodoc
class __$$DetectedFoodImplCopyWithImpl<$Res>
    extends _$DetectedFoodCopyWithImpl<$Res, _$DetectedFoodImpl>
    implements _$$DetectedFoodImplCopyWith<$Res> {
  __$$DetectedFoodImplCopyWithImpl(
      _$DetectedFoodImpl _value, $Res Function(_$DetectedFoodImpl) _then)
      : super(_value, _then);

  /// Create a copy of DetectedFood
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? foodName = null,
    Object? foodNameNormalized = null,
    Object? portionGrams = null,
    Object? portionDescription = freezed,
    Object? calories = null,
    Object? protein = null,
    Object? carbohydrates = null,
    Object? fat = null,
    Object? fiber = null,
    Object? caloriesPer100g = null,
    Object? proteinPer100g = null,
    Object? carbohydratesPer100g = null,
    Object? fatPer100g = null,
    Object? fiberPer100g = null,
    Object? confidenceScore = null,
    Object? boundingBox = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_$DetectedFoodImpl(
      foodName: null == foodName
          ? _value.foodName
          : foodName // ignore: cast_nullable_to_non_nullable
              as String,
      foodNameNormalized: null == foodNameNormalized
          ? _value.foodNameNormalized
          : foodNameNormalized // ignore: cast_nullable_to_non_nullable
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
      caloriesPer100g: null == caloriesPer100g
          ? _value.caloriesPer100g
          : caloriesPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      proteinPer100g: null == proteinPer100g
          ? _value.proteinPer100g
          : proteinPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      carbohydratesPer100g: null == carbohydratesPer100g
          ? _value.carbohydratesPer100g
          : carbohydratesPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      fatPer100g: null == fatPer100g
          ? _value.fatPer100g
          : fatPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      fiberPer100g: null == fiberPer100g
          ? _value.fiberPer100g
          : fiberPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      confidenceScore: null == confidenceScore
          ? _value.confidenceScore
          : confidenceScore // ignore: cast_nullable_to_non_nullable
              as double,
      boundingBox: freezed == boundingBox
          ? _value._boundingBox
          : boundingBox // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      metadata: freezed == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DetectedFoodImpl implements _DetectedFood {
  const _$DetectedFoodImpl(
      {@JsonKey(name: 'food_name') required this.foodName,
      @JsonKey(name: 'food_name_normalized') required this.foodNameNormalized,
      @JsonKey(name: 'portion_grams') required this.portionGrams,
      @JsonKey(name: 'portion_description') this.portionDescription,
      required this.calories,
      required this.protein,
      required this.carbohydrates,
      required this.fat,
      required this.fiber,
      @JsonKey(name: 'calories_per_100g') required this.caloriesPer100g,
      @JsonKey(name: 'protein_per_100g') required this.proteinPer100g,
      @JsonKey(name: 'carbohydrates_per_100g')
      required this.carbohydratesPer100g,
      @JsonKey(name: 'fat_per_100g') required this.fatPer100g,
      @JsonKey(name: 'fiber_per_100g') required this.fiberPer100g,
      @JsonKey(name: 'confidence_score') required this.confidenceScore,
      @JsonKey(name: 'bounding_box') final Map<String, dynamic>? boundingBox,
      final Map<String, dynamic>? metadata})
      : _boundingBox = boundingBox,
        _metadata = metadata;

  factory _$DetectedFoodImpl.fromJson(Map<String, dynamic> json) =>
      _$$DetectedFoodImplFromJson(json);

  @override
  @JsonKey(name: 'food_name')
  final String foodName;
  @override
  @JsonKey(name: 'food_name_normalized')
  final String foodNameNormalized;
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
  @JsonKey(name: 'calories_per_100g')
  final double caloriesPer100g;
  @override
  @JsonKey(name: 'protein_per_100g')
  final double proteinPer100g;
  @override
  @JsonKey(name: 'carbohydrates_per_100g')
  final double carbohydratesPer100g;
  @override
  @JsonKey(name: 'fat_per_100g')
  final double fatPer100g;
  @override
  @JsonKey(name: 'fiber_per_100g')
  final double fiberPer100g;
  @override
  @JsonKey(name: 'confidence_score')
  final double confidenceScore;
  final Map<String, dynamic>? _boundingBox;
  @override
  @JsonKey(name: 'bounding_box')
  Map<String, dynamic>? get boundingBox {
    final value = _boundingBox;
    if (value == null) return null;
    if (_boundingBox is EqualUnmodifiableMapView) return _boundingBox;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'DetectedFood(foodName: $foodName, foodNameNormalized: $foodNameNormalized, portionGrams: $portionGrams, portionDescription: $portionDescription, calories: $calories, protein: $protein, carbohydrates: $carbohydrates, fat: $fat, fiber: $fiber, caloriesPer100g: $caloriesPer100g, proteinPer100g: $proteinPer100g, carbohydratesPer100g: $carbohydratesPer100g, fatPer100g: $fatPer100g, fiberPer100g: $fiberPer100g, confidenceScore: $confidenceScore, boundingBox: $boundingBox, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DetectedFoodImpl &&
            (identical(other.foodName, foodName) ||
                other.foodName == foodName) &&
            (identical(other.foodNameNormalized, foodNameNormalized) ||
                other.foodNameNormalized == foodNameNormalized) &&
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
            (identical(other.caloriesPer100g, caloriesPer100g) ||
                other.caloriesPer100g == caloriesPer100g) &&
            (identical(other.proteinPer100g, proteinPer100g) ||
                other.proteinPer100g == proteinPer100g) &&
            (identical(other.carbohydratesPer100g, carbohydratesPer100g) ||
                other.carbohydratesPer100g == carbohydratesPer100g) &&
            (identical(other.fatPer100g, fatPer100g) ||
                other.fatPer100g == fatPer100g) &&
            (identical(other.fiberPer100g, fiberPer100g) ||
                other.fiberPer100g == fiberPer100g) &&
            (identical(other.confidenceScore, confidenceScore) ||
                other.confidenceScore == confidenceScore) &&
            const DeepCollectionEquality()
                .equals(other._boundingBox, _boundingBox) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      foodName,
      foodNameNormalized,
      portionGrams,
      portionDescription,
      calories,
      protein,
      carbohydrates,
      fat,
      fiber,
      caloriesPer100g,
      proteinPer100g,
      carbohydratesPer100g,
      fatPer100g,
      fiberPer100g,
      confidenceScore,
      const DeepCollectionEquality().hash(_boundingBox),
      const DeepCollectionEquality().hash(_metadata));

  /// Create a copy of DetectedFood
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DetectedFoodImplCopyWith<_$DetectedFoodImpl> get copyWith =>
      __$$DetectedFoodImplCopyWithImpl<_$DetectedFoodImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DetectedFoodImplToJson(
      this,
    );
  }
}

abstract class _DetectedFood implements DetectedFood {
  const factory _DetectedFood(
      {@JsonKey(name: 'food_name') required final String foodName,
      @JsonKey(name: 'food_name_normalized')
      required final String foodNameNormalized,
      @JsonKey(name: 'portion_grams') required final double portionGrams,
      @JsonKey(name: 'portion_description') final String? portionDescription,
      required final double calories,
      required final double protein,
      required final double carbohydrates,
      required final double fat,
      required final double fiber,
      @JsonKey(name: 'calories_per_100g') required final double caloriesPer100g,
      @JsonKey(name: 'protein_per_100g') required final double proteinPer100g,
      @JsonKey(name: 'carbohydrates_per_100g')
      required final double carbohydratesPer100g,
      @JsonKey(name: 'fat_per_100g') required final double fatPer100g,
      @JsonKey(name: 'fiber_per_100g') required final double fiberPer100g,
      @JsonKey(name: 'confidence_score') required final double confidenceScore,
      @JsonKey(name: 'bounding_box') final Map<String, dynamic>? boundingBox,
      final Map<String, dynamic>? metadata}) = _$DetectedFoodImpl;

  factory _DetectedFood.fromJson(Map<String, dynamic> json) =
      _$DetectedFoodImpl.fromJson;

  @override
  @JsonKey(name: 'food_name')
  String get foodName;
  @override
  @JsonKey(name: 'food_name_normalized')
  String get foodNameNormalized;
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
  @JsonKey(name: 'calories_per_100g')
  double get caloriesPer100g;
  @override
  @JsonKey(name: 'protein_per_100g')
  double get proteinPer100g;
  @override
  @JsonKey(name: 'carbohydrates_per_100g')
  double get carbohydratesPer100g;
  @override
  @JsonKey(name: 'fat_per_100g')
  double get fatPer100g;
  @override
  @JsonKey(name: 'fiber_per_100g')
  double get fiberPer100g;
  @override
  @JsonKey(name: 'confidence_score')
  double get confidenceScore;
  @override
  @JsonKey(name: 'bounding_box')
  Map<String, dynamic>? get boundingBox;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of DetectedFood
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DetectedFoodImplCopyWith<_$DetectedFoodImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
