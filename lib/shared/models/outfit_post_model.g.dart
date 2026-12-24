// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outfit_post_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OutfitPostModelImpl _$$OutfitPostModelImplFromJson(
        Map<String, dynamic> json) =>
    _$OutfitPostModelImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      userName: json['userName'] as String?,
      userAvatarUrl: json['userAvatarUrl'] as String?,
      imageUrl: json['imageUrl'] as String?,
      caption: json['caption'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
      saveCount: (json['saveCount'] as num?)?.toInt() ?? 0,
      isLiked: json['isLiked'] as bool? ?? false,
      isSaved: json['isSaved'] as bool? ?? false,
      createdAt: _dateTimeFromJson(json['createdAt'] as String),
    );

Map<String, dynamic> _$$OutfitPostModelImplToJson(
        _$OutfitPostModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'userName': instance.userName,
      'userAvatarUrl': instance.userAvatarUrl,
      'imageUrl': instance.imageUrl,
      'caption': instance.caption,
      'tags': instance.tags,
      'likeCount': instance.likeCount,
      'saveCount': instance.saveCount,
      'isLiked': instance.isLiked,
      'isSaved': instance.isSaved,
      'createdAt': _dateTimeToJson(instance.createdAt),
    };
