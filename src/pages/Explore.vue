<template>
  <div class="max-w-7xl mx-auto px-6 sm:px-10 lg:px-16 py-8 space-y-10">
    <!-- Back Button & Page Title -->
    <div class="space-y-4">
      <div class="flex justify-start">
        <BackButton fallbackTo="/" />
      </div>
      <div class="text-center space-y-3">
        <h1 class="text-3xl sm:text-4xl font-extrabold text-[#022C22]">
          Katalog Ekowisata Kalimantan
        </h1>
      </div>
    </div>

    <!-- Search & Category Filter Component -->
    <FilterBar
      v-model:search="searchQuery"
      v-model:selectedCategory="activeCategory"
      :categories="categories"
    />

    <!-- Destinations Grid using v-for -->
    <div v-if="filteredDestinations.length > 0" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8 pt-2">
      <DestinationCard
        v-for="item in filteredDestinations"
        :key="item.id"
        :destination="item"
      />
    </div>

    <!-- Empty Filter Result -->
    <div
      v-else
      class="bg-white rounded-3xl p-12 text-center border border-slate-200/70 max-w-xl mx-auto space-y-4"
    >
      <div class="w-14 h-14 mx-auto rounded-full bg-emerald-50 text-[#065F46] flex items-center justify-center text-xl">
        <i class="fa-solid fa-magnifying-glass"></i>
      </div>
      <h3 class="text-lg font-extrabold text-[#022C22]">Destinasi Tidak Ditemukan</h3>
      <p class="text-xs sm:text-sm text-slate-500">
        Tidak ada tempat wisata yang cocok dengan kata kunci "{{ searchQuery }}" pada kategori {{ activeCategory }}.
      </p>
      <button
        @click="resetFilter"
        class="px-5 py-2.5 rounded-xl bg-[#005A5F] text-white text-xs font-extrabold cursor-pointer"
      >
        Tampilkan Semua Destinasi
      </button>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import FilterBar from '../components/FilterBar.vue'
import DestinationCard from '../components/DestinationCard.vue'
import BackButton from '../components/BackButton.vue'
import { destinationsData } from '../data/destinations'

const searchQuery = ref('')
const activeCategory = ref('Semua')
const categories = ['Semua', 'Hutan', 'Danau', 'Air Terjun', 'Pantai']

const filteredDestinations = computed(() => {
  return destinationsData.filter((item) => {
    const matchCategory =
      activeCategory.value === 'Semua' || item.category === activeCategory.value
    const q = searchQuery.value.trim().toLowerCase()
    const matchSearch =
      !q ||
      item.name.toLowerCase().includes(q) ||
      item.location.toLowerCase().includes(q) ||
      item.badgeLabel.toLowerCase().includes(q)
    return matchCategory && matchSearch
  })
})

const resetFilter = () => {
  searchQuery.value = ''
  activeCategory.value = 'Semua'
}
</script>
