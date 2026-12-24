// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recommendation_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RecommendationRequestModel _$RecommendationRequestModelFromJson(
    Map<String, dynamic> json) {
  return _RecommendationRequestModel.fromJson(json);
}

/// @nodoc
mixin _$RecommendationRequestModel {
  String get userId => throw _privateConstructorUsedError;
  LocationModel get location => throw _privateConstructorUsedError;
  WeatherModel get weather => throw _privateConstructorUsedError;
  StyleProfileModel get styleProfile => throw _privateConstructorUsedError;
  List<ClothingItemModel> get wardrobeItems =>
      throw _privateConstructorUsedError;

  /// Item IDs from previous outfits — used to avoid recommending duplicates.
  List<String> get previousOutfitItemIds => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get requestedAt => throw _privateConstructorUsedError;

  /// Serializes this RecommendationRequestModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecommendationRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecommendationRequestModelCopyWith<RecommendationRequestModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecommendationRequestModelCopyWith<$Res> {
  factory $RecommendationRequestModelCopyWith(RecommendationRequestModel value,
          $Res Function(RecommendationRequestModel) then) =
      _$RecommendationRequestModelCopyWithImpl<$Res,
          RecommendationRequestModel>;
  @useResult
  $Res call(
      {String userId,
      LocationModel location,
      WeatherModel weather,
      StyleProfileModel styleProfile,
      List<ClothingItemModel> wardrobeItems,
      List<String> previousOutfitItemIds,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime requestedAt});

  $LocationModelCopyWith<$Res> get location;
  $WeatherModelCopyWith<$Res> get weather;
  $StyleProfileModelCopyWith<$Res> get styleProfile;
}

/// @nodoc
class _$RecommendationRequestModelCopyWithImpl<$Res,
        $Val extends RecommendationRequestModel>
    implements $RecommendationRequestModelCopyWith<$Res> {
  _$RecommendationRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecommendationRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? location = null,
    Object? weather = null,
    Object? styleProfile = null,
    Object? wardrobeItems = null,
    Object? previousOutfitItemIds = null,
    Object? requestedAt = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      weather: null == weather
          ? _value.weather
          : weather // ignore: cast_nullable_to_non_nullable
              as WeatherModel,
      styleProfile: null == styleProfile
          ? _value.styleProfile
          : styleProfile // ignore: cast_nullable_to_non_nullable
              as StyleProfileModel,
      wardrobeItems: null == wardrobeItems
          ? _value.wardrobeItems
          : wardrobeItems // ignore: cast_nullable_to_non_nullable
              as List<ClothingItemModel>,
      previousOutfitItemIds: null == previousOutfitItemIds
          ? _value.previousOutfitItemIds
          : previousOutfitItemIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      requestedAt: null == requestedAt
          ? _value.requestedAt
          : requestedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }

  /// Create a copy of RecommendationRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get location {
    return $LocationModelCopyWith<$Res>(_value.location, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }

  /// Create a copy of RecommendationRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WeatherModelCopyWith<$Res> get weather {
    return $WeatherModelCopyWith<$Res>(_value.weather, (value) {
      return _then(_value.copyWith(weather: value) as $Val);
    });
  }

  /// Create a copy of RecommendationRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StyleProfileModelCopyWith<$Res> get styleProfile {
    return $StyleProfileModelCopyWith<$Res>(_value.styleProfile, (value) {
      return _then(_value.copyWith(styleProfile: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RecommendationRequestModelImplCopyWith<$Res>
    implements $RecommendationRequestModelCopyWith<$Res> {
  factory _$$RecommendationRequestModelImplCopyWith(
          _$RecommendationRequestModelImpl value,
          $Res Function(_$RecommendationRequestModelImpl) then) =
      __$$RecommendationRequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      LocationModel location,
      WeatherModel weather,
      StyleProfileModel styleProfile,
      List<ClothingItemModel> wardrobeItems,
      List<String> previousOutfitItemIds,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime requestedAt});

  @override
  $LocationModelCopyWith<$Res> get location;
  @override
  $WeatherModelCopyWith<$Res> get weather;
  @override
  $StyleProfileModelCopyWith<$Res> get styleProfile;
}

/// @nodoc
class __$$RecommendationRequestModelImplCopyWithImpl<$Res>
    extends _$RecommendationRequestModelCopyWithImpl<$Res,
        _$RecommendationRequestModelImpl>
    implements _$$RecommendationRequestModelImplCopyWith<$Res> {
  __$$RecommendationRequestModelImplCopyWithImpl(
      _$RecommendationRequestModelImpl _value,
      $Res Function(_$RecommendationRequestModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RecommendationRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? location = null,
    Object? weather = null,
    Object? styleProfile = null,
    Object? wardrobeItems = null,
    Object? previousOutfitItemIds = null,
    Object? requestedAt = null,
  }) {
    return _then(_$RecommendationRequestModelImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      weather: null == weather
          ? _value.weather
          : weather // ignore: cast_nullable_to_non_nullable
              as WeatherModel,
      styleProfile: null == styleProfile
          ? _value.styleProfile
          : styleProfile // ignore: cast_nullable_to_non_nullable
              as StyleProfileModel,
      wardrobeItems: null == wardrobeItems
          ? _value._wardrobeItems
          : wardrobeItems // ignore: cast_nullable_to_non_nullable
              as List<ClothingItemModel>,
      previousOutfitItemIds: null == previousOutfitItemIds
          ? _value._previousOutfitItemIds
          : previousOutfitItemIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      requestedAt: null == requestedAt
          ? _value.requestedAt
          : requestedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecommendationRequestModelImpl implements _RecommendationRequestModel {
  const _$RecommendationRequestModelImpl(
      {required this.userId,
      required this.location,
      required this.weather,
      required this.styleProfile,
      final List<ClothingItemModel> wardrobeItems = const [],
      final List<String> previousOutfitItemIds = const [],
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.requestedAt})
      : _wardrobeItems = wardrobeItems,
        _previousOutfitItemIds = previousOutfitItemIds;

  factory _$RecommendationRequestModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$RecommendationRequestModelImplFromJson(json);

  @override
  final String userId;
  @override
  final LocationModel location;
  @override
  final WeatherModel weather;
  @override
  final StyleProfileModel styleProfile;
  final List<ClothingItemModel> _wardrobeItems;
  @override
  @JsonKey()
  List<ClothingItemModel> get wardrobeItems {
    if (_wardrobeItems is EqualUnmodifiableListView) return _wardrobeItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_wardrobeItems);
  }

  /// Item IDs from previous outfits — used to avoid recommending duplicates.
  final List<String> _previousOutfitItemIds;

  /// Item IDs from previous outfits — used to avoid recommending duplicates.
  @override
  @JsonKey()
  List<String> get previousOutfitItemIds {
    if (_previousOutfitItemIds is EqualUnmodifiableListView)
      return _previousOutfitItemIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_previousOutfitItemIds);
  }

  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime requestedAt;

  @override
  String toString() {
    return 'RecommendationRequestModel(userId: $userId, location: $location, weather: $weather, styleProfile: $styleProfile, wardrobeItems: $wardrobeItems, previousOutfitItemIds: $previousOutfitItemIds, requestedAt: $requestedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecommendationRequestModelImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.weather, weather) || other.weather == weather) &&
            (identical(other.styleProfile, styleProfile) ||
                other.styleProfile == styleProfile) &&
            const DeepCollectionEquality()
                .equals(other._wardrobeItems, _wardrobeItems) &&
            const DeepCollectionEquality()
                .equals(other._previousOutfitItemIds, _previousOutfitItemIds) &&
            (identical(other.requestedAt, requestedAt) ||
                other.requestedAt == requestedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userId,
      location,
      weather,
      styleProfile,
      const DeepCollectionEquality().hash(_wardrobeItems),
      const DeepCollectionEquality().hash(_previousOutfitItemIds),
      requestedAt);

  /// Create a copy of RecommendationRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecommendationRequestModelImplCopyWith<_$RecommendationRequestModelImpl>
      get copyWith => __$$RecommendationRequestModelImplCopyWithImpl<
          _$RecommendationRequestModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecommendationRequestModelImplToJson(
      this,
    );
  }
}

abstract class _RecommendationRequestModel
    implements RecommendationRequestModel {
  const factory _RecommendationRequestModel(
      {required final String userId,
      required final LocationModel location,
      required final WeatherModel weather,
      required final StyleProfileModel styleProfile,
      final List<ClothingItemModel> wardrobeItems,
      final List<String> previousOutfitItemIds,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime requestedAt}) = _$RecommendationRequestModelImpl;

  factory _RecommendationRequestModel.fromJson(Map<String, dynamic> json) =
      _$RecommendationRequestModelImpl.fromJson;

  @override
  String get userId;
  @override
  LocationModel get location;
  @override
  WeatherModel get weather;
  @override
  StyleProfileModel get styleProfile;
  @override
  List<ClothingItemModel> get wardrobeItems;

  /// Item IDs from previous outfits — used to avoid recommending duplicates.
  @override
  List<String> get previousOutfitItemIds;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get requestedAt;

  /// Create a copy of RecommendationRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecommendationRequestModelImplCopyWith<_$RecommendationRequestModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
