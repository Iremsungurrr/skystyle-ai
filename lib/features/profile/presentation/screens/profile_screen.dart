import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/providers/auth_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/sound_utils.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../../../social/presentation/widgets/post_card.dart';
import '../../../../shared/models/outfit_post_model.dart';
import '../providers/profile_provider.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserSyncProvider);
    final state = ref.watch(profileProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: NestedScrollView(
        headerSliverBuilder: (ctx, _) => [
          SliverAppBar(
            pinned: true,
            backgroundColor:
                isDark ? AppColors.darkBackground : AppColors.background,
            elevation: 0,
            title: Text(
              user?.displayName ?? 'Profil',
              style: AppTextStyles.titleLarge
                  .copyWith(fontWeight: FontWeight.w700),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.logout_rounded, size: 20),
                color: AppColors.textSecondary,
                tooltip: 'Çıkış Yap',
                onPressed: () async {
                  SoundUtils.playTap();
                  final confirm = await _confirmLogout(context);
                  if (confirm == true && context.mounted) {
                    await ref.read(authNotifierProvider.notifier).signOut();
                  }
                },
              ),
            ],
          ),

          // ── Profile Header ─────────────────────────
          SliverToBoxAdapter(
            child: _ProfileHeader(
              user: user,
              state: state,
              onEditProfile: () => _showEditSheet(context, user?.displayName, state.bio),
              onChangeAvatar: () => _pickAvatar(),
            ).animate().fadeIn(duration: 400.ms),
          ),

          // ── Style Section ──────────────────────────
          SliverToBoxAdapter(
            child: _StyleSection()
                .animate()
                .fadeIn(delay: 100.ms, duration: 400.ms),
          ),

          // ── Tab Bar ───────────────────────────────
          SliverPersistentHeader(
            pinned: true,
            delegate: _StickyTabBarDelegate(
              TabBar(
                controller: _tabController,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.textSecondary,
                indicatorColor: AppColors.primary,
                indicatorWeight: 2,
                tabs: const [
                  Tab(icon: Icon(Icons.grid_view_rounded, size: 22)),
                  Tab(icon: Icon(Icons.bookmark_outline_rounded, size: 22)),
                ],
              ),
              isDark: isDark,
            ),
          ),
        ],
        body: state.isLoading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : TabBarView(
                controller: _tabController,
                children: [
                  _PostsGrid(
                    posts: state.posts,
                    emptyMessage: 'Henüz gönderin yok',
                    emptyIcon: Icons.add_photo_alternate_outlined,
                  ),
                  _PostsGrid(
                    posts: state.savedPosts,
                    emptyMessage: 'Henüz kaydettiğin gönderi yok',
                    emptyIcon: Icons.bookmark_border_rounded,
                  ),
                ],
              ),
      ),
    );
  }

  Future<bool?> _confirmLogout(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Çıkış Yap'),
        content: const Text('Hesabından çıkmak istediğine emin misin?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Çıkış Yap'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickAvatar() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 85,
    );
    if (picked == null) return;
    await ref.read(profileProvider.notifier).uploadAvatar(File(picked.path));
  }

  void _showEditSheet(BuildContext context, String? currentName, String? currentBio) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _EditProfileSheet(
        currentName: currentName,
        currentBio: currentBio,
        onSave: ({required String name, required String bio}) async {
          await ref.read(profileProvider.notifier).updateProfile(
                displayName: name.isNotEmpty ? name : null,
                bio: bio,
              );
        },
      ),
    );
  }

}

// ── Profile Header ─────────────────────────────────────

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.user,
    required this.state,
    required this.onEditProfile,
    required this.onChangeAvatar,
  });

  final dynamic user;
  final ProfileState state;
  final VoidCallback onEditProfile;
  final VoidCallback onChangeAvatar;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar + stats
          Row(
            children: [
              // Avatar
              GestureDetector(
                onTap: onChangeAvatar,
                child: Stack(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primaryContainer,
                      ),
                      child: ClipOval(
                        child: state.avatarUrl != null
                            ? CachedNetworkImage(
                                imageUrl: state.avatarUrl!,
                                fit: BoxFit.cover,
                                errorWidget: (_, __, ___) => const Icon(
                                  Icons.person,
                                  size: 40,
                                  color: AppColors.primary,
                                ),
                              )
                            : const Icon(
                                Icons.person,
                                size: 40,
                                color: AppColors.primary,
                              ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isDark
                                ? AppColors.darkBackground
                                : AppColors.background,
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.camera_alt_rounded,
                          size: 13,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 24),

              // Stats
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _StatColumn(
                      value: state.posts.length,
                      label: 'Gönderi',
                    ),
                    _StatColumn(
                      value: state.followerCount,
                      label: 'Takipçi',
                    ),
                    _StatColumn(
                      value: state.followingCount,
                      label: 'Takip',
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Name
          Text(
            user?.displayName ?? 'Kullanıcı',
            style: AppTextStyles.titleMedium
                .copyWith(fontWeight: FontWeight.w700),
          ),

          // Bio
          if (state.bio != null && state.bio!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              state.bio!,
              style: AppTextStyles.bodySmall
                  .copyWith(color: AppColors.textSecondary),
            ),
          ],

          const SizedBox(height: 12),

          // Edit button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onEditProfile,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textPrimary,
                side: BorderSide(
                  color: isDark ? AppColors.darkOutline : AppColors.outline,
                ),
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                'Profili Düzenle',
                style: AppTextStyles.labelMedium
                    .copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ),

          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

// ── Stat Column ────────────────────────────────────────

class _StatColumn extends StatelessWidget {
  const _StatColumn({required this.value, required this.label});
  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          _format(value),
          style: AppTextStyles.titleMedium
              .copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTextStyles.labelSmall
              .copyWith(color: AppColors.textSecondary, fontSize: 11),
        ),
      ],
    );
  }

  String _format(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}B';
    return '$n';
  }
}

// ── Style Section (inline) ─────────────────────────────

class _StyleSection extends StatefulWidget {
  const _StyleSection();

  @override
  State<_StyleSection> createState() => _StyleSectionState();
}

class _StyleSectionState extends State<_StyleSection> {
  String _selectedGender = 'prefer_not_to_say';
  final Set<String> _selectedStyles = {'casual', 'minimalist'};
  final Set<String> _selectedColors = {};

  static const _genders = [
    ('female', 'Kadın'),
    ('male', 'Erkek'),
    ('non-binary', 'Non-binary'),
    ('prefer_not_to_say', 'Belirtmek istemiyorum'),
  ];

  static const _styles = [
    ('casual', 'Casual'),
    ('formal', 'Formal'),
    ('streetwear', 'Streetwear'),
    ('minimalist', 'Minimalist'),
    ('sporty', 'Sporty'),
    ('vintage', 'Vintage'),
    ('bohemian', 'Bohemian'),
  ];

  static const _colors = [
    ('Siyah', Color(0xFF1A1A1A)),
    ('Beyaz', Color(0xFFF5F5F5)),
    ('Bej', Color(0xFFD4B896)),
    ('Lacivert', Color(0xFF1B2A4A)),
    ('Gri', Color(0xFF9E9E9E)),
    ('Kırmızı', Color(0xFFE53935)),
    ('Yeşil', Color(0xFF4CAF50)),
    ('Mavi', Color(0xFF2196F3)),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Cinsiyet', style: AppTextStyles.labelLarge),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _genders.map((g) {
              final selected = _selectedGender == g.$1;
              return _Chip(
                label: g.$2,
                selected: selected,
                onTap: () {
                  SoundUtils.playTap();
                  setState(() => _selectedGender = g.$1);
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 20),
          Text('Stil Tercihlerim', style: AppTextStyles.labelLarge),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _styles.map((s) {
              final selected = _selectedStyles.contains(s.$1);
              return _Chip(
                label: s.$2,
                selected: selected,
                onTap: () {
                  SoundUtils.playTap();
                  setState(() => selected
                      ? _selectedStyles.remove(s.$1)
                      : _selectedStyles.add(s.$1));
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 20),
          Text('Favori Renklerim', style: AppTextStyles.labelLarge),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _colors.map((c) {
              final selected = _selectedColors.contains(c.$1);
              return GestureDetector(
                onTap: () {
                  SoundUtils.playTap();
                  setState(() => selected
                      ? _selectedColors.remove(c.$1)
                      : _selectedColors.add(c.$1));
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: c.$2,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected ? AppColors.primary : Colors.transparent,
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: c.$2.withValues(alpha: 0.4),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: selected
                      ? const Icon(Icons.check, color: Colors.white, size: 16)
                      : null,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

// ── Sticky TabBar ──────────────────────────────────────

class _StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  const _StickyTabBarDelegate(this.tabBar, {required this.isDark});
  final TabBar tabBar;
  final bool isDark;

  @override
  double get minExtent => tabBar.preferredSize.height + 1;
  @override
  double get maxExtent => tabBar.preferredSize.height + 1;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: isDark ? AppColors.darkBackground : AppColors.background,
      child: Column(
        children: [
          Divider(
            height: 1,
            color: isDark ? AppColors.darkOutline : AppColors.outlineVariant,
          ),
          tabBar,
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(_StickyTabBarDelegate old) => false;
}

// ── Posts Grid ─────────────────────────────────────────

class _PostsGrid extends StatelessWidget {
  const _PostsGrid({
    required this.posts,
    required this.emptyMessage,
    required this.emptyIcon,
  });

  final List<OutfitPostModel> posts;
  final String emptyMessage;
  final IconData emptyIcon;

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(emptyIcon, size: 56, color: AppColors.textTertiary),
            const SizedBox(height: 12),
            Text(
              emptyMessage,
              style: AppTextStyles.bodyMedium
                  .copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 1.5,
        crossAxisSpacing: 1.5,
      ),
      itemCount: posts.length,
      itemBuilder: (ctx, i) {
        final post = posts[i];
        return _Thumbnail(post: post);
      },
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.post});
  final OutfitPostModel post;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showPostDetail(context, post),
      child: post.imageUrl != null
          ? CachedNetworkImage(
              imageUrl: post.imageUrl!,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(
                color: AppColors.surfaceVariant,
              ),
              errorWidget: (_, __, ___) => _PlaceholderTile(post: post),
            )
          : _PlaceholderTile(post: post),
    );
  }

  void _showPostDetail(BuildContext context, OutfitPostModel post) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        builder: (ctx, ctrl) => Container(
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.darkSurface
                : AppColors.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SingleChildScrollView(
            controller: ctrl,
            child: Column(
              children: [
                const SizedBox(height: 8),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.outline,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 8),
                PostCard(
                  post: post,
                  currentUserId: post.userId,
                  imageAspectRatio: 1,
                  onLike: () {},
                  onSave: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PlaceholderTile extends StatelessWidget {
  const _PlaceholderTile({required this.post});
  final OutfitPostModel post;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primaryContainer,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.checkroom_outlined,
                size: 28, color: AppColors.primary),
            if (post.caption != null) ...[
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  post.caption!,
                  style: const TextStyle(fontSize: 9, color: AppColors.primary),
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Edit Profile Sheet ─────────────────────────────────

class _EditProfileSheet extends StatefulWidget {
  const _EditProfileSheet({
    required this.currentName,
    required this.currentBio,
    required this.onSave,
  });
  final String? currentName;
  final String? currentBio;
  final Future<void> Function({required String name, required String bio})
      onSave;

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _bioCtrl;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.currentName ?? '');
    _bioCtrl = TextEditingController(text: widget.currentBio ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _bioCtrl.dispose();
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
            'Profili Düzenle',
            style: AppTextStyles.titleMedium
                .copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _nameCtrl,
            decoration: InputDecoration(
              labelText: 'İsim',
              prefixIcon: const Icon(Icons.person_outline_rounded),
              filled: true,
              fillColor: isDark
                  ? AppColors.darkSurfaceVariant
                  : AppColors.surfaceVariant,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
            textCapitalization: TextCapitalization.words,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _bioCtrl,
            decoration: InputDecoration(
              labelText: 'Bio',
              hintText: 'Kendini birkaç kelimeyle anlat...',
              hintStyle:
                  AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary),
              prefixIcon: const Icon(Icons.edit_note_rounded),
              filled: true,
              fillColor: isDark
                  ? AppColors.darkSurfaceVariant
                  : AppColors.surfaceVariant,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
            maxLines: 3,
            maxLength: 150,
            textCapitalization: TextCapitalization.sentences,
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _saving
                ? null
                : () async {
                    setState(() => _saving = true);
                    await widget.onSave(
                      name: _nameCtrl.text.trim(),
                      bio: _bioCtrl.text.trim(),
                    );
                    if (mounted) Navigator.of(context).pop();
                  },
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: _saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : const Text(
                    'Kaydet',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Style Preferences Sheet ────────────────────────────

class _StylePreferencesSheet extends ConsumerStatefulWidget {
  const _StylePreferencesSheet();

  @override
  ConsumerState<_StylePreferencesSheet> createState() =>
      _StylePreferencesSheetState();
}

class _StylePreferencesSheetState
    extends ConsumerState<_StylePreferencesSheet> {
  String _selectedGender = 'prefer_not_to_say';
  final Set<String> _selectedStyles = {'casual', 'minimalist'};
  final Set<String> _selectedColors = {};

  static const _genders = [
    ('female', 'Kadın'),
    ('male', 'Erkek'),
    ('non-binary', 'Non-binary'),
    ('prefer_not_to_say', 'Belirtmek istemiyorum'),
  ];

  static const _styles = [
    ('casual', 'Casual'),
    ('formal', 'Formal'),
    ('streetwear', 'Streetwear'),
    ('minimalist', 'Minimalist'),
    ('sporty', 'Sporty'),
    ('vintage', 'Vintage'),
    ('bohemian', 'Bohemian'),
  ];

  static const _colors = [
    ('Siyah', Color(0xFF1A1A1A)),
    ('Beyaz', Color(0xFFF5F5F5)),
    ('Bej', Color(0xFFD4B896)),
    ('Lacivert', Color(0xFF1B2A4A)),
    ('Gri', Color(0xFF9E9E9E)),
    ('Kırmızı', Color(0xFFE53935)),
    ('Yeşil', Color(0xFF4CAF50)),
    ('Mavi', Color(0xFF2196F3)),
  ];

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
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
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
              'Stil Tercihlerim',
              style: AppTextStyles.titleMedium
                  .copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 20),

            Text('Cinsiyet', style: AppTextStyles.labelLarge),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _genders.map((g) {
                final selected = _selectedGender == g.$1;
                return _Chip(
                  label: g.$2,
                  selected: selected,
                  onTap: () => setState(() => _selectedGender = g.$1),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),
            Text('Estetik Stiller', style: AppTextStyles.labelLarge),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _styles.map((s) {
                final selected = _selectedStyles.contains(s.$1);
                return _Chip(
                  label: s.$2,
                  selected: selected,
                  onTap: () => setState(() => selected
                      ? _selectedStyles.remove(s.$1)
                      : _selectedStyles.add(s.$1)),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),
            Text('Favori Renkler', style: AppTextStyles.labelLarge),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _colors.map((c) {
                final selected = _selectedColors.contains(c.$1);
                return GestureDetector(
                  onTap: () => setState(() => selected
                      ? _selectedColors.remove(c.$1)
                      : _selectedColors.add(c.$1)),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: c.$2,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: selected
                            ? AppColors.primary
                            : Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: selected
                        ? const Icon(Icons.check, color: Colors.white, size: 16)
                        : null,
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'Kaydet',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.outline,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : AppColors.textSecondary,
            fontSize: 13,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
