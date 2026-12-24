// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recommendation_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RecommendationResponseModel _$RecommendationResponseModelFromJson(
    Map<String, dynamic> json) {
  return _RecommendationResponseModel.fromJson(json);
}

/// @nodoc
mixin _$RecommendationResponseModel {
  bool get success => throw _privateConstructorUsedError;
  OutfitModel? get outfit => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  int get processingTimeMs => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get respondedAt => throw _privateConstructorUsedError;

  /// Serializes this RecommendationResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecommendationResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecommendationResponseModelCopyWith<RecommendationResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecommendationResponseModelCopyWith<$Res> {
  factory $RecommendationResponseModelCopyWith(
          RecommendationResponseModel value,
          $Res Function(RecommendationResponseModel) then) =
      _$RecommendationResponseModelCopyWithImpl<$Res,
          RecommendationResponseModel>;
  @useResult
  $Res call(
      {bool success,
      OutfitModel? outfit,
      String? errorMessage,
      int processingTimeMs,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime respondedAt});

  $OutfitModelCopyWith<$Res>? get outfit;
}

/// @nodoc
class _$RecommendationResponseModelCopyWithImpl<$Res,
        $Val extends RecommendationResponseModel>
    implements $RecommendationResponseModelCopyWith<$Res> {
  _$RecommendationResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecommendationResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? outfit = freezed,
    Object? errorMessage = freezed,
    Object? processingTimeMs = null,
    Object? respondedAt = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      outfit: freezed == outfit
          ? _value.outfit
          : outfit // ignore: cast_nullable_to_non_nullable
              as OutfitModel?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      processingTimeMs: null == processingTimeMs
          ? _value.processingTimeMs
          : processingTimeMs // ignore: cast_nullable_to_non_nullable
              as int,
      respondedAt: null == respondedAt
          ? _value.respondedAt
          : respondedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }

  /// Create a copy of RecommendationResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OutfitModelCopyWith<$Res>? get outfit {
    if (_value.outfit == null) {
      return null;
    }

    return $OutfitModelCopyWith<$Res>(_value.outfit!, (value) {
      return _then(_value.copyWith(outfit: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RecommendationResponseModelImplCopyWith<$Res>
    implements $RecommendationResponseModelCopyWith<$Res> {
  factory _$$RecommendationResponseModelImplCopyWith(
          _$RecommendationResponseModelImpl value,
          $Res Function(_$RecommendationResponseModelImpl) then) =
      __$$RecommendationResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool success,
      OutfitModel? outfit,
      String? errorMessage,
      int processingTimeMs,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime respondedAt});

  @override
  $OutfitModelCopyWith<$Res>? get outfit;
}

/// @nodoc
class __$$RecommendationResponseModelImplCopyWithImpl<$Res>
    extends _$RecommendationResponseModelCopyWithImpl<$Res,
        _$RecommendationResponseModelImpl>
    implements _$$RecommendationResponseModelImplCopyWith<$Res> {
  __$$RecommendationResponseModelImplCopyWithImpl(
      _$RecommendationResponseModelImpl _value,
      $Res Function(_$RecommendationResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RecommendationResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? outfit = freezed,
    Object? errorMessage = freezed,
    Object? processingTimeMs = null,
    Object? respondedAt = null,
  }) {
    return _then(_$RecommendationResponseModelImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      outfit: freezed == outfit
          ? _value.outfit
          : outfit // ignore: cast_nullable_to_non_nullable
              as OutfitModel?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      processingTimeMs: null == processingTimeMs
          ? _value.processingTimeMs
          : processingTimeMs // ignore: cast_nullable_to_non_nullable
              as int,
      respondedAt: null == respondedAt
          ? _value.respondedAt
          : respondedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecommendationResponseModelImpl
    implements _RecommendationResponseModel {
  const _$RecommendationResponseModelImpl(
      {required this.success,
      this.outfit,
      this.errorMessage,
      this.processingTimeMs = 0,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.respondedAt});

  factory _$RecommendationResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$RecommendationResponseModelImplFromJson(json);

  @override
  final bool success;
  @override
  final OutfitModel? outfit;
  @override
  final String? errorMessage;
  @override
  @JsonKey()
  final int processingTimeMs;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime respondedAt;

  @override
  String toString() {
    return 'RecommendationResponseModel(success: $success, outfit: $outfit, errorMessage: $errorMessage, processingTimeMs: $processingTimeMs, respondedAt: $respondedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecommendationResponseModelImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.outfit, outfit) || other.outfit == outfit) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.processingTimeMs, processingTimeMs) ||
                other.processingTimeMs == processingTimeMs) &&
            (identical(other.respondedAt, respondedAt) ||
                other.respondedAt == respondedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, outfit, errorMessage,
      processingTimeMs, respondedAt);

  /// Create a copy of RecommendationResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecommendationResponseModelImplCopyWith<_$RecommendationResponseModelImpl>
      get copyWith => __$$RecommendationResponseModelImplCopyWithImpl<
          _$RecommendationResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecommendationResponseModelImplToJson(
      this,
    );
  }
}

abstract class _RecommendationResponseModel
    implements RecommendationResponseModel {
  const factory _RecommendationResponseModel(
      {required final bool success,
      final OutfitModel? outfit,
      final String? errorMessage,
      final int processingTimeMs,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime respondedAt}) = _$RecommendationResponseModelImpl;

  factory _RecommendationResponseModel.fromJson(Map<String, dynamic> json) =
      _$RecommendationResponseModelImpl.fromJson;

  @override
  bool get success;
  @override
  OutfitModel? get outfit;
  @override
  String? get errorMessage;
  @override
  int get processingTimeMs;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get respondedAt;

  /// Create a copy of RecommendationResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecommendationResponseModelImplCopyWith<_$RecommendationResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
