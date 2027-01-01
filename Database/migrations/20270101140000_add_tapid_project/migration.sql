-- Permintaan pemilik 2027-01-01: tambahkan project TAP.ID Portfolio Templates (repository publik
-- HorizonMirza/TAPID-Portfolio-Templates) di bawah NALA dan di atas MR Coffee. Peran "Fullstack
-- Developer" dari pemilik; isi dan 6 gambar dari README repo. Skill baru: Astro. Tidak menghapus
-- apa pun. Aman dijalankan ulang.

INSERT INTO "Skill" ("id", "name", "categoryId", "order")
SELECT gen_random_uuid(), 'Astro', s."categoryId",
  (SELECT COALESCE(MAX("order"), 0) + 1 FROM "Skill" WHERE "categoryId" = s."categoryId")
FROM "Skill" s WHERE s."name" = 'React'
ON CONFLICT ("name") DO NOTHING;

-- beri tempat tepat setelah NALA; hanya saat TAPID belum ada supaya aman dijalankan ulang
WITH ranked AS (
  SELECT "id", "slug", row_number() OVER (ORDER BY "order", "createdAt") - 1 AS pos FROM "Project"
)
UPDATE "Project" p SET "order" = r.pos + CASE WHEN r.pos > n.pos THEN 1 ELSE 0 END
FROM ranked r, (SELECT pos FROM ranked WHERE "slug" = 'nala') n
WHERE p."id" = r."id" AND NOT EXISTS (SELECT 1 FROM "Project" WHERE "slug" = 'tapid');

INSERT INTO "Project" ("id", "slug", "title_id", "title_en", "summary_id", "summary_en", "role_id", "role_en",
  "year", "category", "demoUrl", "repoUrl", "showDemo", "showRepo", "order", "status", "publishedAt", "createdAt", "updatedAt")
SELECT gen_random_uuid(), 'tapid', 'TAP.ID Portfolio Templates', 'TAP.ID Portfolio Templates',
  'Enam template situs portofolio yang saya bangun untuk TAP.ID (Computer Science, Insurance, Management, Visual Design, Finance, dan General), dwibahasa dengan mode terang dan gelap, plus galeri untuk memilih tema.',
  'Six portfolio website templates I built for TAP.ID (Computer Science, Insurance, Management, Visual Design, Finance, and General), bilingual with light and dark mode, plus a gallery for choosing a theme.',
  'Fullstack Developer', 'Fullstack Developer', 2026, 'SOFTWARE',
  'https://horizonmirza.github.io/TAPID-Portfolio-Templates/',
  'https://github.com/HorizonMirza/TAPID-Portfolio-Templates',
  true, true, COALESCE((SELECT "order" + 1 FROM "Project" WHERE "slug" = 'nala'), 2), 'PUBLISHED', now(), now(), now()
WHERE NOT EXISTS (SELECT 1 FROM "Project" WHERE "slug" = 'tapid');

INSERT INTO "_ProjectToSkill" ("A", "B")
SELECT p."id", sk."id" FROM "Project" p, "Skill" sk
WHERE p."slug" = 'tapid' AND sk."name" IN ('Astro', 'TypeScript', 'CSS')
ON CONFLICT DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/tapid-technology', '/images/projects/tapid-technology.jpg', 'IMAGE', 'jpg', 122246, 1280, 730, 'Template Computer Science dengan contoh profil Arga Pradana', 'Computer Science template with sample profile Arga Pradana'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/tapid-technology');

UPDATE "Project" p SET "coverId" = a."id" FROM "Asset" a
WHERE p."slug" = 'tapid' AND p."coverId" IS NULL AND a."publicId" = 'local-demo/projects/tapid-technology';

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/tapid-insurance', '/images/projects/tapid-insurance.jpg', 'IMAGE', 'jpg', 103314, 1280, 730, 'Template Insurance dengan contoh profil Alya Wicaksana', 'Insurance template with sample profile Alya Wicaksana'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/tapid-insurance');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 0 FROM "Project" p, "Asset" a
WHERE p."slug" = 'tapid' AND a."publicId" = 'local-demo/projects/tapid-insurance'
ON CONFLICT ("projectId", "assetId") DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/tapid-management', '/images/projects/tapid-management.jpg', 'IMAGE', 'jpg', 111269, 1280, 730, 'Template Management dengan contoh profil Bima Santosa', 'Management template with sample profile Bima Santosa'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/tapid-management');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 1 FROM "Project" p, "Asset" a
WHERE p."slug" = 'tapid' AND a."publicId" = 'local-demo/projects/tapid-management'
ON CONFLICT ("projectId", "assetId") DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/tapid-visual-design', '/images/projects/tapid-visual-design.jpg', 'IMAGE', 'jpg', 140878, 1280, 730, 'Template Visual Design dengan contoh profil Keira Maheswari', 'Visual Design template with sample profile Keira Maheswari'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/tapid-visual-design');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 2 FROM "Project" p, "Asset" a
WHERE p."slug" = 'tapid' AND a."publicId" = 'local-demo/projects/tapid-visual-design'
ON CONFLICT ("projectId", "assetId") DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/tapid-finance', '/images/projects/tapid-finance.jpg', 'IMAGE', 'jpg', 102489, 1280, 730, 'Template Finance dengan contoh profil Rania Hartono', 'Finance template with sample profile Rania Hartono'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/tapid-finance');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 3 FROM "Project" p, "Asset" a
WHERE p."slug" = 'tapid' AND a."publicId" = 'local-demo/projects/tapid-finance'
ON CONFLICT ("projectId", "assetId") DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/tapid-general', '/images/projects/tapid-general.jpg', 'IMAGE', 'jpg', 82667, 1280, 730, 'Template General dengan contoh profil Kirana Dewi', 'General template with sample profile Kirana Dewi'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/tapid-general');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 4 FROM "Project" p, "Asset" a
WHERE p."slug" = 'tapid' AND a."publicId" = 'local-demo/projects/tapid-general'
ON CONFLICT ("projectId", "assetId") DO NOTHING;
