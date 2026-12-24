// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outfit_post_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OutfitPostModel _$OutfitPostModelFromJson(Map<String, dynamic> json) {
  return _OutfitPostModel.fromJson(json);
}

/// @nodoc
mixin _$OutfitPostModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String? get userName => throw _privateConstructorUsedError;
  String? get userAvatarUrl => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get caption => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  int get likeCount => throw _privateConstructorUsedError;
  int get saveCount => throw _privateConstructorUsedError;
  bool get isLiked => throw _privateConstructorUsedError;
  bool get isSaved => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this OutfitPostModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OutfitPostModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OutfitPostModelCopyWith<OutfitPostModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OutfitPostModelCopyWith<$Res> {
  factory $OutfitPostModelCopyWith(
          OutfitPostModel value, $Res Function(OutfitPostModel) then) =
      _$OutfitPostModelCopyWithImpl<$Res, OutfitPostModel>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String? userName,
      String? userAvatarUrl,
      String? imageUrl,
      String? caption,
      List<String> tags,
      int likeCount,
      int saveCount,
      bool isLiked,
      bool isSaved,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime createdAt});
}

/// @nodoc
class _$OutfitPostModelCopyWithImpl<$Res, $Val extends OutfitPostModel>
    implements $OutfitPostModelCopyWith<$Res> {
  _$OutfitPostModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OutfitPostModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? userName = freezed,
    Object? userAvatarUrl = freezed,
    Object? imageUrl = freezed,
    Object? caption = freezed,
    Object? tags = null,
    Object? likeCount = null,
    Object? saveCount = null,
    Object? isLiked = null,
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
      userName: freezed == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      userAvatarUrl: freezed == userAvatarUrl
          ? _value.userAvatarUrl
          : userAvatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      caption: freezed == caption
          ? _value.caption
          : caption // ignore: cast_nullable_to_non_nullable
              as String?,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      saveCount: null == saveCount
          ? _value.saveCount
          : saveCount // ignore: cast_nullable_to_non_nullable
              as int,
      isLiked: null == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool,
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
}

/// @nodoc
abstract class _$$OutfitPostModelImplCopyWith<$Res>
    implements $OutfitPostModelCopyWith<$Res> {
  factory _$$OutfitPostModelImplCopyWith(_$OutfitPostModelImpl value,
          $Res Function(_$OutfitPostModelImpl) then) =
      __$$OutfitPostModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String? userName,
      String? userAvatarUrl,
      String? imageUrl,
      String? caption,
      List<String> tags,
      int likeCount,
      int saveCount,
      bool isLiked,
      bool isSaved,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime createdAt});
}

/// @nodoc
class __$$OutfitPostModelImplCopyWithImpl<$Res>
    extends _$OutfitPostModelCopyWithImpl<$Res, _$OutfitPostModelImpl>
    implements _$$OutfitPostModelImplCopyWith<$Res> {
  __$$OutfitPostModelImplCopyWithImpl(
      _$OutfitPostModelImpl _value, $Res Function(_$OutfitPostModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of OutfitPostModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? userName = freezed,
    Object? userAvatarUrl = freezed,
    Object? imageUrl = freezed,
    Object? caption = freezed,
    Object? tags = null,
    Object? likeCount = null,
    Object? saveCount = null,
    Object? isLiked = null,
    Object? isSaved = null,
    Object? createdAt = null,
  }) {
    return _then(_$OutfitPostModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      userName: freezed == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String?,
      userAvatarUrl: freezed == userAvatarUrl
          ? _value.userAvatarUrl
          : userAvatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      caption: freezed == caption
          ? _value.caption
          : caption // ignore: cast_nullable_to_non_nullable
              as String?,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      saveCount: null == saveCount
          ? _value.saveCount
          : saveCount // ignore: cast_nullable_to_non_nullable
              as int,
      isLiked: null == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool,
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
class _$OutfitPostModelImpl implements _OutfitPostModel {
  const _$OutfitPostModelImpl(
      {required this.id,
      required this.userId,
      this.userName,
      this.userAvatarUrl,
      this.imageUrl,
      this.caption,
      final List<String> tags = const [],
      this.likeCount = 0,
      this.saveCount = 0,
      this.isLiked = false,
      this.isSaved = false,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.createdAt})
      : _tags = tags;

  factory _$OutfitPostModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OutfitPostModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String? userName;
  @override
  final String? userAvatarUrl;
  @override
  final String? imageUrl;
  @override
  final String? caption;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey()
  final int likeCount;
  @override
  @JsonKey()
  final int saveCount;
  @override
  @JsonKey()
  final bool isLiked;
  @override
  @JsonKey()
  final bool isSaved;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;

  @override
  String toString() {
    return 'OutfitPostModel(id: $id, userId: $userId, userName: $userName, userAvatarUrl: $userAvatarUrl, imageUrl: $imageUrl, caption: $caption, tags: $tags, likeCount: $likeCount, saveCount: $saveCount, isLiked: $isLiked, isSaved: $isSaved, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OutfitPostModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userAvatarUrl, userAvatarUrl) ||
                other.userAvatarUrl == userAvatarUrl) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.caption, caption) || other.caption == caption) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.likeCount, likeCount) ||
                other.likeCount == likeCount) &&
            (identical(other.saveCount, saveCount) ||
                other.saveCount == saveCount) &&
            (identical(other.isLiked, isLiked) || other.isLiked == isLiked) &&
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
      userName,
      userAvatarUrl,
      imageUrl,
      caption,
      const DeepCollectionEquality().hash(_tags),
      likeCount,
      saveCount,
      isLiked,
      isSaved,
      createdAt);

  /// Create a copy of OutfitPostModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OutfitPostModelImplCopyWith<_$OutfitPostModelImpl> get copyWith =>
      __$$OutfitPostModelImplCopyWithImpl<_$OutfitPostModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OutfitPostModelImplToJson(
      this,
    );
  }
}

abstract class _OutfitPostModel implements OutfitPostModel {
  const factory _OutfitPostModel(
      {required final String id,
      required final String userId,
      final String? userName,
      final String? userAvatarUrl,
      final String? imageUrl,
      final String? caption,
      final List<String> tags,
      final int likeCount,
      final int saveCount,
      final bool isLiked,
      final bool isSaved,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime createdAt}) = _$OutfitPostModelImpl;

  factory _OutfitPostModel.fromJson(Map<String, dynamic> json) =
      _$OutfitPostModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String? get userName;
  @override
  String? get userAvatarUrl;
  @override
  String? get imageUrl;
  @override
  String? get caption;
  @override
  List<String> get tags;
  @override
  int get likeCount;
  @override
  int get saveCount;
  @override
  bool get isLiked;
  @override
  bool get isSaved;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt;

  /// Create a copy of OutfitPostModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OutfitPostModelImplCopyWith<_$OutfitPostModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
