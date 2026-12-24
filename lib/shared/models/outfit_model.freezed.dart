// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outfit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OutfitModel _$OutfitModelFromJson(Map<String, dynamic> json) {
  return _OutfitModel.fromJson(json);
}

/// @nodoc
mixin _$OutfitModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  List<ClothingItemModel> get items => throw _privateConstructorUsedError;
  WeatherModel get weather => throw _privateConstructorUsedError;
  LocationModel get location => throw _privateConstructorUsedError;

  /// Overall outfit score, range 0–100.
  double get matchScore => throw _privateConstructorUsedError;

  /// Weather compatibility score, range 0–100.
  double get weatherCompatibilityScore => throw _privateConstructorUsedError;

  /// Style compatibility score, range 0–100.
  double get styleCompatibilityScore => throw _privateConstructorUsedError;
  String get aiExplanation => throw _privateConstructorUsedError;
  List<String> get styleNotes => throw _privateConstructorUsedError;
  bool get isSaved => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this OutfitModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OutfitModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OutfitModelCopyWith<OutfitModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OutfitModelCopyWith<$Res> {
  factory $OutfitModelCopyWith(
          OutfitModel value, $Res Function(OutfitModel) then) =
      _$OutfitModelCopyWithImpl<$Res, OutfitModel>;
  @useResult
  $Res call(
      {String id,
      String userId,
      List<ClothingItemModel> items,
      WeatherModel weather,
      LocationModel location,
      double matchScore,
      double weatherCompatibilityScore,
      double styleCompatibilityScore,
      String aiExplanation,
      List<String> styleNotes,
      bool isSaved,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime createdAt});

  $WeatherModelCopyWith<$Res> get weather;
  $LocationModelCopyWith<$Res> get location;
}

/// @nodoc
class _$OutfitModelCopyWithImpl<$Res, $Val extends OutfitModel>
    implements $OutfitModelCopyWith<$Res> {
  _$OutfitModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OutfitModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? items = null,
    Object? weather = null,
    Object? location = null,
    Object? matchScore = null,
    Object? weatherCompatibilityScore = null,
    Object? styleCompatibilityScore = null,
    Object? aiExplanation = null,
    Object? styleNotes = null,
    Object? isSaved = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ClothingItemModel>,
      weather: null == weather
          ? _value.weather
          : weather // ignore: cast_nullable_to_non_nullable
              as WeatherModel,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      matchScore: null == matchScore
          ? _value.matchScore
          : matchScore // ignore: cast_nullable_to_non_nullable
              as double,
      weatherCompatibilityScore: null == weatherCompatibilityScore
          ? _value.weatherCompatibilityScore
          : weatherCompatibilityScore // ignore: cast_nullable_to_non_nullable
              as double,
      styleCompatibilityScore: null == styleCompatibilityScore
          ? _value.styleCompatibilityScore
          : styleCompatibilityScore // ignore: cast_nullable_to_non_nullable
              as double,
      aiExplanation: null == aiExplanation
          ? _value.aiExplanation
          : aiExplanation // ignore: cast_nullable_to_non_nullable
              as String,
      styleNotes: null == styleNotes
          ? _value.styleNotes
          : styleNotes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isSaved: null == isSaved
          ? _value.isSaved
          : isSaved // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }

  /// Create a copy of OutfitModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WeatherModelCopyWith<$Res> get weather {
    return $WeatherModelCopyWith<$Res>(_value.weather, (value) {
      return _then(_value.copyWith(weather: value) as $Val);
    });
  }

  /// Create a copy of OutfitModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get location {
    return $LocationModelCopyWith<$Res>(_value.location, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OutfitModelImplCopyWith<$Res>
    implements $OutfitModelCopyWith<$Res> {
  factory _$$OutfitModelImplCopyWith(
          _$OutfitModelImpl value, $Res Function(_$OutfitModelImpl) then) =
      __$$OutfitModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      List<ClothingItemModel> items,
      WeatherModel weather,
      LocationModel location,
      double matchScore,
      double weatherCompatibilityScore,
      double styleCompatibilityScore,
      String aiExplanation,
      List<String> styleNotes,
      bool isSaved,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime createdAt});

  @override
  $WeatherModelCopyWith<$Res> get weather;
  @override
  $LocationModelCopyWith<$Res> get location;
}

/// @nodoc
class __$$OutfitModelImplCopyWithImpl<$Res>
    extends _$OutfitModelCopyWithImpl<$Res, _$OutfitModelImpl>
    implements _$$OutfitModelImplCopyWith<$Res> {
  __$$OutfitModelImplCopyWithImpl(
      _$OutfitModelImpl _value, $Res Function(_$OutfitModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of OutfitModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? items = null,
    Object? weather = null,
    Object? location = null,
    Object? matchScore = null,
    Object? weatherCompatibilityScore = null,
    Object? styleCompatibilityScore = null,
    Object? aiExplanation = null,
    Object? styleNotes = null,
    Object? isSaved = null,
    Object? createdAt = null,
  }) {
    return _then(_$OutfitModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ClothingItemModel>,
      weather: null == weather
          ? _value.weather
          : weather // ignore: cast_nullable_to_non_nullable
              as WeatherModel,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      matchScore: null == matchScore
          ? _value.matchScore
          : matchScore // ignore: cast_nullable_to_non_nullable
              as double,
      weatherCompatibilityScore: null == weatherCompatibilityScore
          ? _value.weatherCompatibilityScore
          : weatherCompatibilityScore // ignore: cast_nullable_to_non_nullable
              as double,
      styleCompatibilityScore: null == styleCompatibilityScore
          ? _value.styleCompatibilityScore
          : styleCompatibilityScore // ignore: cast_nullable_to_non_nullable
              as double,
      aiExplanation: null == aiExplanation
          ? _value.aiExplanation
          : aiExplanation // ignore: cast_nullable_to_non_nullable
              as String,
      styleNotes: null == styleNotes
          ? _value._styleNotes
          : styleNotes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isSaved: null == isSaved
          ? _value.isSaved
          : isSaved // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OutfitModelImpl implements _OutfitModel {
  const _$OutfitModelImpl(
      {required this.id,
      required this.userId,
      final List<ClothingItemModel> items = const [],
      required this.weather,
      required this.location,
      this.matchScore = 0.0,
      this.weatherCompatibilityScore = 0.0,
      this.styleCompatibilityScore = 0.0,
      this.aiExplanation = '',
      final List<String> styleNotes = const [],
      this.isSaved = false,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.createdAt})
      : _items = items,
        _styleNotes = styleNotes;

  factory _$OutfitModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OutfitModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  final List<ClothingItemModel> _items;
  @override
  @JsonKey()
  List<ClothingItemModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final WeatherModel weather;
  @override
  final LocationModel location;

  /// Overall outfit score, range 0–100.
  @override
  @JsonKey()
  final double matchScore;

  /// Weather compatibility score, range 0–100.
  @override
  @JsonKey()
  final double weatherCompatibilityScore;

  /// Style compatibility score, range 0–100.
  @override
  @JsonKey()
  final double styleCompatibilityScore;
  @override
  @JsonKey()
  final String aiExplanation;
  final List<String> _styleNotes;
  @override
  @JsonKey()
  List<String> get styleNotes {
    if (_styleNotes is EqualUnmodifiableListView) return _styleNotes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_styleNotes);
  }

  @override
  @JsonKey()
  final bool isSaved;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;

  @override
  String toString() {
    return 'OutfitModel(id: $id, userId: $userId, items: $items, weather: $weather, location: $location, matchScore: $matchScore, weatherCompatibilityScore: $weatherCompatibilityScore, styleCompatibilityScore: $styleCompatibilityScore, aiExplanation: $aiExplanation, styleNotes: $styleNotes, isSaved: $isSaved, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OutfitModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.weather, weather) || other.weather == weather) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.matchScore, matchScore) ||
                other.matchScore == matchScore) &&
            (identical(other.weatherCompatibilityScore,
                    weatherCompatibilityScore) ||
                other.weatherCompatibilityScore == weatherCompatibilityScore) &&
            (identical(
                    other.styleCompatibilityScore, styleCompatibilityScore) ||
                other.styleCompatibilityScore == styleCompatibilityScore) &&
            (identical(other.aiExplanation, aiExplanation) ||
                other.aiExplanation == aiExplanation) &&
            const DeepCollectionEquality()
                .equals(other._styleNotes, _styleNotes) &&
            (identical(other.isSaved, isSaved) || other.isSaved == isSaved) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      const DeepCollectionEquality().hash(_items),
      weather,
      location,
      matchScore,
      weatherCompatibilityScore,
      styleCompatibilityScore,
      aiExplanation,
      const DeepCollectionEquality().hash(_styleNotes),
      isSaved,
      createdAt);

  /// Create a copy of OutfitModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OutfitModelImplCopyWith<_$OutfitModelImpl> get copyWith =>
      __$$OutfitModelImplCopyWithImpl<_$OutfitModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OutfitModelImplToJson(
      this,
    );
  }
}

abstract class _OutfitModel implements OutfitModel {
  const factory _OutfitModel(
      {required final String id,
      required final String userId,
      final List<ClothingItemModel> items,
      required final WeatherModel weather,
      required final LocationModel location,
      final double matchScore,
      final double weatherCompatibilityScore,
      final double styleCompatibilityScore,
      final String aiExplanation,
      final List<String> styleNotes,
      final bool isSaved,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime createdAt}) = _$OutfitModelImpl;

  factory _OutfitModel.fromJson(Map<String, dynamic> json) =
      _$OutfitModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  List<ClothingItemModel> get items;
  @override
  WeatherModel get weather;
  @override
  LocationModel get location;

  /// Overall outfit score, range 0–100.
  @override
  double get matchScore;

  /// Weather compatibility score, range 0–100.
  @override
  double get weatherCompatibilityScore;

  /// Style compatibility score, range 0–100.
  @override
  double get styleCompatibilityScore;
  @override
  String get aiExplanation;
  @override
  List<String> get styleNotes;
  @override
  bool get isSaved;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt;

  /// Create a copy of OutfitModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OutfitModelImplCopyWith<_$OutfitModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
