-- Atas permintaan pemilik: project MR Coffee disesuaikan dengan repository
-- HorizonMirza/MR-Coffee (peran, ringkasan, teknologi, dan galeri menjadi 4 gambar bersama sampul).
-- Hanya memperbarui dan menambah, tidak menghapus apa pun. Aman dijalankan ulang.

UPDATE "Project" SET
  "role_id" = 'UI/UX Designer & Frontend Developer',
  "role_en" = 'UI/UX Designer & Frontend Developer',
  "title_id" = 'MR Coffee',
  "title_en" = 'MR Coffee',
  "summary_id" = 'Website kedai kopi yang saya desain di Figma dan bangun dengan HTML, CSS, dan JavaScript: menu dengan pencarian dan filter kategori, keranjang belanja, halaman promo, dan cerita kedai.',
  "summary_en" = 'A coffee shop website I designed in Figma and built with HTML, CSS, and JavaScript, with a searchable menu and category filters, a shopping cart, a promo page, and the shop''s story.',
  "updatedAt" = now()
WHERE "slug" = 'mr-coffee';

INSERT INTO "_ProjectToSkill" ("A", "B")
SELECT p."id", sk."id" FROM "Project" p, "Skill" sk
WHERE p."slug" = 'mr-coffee' AND sk."name" = 'Figma'
ON CONFLICT DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/mr-coffee-menu', '/images/projects/mr-coffee-menu.jpg', 'IMAGE', 'jpg', 120068, 2051, 1104, 'Halaman menu MR Coffee dengan pencarian dan filter kategori', 'MR Coffee menu page with search and category filters'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/mr-coffee-menu');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 0 FROM "Project" p, "Asset" a
WHERE p."slug" = 'mr-coffee' AND a."publicId" = 'local-demo/projects/mr-coffee-menu'
ON CONFLICT ("projectId", "assetId") DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/mr-coffee-promo', '/images/projects/mr-coffee-promo.jpg', 'IMAGE', 'jpg', 180506, 2051, 1104, 'Halaman promo MR Coffee', 'MR Coffee promo page'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/mr-coffee-promo');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 1 FROM "Project" p, "Asset" a
WHERE p."slug" = 'mr-coffee' AND a."publicId" = 'local-demo/projects/mr-coffee-promo'
ON CONFLICT ("projectId", "assetId") DO NOTHING;

INSERT INTO "Asset" ("id", "publicId", "url", "kind", "format", "bytes", "width", "height", "alt_id", "alt_en")
SELECT gen_random_uuid(), 'local-demo/projects/mr-coffee-about', '/images/projects/mr-coffee-about.jpg', 'IMAGE', 'jpg', 129601, 2051, 1104, 'Halaman Tentang MR Coffee', 'MR Coffee About page'
WHERE NOT EXISTS (SELECT 1 FROM "Asset" WHERE "publicId" = 'local-demo/projects/mr-coffee-about');

INSERT INTO "ProjectImage" ("id", "projectId", "assetId", "order")
SELECT gen_random_uuid(), p."id", a."id", 2 FROM "Project" p, "Asset" a
WHERE p."slug" = 'mr-coffee' AND a."publicId" = 'local-demo/projects/mr-coffee-about'
ON CONFLICT ("projectId", "assetId") DO NOTHING;
