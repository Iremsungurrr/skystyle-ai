// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'style_profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StyleProfileModel _$StyleProfileModelFromJson(Map<String, dynamic> json) {
  return _StyleProfileModel.fromJson(json);
}

/// @nodoc
mixin _$StyleProfileModel {
  String get userId => throw _privateConstructorUsedError;

  /// Accepted values: 'male', 'female', 'non-binary', 'prefer_not_to_say'
  String get gender => throw _privateConstructorUsedError;
  List<String> get favoriteColors => throw _privateConstructorUsedError;

  /// Accepted values: 'tops', 'bottoms', 'shoes', 'accessories', 'outerwear'
  List<String> get favoriteCategories => throw _privateConstructorUsedError;

  /// Accepted values: 'casual', 'formal', 'streetwear', 'bohemian',
  /// 'minimalist', 'sporty', 'vintage'
  List<String> get aestheticStyles => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this StyleProfileModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StyleProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StyleProfileModelCopyWith<StyleProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StyleProfileModelCopyWith<$Res> {
  factory $StyleProfileModelCopyWith(
          StyleProfileModel value, $Res Function(StyleProfileModel) then) =
      _$StyleProfileModelCopyWithImpl<$Res, StyleProfileModel>;
  @useResult
  $Res call(
      {String userId,
      String gender,
      List<String> favoriteColors,
      List<String> favoriteCategories,
      List<String> aestheticStyles,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime updatedAt});
}

/// @nodoc
class _$StyleProfileModelCopyWithImpl<$Res, $Val extends StyleProfileModel>
    implements $StyleProfileModelCopyWith<$Res> {
  _$StyleProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StyleProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? gender = null,
    Object? favoriteColors = null,
    Object? favoriteCategories = null,
    Object? aestheticStyles = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      favoriteColors: null == favoriteColors
          ? _value.favoriteColors
          : favoriteColors // ignore: cast_nullable_to_non_nullable
              as List<String>,
      favoriteCategories: null == favoriteCategories
          ? _value.favoriteCategories
          : favoriteCategories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      aestheticStyles: null == aestheticStyles
          ? _value.aestheticStyles
          : aestheticStyles // ignore: cast_nullable_to_non_nullable
              as List<String>,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StyleProfileModelImplCopyWith<$Res>
    implements $StyleProfileModelCopyWith<$Res> {
  factory _$$StyleProfileModelImplCopyWith(_$StyleProfileModelImpl value,
          $Res Function(_$StyleProfileModelImpl) then) =
      __$$StyleProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      String gender,
      List<String> favoriteColors,
      List<String> favoriteCategories,
      List<String> aestheticStyles,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime updatedAt});
}

/// @nodoc
class __$$StyleProfileModelImplCopyWithImpl<$Res>
    extends _$StyleProfileModelCopyWithImpl<$Res, _$StyleProfileModelImpl>
    implements _$$StyleProfileModelImplCopyWith<$Res> {
  __$$StyleProfileModelImplCopyWithImpl(_$StyleProfileModelImpl _value,
      $Res Function(_$StyleProfileModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of StyleProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? gender = null,
    Object? favoriteColors = null,
    Object? favoriteCategories = null,
    Object? aestheticStyles = null,
    Object? updatedAt = null,
  }) {
    return _then(_$StyleProfileModelImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      favoriteColors: null == favoriteColors
          ? _value._favoriteColors
          : favoriteColors // ignore: cast_nullable_to_non_nullable
              as List<String>,
      favoriteCategories: null == favoriteCategories
          ? _value._favoriteCategories
          : favoriteCategories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      aestheticStyles: null == aestheticStyles
          ? _value._aestheticStyles
          : aestheticStyles // ignore: cast_nullable_to_non_nullable
              as List<String>,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StyleProfileModelImpl implements _StyleProfileModel {
  const _$StyleProfileModelImpl(
      {required this.userId,
      required this.gender,
      final List<String> favoriteColors = const [],
      final List<String> favoriteCategories = const [],
      final List<String> aestheticStyles = const [],
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.updatedAt})
      : _favoriteColors = favoriteColors,
        _favoriteCategories = favoriteCategories,
        _aestheticStyles = aestheticStyles;

  factory _$StyleProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StyleProfileModelImplFromJson(json);

  @override
  final String userId;

  /// Accepted values: 'male', 'female', 'non-binary', 'prefer_not_to_say'
  @override
  final String gender;
  final List<String> _favoriteColors;
  @override
  @JsonKey()
  List<String> get favoriteColors {
    if (_favoriteColors is EqualUnmodifiableListView) return _favoriteColors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_favoriteColors);
  }

  /// Accepted values: 'tops', 'bottoms', 'shoes', 'accessories', 'outerwear'
  final List<String> _favoriteCategories;

  /// Accepted values: 'tops', 'bottoms', 'shoes', 'accessories', 'outerwear'
  @override
  @JsonKey()
  List<String> get favoriteCategories {
    if (_favoriteCategories is EqualUnmodifiableListView)
      return _favoriteCategories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_favoriteCategories);
  }

  /// Accepted values: 'casual', 'formal', 'streetwear', 'bohemian',
  /// 'minimalist', 'sporty', 'vintage'
  final List<String> _aestheticStyles;

  /// Accepted values: 'casual', 'formal', 'streetwear', 'bohemian',
  /// 'minimalist', 'sporty', 'vintage'
  @override
  @JsonKey()
  List<String> get aestheticStyles {
    if (_aestheticStyles is EqualUnmodifiableListView) return _aestheticStyles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_aestheticStyles);
  }

  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime updatedAt;

  @override
  String toString() {
    return 'StyleProfileModel(userId: $userId, gender: $gender, favoriteColors: $favoriteColors, favoriteCategories: $favoriteCategories, aestheticStyles: $aestheticStyles, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StyleProfileModelImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            const DeepCollectionEquality()
                .equals(other._favoriteColors, _favoriteColors) &&
            const DeepCollectionEquality()
                .equals(other._favoriteCategories, _favoriteCategories) &&
            const DeepCollectionEquality()
                .equals(other._aestheticStyles, _aestheticStyles) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userId,
      gender,
      const DeepCollectionEquality().hash(_favoriteColors),
      const DeepCollectionEquality().hash(_favoriteCategories),
      const DeepCollectionEquality().hash(_aestheticStyles),
      updatedAt);

  /// Create a copy of StyleProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StyleProfileModelImplCopyWith<_$StyleProfileModelImpl> get copyWith =>
      __$$StyleProfileModelImplCopyWithImpl<_$StyleProfileModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StyleProfileModelImplToJson(
      this,
    );
  }
}

abstract class _StyleProfileModel implements StyleProfileModel {
  const factory _StyleProfileModel(
      {required final String userId,
      required final String gender,
      final List<String> favoriteColors,
      final List<String> favoriteCategories,
      final List<String> aestheticStyles,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime updatedAt}) = _$StyleProfileModelImpl;

  factory _StyleProfileModel.fromJson(Map<String, dynamic> json) =
      _$StyleProfileModelImpl.fromJson;

  @override
  String get userId;

  /// Accepted values: 'male', 'female', 'non-binary', 'prefer_not_to_say'
  @override
  String get gender;
  @override
  List<String> get favoriteColors;

  /// Accepted values: 'tops', 'bottoms', 'shoes', 'accessories', 'outerwear'
  @override
  List<String> get favoriteCategories;

  /// Accepted values: 'casual', 'formal', 'streetwear', 'bohemian',
  /// 'minimalist', 'sporty', 'vintage'
  @override
  List<String> get aestheticStyles;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt;

  /// Create a copy of StyleProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StyleProfileModelImplCopyWith<_$StyleProfileModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
