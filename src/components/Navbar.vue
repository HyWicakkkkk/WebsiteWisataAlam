<template>
  <header class="sticky top-0 z-40 pt-4 pb-2 px-6 sm:px-10 lg:px-16">
    <div class="max-w-7xl mx-auto bg-white/85 backdrop-blur-md rounded-full border border-white/90 shadow-[0_8px_24px_rgba(0,0,0,0.06)] px-6 sm:px-10 h-[68px] flex items-center justify-between transition-all">
      <!-- Brand Logo -->
      <router-link to="/" class="flex items-center space-x-2.5 group">
        <div class="w-9 h-9 rounded-full bg-[#065F46] text-white flex items-center justify-center shadow-xs group-hover:bg-[#022C22] transition-colors">
          <i class="fa-solid fa-leaf text-sm"></i>
        </div>
        <span class="text-lg font-extrabold tracking-tight text-slate-900">
          Si<span class="text-[#065F46]">Wicak</span>
        </span>
      </router-link>

      <!-- Desktop Navigation Links (Matching Mockup: Beranda, Jelajahi, Tentang, Kontak) -->
      <nav class="hidden md:flex items-center md:space-x-6 lg:space-x-14">
        <router-link
          v-for="item in navItems"
          :key="item.to"
          :to="item.to"
          class="text-[15px] font-bold transition-colors relative py-1"
          :class="isActive(item.to) ? 'text-[#065F46]' : 'text-[#1E293B] hover:text-[#065F46]'"
        >
          {{ item.label }}
          <span
            v-if="isActive(item.to)"
            class="absolute bottom-0 left-0 right-0 h-0.5 bg-[#005A5F] rounded-full"
          ></span>
        </router-link>
      </nav>

      <!-- Right Action / Interactive Modal Trigger -->
      <div class="hidden lg:flex items-center">
        <button
          @click="$emit('open-modal')"
          class="px-4 py-2 rounded-full bg-[#005A5F] hover:bg-[#00383b] text-white text-xs font-bold transition-all cursor-pointer flex items-center space-x-2 shadow-xs"
        >
          <i class="fa-solid fa-compass text-[#34D399]"></i>
          <span>Rencana Kunjungan</span>
          <span
            v-if="savedCount > 0"
            class="px-1.5 py-0.5 min-w-[20px] text-center rounded-full bg-[#34D399] text-[#022C22] text-[10px] font-extrabold leading-none"
          >
            {{ savedCount }}
          </span>
        </button>
      </div>

      <!-- Mobile Hamburger Button -->
      <button
        @click="mobileOpen = !mobileOpen"
        class="md:hidden w-10 h-10 rounded-full flex items-center justify-center text-slate-700 hover:bg-slate-100 focus:outline-hidden cursor-pointer"
        aria-label="Buka Menu Navigasi"
      >
        <i class="fa-solid" :class="mobileOpen ? 'fa-xmark text-xl' : 'fa-bars text-lg'"></i>
      </button>
    </div>

    <!-- Mobile Dropdown Menu -->
    <div
      v-if="mobileOpen"
      class="md:hidden max-w-7xl mx-auto mt-2 bg-white rounded-3xl border border-slate-200/80 shadow-xl p-5 space-y-2"
    >
      <router-link
        v-for="item in navItems"
        :key="item.to"
        :to="item.to"
        @click="mobileOpen = false"
        class="block px-4 py-3 rounded-xl text-sm font-bold transition-colors"
        :class="isActive(item.to) ? 'bg-emerald-50 text-[#065F46]' : 'text-slate-700 hover:bg-slate-50'"
      >
        {{ item.label }}
      </router-link>
      <div class="pt-2 border-t border-slate-100">
        <button
          @click="mobileOpen = false; $emit('open-modal')"
          class="w-full py-3 rounded-xl bg-[#005A5F] hover:bg-[#00383b] text-white text-sm font-bold flex items-center justify-center space-x-2 cursor-pointer transition-colors"
        >
          <i class="fa-solid fa-compass text-[#34D399]"></i>
          <span>Simulasi &amp; Rencana Kunjungan</span>
          <span
            v-if="savedCount > 0"
            class="px-2 py-0.5 rounded-full bg-[#34D399] text-[#022C22] text-xs font-extrabold leading-none"
          >
            {{ savedCount }}
          </span>
        </button>
      </div>
    </div>
  </header>
</template>

<script setup>
import { ref } from 'vue'
import { useRoute } from 'vue-router'

defineProps({
  savedCount: {
    type: Number,
    default: 0
  }
})

defineEmits(['open-modal'])

const route = useRoute()
const mobileOpen = ref(false)

const navItems = [
  { label: 'Beranda', to: '/' },
  { label: 'Jelajahi', to: '/explore' },
  { label: 'Tentang', to: '/about' },
  { label: 'Kontak', to: '/contact' }
]

const isActive = (path) => {
  if (path === '/') return route.path === '/'
  if (path === '/explore') return route.path.startsWith('/explore') || route.path.startsWith('/detail')
  return route.path.startsWith(path)
}
</script>
