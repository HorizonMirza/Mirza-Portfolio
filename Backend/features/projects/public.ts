// Data project untuk halaman publik (daftar dan detail), di-cache per tag 'projects' (hanya server).

import 'server-only'

import { unstable_cache } from 'next/cache'
import { cache } from 'react'

import type { Prisma } from '@backend/generated/prisma/client'
import { CACHE_TAGS, PUBLIC_CACHE_SECONDS } from '@backend/lib/cache-tags'
import { getDb } from '@backend/lib/db'
import { type PublicImage, safeImage } from '@backend/lib/public-image'

import { sortByStack } from './stack-order'

export type PublicProjectSummary = {
  slug: string
  title_id: string
  title_en: string
  summary_id: string
  summary_en: string
  role_id: string | null
  role_en: string | null
  year: number
  category: 'SOFTWARE' | 'COMMUNITY_BUSINESS'
  featured: boolean
  demoUrl: string | null
  repoUrl: string | null
  cover: PublicImage | null
  skills: { id: string; name: string; icon: string | null; logo: { url: string } | null }[]
}

type PublicProject = PublicProjectSummary & {
  images: PublicImage[]
  updatedAt: string
}

const imageSelect = {
  url: true,
  width: true,
  height: true,
  alt_id: true,
  alt_en: true,
} satisfies Prisma.AssetSelect

const summarySelect = {
  slug: true,
  title_id: true,
  title_en: true,
  summary_id: true,
  summary_en: true,
  role_id: true,
  role_en: true,
  year: true,
  category: true,
  featured: true,
  demoUrl: true,
  repoUrl: true,
  showDemo: true,
  showRepo: true,
  cover: { select: imageSelect },
  stackOrder: true,
  skills: {
    select: { id: true, name: true, icon: true, logo: { select: { url: true } } },
    orderBy: [{ order: 'asc' }, { name: 'asc' }],
  },
} satisfies Prisma.ProjectSelect

// Tombol yang dimatikan Super Admin diperlakukan seperti tautan kosong di seluruh situs publik.
function withButtons<T extends { demoUrl: string | null; repoUrl: string | null }>({
  showDemo,
  showRepo,
  ...p
}: T & { showDemo: boolean; showRepo: boolean }) {
  return { ...p, demoUrl: showDemo ? p.demoUrl : null, repoUrl: showRepo ? p.repoUrl : null }
}

// Chip teknologi tampil menurut urutan yang disimpan di project.
function withStackOrder<T extends { skills: { id: string }[]; stackOrder: string[] }>({
  stackOrder,
  ...p
}: T) {
  return { ...p, skills: sortByStack(p.skills as T['skills'], stackOrder) }
}

// Hanya project berstatus terbit, urut sesuai urutan di admin.
export const getPublishedProjects = cache(
  unstable_cache(
    async (): Promise<PublicProjectSummary[]> => {
      const rows = await getDb().project.findMany({
        where: { status: 'PUBLISHED' },
        orderBy: [{ order: 'asc' }, { createdAt: 'asc' }],
        select: summarySelect,
      })
      return rows.map((p) => ({ ...withButtons(withStackOrder(p)), cover: safeImage(p.cover) }))
    },
    ['public-projects'],
    { tags: [CACHE_TAGS.projects], revalidate: PUBLIC_CACHE_SECONDS },
  ),
)

// Satu project terbit untuk halaman detail, beserta galerinya; null bila tidak ada atau draf.
export const getPublishedProject = cache(
  unstable_cache(
    async (slug: string): Promise<PublicProject | null> => {
      const p = await getDb().project.findFirst({
        where: { slug, status: 'PUBLISHED' },
        select: {
          ...summarySelect,
          updatedAt: true,
          images: { orderBy: { order: 'asc' }, select: { asset: { select: imageSelect } } },
        },
      })
      if (!p) return null
      const { images, updatedAt, ...rest } = p
      return {
        ...withButtons(withStackOrder(rest)),
        cover: safeImage(rest.cover),
        images: images.flatMap((i) => safeImage(i.asset) ?? []),
        updatedAt: updatedAt.toISOString(),
      }
    },
    ['public-project'],
    { tags: [CACHE_TAGS.projects], revalidate: PUBLIC_CACHE_SECONDS },
  ),
)
