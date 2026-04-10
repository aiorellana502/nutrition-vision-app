// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MealModel _$MealModelFromJson(Map<String, dynamic> json) {
  return _MealModel.fromJson(json);
}

/// @nodoc
mixin _$MealModel {
  String get id => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_display')
  String get categoryDisplay => throw _privateConstructorUsedError;
  @JsonKey(name: 'meal_date')
  String get mealDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'meal_time')
  String get mealTime => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_calories')
  double get totalCalories => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_protein', defaultValue: 0.0)
  double get totalProtein => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_carbs', defaultValue: 0.0)
  double get totalCarbs => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_fat', defaultValue: 0.0)
  double get totalFat => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_fiber', defaultValue: 0.0)
  double get totalFiber => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_analyzed')
  bool get isAnalyzed => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_manually_corrected')
  bool get isManuallyCorrected => throw _privateConstructorUsedError;
  List<MealItemModel> get items => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;

  /// Serializes this MealModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MealModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealModelCopyWith<MealModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealModelCopyWith<$Res> {
  factory $MealModelCopyWith(MealModel value, $Res Function(MealModel) then) =
      _$MealModelCopyWithImpl<$Res, MealModel>;
  @useResult
  $Res call(
      {String id,
      String category,
      @JsonKey(name: 'category_display') String categoryDisplay,
      @JsonKey(name: 'meal_date') String mealDate,
      @JsonKey(name: 'meal_time') String mealTime,
      String? name,
      String? notes,
      @JsonKey(name: 'total_calories') double totalCalories,
      @JsonKey(name: 'total_protein', defaultValue: 0.0) double totalProtein,
      @JsonKey(name: 'total_carbs', defaultValue: 0.0) double totalCarbs,
      @JsonKey(name: 'total_fat', defaultValue: 0.0) double totalFat,
      @JsonKey(name: 'total_fiber', defaultValue: 0.0) double totalFiber,
      @JsonKey(name: 'is_analyzed') bool isAnalyzed,
      @JsonKey(name: 'is_manually_corrected') bool isManuallyCorrected,
      List<MealItemModel> items,
      @JsonKey(name: 'created_at') String createdAt});
}

/// @nodoc
class _$MealModelCopyWithImpl<$Res, $Val extends MealModel>
    implements $MealModelCopyWith<$Res> {
  _$MealModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? categoryDisplay = null,
    Object? mealDate = null,
    Object? mealTime = null,
    Object? name = freezed,
    Object? notes = freezed,
    Object? totalCalories = null,
    Object? totalProtein = null,
    Object? totalCarbs = null,
    Object? totalFat = null,
    Object? totalFiber = null,
    Object? isAnalyzed = null,
    Object? isManuallyCorrected = null,
    Object? items = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      categoryDisplay: null == categoryDisplay
          ? _value.categoryDisplay
          : categoryDisplay // ignore: cast_nullable_to_non_nullable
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
      totalCalories: null == totalCalories
          ? _value.totalCalories
          : totalCalories // ignore: cast_nullable_to_non_nullable
              as double,
      totalProtein: null == totalProtein
          ? _value.totalProtein
          : totalProtein // ignore: cast_nullable_to_non_nullable
              as double,
      totalCarbs: null == totalCarbs
          ? _value.totalCarbs
          : totalCarbs // ignore: cast_nullable_to_non_nullable
              as double,
      totalFat: null == totalFat
          ? _value.totalFat
          : totalFat // ignore: cast_nullable_to_non_nullable
              as double,
      totalFiber: null == totalFiber
          ? _value.totalFiber
          : totalFiber // ignore: cast_nullable_to_non_nullable
              as double,
      isAnalyzed: null == isAnalyzed
          ? _value.isAnalyzed
          : isAnalyzed // ignore: cast_nullable_to_non_nullable
              as bool,
      isManuallyCorrected: null == isManuallyCorrected
          ? _value.isManuallyCorrected
          : isManuallyCorrected // ignore: cast_nullable_to_non_nullable
              as bool,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<MealItemModel>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MealModelImplCopyWith<$Res>
    implements $MealModelCopyWith<$Res> {
  factory _$$MealModelImplCopyWith(
          _$MealModelImpl value, $Res Function(_$MealModelImpl) then) =
      __$$MealModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String category,
      @JsonKey(name: 'category_display') String categoryDisplay,
      @JsonKey(name: 'meal_date') String mealDate,
      @JsonKey(name: 'meal_time') String mealTime,
      String? name,
      String? notes,
      @JsonKey(name: 'total_calories') double totalCalories,
      @JsonKey(name: 'total_protein', defaultValue: 0.0) double totalProtein,
      @JsonKey(name: 'total_carbs', defaultValue: 0.0) double totalCarbs,
      @JsonKey(name: 'total_fat', defaultValue: 0.0) double totalFat,
      @JsonKey(name: 'total_fiber', defaultValue: 0.0) double totalFiber,
      @JsonKey(name: 'is_analyzed') bool isAnalyzed,
      @JsonKey(name: 'is_manually_corrected') bool isManuallyCorrected,
      List<MealItemModel> items,
      @JsonKey(name: 'created_at') String createdAt});
}

/// @nodoc
class __$$MealModelImplCopyWithImpl<$Res>
    extends _$MealModelCopyWithImpl<$Res, _$MealModelImpl>
    implements _$$MealModelImplCopyWith<$Res> {
  __$$MealModelImplCopyWithImpl(
      _$MealModelImpl _value, $Res Function(_$MealModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MealModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? categoryDisplay = null,
    Object? mealDate = null,
    Object? mealTime = null,
    Object? name = freezed,
    Object? notes = freezed,
    Object? totalCalories = null,
    Object? totalProtein = null,
    Object? totalCarbs = null,
    Object? totalFat = null,
    Object? totalFiber = null,
    Object? isAnalyzed = null,
    Object? isManuallyCorrected = null,
    Object? items = null,
    Object? createdAt = null,
  }) {
    return _then(_$MealModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      categoryDisplay: null == categoryDisplay
          ? _value.categoryDisplay
          : categoryDisplay // ignore: cast_nullable_to_non_nullable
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
      totalCalories: null == totalCalories
          ? _value.totalCalories
          : totalCalories // ignore: cast_nullable_to_non_nullable
              as double,
      totalProtein: null == totalProtein
          ? _value.totalProtein
          : totalProtein // ignore: cast_nullable_to_non_nullable
              as double,
      totalCarbs: null == totalCarbs
          ? _value.totalCarbs
          : totalCarbs // ignore: cast_nullable_to_non_nullable
              as double,
      totalFat: null == totalFat
          ? _value.totalFat
          : totalFat // ignore: cast_nullable_to_non_nullable
              as double,
      totalFiber: null == totalFiber
          ? _value.totalFiber
          : totalFiber // ignore: cast_nullable_to_non_nullable
              as double,
      isAnalyzed: null == isAnalyzed
          ? _value.isAnalyzed
          : isAnalyzed // ignore: cast_nullable_to_non_nullable
              as bool,
      isManuallyCorrected: null == isManuallyCorrected
          ? _value.isManuallyCorrected
          : isManuallyCorrected // ignore: cast_nullable_to_non_nullable
              as bool,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<MealItemModel>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MealModelImpl implements _MealModel {
  const _$MealModelImpl(
      {required this.id,
      required this.category,
      @JsonKey(name: 'category_display') required this.categoryDisplay,
      @JsonKey(name: 'meal_date') required this.mealDate,
      @JsonKey(name: 'meal_time') required this.mealTime,
      this.name,
      this.notes,
      @JsonKey(name: 'total_calories') required this.totalCalories,
      @JsonKey(name: 'total_protein', defaultValue: 0.0)
      required this.totalProtein,
      @JsonKey(name: 'total_carbs', defaultValue: 0.0) required this.totalCarbs,
      @JsonKey(name: 'total_fat', defaultValue: 0.0) required this.totalFat,
      @JsonKey(name: 'total_fiber', defaultValue: 0.0) required this.totalFiber,
      @JsonKey(name: 'is_analyzed') required this.isAnalyzed,
      @JsonKey(name: 'is_manually_corrected') required this.isManuallyCorrected,
      final List<MealItemModel> items = const <MealItemModel>[],
      @JsonKey(name: 'created_at') required this.createdAt})
      : _items = items;

  factory _$MealModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MealModelImplFromJson(json);

  @override
  final String id;
  @override
  final String category;
  @override
  @JsonKey(name: 'category_display')
  final String categoryDisplay;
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
  @JsonKey(name: 'total_calories')
  final double totalCalories;
  @override
  @JsonKey(name: 'total_protein', defaultValue: 0.0)
  final double totalProtein;
  @override
  @JsonKey(name: 'total_carbs', defaultValue: 0.0)
  final double totalCarbs;
  @override
  @JsonKey(name: 'total_fat', defaultValue: 0.0)
  final double totalFat;
  @override
  @JsonKey(name: 'total_fiber', defaultValue: 0.0)
  final double totalFiber;
  @override
  @JsonKey(name: 'is_analyzed')
  final bool isAnalyzed;
  @override
  @JsonKey(name: 'is_manually_corrected')
  final bool isManuallyCorrected;
  final List<MealItemModel> _items;
  @override
  @JsonKey()
  List<MealItemModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey(name: 'created_at')
  final String createdAt;

  @override
  String toString() {
    return 'MealModel(id: $id, category: $category, categoryDisplay: $categoryDisplay, mealDate: $mealDate, mealTime: $mealTime, name: $name, notes: $notes, totalCalories: $totalCalories, totalProtein: $totalProtein, totalCarbs: $totalCarbs, totalFat: $totalFat, totalFiber: $totalFiber, isAnalyzed: $isAnalyzed, isManuallyCorrected: $isManuallyCorrected, items: $items, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.categoryDisplay, categoryDisplay) ||
                other.categoryDisplay == categoryDisplay) &&
            (identical(other.mealDate, mealDate) ||
                other.mealDate == mealDate) &&
            (identical(other.mealTime, mealTime) ||
                other.mealTime == mealTime) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.totalCalories, totalCalories) ||
                other.totalCalories == totalCalories) &&
            (identical(other.totalProtein, totalProtein) ||
                other.totalProtein == totalProtein) &&
            (identical(other.totalCarbs, totalCarbs) ||
                other.totalCarbs == totalCarbs) &&
            (identical(other.totalFat, totalFat) ||
                other.totalFat == totalFat) &&
            (identical(other.totalFiber, totalFiber) ||
                other.totalFiber == totalFiber) &&
            (identical(other.isAnalyzed, isAnalyzed) ||
                other.isAnalyzed == isAnalyzed) &&
            (identical(other.isManuallyCorrected, isManuallyCorrected) ||
                other.isManuallyCorrected == isManuallyCorrected) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      category,
      categoryDisplay,
      mealDate,
      mealTime,
      name,
      notes,
      totalCalories,
      totalProtein,
      totalCarbs,
      totalFat,
      totalFiber,
      isAnalyzed,
      isManuallyCorrected,
      const DeepCollectionEquality().hash(_items),
      createdAt);

  /// Create a copy of MealModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealModelImplCopyWith<_$MealModelImpl> get copyWith =>
      __$$MealModelImplCopyWithImpl<_$MealModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MealModelImplToJson(
      this,
    );
  }
}

abstract class _MealModel implements MealModel {
  const factory _MealModel(
      {required final String id,
      required final String category,
      @JsonKey(name: 'category_display') required final String categoryDisplay,
      @JsonKey(name: 'meal_date') required final String mealDate,
      @JsonKey(name: 'meal_time') required final String mealTime,
      final String? name,
      final String? notes,
      @JsonKey(name: 'total_calories') required final double totalCalories,
      @JsonKey(name: 'total_protein', defaultValue: 0.0)
      required final double totalProtein,
      @JsonKey(name: 'total_carbs', defaultValue: 0.0)
      required final double totalCarbs,
      @JsonKey(name: 'total_fat', defaultValue: 0.0)
      required final double totalFat,
      @JsonKey(name: 'total_fiber', defaultValue: 0.0)
      required final double totalFiber,
      @JsonKey(name: 'is_analyzed') required final bool isAnalyzed,
      @JsonKey(name: 'is_manually_corrected')
      required final bool isManuallyCorrected,
      final List<MealItemModel> items,
      @JsonKey(name: 'created_at')
      required final String createdAt}) = _$MealModelImpl;

  factory _MealModel.fromJson(Map<String, dynamic> json) =
      _$MealModelImpl.fromJson;

  @override
  String get id;
  @override
  String get category;
  @override
  @JsonKey(name: 'category_display')
  String get categoryDisplay;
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
  @override
  @JsonKey(name: 'total_calories')
  double get totalCalories;
  @override
  @JsonKey(name: 'total_protein', defaultValue: 0.0)
  double get totalProtein;
  @override
  @JsonKey(name: 'total_carbs', defaultValue: 0.0)
  double get totalCarbs;
  @override
  @JsonKey(name: 'total_fat', defaultValue: 0.0)
  double get totalFat;
  @override
  @JsonKey(name: 'total_fiber', defaultValue: 0.0)
  double get totalFiber;
  @override
  @JsonKey(name: 'is_analyzed')
  bool get isAnalyzed;
  @override
  @JsonKey(name: 'is_manually_corrected')
  bool get isManuallyCorrected;
  @override
  List<MealItemModel> get items;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;

  /// Create a copy of MealModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealModelImplCopyWith<_$MealModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
