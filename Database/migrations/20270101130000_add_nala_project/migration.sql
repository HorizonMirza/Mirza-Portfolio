-- Permintaan pemilik 2027-01-01: tambahkan project NALA (repository publik
-- HorizonMirza/NALA-RealtimeWildfireDetectionAndVisualSpreadPredictor) di urutan kedua. Peran
-- "Frontend Developer" dari pemilik; isi dan 4 gambar dari README repo. Skill baru: Vite, PyTorch,
-- OpenCV. Tidak menghapus apa pun. Aman dijalankan ulang.

INSERT INTO "Skill" ("id", "name", "categoryId", "order")
SELECT gen_random_uuid(), 'Vite', s."categoryId",
  (SELECT COALESCE(MAX("order"), 0) + 1 FROM "Skill" WHERE "categoryId" = s."categoryId")
FROM "Skill" s WHERE s."name" = 'React'
ON CONFLICT ("name") DO NOTHING;

INSERT INTO "Skill" ("id", "name", "categoryId", "order")
SELECT gen_random_uuid(), 'PyTorch', s."categoryId",
  (SELECT COALESCE(MAX("order"), 0) + 1 FROM "Skill" WHERE "categoryId" = s."categoryId")
FROM "Skill" s WHERE s."name" = 'FastAPI'
ON CONFLICT ("name") DO NOTHING;

INSERT INTO "Skill" ("id", "name", "categoryId", "order")
SELECT gen_random_uuid(), 'OpenCV', s."categoryId",
  (SELECT COALESCE(MAX("order"), 0) + 1 FROM "Skill" WHERE "categoryId" = s."categoryId")
FROM "Skill" s WHERE s."name" = 'FastAPI'
ON CONFLICT ("name") DO NOTHING;

-- beri tempat tepat setelah GAAS; hanya saat NALA belum ada supaya aman dijalankan ulang
WITH ranked AS (
  SELECT "id", "slug", row_number() OVER (ORDER BY "order", "createdAt") - 1 AS pos FROM "Project"
)
UPDATE "Project" p SET "order" = r.pos + CASE WHEN r.pos > g.pos THEN 1 ELSE 0 END
FROM ranked r, (SELECT pos FROM ranked WHERE "slug" = 'gaas') g
WHERE p."id" = r."id" AND NOT EXISTS (SELECT 1 FROM "Project" WHERE "slug" = 'nala');

INSERT INTO "Project" ("id", "slug", "title_id", "title_en", "summary_id", "summary_en", "role_id", "role_en",
  "year", "category", "demoUrl", "repoUrl", "showDemo", "showRepo", "order", "status", "publishedAt", "createdAt", "updatedAt")
SELECT gen_random_uuid(), 'nala', 'NALA: Wildfire Detection & Spread Predictor', 'NALA: Wildfire Detection & Spread Predictor',
  'Dasbor web yang saya kerjakan bersama Nathan Valliant untuk mendeteksi api dan asap dari kamera atau video drone dengan YOLO26s, lalu memperkirakan arah sebaran api dari gerak di gambar, dengan log kejadian yang bisa diekspor.',
  'A web dashboard I built with Nathan Valliant that detects fire and smoke from a camera or drone footage with YOLO26s, then estimates where the fire may spread from motion in the picture, with an exportable event log.',
  'Frontend Developer', 'Frontend Developer', 2026, 'SOFTWARE',
  'https://nala-wildfire.vercel.app',
  'https://github.com/HorizonMirza/NALA-RealtimeWildfireDetectionAndVisualSpreadPredictor',
  true, true, COALESCE((SELECT "order" + 1 FROM "Project" WHERE "slug" = 'gaas'), 1), 'PUBLISHED', now(), now(), now()
WHERE NOT EXISTS (SELECT 1 FROM "Project" WHERE "slug" = 'nala');

INSERT INTO "_ProjectToSkill" ("A", "B")
SELECT p."id", sk."id" FROM "Project" p, "Skill" sk
WHERE p."slug" = 'nala' AND sk."name" IN ('React', 'TypeScript', 'Vite', 'Tailwind CSS', 'Python', 'FastAPI', 'PyTorch', 'OpenCV')
ON CONFLICT DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/nala-welcome', '/images/projects/nala-welcome.jpg', 'IMAGE', 'jpg', 335175, 1920, 1147, 'Layar sambutan NALA bergaya komik', 'NALA welcome screen in a comic style'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/nala-welcome');

UPDATE "Project" p SET "coverId" = a."id" FROM "Asset" a
WHERE p."slug" = 'nala' AND p."coverId" IS NULL AND a."publicId" = 'local-demo/projects/nala-welcome';

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/nala-dashboard', '/images/projects/nala-dashboard.jpg', 'IMAGE', 'jpg', 262707, 1920, 1147, 'Dasbor NALA mode live stream dengan pengaturan deteksi dan log kejadian', 'NALA live stream dashboard with detection settings and an event log'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/nala-dashboard');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 0 FROM "Project" p, "Asset" a
WHERE p."slug" = 'nala' AND a."publicId" = 'local-demo/projects/nala-dashboard'
ON CONFLICT ("projectId", "assetId") DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/nala-offline', '/images/projects/nala-offline.jpg', 'IMAGE', 'jpg', 301716, 1920, 1147, 'Dasbor NALA mode unggah foto atau video', 'NALA dashboard in photo or video upload mode'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/nala-offline');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 1 FROM "Project" p, "Asset" a
WHERE p."slug" = 'nala' AND a."publicId" = 'local-demo/projects/nala-offline'
ON CONFLICT ("projectId", "assetId") DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/nala-notfound', '/images/projects/nala-notfound.jpg', 'IMAGE', 'jpg', 330745, 1920, 1147, 'Halaman 404 NALA bergaya komik', 'NALA comic-style 404 page'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/nala-notfound');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 2 FROM "Project" p, "Asset" a
WHERE p."slug" = 'nala' AND a."publicId" = 'local-demo/projects/nala-notfound'
ON CONFLICT ("projectId", "assetId") DO NOTHING;
