// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analysis_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AnalysisResponse _$AnalysisResponseFromJson(Map<String, dynamic> json) {
  return _AnalysisResponse.fromJson(json);
}

/// @nodoc
mixin _$AnalysisResponse {
  @JsonKey(name: 'job_id')
  String get jobId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  int? get progress => throw _privateConstructorUsedError;
  AnalysisResult? get result => throw _privateConstructorUsedError;
  @JsonKey(name: 'error_message')
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Serializes this AnalysisResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalysisResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalysisResponseCopyWith<AnalysisResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalysisResponseCopyWith<$Res> {
  factory $AnalysisResponseCopyWith(
          AnalysisResponse value, $Res Function(AnalysisResponse) then) =
      _$AnalysisResponseCopyWithImpl<$Res, AnalysisResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'job_id') String jobId,
      String status,
      int? progress,
      AnalysisResult? result,
      @JsonKey(name: 'error_message') String? errorMessage});

  $AnalysisResultCopyWith<$Res>? get result;
}

/// @nodoc
class _$AnalysisResponseCopyWithImpl<$Res, $Val extends AnalysisResponse>
    implements $AnalysisResponseCopyWith<$Res> {
  _$AnalysisResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalysisResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? status = null,
    Object? progress = freezed,
    Object? result = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      jobId: null == jobId
          ? _value.jobId
          : jobId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      progress: freezed == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as int?,
      result: freezed == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as AnalysisResult?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of AnalysisResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AnalysisResultCopyWith<$Res>? get result {
    if (_value.result == null) {
      return null;
    }

    return $AnalysisResultCopyWith<$Res>(_value.result!, (value) {
      return _then(_value.copyWith(result: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AnalysisResponseImplCopyWith<$Res>
    implements $AnalysisResponseCopyWith<$Res> {
  factory _$$AnalysisResponseImplCopyWith(_$AnalysisResponseImpl value,
          $Res Function(_$AnalysisResponseImpl) then) =
      __$$AnalysisResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'job_id') String jobId,
      String status,
      int? progress,
      AnalysisResult? result,
      @JsonKey(name: 'error_message') String? errorMessage});

  @override
  $AnalysisResultCopyWith<$Res>? get result;
}

/// @nodoc
class __$$AnalysisResponseImplCopyWithImpl<$Res>
    extends _$AnalysisResponseCopyWithImpl<$Res, _$AnalysisResponseImpl>
    implements _$$AnalysisResponseImplCopyWith<$Res> {
  __$$AnalysisResponseImplCopyWithImpl(_$AnalysisResponseImpl _value,
      $Res Function(_$AnalysisResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of AnalysisResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? status = null,
    Object? progress = freezed,
    Object? result = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_$AnalysisResponseImpl(
      jobId: null == jobId
          ? _value.jobId
          : jobId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      progress: freezed == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as int?,
      result: freezed == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as AnalysisResult?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalysisResponseImpl implements _AnalysisResponse {
  const _$AnalysisResponseImpl(
      {@JsonKey(name: 'job_id') required this.jobId,
      required this.status,
      this.progress,
      this.result,
      @JsonKey(name: 'error_message') this.errorMessage});

  factory _$AnalysisResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalysisResponseImplFromJson(json);

  @override
  @JsonKey(name: 'job_id')
  final String jobId;
  @override
  final String status;
  @override
  final int? progress;
  @override
  final AnalysisResult? result;
  @override
  @JsonKey(name: 'error_message')
  final String? errorMessage;

  @override
  String toString() {
    return 'AnalysisResponse(jobId: $jobId, status: $status, progress: $progress, result: $result, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalysisResponseImpl &&
            (identical(other.jobId, jobId) || other.jobId == jobId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, jobId, status, progress, result, errorMessage);

  /// Create a copy of AnalysisResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalysisResponseImplCopyWith<_$AnalysisResponseImpl> get copyWith =>
      __$$AnalysisResponseImplCopyWithImpl<_$AnalysisResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalysisResponseImplToJson(
      this,
    );
  }
}

abstract class _AnalysisResponse implements AnalysisResponse {
  const factory _AnalysisResponse(
          {@JsonKey(name: 'job_id') required final String jobId,
          required final String status,
          final int? progress,
          final AnalysisResult? result,
          @JsonKey(name: 'error_message') final String? errorMessage}) =
      _$AnalysisResponseImpl;

  factory _AnalysisResponse.fromJson(Map<String, dynamic> json) =
      _$AnalysisResponseImpl.fromJson;

  @override
  @JsonKey(name: 'job_id')
  String get jobId;
  @override
  String get status;
  @override
  int? get progress;
  @override
  AnalysisResult? get result;
  @override
  @JsonKey(name: 'error_message')
  String? get errorMessage;

  /// Create a copy of AnalysisResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalysisResponseImplCopyWith<_$AnalysisResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AnalysisResult _$AnalysisResultFromJson(Map<String, dynamic> json) {
  return _AnalysisResult.fromJson(json);
}

/// @nodoc
mixin _$AnalysisResult {
  String get id => throw _privateConstructorUsedError;
  String get job => throw _privateConstructorUsedError;
  @JsonKey(name: 'detected_items')
  List<DetectedFood> get detectedItems => throw _privateConstructorUsedError;
  @JsonKey(name: 'overall_confidence')
  double get overallConfidence => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_quality_score')
  double get imageQualityScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_calories')
  double get totalCalories => throw _privateConstructorUsedError;
  @JsonKey(name: 'item_count')
  int get itemCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'pipeline_metadata')
  Map<String, dynamic> get pipelineMetadata =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;

  /// Serializes this AnalysisResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalysisResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalysisResultCopyWith<AnalysisResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalysisResultCopyWith<$Res> {
  factory $AnalysisResultCopyWith(
          AnalysisResult value, $Res Function(AnalysisResult) then) =
      _$AnalysisResultCopyWithImpl<$Res, AnalysisResult>;
  @useResult
  $Res call(
      {String id,
      String job,
      @JsonKey(name: 'detected_items') List<DetectedFood> detectedItems,
      @JsonKey(name: 'overall_confidence') double overallConfidence,
      @JsonKey(name: 'image_quality_score') double imageQualityScore,
      @JsonKey(name: 'total_calories') double totalCalories,
      @JsonKey(name: 'item_count') int itemCount,
      @JsonKey(name: 'pipeline_metadata') Map<String, dynamic> pipelineMetadata,
      @JsonKey(name: 'created_at') String createdAt});
}

/// @nodoc
class _$AnalysisResultCopyWithImpl<$Res, $Val extends AnalysisResult>
    implements $AnalysisResultCopyWith<$Res> {
  _$AnalysisResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalysisResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? job = null,
    Object? detectedItems = null,
    Object? overallConfidence = null,
    Object? imageQualityScore = null,
    Object? totalCalories = null,
    Object? itemCount = null,
    Object? pipelineMetadata = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      job: null == job
          ? _value.job
          : job // ignore: cast_nullable_to_non_nullable
              as String,
      detectedItems: null == detectedItems
          ? _value.detectedItems
          : detectedItems // ignore: cast_nullable_to_non_nullable
              as List<DetectedFood>,
      overallConfidence: null == overallConfidence
          ? _value.overallConfidence
          : overallConfidence // ignore: cast_nullable_to_non_nullable
              as double,
      imageQualityScore: null == imageQualityScore
          ? _value.imageQualityScore
          : imageQualityScore // ignore: cast_nullable_to_non_nullable
              as double,
      totalCalories: null == totalCalories
          ? _value.totalCalories
          : totalCalories // ignore: cast_nullable_to_non_nullable
              as double,
      itemCount: null == itemCount
          ? _value.itemCount
          : itemCount // ignore: cast_nullable_to_non_nullable
              as int,
      pipelineMetadata: null == pipelineMetadata
          ? _value.pipelineMetadata
          : pipelineMetadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AnalysisResultImplCopyWith<$Res>
    implements $AnalysisResultCopyWith<$Res> {
  factory _$$AnalysisResultImplCopyWith(_$AnalysisResultImpl value,
          $Res Function(_$AnalysisResultImpl) then) =
      __$$AnalysisResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String job,
      @JsonKey(name: 'detected_items') List<DetectedFood> detectedItems,
      @JsonKey(name: 'overall_confidence') double overallConfidence,
      @JsonKey(name: 'image_quality_score') double imageQualityScore,
      @JsonKey(name: 'total_calories') double totalCalories,
      @JsonKey(name: 'item_count') int itemCount,
      @JsonKey(name: 'pipeline_metadata') Map<String, dynamic> pipelineMetadata,
      @JsonKey(name: 'created_at') String createdAt});
}

/// @nodoc
class __$$AnalysisResultImplCopyWithImpl<$Res>
    extends _$AnalysisResultCopyWithImpl<$Res, _$AnalysisResultImpl>
    implements _$$AnalysisResultImplCopyWith<$Res> {
  __$$AnalysisResultImplCopyWithImpl(
      _$AnalysisResultImpl _value, $Res Function(_$AnalysisResultImpl) _then)
      : super(_value, _then);

  /// Create a copy of AnalysisResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? job = null,
    Object? detectedItems = null,
    Object? overallConfidence = null,
    Object? imageQualityScore = null,
    Object? totalCalories = null,
    Object? itemCount = null,
    Object? pipelineMetadata = null,
    Object? createdAt = null,
  }) {
    return _then(_$AnalysisResultImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      job: null == job
          ? _value.job
          : job // ignore: cast_nullable_to_non_nullable
              as String,
      detectedItems: null == detectedItems
          ? _value._detectedItems
          : detectedItems // ignore: cast_nullable_to_non_nullable
              as List<DetectedFood>,
      overallConfidence: null == overallConfidence
          ? _value.overallConfidence
          : overallConfidence // ignore: cast_nullable_to_non_nullable
              as double,
      imageQualityScore: null == imageQualityScore
          ? _value.imageQualityScore
          : imageQualityScore // ignore: cast_nullable_to_non_nullable
              as double,
      totalCalories: null == totalCalories
          ? _value.totalCalories
          : totalCalories // ignore: cast_nullable_to_non_nullable
              as double,
      itemCount: null == itemCount
          ? _value.itemCount
          : itemCount // ignore: cast_nullable_to_non_nullable
              as int,
      pipelineMetadata: null == pipelineMetadata
          ? _value._pipelineMetadata
          : pipelineMetadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalysisResultImpl implements _AnalysisResult {
  const _$AnalysisResultImpl(
      {required this.id,
      required this.job,
      @JsonKey(name: 'detected_items')
      required final List<DetectedFood> detectedItems,
      @JsonKey(name: 'overall_confidence') required this.overallConfidence,
      @JsonKey(name: 'image_quality_score') required this.imageQualityScore,
      @JsonKey(name: 'total_calories') required this.totalCalories,
      @JsonKey(name: 'item_count') required this.itemCount,
      @JsonKey(name: 'pipeline_metadata')
      required final Map<String, dynamic> pipelineMetadata,
      @JsonKey(name: 'created_at') required this.createdAt})
      : _detectedItems = detectedItems,
        _pipelineMetadata = pipelineMetadata;

  factory _$AnalysisResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalysisResultImplFromJson(json);

  @override
  final String id;
  @override
  final String job;
  final List<DetectedFood> _detectedItems;
  @override
  @JsonKey(name: 'detected_items')
  List<DetectedFood> get detectedItems {
    if (_detectedItems is EqualUnmodifiableListView) return _detectedItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_detectedItems);
  }

  @override
  @JsonKey(name: 'overall_confidence')
  final double overallConfidence;
  @override
  @JsonKey(name: 'image_quality_score')
  final double imageQualityScore;
  @override
  @JsonKey(name: 'total_calories')
  final double totalCalories;
  @override
  @JsonKey(name: 'item_count')
  final int itemCount;
  final Map<String, dynamic> _pipelineMetadata;
  @override
  @JsonKey(name: 'pipeline_metadata')
  Map<String, dynamic> get pipelineMetadata {
    if (_pipelineMetadata is EqualUnmodifiableMapView) return _pipelineMetadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_pipelineMetadata);
  }

  @override
  @JsonKey(name: 'created_at')
  final String createdAt;

  @override
  String toString() {
    return 'AnalysisResult(id: $id, job: $job, detectedItems: $detectedItems, overallConfidence: $overallConfidence, imageQualityScore: $imageQualityScore, totalCalories: $totalCalories, itemCount: $itemCount, pipelineMetadata: $pipelineMetadata, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalysisResultImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.job, job) || other.job == job) &&
            const DeepCollectionEquality()
                .equals(other._detectedItems, _detectedItems) &&
            (identical(other.overallConfidence, overallConfidence) ||
                other.overallConfidence == overallConfidence) &&
            (identical(other.imageQualityScore, imageQualityScore) ||
                other.imageQualityScore == imageQualityScore) &&
            (identical(other.totalCalories, totalCalories) ||
                other.totalCalories == totalCalories) &&
            (identical(other.itemCount, itemCount) ||
                other.itemCount == itemCount) &&
            const DeepCollectionEquality()
                .equals(other._pipelineMetadata, _pipelineMetadata) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      job,
      const DeepCollectionEquality().hash(_detectedItems),
      overallConfidence,
      imageQualityScore,
      totalCalories,
      itemCount,
      const DeepCollectionEquality().hash(_pipelineMetadata),
      createdAt);

  /// Create a copy of AnalysisResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalysisResultImplCopyWith<_$AnalysisResultImpl> get copyWith =>
      __$$AnalysisResultImplCopyWithImpl<_$AnalysisResultImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalysisResultImplToJson(
      this,
    );
  }
}

abstract class _AnalysisResult implements AnalysisResult {
  const factory _AnalysisResult(
          {required final String id,
          required final String job,
          @JsonKey(name: 'detected_items')
          required final List<DetectedFood> detectedItems,
          @JsonKey(name: 'overall_confidence')
          required final double overallConfidence,
          @JsonKey(name: 'image_quality_score')
          required final double imageQualityScore,
          @JsonKey(name: 'total_calories') required final double totalCalories,
          @JsonKey(name: 'item_count') required final int itemCount,
          @JsonKey(name: 'pipeline_metadata')
          required final Map<String, dynamic> pipelineMetadata,
          @JsonKey(name: 'created_at') required final String createdAt}) =
      _$AnalysisResultImpl;

  factory _AnalysisResult.fromJson(Map<String, dynamic> json) =
      _$AnalysisResultImpl.fromJson;

  @override
  String get id;
  @override
  String get job;
  @override
  @JsonKey(name: 'detected_items')
  List<DetectedFood> get detectedItems;
  @override
  @JsonKey(name: 'overall_confidence')
  double get overallConfidence;
  @override
  @JsonKey(name: 'image_quality_score')
  double get imageQualityScore;
  @override
  @JsonKey(name: 'total_calories')
  double get totalCalories;
  @override
  @JsonKey(name: 'item_count')
  int get itemCount;
  @override
  @JsonKey(name: 'pipeline_metadata')
  Map<String, dynamic> get pipelineMetadata;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;

  /// Create a copy of AnalysisResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalysisResultImplCopyWith<_$AnalysisResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
