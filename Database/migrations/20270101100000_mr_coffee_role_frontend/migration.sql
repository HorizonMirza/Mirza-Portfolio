-- Atas permintaan pemilik: peran di project MR Coffee menjadi Frontend Developer.

UPDATE "Project" SET
  "role_id" = 'Frontend Developer',
  "role_en" = 'Frontend Developer',
  "updatedAt" = now()
WHERE "slug" = 'mr-coffee';
