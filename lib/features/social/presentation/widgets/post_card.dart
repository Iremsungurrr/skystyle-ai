import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/models/outfit_post_model.dart';
import '../providers/social_provider.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.post,
    required this.onLike,
    required this.onSave,
    required this.currentUserId,
    this.onDelete,
    this.imageAspectRatio,
  });

  final OutfitPostModel post;
  final VoidCallback onLike;
  final VoidCallback onSave;
  final String? currentUserId;
  final VoidCallback? onDelete;
  final double? imageAspectRatio;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isOwner = currentUserId == post.userId;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: user info + options
          _PostHeader(post: post, isOwner: isOwner, onDelete: onDelete),

          // Image — aspect ratio driven (masonry) or fixed height fallback
          _buildImage(isDark),

          // Caption + tags
          if (post.caption != null && post.caption!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
              child: Text(
                post.caption!,
                style: AppTextStyles.bodySmall,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          if (post.tags.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 6, 14, 0),
              child: Wrap(
                spacing: 4,
                runSpacing: 2,
                children: post.tags
                    .map(
                      (t) => Text(
                        '#$t',
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.primary,
                          fontSize: 11,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),

          // Actions row
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
            child: Row(
              children: [
                _ActionButton(
                  icon: post.isLiked
                      ? Icons.favorite_rounded
                      : Icons.favorite_outline_rounded,
                  count: post.likeCount,
                  color: post.isLiked ? Colors.red : AppColors.textSecondary,
                  onTap: onLike,
                ),
                const SizedBox(width: 4),
                _ActionButton(
                  icon: post.isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_outline_rounded,
                  count: post.saveCount,
                  color: post.isSaved
                      ? AppColors.accent
                      : AppColors.textSecondary,
                  onTap: onSave,
                ),
                const Spacer(),
                Text(
                  DateFormat('dd MMM', 'tr_TR').format(post.createdAt),
                  style: AppTextStyles.labelSmall
                      .copyWith(color: AppColors.textTertiary, fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 350.ms)
        .slideY(begin: 0.08, end: 0, duration: 300.ms, curve: Curves.easeOut);
  }

  Widget _buildImage(bool isDark) {
    final placeholder = Container(
      color: isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
    );
    final errorWidget = Container(
      color: isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
      child: const Icon(Icons.broken_image_outlined,
          color: AppColors.textTertiary, size: 40),
    );
    final noImageWidget = Container(
      color: isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
      child: Center(
        child: Icon(Icons.checkroom_outlined,
            size: 48, color: AppColors.primary.withValues(alpha: 0.5)),
      ),
    );

    if (imageAspectRatio != null) {
      return AspectRatio(
        aspectRatio: imageAspectRatio!,
        child: post.imageUrl != null
            ? CachedNetworkImage(
                imageUrl: post.imageUrl!,
                fit: BoxFit.cover,
                placeholder: (_, __) => placeholder,
                errorWidget: (_, __, ___) => errorWidget,
              )
            : noImageWidget,
      );
    }

    return SizedBox(
      height: 175,
      width: double.infinity,
      child: post.imageUrl != null
          ? CachedNetworkImage(
              imageUrl: post.imageUrl!,
              fit: BoxFit.cover,
              placeholder: (_, __) => placeholder,
              errorWidget: (_, __, ___) => errorWidget,
            )
          : noImageWidget,
    );
  }
}

// ── Header ────────────────────────────────────────────

class _PostHeader extends StatelessWidget {
  const _PostHeader({
    required this.post,
    required this.isOwner,
    this.onDelete,
  });

  final OutfitPostModel post;
  final bool isOwner;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.primaryContainer,
            backgroundImage: post.userAvatarUrl != null
                ? CachedNetworkImageProvider(post.userAvatarUrl!)
                : null,
            child: post.userAvatarUrl == null
                ? Text(
                    (post.userName ?? '?')[0].toUpperCase(),
                    style: AppTextStyles.labelMedium.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              post.userName ?? 'Kullanıcı',
              style: AppTextStyles.labelMedium
                  .copyWith(fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (!isOwner && post.userId != 'demo')
            _FollowChip(targetUserId: post.userId),
          if (isOwner && onDelete != null)
            IconButton(
              icon: const Icon(Icons.more_vert_rounded, size: 18),
              color: AppColors.textTertiary,
              onPressed: () => _showOptions(context),
            ),
        ],
      ),
    );
  }

  void _showOptions(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.darkSurface
              : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            ListTile(
              leading: const Icon(Icons.delete_outline_rounded,
                  color: AppColors.error),
              title: Text('Gönderiyi Sil',
                  style: AppTextStyles.bodyMedium
                      .copyWith(color: AppColors.error)),
              onTap: () {
                Navigator.of(context).pop();
                onDelete?.call();
              },
            ),
            ListTile(
              leading: const Icon(Icons.close_rounded),
              title: Text('Vazgeç',
                  style: AppTextStyles.bodyMedium),
              onTap: () => Navigator.of(context).pop(),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

// ── Follow Chip ───────────────────────────────────────

class _FollowChip extends ConsumerWidget {
  const _FollowChip({required this.targetUserId});
  final String targetUserId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(followProvider(targetUserId));
    if (state.isLoading) return const SizedBox.shrink();
    final following = state.isFollowing;
    return GestureDetector(
      onTap: () =>
          ref.read(followProvider(targetUserId).notifier).toggle(),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: following ? AppColors.primaryContainer : AppColors.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          following ? 'Takipte' : 'Takip Et',
          style: TextStyle(
            color: following ? AppColors.primary : Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// ── Action Button ─────────────────────────────────────

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.count,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final int count;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 4),
            Text(
              '$count',
              style: AppTextStyles.labelSmall
                  .copyWith(color: color, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Create Post Bottom Sheet ───────────────────────────

class CreatePostBottomSheet extends StatefulWidget {
  const CreatePostBottomSheet({super.key, this.imageUrl});

  final String? imageUrl;

  static Future<void> show(
    BuildContext context, {
    String? imageUrl,
    required void Function({
      String? imageUrl,
      String? caption,
      List<String> tags,
    }) onCreate,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _CreatePostSheetWrapper(
        imageUrl: imageUrl,
        onCreate: onCreate,
      ),
    );
  }

  @override
  State<CreatePostBottomSheet> createState() => _CreatePostBottomSheetState();
}

class _CreatePostSheetWrapper extends StatelessWidget {
  const _CreatePostSheetWrapper({this.imageUrl, required this.onCreate});

  final String? imageUrl;
  final void Function({
    String? imageUrl,
    String? caption,
    List<String> tags,
  }) onCreate;

  @override
  Widget build(BuildContext context) {
    return CreatePostBottomSheet(imageUrl: imageUrl);
  }
}

class _CreatePostBottomSheetState extends State<CreatePostBottomSheet> {
  final _captionController = TextEditingController();
  final _tagController = TextEditingController();
  final _tags = <String>[];

  @override
  void dispose() {
    _captionController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final viewInsets = MediaQuery.of(context).viewInsets;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(24, 16, 24, 24 + viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Feed\'e Paylaş',
            style:
                AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _captionController,
            decoration: InputDecoration(
              hintText: 'Kombinin hakkında bir şey yaz...',
              hintStyle: AppTextStyles.bodySmall
                  .copyWith(color: AppColors.textTertiary),
              filled: true,
              fillColor: isDark
                  ? AppColors.darkSurfaceVariant
                  : AppColors.surfaceVariant,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(14),
            ),
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
          ),
          const SizedBox(height: 12),
          // Tag input
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _tagController,
                  decoration: InputDecoration(
                    hintText: 'Etiket ekle (ör: minimalist)',
                    hintStyle: AppTextStyles.bodySmall
                        .copyWith(color: AppColors.textTertiary),
                    filled: true,
                    fillColor: isDark
                        ? AppColors.darkSurfaceVariant
                        : AppColors.surfaceVariant,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    prefixText: '# ',
                    prefixStyle: AppTextStyles.bodyMedium
                        .copyWith(color: AppColors.primary),
                  ),
                  onSubmitted: (_) => _addTag(),
                  textInputAction: TextInputAction.done,
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: _addTag,
                icon: const Icon(Icons.add_rounded),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ),
          if (_tags.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              children: _tags
                  .map(
                    (t) => Chip(
                      label: Text('#$t',
                          style: AppTextStyles.labelSmall
                              .copyWith(color: AppColors.primary)),
                      deleteIcon:
                          const Icon(Icons.close_rounded, size: 14),
                      onDeleted: () => setState(() => _tags.remove(t)),
                      backgroundColor: AppColors.primaryContainer,
                      side: BorderSide.none,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  )
                  .toList(),
            ),
          ],
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _submit,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text(
              'Paylaş',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }

  void _addTag() {
    final tag = _tagController.text.trim().toLowerCase();
    if (tag.isNotEmpty && !_tags.contains(tag)) {
      setState(() => _tags.add(tag));
    }
    _tagController.clear();
  }

  void _submit() {
    Navigator.of(context).pop({
      'caption': _captionController.text.trim(),
      'tags': List<String>.from(_tags),
    });
  }
}
