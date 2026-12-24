-- =====================================================================
-- FAZ 4: Sosyal Özellikler — outfit_posts, post_likes, post_saves, user_follows
-- Supabase Dashboard → SQL Editor'da çalıştır
-- =====================================================================

-- ── outfit_posts ─────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS outfit_posts (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id         UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  user_name       TEXT,
  user_avatar_url TEXT,
  image_url       TEXT,
  caption         TEXT,
  tags            TEXT[]  DEFAULT '{}' NOT NULL,
  like_count      INTEGER DEFAULT 0   NOT NULL,
  save_count      INTEGER DEFAULT 0   NOT NULL,
  created_at      TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE outfit_posts ENABLE ROW LEVEL SECURITY;

CREATE POLICY "outfit_posts: herkes görebilir"
  ON outfit_posts FOR SELECT USING (true);

CREATE POLICY "outfit_posts: sadece sahip ekleyebilir"
  ON outfit_posts FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "outfit_posts: sadece sahip silebilir"
  ON outfit_posts FOR DELETE USING (auth.uid() = user_id);

-- ── post_likes ────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS post_likes (
  id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  post_id    UUID NOT NULL REFERENCES outfit_posts(id) ON DELETE CASCADE,
  user_id    UUID NOT NULL REFERENCES auth.users(id)  ON DELETE CASCADE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(post_id, user_id)
);

ALTER TABLE post_likes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "post_likes: herkes görebilir"
  ON post_likes FOR SELECT USING (true);

CREATE POLICY "post_likes: kullanıcı kendi beğenilerini yönetebilir"
  ON post_likes FOR ALL USING (auth.uid() = user_id);

-- ── post_saves ────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS post_saves (
  id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  post_id    UUID NOT NULL REFERENCES outfit_posts(id) ON DELETE CASCADE,
  user_id    UUID NOT NULL REFERENCES auth.users(id)  ON DELETE CASCADE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(post_id, user_id)
);

ALTER TABLE post_saves ENABLE ROW LEVEL SECURITY;

CREATE POLICY "post_saves: kullanıcı kendi kayıtlarını görebilir"
  ON post_saves FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "post_saves: kullanıcı kendi kayıtlarını yönetebilir"
  ON post_saves FOR ALL USING (auth.uid() = user_id);

-- ── user_follows ──────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS user_follows (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  follower_id  UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  following_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  created_at   TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(follower_id, following_id)
);

ALTER TABLE user_follows ENABLE ROW LEVEL SECURITY;

CREATE POLICY "user_follows: herkes görebilir"
  ON user_follows FOR SELECT USING (true);

CREATE POLICY "user_follows: kullanıcı kendi takiplerini yönetebilir"
  ON user_follows FOR ALL USING (auth.uid() = follower_id);

-- ── RPC: like count atomik güncelleme ────────────────────────────────
CREATE OR REPLACE FUNCTION increment_like_count(p_post_id UUID)
RETURNS VOID AS $$
  UPDATE outfit_posts SET like_count = like_count + 1 WHERE id = p_post_id;
$$ LANGUAGE SQL SECURITY DEFINER;

CREATE OR REPLACE FUNCTION decrement_like_count(p_post_id UUID)
RETURNS VOID AS $$
  UPDATE outfit_posts SET like_count = GREATEST(0, like_count - 1) WHERE id = p_post_id;
$$ LANGUAGE SQL SECURITY DEFINER;

-- ── RPC: save count atomik güncelleme ────────────────────────────────
CREATE OR REPLACE FUNCTION increment_save_count(p_post_id UUID)
RETURNS VOID AS $$
  UPDATE outfit_posts SET save_count = save_count + 1 WHERE id = p_post_id;
$$ LANGUAGE SQL SECURITY DEFINER;

CREATE OR REPLACE FUNCTION decrement_save_count(p_post_id UUID)
RETURNS VOID AS $$
  UPDATE outfit_posts SET save_count = GREATEST(0, save_count - 1) WHERE id = p_post_id;
$$ LANGUAGE SQL SECURITY DEFINER;

-- ── İndeksler (performans) ────────────────────────────────────────────
CREATE INDEX IF NOT EXISTS idx_outfit_posts_user_id    ON outfit_posts(user_id);
CREATE INDEX IF NOT EXISTS idx_outfit_posts_created_at ON outfit_posts(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_post_likes_post_id      ON post_likes(post_id);
CREATE INDEX IF NOT EXISTS idx_post_likes_user_id      ON post_likes(user_id);
CREATE INDEX IF NOT EXISTS idx_post_saves_user_id      ON post_saves(user_id);
CREATE INDEX IF NOT EXISTS idx_user_follows_follower   ON user_follows(follower_id);
CREATE INDEX IF NOT EXISTS idx_user_follows_following  ON user_follows(following_id);
