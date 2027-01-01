-- Permintaan pemilik 2027-01-01: tambahkan project Moodio (repository publik
-- HorizonMirza/Moodio-RealTimeMultimodalSpeechEmotionRecognition) di urutan ketiga, di bawah NALA.
-- Peran "Frontend Developer" dari pemilik; isi dan 4 gambar dari README repo. Semua skill sudah ada.
-- Tidak menghapus apa pun. Aman dijalankan ulang.

-- beri tempat tepat setelah NALA; hanya saat Moodio belum ada supaya aman dijalankan ulang
WITH ranked AS (
  SELECT "id", "slug", row_number() OVER (ORDER BY "order", "createdAt") - 1 AS pos FROM "Project"
)
UPDATE "Project" p SET "order" = r.pos + CASE WHEN r.pos > n.pos THEN 1 ELSE 0 END
FROM ranked r, (SELECT pos FROM ranked WHERE "slug" = 'nala') n
WHERE p."id" = r."id" AND NOT EXISTS (SELECT 1 FROM "Project" WHERE "slug" = 'moodio');

INSERT INTO "Project" ("id", "slug", "title_id", "title_en", "summary_id", "summary_en", "role_id", "role_en",
  "year", "category", "demoUrl", "repoUrl", "showDemo", "showRepo", "order", "status", "publishedAt", "createdAt", "updatedAt")
SELECT gen_random_uuid(), 'moodio', 'Moodio: Real-Time Speech Emotion Recognition', 'Moodio: Real-Time Speech Emotion Recognition',
  'Dasbor web yang saya kerjakan bersama Muhammad Nizwa dan Nathan Valliant untuk mengenali emosi (marah, senang, sedih, netral) dari suara secara real-time, dengan menggabungkan ciri suara dan transkrip ucapan.',
  'A web dashboard I built with Muhammad Nizwa and Nathan Valliant that recognizes emotion (angry, happy, sad, neutral) from speech in real time by combining voice features with the speech transcript.',
  'Frontend Developer', 'Frontend Developer', 2026, 'SOFTWARE',
  'https://moodio-cs.vercel.app',
  'https://github.com/HorizonMirza/Moodio-RealTimeMultimodalSpeechEmotionRecognition',
  true, true, COALESCE((SELECT "order" + 1 FROM "Project" WHERE "slug" = 'nala'), 2), 'PUBLISHED', now(), now(), now()
WHERE NOT EXISTS (SELECT 1 FROM "Project" WHERE "slug" = 'moodio');

INSERT INTO "_ProjectToSkill" ("A", "B")
SELECT p."id", sk."id" FROM "Project" p, "Skill" sk
WHERE p."slug" = 'moodio' AND sk."name" IN ('React', 'JavaScript', 'Vite', 'Tailwind CSS', 'Python', 'FastAPI', 'PyTorch')
ON CONFLICT DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/moodio-welcome', '/images/projects/moodio-welcome.jpg', 'IMAGE', 'jpg', 81600, 1920, 1147, 'Layar sambutan Moodio', 'Moodio welcome screen'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/moodio-welcome');

UPDATE "Project" p SET "coverId" = a."id" FROM "Asset" a
WHERE p."slug" = 'moodio' AND p."coverId" IS NULL AND a."publicId" = 'local-demo/projects/moodio-welcome';

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/moodio-dashboard', '/images/projects/moodio-dashboard.jpg', 'IMAGE', 'jpg', 122128, 1920, 1147, 'Dasbor live Moodio dengan transkrip dan deteksi emosi', 'Moodio live dashboard with transcript and emotion detection'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/moodio-dashboard');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 0 FROM "Project" p, "Asset" a
WHERE p."slug" = 'moodio' AND a."publicId" = 'local-demo/projects/moodio-dashboard'
ON CONFLICT ("projectId", "assetId") DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/moodio-light', '/images/projects/moodio-light.jpg', 'IMAGE', 'jpg', 110793, 1920, 1147, 'Moodio mode terang berbahasa Indonesia', 'Moodio light mode in Indonesian'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/moodio-light');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 1 FROM "Project" p, "Asset" a
WHERE p."slug" = 'moodio' AND a."publicId" = 'local-demo/projects/moodio-light'
ON CONFLICT ("projectId", "assetId") DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/moodio-notfound', '/images/projects/moodio-notfound.jpg', 'IMAGE', 'jpg', 77771, 1920, 1147, 'Halaman 404 Moodio', 'Moodio 404 page'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/moodio-notfound');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 2 FROM "Project" p, "Asset" a
WHERE p."slug" = 'moodio' AND a."publicId" = 'local-demo/projects/moodio-notfound'
ON CONFLICT ("projectId", "assetId") DO NOTHING;
