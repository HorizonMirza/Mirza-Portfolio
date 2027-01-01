-- Urutan chip teknologi per project (permintaan pemilik 2027-01-01). Hanya menambah kolom.
ALTER TABLE "Project" ADD COLUMN "stackOrder" UUID[] DEFAULT ARRAY[]::UUID[];
