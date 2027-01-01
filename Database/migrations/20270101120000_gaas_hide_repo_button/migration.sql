-- Atas permintaan pemilik: repository GAAS kini privat, jadi tombol GitHub di halaman project-nya
-- disembunyikan. Tautannya tetap tersimpan dan bisa dinyalakan lagi dari admin.

UPDATE "Project" SET "showRepo" = false, "updatedAt" = now() WHERE "slug" = 'gaas';
