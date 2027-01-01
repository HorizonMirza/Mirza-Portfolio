// Urutan chip teknologi per project: id skill di stackOrder tampil lebih dulu sesuai urutannya,
// sisanya tetap mengikuti urutan bawaan daftar (urutan skill di admin).

export function sortByStack<T extends { id: string }>(skills: T[], stackOrder: string[]): T[] {
  const rank = (id: string) => {
    const i = stackOrder.indexOf(id)
    return i === -1 ? stackOrder.length : i
  }
  return [...skills].sort((a, b) => rank(a.id) - rank(b.id))
}
