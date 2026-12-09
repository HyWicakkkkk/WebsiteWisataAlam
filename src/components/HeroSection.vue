<template>
  <section class="max-w-7xl mx-auto px-6 sm:px-10 lg:px-16 pt-6 pb-8">
    <div class="grid grid-cols-1 lg:grid-cols-12 gap-10 lg:gap-12 items-center">
      <!-- Left Hero Text -->
      <div class="lg:col-span-6 space-y-6">
        <div class="inline-flex items-center space-x-2 px-3.5 py-1.5 rounded-full bg-emerald-100/80 text-[#065F46] text-xs font-extrabold tracking-wide">
          <i class="fa-solid fa-tree"></i>
          <span>Ekowisata Kalimantan Berkelanjutan</span>
        </div>

        <h1 class="text-3xl sm:text-4xl lg:text-[42px] font-extrabold text-[#022C22] leading-[1.2] tracking-tight">
          Jelajahi Surga Tersembunyi Kalimantan
        </h1>

        <p class="text-slate-700 text-base sm:text-[17px] font-semibold leading-relaxed max-w-xl">
          Jelajahi keindahan ekowisata prima yang asri dan terjaga keasliannya.
          Rencanakan perjalanan liburan alam terbaikmu bersama SiWicak.
        </p>

        <div class="pt-2 flex flex-wrap items-center gap-4">
          <router-link
            to="/explore"
            class="inline-flex items-center justify-center px-7 py-3.5 rounded-xl bg-[#005A5F] hover:bg-[#00383b] text-white font-extrabold text-sm shadow-md shadow-emerald-900/15 transition-all hover:-translate-y-0.5"
          >
            <span>Jelajahi Sekarang</span>
          </router-link>

          <button
            @click="$emit('open-modal')"
            class="inline-flex items-center space-x-2 px-6 py-3.5 rounded-xl bg-white hover:bg-emerald-50 text-[#065F46] border border-emerald-200 font-bold text-sm shadow-xs transition-all cursor-pointer"
          >
            <i class="fa-solid fa-calculator"></i>
            <span>Simulasi Biaya Wisata</span>
          </button>
        </div>
      </div>

      <!-- Right Hero Image -->
      <div class="lg:col-span-6">
        <div class="relative rounded-[28px] overflow-hidden shadow-lg border border-white/80 bg-emerald-950 aspect-[16/11]">
          <img
            :src="heroImageUrl"
            @error="handleHeroError"
            alt="Hutan Tropis Kalimantan"
            class="w-full h-full object-cover"
          />
        </div>
      </div>
    </div>
  </section>
</template>

<script setup>
import { ref } from 'vue'
import fallbackForest from '../assets/images/card-forest.jpg'

defineEmits(['open-modal'])

const heroImageUrl = ref(
  'https://commons.wikimedia.org/wiki/Special:FilePath/Shorea%2C_East_Kalimantan%2C_Indonesia.jpg?width=1000'
)

const handleHeroError = () => {
  heroImageUrl.value = fallbackForest
}
</script>
