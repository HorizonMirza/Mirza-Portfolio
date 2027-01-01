-- Permintaan pemilik 2027-01-01: urutan chip teknologi Moodio dan NALA, serta gambar nomor 2
-- (dasbor) menjadi gambar pertama. Gambar sambutan pindah ke posisi dasbor di galeri. Tidak
-- menghapus apa pun. Aman dijalankan ulang.

UPDATE "Project" SET "stackOrder" = ARRAY(
  SELECT s."id" FROM unnest(ARRAY['JavaScript', 'React', 'FastAPI', 'Tailwind CSS', 'Python', 'PyTorch', 'Vite']) WITH ORDINALITY AS n("name", "pos")
  JOIN "Skill" s ON s."name" = n."name" ORDER BY n."pos"
), "updatedAt" = now()
WHERE "slug" = 'moodio';

WITH t AS (
  SELECT p."id" AS project, w."id" AS welcome, d."id" AS dashboard
  FROM "Project" p
  JOIN "Asset" w ON w."publicId" = 'local-demo/projects/moodio-welcome'
  JOIN "Asset" d ON d."publicId" = 'local-demo/projects/moodio-dashboard'
  WHERE p."slug" = 'moodio' AND p."coverId" = w."id"
), swapped AS (
  UPDATE "ProjectImage" i SET "assetId" = t.welcome FROM t
  WHERE i."projectId" = t.project AND i."assetId" = t.dashboard
  RETURNING i."projectId"
)
UPDATE "Project" p SET "coverId" = t.dashboard, "updatedAt" = now()
FROM t, swapped WHERE p."id" = t.project AND swapped."projectId" = p."id";

UPDATE "Project" SET "stackOrder" = ARRAY(
  SELECT s."id" FROM unnest(ARRAY['TypeScript', 'React', 'FastAPI', 'Tailwind CSS', 'Python', 'PyTorch', 'OpenCV', 'Vite']) WITH ORDINALITY AS n("name", "pos")
  JOIN "Skill" s ON s."name" = n."name" ORDER BY n."pos"
), "updatedAt" = now()
WHERE "slug" = 'nala';

WITH t AS (
  SELECT p."id" AS project, w."id" AS welcome, d."id" AS dashboard
  FROM "Project" p
  JOIN "Asset" w ON w."publicId" = 'local-demo/projects/nala-welcome'
  JOIN "Asset" d ON d."publicId" = 'local-demo/projects/nala-dashboard'
  WHERE p."slug" = 'nala' AND p."coverId" = w."id"
), swapped AS (
  UPDATE "ProjectImage" i SET "assetId" = t.welcome FROM t
  WHERE i."projectId" = t.project AND i."assetId" = t.dashboard
  RETURNING i."projectId"
)
UPDATE "Project" p SET "coverId" = t.dashboard, "updatedAt" = now()
FROM t, swapped WHERE p."id" = t.project AND swapped."projectId" = p."id";
