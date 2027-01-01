# CLAUDE.md

@Frontend/AGENTS.md

Panduan untuk Claude Code di repo ini. Baca ini dulu, lalu dokumen di `Documentation/` sesuai kebutuhan tugas.

## Proyek

Website portofolio pribadi **Muhammad Mirza**: situs publik dua bahasa (ID/EN) + panel Super Admin untuk mengelola konten. Satu pemilik, dikerjakan bersama: **Claude menulis kode, Mirza mereview**.

**Status:** live di `mmirza.site` sejak 2026-10-01. Selesai; tidak ada tugas akun pemilik yang tertunda (email, Sentry, uptime monitor, ruleset, Search Console, backup, dan rilis Docker sengaja tidak dipakai, keputusan pemilik 2026-11-20). **Kode dibekukan sejak 2026-11-22** (finalisasi): commit hanya untuk advisory keamanan high/critical atau kerusakan yang tidak bisa dipulihkan lewat dashboard (`Documentation/DEPLOYMENT.md` bagian "Perawatan Setelah Dibekukan"). Riwayat ada di log `Documentation/TODO.md`.

**Next.js 16:** API berbeda dari versi lama. Baca panduan di `Frontend/node_modules/next/dist/docs/` sebelum menulis kode Next.

## Dokumen Acuan

| Berkas | Isi | Kapan dibaca |
|---|---|---|
| `Documentation/PRD.md` | Tujuan, fitur, user story, kriteria penerimaan, keputusan sementara | Sebelum mengerjakan fitur apa pun |
| `Documentation/DESIGN.md` | Arah visual dan prinsip referensi, token, tipografi, komponen, peta situs, halaman, aksesibilitas, pedoman tulisan (keadaan sekarang) | Sebelum mengerjakan UI, desain, atau animasi |
| `Documentation/ARCHITECTURE.md` | Tech stack, model data, API, keamanan, deployment | Sebelum mengubah struktur, data, atau API |
| `Documentation/DEPLOYMENT.md` | Menjalankan lokal, deploy Vercel, pemantauan dan pemulihan | Sebelum mengubah deploy atau konfigurasi Vercel |
| `Documentation/WORKFLOW.md` | Commit, Definition of Done, deploy dan rollback | Sebelum commit atau push |
| `Documentation/TODO.md` | Backlog dan log perubahan | Untuk menentukan pekerjaan berikutnya dan mencatat revisi |
| `Documentation/00-discovery.md` | Jawaban asli pemilik dan keputusan terbuka | Bila ada keraguan tentang maksud pemilik |
| `Documentation/CONTENT.md` | Konten dari CV (pengalaman, pendidikan, skill, angka yang boleh dipakai) dan yang masih ditanyakan | Sebelum menulis atau mengisi teks/seed apa pun |
| `.agents/skill/SKILL.md` | Resep untuk tugas berulang: entitas baru, halaman publik, route API, konten dua bahasa, pemeriksaan sebelum selesai, menghapus kode tak terpakai. Tidak dimuat otomatis oleh Claude Code (bukan di `.claude/skills/`), jadi **baca manual** | Saat mengerjakan salah satu tugas itu |

Bila dokumen bertentangan, urutan kebenaran: jawaban pemilik di `00-discovery.md` > `PRD.md` > dokumen lain. Jika Anda mengubah keputusan, perbarui dokumen terkait di commit yang sama.

## Stack Singkat

Node.js 24 · Next.js 16 (App Router) + TypeScript 6 strict · Tailwind 4 + shadcn/ui · animasi CSS bawaan + canvas 2D/WebGL buatan sendiri (tanpa library animasi) · grafik admin SVG buatan sendiri (tanpa library grafik) · next-intl · PostgreSQL (Neon) + Prisma · Better Auth (email + password, satu admin) · Zod · Cloudinary · Vercel Cron · Vitest + Playwright + axe · pnpm · Vercel + GitHub Actions. Detail dan alasan: `Documentation/ARCHITECTURE.md`.

## Perintah

```bash
cd Frontend
pnpm install
pnpm dev            # server pengembangan
pnpm lint           # ESLint
pnpm typecheck      # tsc --noEmit
pnpm test           # Vitest
pnpm test:e2e       # Playwright (+ axe)
pnpm build          # build production
pnpm format:check   # Prettier
pnpm audit --audit-level=moderate  # sama dengan gerbang CI (advisory tanpa perbaikan di alat dev diabaikan di pnpm-workspace.yaml)
pnpm db:migrate     # prisma migrate dev
pnpm db:deploy      # prisma migrate deploy (CI; production lewat scripts/vercel-build.sh)
pnpm db:seed        # data awal dari CV (idempoten)
pnpm logos:build    # logo WebP globe skill dari scripts/skill-logos/*.svg
pnpm admin:reset-password  # ganti password admin dari terminal (ADMIN_NEW_PASSWORD=...)
```

Sebelum menyerahkan pekerjaan jalankan: `lint`, `format:check`, `typecheck`, `test`, `build`, dan `test:e2e` (lihat bagian Proses).

## Aturan Wajib

**Keamanan dan secret**
- Jangan pernah commit `.env*` (kecuali `Frontend/.env.example` tanpa nilai), kunci API, dump database, atau kredensial.
- Semua input dari luar divalidasi Zod di **server**. Setiap Server Action/route handler admin memeriksa sesi dan role `SUPER_ADMIN`, lalu menulis `AuditLog`.
- Markdown dari admin selalu disanitasi. Tidak ada `dangerouslySetInnerHTML` tanpa sanitasi. Tidak ada raw SQL tak berparameter.
- Jangan mencatat isi pesan, email, atau IP mentah di log.

**Konten dan bahasa**
- Semua teks publik ada dalam **ID dan EN**: teks UI di `Frontend/messages/*.json`, konten dinamis lewat kolom `*_id` dan `*_en`. Teks publik yang boleh diubah admin didaftarkan di `Backend/features/site-text/catalog.ts`.
- Teks panel admin ditulis bahasa Indonesia lewat `useAdminT()`/`adminT()`, terjemahan Inggrisnya di `Backend/lib/admin-i18n-en.ts` (tes menolak teks admin tanpa terjemahan).
- Komentar kode dan pesan commit **bahasa Indonesia**. Nama variabel, fungsi, dan berkas **bahasa Inggris**.
- Commit dari Claude diawali `[CLAUDIA]` lalu Conventional Commits: `[CLAUDIA] feat(projects): tambah halaman detail` (pola repo GAAS). Permintaan pemilik: **jangan** menambah baris `Co-Authored-By`/`Claude-Session` di pesan commit.
- Commit tampil atas nama pemilik, bukan Claude (permintaan pemilik; tidak perlu *verified*). Sebelum commit pertama di tiap sesi, atur di repo lokal: `git config user.name "Horizon Mirza"`, `git config user.email "$(git log -1 --author='Horizon Mirza' --format=%ae)"` (email tidak ditulis di repo), dan `git config commit.gpgsign false` (tanda tangan bawaan sesi cloud milik Claude).
- Ikuti `DESIGN.md` bagian 1 dan 9: tanpa klise dan "AI slop", salinan spesifik dan personal.
- **Jangan mengarang fakta.** Semua pengalaman, angka, dan klaim berasal dari CV atau dikonfirmasi pemilik (`Documentation/CONTENT.md`). Nomor telepon dan email pribadi tidak ditulis di repo, hanya lewat admin/seed/environment.
- Referensi desain hanya untuk prinsip. Jangan menyalin tema, tata letak, atau teks dari situs orang lain.

**Kualitas**
- Mobile-first. Uji 360 px, 768 px, dan desktop. Mode terang dan gelap.
- WCAG 2.2 AA: semantik HTML, keyboard, fokus terlihat, alt text dua bahasa, `prefers-reduced-motion`.
- Target Lighthouse mobile ≥ 90. Jangan menambah JavaScript klien tanpa alasan. Utamakan Server Components.
- Gunakan token desain (CSS variables), bukan warna atau ukuran acak.
- Waktu disimpan UTC (`timestamptz`) dan **selalu ditampilkan dalam zona `Asia/Jakarta`** lewat `Intl.DateTimeFormat` (termasuk email, PDF, export). Primary key UUID v7. Seed memakai `seedId()` agar idempoten.
- Animasi: CSS dulu (scroll-driven, View Transitions, `@starting-style`), lalu canvas buatan sendiri. Tidak ada library animasi (Motion tidak terpasang). Animasi berat berhenti saat di luar layar dan saat digulir (`Frontend/src/lib/scroll-idle.ts`); nilai yang berubah tiap bingkai ditulis langsung ke `transform`/`opacity`, bukan lewat variabel CSS yang diwariskan. Form publik memakai Server Action + `useActionState`, tanpa library form (`Documentation/DESIGN.md` bagian 2.4 dan 3).

**Proses**
- Jangan menambah dependency, layanan, atau biaya tanpa persetujuan. Tuliskan alasannya.
- Tidak ada Dependabot update otomatis. Update dependency dikerjakan manual sebulan sekali atau saat ada alert keamanan (`Documentation/WORKFLOW.md` bagian 10a).
- Jangan mengambil keputusan yang tercantum "terbuka" di `PRD.md` bagian 11 tanpa konfirmasi. Beri tanda asumsi bila terpaksa memakai default.
- **Semua pekerjaan langsung di `main`, tidak ada branch lain dan tidak ada PR** (keputusan pemilik). Push ke `main` langsung live di Vercel, jadi jalankan `lint`, `format:check`, `typecheck`, `test`, `build`, dan `test:e2e` sampai hijau sebelum push. Tanpa force push. Satu tujuan per commit. Kriteria selesai: `Documentation/WORKFLOW.md` bagian 4.
- Jangan menjalankan migrasi dari build preview ke database production. Push ke `main` menjalankan `prisma migrate deploy` di production (`Frontend/scripts/vercel-build.sh`), jadi migrasi yang menghapus tabel, kolom, atau data hanya dibuat atas persetujuan eksplisit pemilik. Hosting: `Frontend/vercel.json` (region `sin1`).
- Kode, berkas, kunci terjemahan, dan token CSS yang tidak dipakai lagi dihapus di commit yang sama dengan perubahan yang membuatnya mati. Dependency yang tidak terpakai didaftarkan dulu dan minta persetujuan.
- Laporkan hasil dengan jujur: tes yang gagal, langkah yang dilewati, dan hal yang belum bisa diverifikasi.

## Struktur

Akar repo hanya berisi berkas `.md`, ditambah `.github/` (wajib di akar), `.agents/skill/` (skill proyek), dan empat folder di bawah.

```
Frontend/        aplikasi Next.js (UI). SEMUA perintah pnpm dijalankan dari sini (cd Frontend)
  src/app/[locale]/  halaman publik       src/app/admin/   panel admin
  src/app/api/       rute API (tipis: re-export dari Backend/api + konfigurasi segmen)
  src/components/    ui/, shared/, site/, admin/   src/features/  komponen per domain
  src/lib/           utilitas UI (utils, ui-sounds, csp, ...)   src/i18n/  konfigurasi next-intl
  src/styles/        CSS per area (tokens, base, site/, admin/, shared/), dirangkai src/app/globals.css
  messages/          id.json, en.json     tests/unit/, e2e/
Backend/         kode server, diimpor Frontend lewat alias @backend/* (tanpa package.json sendiri)
  features/          per domain: schema, queries, actions, public
  lib/               db, auth, env, cloudinary, rate-limit, audit, admin-i18n, ...
  api/               logika route handler   i18n/routing.ts
  scripts/           seed.ts, admin-reset-password.ts   generated/   Prisma client (tidak di-commit)
Database/        schema.prisma, migrations/, seed/seed-data.ts
Documentation/   dokumen perencanaan
```

Arah impor satu: `Frontend/` boleh mengimpor `Backend/` (`@backend/...`), `Backend/` tidak boleh mengimpor `Frontend/` (kecuali membaca teks bawaan `Frontend/messages/*.json`), dan `Backend/lib/` tidak boleh mengimpor `Backend/features/`. Dijaga `tests/unit/backend-boundary.test.ts`. Satu domain: logika di `Backend/features/<domain>/`, komponen di `Frontend/src/features/<domain>/components/`. Detail: `Documentation/ARCHITECTURE.md` bagian 4.

## Menjalankan di Sesi Cloud

- `Backend/node_modules` adalah symlink ke `Frontend/node_modules` dan `Backend/generated/` berisi Prisma client; keduanya dibuat `pnpm install` (postinstall). Bila typecheck atau build gagal menemukan paket dari berkas Backend, jalankan ulang `pnpm install`.
- Sandbox bawaan memakai Node 22, sedangkan proyek butuh Node 24 (`Frontend/.nvmrc`). Unduh Node 24 dari nodejs.org (cek SHASUMS256) ke scratchpad lalu taruh di awal `PATH`.
- Proyek memakai PostgreSQL 17 (CI dan production). Sandbox hanya punya Postgres 16 di `/usr/lib/postgresql/16/bin` (jalankan sebagai user non-root, data di luar repo), cukup untuk uji lokal, tetapi hasil akhir dipastikan oleh CI.
- Postgres lokal bisa berhenti sendiri saat sesi lama menganggur (galat `Can't reach database server`): jalankan lagi `pg_ctl ... start` sebagai user yang sama, dengan port dan folder socket yang sama (`-o '-p <port> -k <folder>'`). Bila menolak naik karena `postmaster.pid` basi, hapus berkas itu dan socket lamanya dulu. Jangan memakai `prisma migrate reset` untuk merapikan database uji (Prisma menolaknya tanpa persetujuan eksplisit pemilik); pulihkan dengan SQL atau `prisma migrate deploy`.
- Kegagalan E2E yang hanya muncul di CI (mesin sibuk) direproduksi dengan `--repeat-each 20 --workers 5 --retries 0` pada proyek browser yang gagal; WebKit lokal butuh `PLAYWRIGHT_BROWSERS_PATH` ke browser yang diunduh Playwright. Firefox bisa gagal dibuka di sandbox, jadi hasilnya dipastikan oleh CI.
- E2E: `PLAYWRIGHT_CHROMIUM_EXECUTABLE_PATH=/opt/pw-browsers/chromium-1243/chrome-linux64/chrome pnpm test:e2e` (nomor versi folder bisa berubah antar-sandbox: cek dengan `ls -d /opt/pw-browsers/chromium-*/chrome-linux*/chrome`) (jalankan `pnpm build` dulu). Bila setup login E2E gagal (tetap di `/admin/login`) setelah banyak run, itu rate limit login (5 percobaan per 15 menit per IP): kosongkan tabel `RateLimit` di database uji **lokal** saja (`DELETE FROM "RateLimit"`). Tes admin butuh `ADMIN_EMAIL`/`ADMIN_PASSWORD`: muat `Frontend/.env.local` dengan `set -a && . ./.env.local && set +a` (jangan dicetak) dan tambahkan `BETTER_AUTH_URL=http://localhost:3100`.
- Hentikan server `next start` lama sebelum build ulang: server lama dengan build baru menyajikan CSS/JS yang tidak cocok.
- CI membatalkan run lama saat ada push baru ke `main` (`concurrency`); yang menentukan hijau atau merah adalah run untuk commit terakhir.
- GPU sandbox disimulasikan CPU (SwiftShader): angka bingkai kanvas/WebGL jauh lebih berat daripada di HP sungguhan. Bandingkan sebelum/sesudah di lingkungan yang sama, jangan sebagai angka mutlak.
- Jangan `pkill -f` dengan pola yang juga muncul di perintah shell itu sendiri.

## Batasan Lingkungan Sesi Cloud

Domain di luar daftar yang diizinkan diblokir (contoh: `mnizwa.com`). Bila butuh akses, sampaikan nama domainnya ke pemilik agar mengubah Network access environment. Jangan menebak isi situs yang tidak bisa dibuka.
