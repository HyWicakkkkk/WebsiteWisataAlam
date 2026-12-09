<template>
  <div class="max-w-2xl mx-auto space-y-5">
    <!-- Search Input Box -->
    <div class="relative">
      <i class="fa-solid fa-magnifying-glass absolute left-5 top-1/2 -translate-y-1/2 text-slate-400 text-sm"></i>
      <input
        :value="search"
        @input="$emit('update:search', $event.target.value)"
        type="text"
        placeholder="Cari nama tempat alam atau kota"
        class="w-full pl-12 pr-10 py-3.5 rounded-2xl bg-white border border-slate-200/80 shadow-xs text-sm font-semibold text-slate-700 placeholder:text-slate-400 focus:outline-hidden focus:ring-2 focus:ring-[#005A5F]"
      />
      <button
        v-if="search"
        @click="$emit('update:search', '')"
        class="absolute right-4 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 cursor-pointer"
        aria-label="Bersihkan pencarian"
      >
        <i class="fa-solid fa-circle-xmark"></i>
      </button>
    </div>

    <!-- Category Chips (Semua, Hutan, Danau, Air Terjun, Pantai) -->
    <div class="flex flex-wrap items-center justify-center gap-3">
      <button
        v-for="cat in categories"
        :key="cat"
        type="button"
        @click="$emit('update:selectedCategory', cat)"
        class="min-w-[110px] px-5 py-3 rounded-2xl text-sm font-extrabold transition-all duration-200 cursor-pointer shadow-xs select-none"
        :class="
          selectedCategory === cat
            ? 'bg-[#005A5F] text-white shadow-md shadow-[#005A5F]/25 scale-[1.02]'
            : 'bg-white text-slate-500 hover:text-[#005A5F] hover:bg-emerald-50/60'
        "
      >
        {{ cat }}
      </button>
    </div>
  </div>
</template>

<script setup>
defineProps({
  search: {
    type: String,
    default: ''
  },
  selectedCategory: {
    type: String,
    default: 'Semua'
  },
  categories: {
    type: Array,
    default: () => ['Semua', 'Hutan', 'Danau', 'Air Terjun', 'Pantai']
  }
})

defineEmits(['update:search', 'update:selectedCategory'])
</script>
