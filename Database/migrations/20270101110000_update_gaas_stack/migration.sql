-- Atas permintaan pemilik: ringkasan dan teknologi project GAAS disesuaikan dengan repository-nya.
-- C# dan ASP.NET Core ditambahkan ke daftar skill (backend GAAS) karena belum ada.
-- Hanya menambah dan memperbarui, tidak menghapus apa pun. Gambar tidak disentuh. Aman diulang.

-- skill baru ditaruh di kategori yang sama dengan Java dan Node.js, di urutan terakhir
INSERT INTO "Skill" ("id", "name", "order", "categoryId")
SELECT gen_random_uuid(), 'C#', (SELECT COALESCE(MAX(s."order"), 0) + 1 FROM "Skill" s WHERE s."categoryId" = ref."categoryId"), ref."categoryId"
FROM "Skill" ref WHERE ref."name" = 'Java'
ON CONFLICT ("name") DO NOTHING;

INSERT INTO "Skill" ("id", "name", "order", "categoryId")
SELECT gen_random_uuid(), 'ASP.NET Core', (SELECT COALESCE(MAX(s."order"), 0) + 1 FROM "Skill" s WHERE s."categoryId" = ref."categoryId"), ref."categoryId"
FROM "Skill" ref WHERE ref."name" = 'Node.js'
ON CONFLICT ("name") DO NOTHING;

INSERT INTO "_ProjectToSkill" ("A", "B")
SELECT p."id", sk."id" FROM "Project" p, "Skill" sk
WHERE p."slug" = 'gaas' AND sk."name" IN ('C#', 'ASP.NET Core', 'Tailwind CSS')
ON CONFLICT DO NOTHING;

UPDATE "Project" SET
  "summary_id" = 'Aplikasi internal PT PGAS Solution yang saya kembangkan untuk General Affair: ekspedisi internal dan eksternal, booking ruang dan kendaraan, ATK, maintenance, dan arsip, dengan persetujuan berjenjang serta chat real-time per transaksi.',
  "summary_en" = 'An internal app I developed for PT PGAS Solution’s General Affair: internal and external expeditions, room and vehicle booking, office supplies, maintenance, and archives, with tiered approvals and real-time chat per transaction.',
  "updatedAt" = now()
WHERE "slug" = 'gaas';
