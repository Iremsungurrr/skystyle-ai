// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'clothing_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ClothingItemModel _$ClothingItemModelFromJson(Map<String, dynamic> json) {
  return _ClothingItemModel.fromJson(json);
}

/// @nodoc
mixin _$ClothingItemModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Accepted values: 'tops', 'bottoms', 'shoes', 'accessories', 'outerwear'
  String get category => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  String? get secondaryColor => throw _privateConstructorUsedError;

  /// Accepted values: 'spring', 'summer', 'autumn', 'winter'
  List<String> get seasons => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get thumbnailUrl => throw _privateConstructorUsedError;
  String? get brand => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get sourceUrl => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ClothingItemModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClothingItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClothingItemModelCopyWith<ClothingItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClothingItemModelCopyWith<$Res> {
  factory $ClothingItemModelCopyWith(
          ClothingItemModel value, $Res Function(ClothingItemModel) then) =
      _$ClothingItemModelCopyWithImpl<$Res, ClothingItemModel>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String name,
      String category,
      String color,
      String? secondaryColor,
      List<String> seasons,
      String? imageUrl,
      String? thumbnailUrl,
      String? brand,
      String? notes,
      String? sourceUrl,
      List<String> tags,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime updatedAt});
}

/// @nodoc
class _$ClothingItemModelCopyWithImpl<$Res, $Val extends ClothingItemModel>
    implements $ClothingItemModelCopyWith<$Res> {
  _$ClothingItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClothingItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? category = null,
    Object? color = null,
    Object? secondaryColor = freezed,
    Object? seasons = null,
    Object? imageUrl = freezed,
    Object? thumbnailUrl = freezed,
    Object? brand = freezed,
    Object? notes = freezed,
    Object? sourceUrl = freezed,
    Object? tags = null,
    Object? createdAt = null,
    Object? updatedAt = null,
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
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      secondaryColor: freezed == secondaryColor
          ? _value.secondaryColor
          : secondaryColor // ignore: cast_nullable_to_non_nullable
              as String?,
      seasons: null == seasons
          ? _value.seasons
          : seasons // ignore: cast_nullable_to_non_nullable
              as List<String>,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      brand: freezed == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      sourceUrl: freezed == sourceUrl
          ? _value.sourceUrl
          : sourceUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ClothingItemModelImplCopyWith<$Res>
    implements $ClothingItemModelCopyWith<$Res> {
  factory _$$ClothingItemModelImplCopyWith(_$ClothingItemModelImpl value,
          $Res Function(_$ClothingItemModelImpl) then) =
      __$$ClothingItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String name,
      String category,
      String color,
      String? secondaryColor,
      List<String> seasons,
      String? imageUrl,
      String? thumbnailUrl,
      String? brand,
      String? notes,
      String? sourceUrl,
      List<String> tags,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime updatedAt});
}

/// @nodoc
class __$$ClothingItemModelImplCopyWithImpl<$Res>
    extends _$ClothingItemModelCopyWithImpl<$Res, _$ClothingItemModelImpl>
    implements _$$ClothingItemModelImplCopyWith<$Res> {
  __$$ClothingItemModelImplCopyWithImpl(_$ClothingItemModelImpl _value,
      $Res Function(_$ClothingItemModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ClothingItemModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? category = null,
    Object? color = null,
    Object? secondaryColor = freezed,
    Object? seasons = null,
    Object? imageUrl = freezed,
    Object? thumbnailUrl = freezed,
    Object? brand = freezed,
    Object? notes = freezed,
    Object? sourceUrl = freezed,
    Object? tags = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$ClothingItemModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      secondaryColor: freezed == secondaryColor
          ? _value.secondaryColor
          : secondaryColor // ignore: cast_nullable_to_non_nullable
              as String?,
      seasons: null == seasons
          ? _value._seasons
          : seasons // ignore: cast_nullable_to_non_nullable
              as List<String>,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      brand: freezed == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      sourceUrl: freezed == sourceUrl
          ? _value.sourceUrl
          : sourceUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ClothingItemModelImpl implements _ClothingItemModel {
  const _$ClothingItemModelImpl(
      {required this.id,
      required this.userId,
      required this.name,
      required this.category,
      required this.color,
      this.secondaryColor,
      final List<String> seasons = const [],
      this.imageUrl,
      this.thumbnailUrl,
      this.brand,
      this.notes,
      this.sourceUrl,
      final List<String> tags = const [],
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.updatedAt})
      : _seasons = seasons,
        _tags = tags;

  factory _$ClothingItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClothingItemModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String name;

  /// Accepted values: 'tops', 'bottoms', 'shoes', 'accessories', 'outerwear'
  @override
  final String category;
  @override
  final String color;
  @override
  final String? secondaryColor;

  /// Accepted values: 'spring', 'summer', 'autumn', 'winter'
  final List<String> _seasons;

  /// Accepted values: 'spring', 'summer', 'autumn', 'winter'
  @override
  @JsonKey()
  List<String> get seasons {
    if (_seasons is EqualUnmodifiableListView) return _seasons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_seasons);
  }

  @override
  final String? imageUrl;
  @override
  final String? thumbnailUrl;
  @override
  final String? brand;
  @override
  final String? notes;
  @override
  final String? sourceUrl;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime updatedAt;

  @override
  String toString() {
    return 'ClothingItemModel(id: $id, userId: $userId, name: $name, category: $category, color: $color, secondaryColor: $secondaryColor, seasons: $seasons, imageUrl: $imageUrl, thumbnailUrl: $thumbnailUrl, brand: $brand, notes: $notes, sourceUrl: $sourceUrl, tags: $tags, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClothingItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.secondaryColor, secondaryColor) ||
                other.secondaryColor == secondaryColor) &&
            const DeepCollectionEquality().equals(other._seasons, _seasons) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.thumbnailUrl, thumbnailUrl) ||
                other.thumbnailUrl == thumbnailUrl) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.sourceUrl, sourceUrl) ||
                other.sourceUrl == sourceUrl) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      name,
      category,
      color,
      secondaryColor,
      const DeepCollectionEquality().hash(_seasons),
      imageUrl,
      thumbnailUrl,
      brand,
      notes,
      sourceUrl,
      const DeepCollectionEquality().hash(_tags),
      createdAt,
      updatedAt);

  /// Create a copy of ClothingItemModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClothingItemModelImplCopyWith<_$ClothingItemModelImpl> get copyWith =>
      __$$ClothingItemModelImplCopyWithImpl<_$ClothingItemModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ClothingItemModelImplToJson(
      this,
    );
  }
}

abstract class _ClothingItemModel implements ClothingItemModel {
  const factory _ClothingItemModel(
      {required final String id,
      required final String userId,
      required final String name,
      required final String category,
      required final String color,
      final String? secondaryColor,
      final List<String> seasons,
      final String? imageUrl,
      final String? thumbnailUrl,
      final String? brand,
      final String? notes,
      final String? sourceUrl,
      final List<String> tags,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime updatedAt}) = _$ClothingItemModelImpl;

  factory _ClothingItemModel.fromJson(Map<String, dynamic> json) =
      _$ClothingItemModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get name;

  /// Accepted values: 'tops', 'bottoms', 'shoes', 'accessories', 'outerwear'
  @override
  String get category;
  @override
  String get color;
  @override
  String? get secondaryColor;

  /// Accepted values: 'spring', 'summer', 'autumn', 'winter'
  @override
  List<String> get seasons;
  @override
  String? get imageUrl;
  @override
  String? get thumbnailUrl;
  @override
  String? get brand;
  @override
  String? get notes;
  @override
  String? get sourceUrl;
  @override
  List<String> get tags;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get updatedAt;

  /// Create a copy of ClothingItemModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClothingItemModelImplCopyWith<_$ClothingItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
