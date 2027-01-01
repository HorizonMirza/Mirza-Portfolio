// Urutan chip teknologi per project (Backend/features/projects/stack-order.ts).

import { describe, expect, it } from 'vitest'

import { sortByStack } from '@backend/features/projects/stack-order'

const skills = [{ id: 'a' }, { id: 'b' }, { id: 'c' }, { id: 'd' }]
const ids = (list: { id: string }[]) => list.map((s) => s.id)

describe('sortByStack', () => {
  it('mengikuti urutan project, skill di luar daftar menyusul dengan urutan bawaan', () => {
    expect(ids(sortByStack(skills, ['c', 'a']))).toEqual(['c', 'a', 'b', 'd'])
  })

  it('tanpa urutan khusus daftar tidak berubah, id yang sudah dicabut diabaikan', () => {
    expect(ids(sortByStack(skills, []))).toEqual(['a', 'b', 'c', 'd'])
    expect(ids(sortByStack(skills, ['x', 'd']))).toEqual(['d', 'a', 'b', 'c'])
  })
})
