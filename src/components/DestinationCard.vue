<template>
  <article class="bg-white rounded-[24px] border border-slate-100 shadow-[0_8px_24px_rgba(0,0,0,0.04)] hover:shadow-[0_14px_32px_rgba(2,44,34,0.1)] transition-all duration-300 overflow-hidden flex flex-col group hover:-translate-y-1">
    <!-- Top Image -->
    <div class="relative h-52 overflow-hidden rounded-t-[24px] bg-slate-200">
      <img
        :src="destination.image"
        :alt="destination.name"
        loading="lazy"
        @error="handleImgError"
        class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500"
        :style="destination.image?.includes('Air_Terjun_Tangga_Bidadari') ? { objectPosition: 'center 70%' } : {}"
      />
    </div>

    <!-- Card Body -->
    <div class="p-6 flex-1 flex flex-col items-center text-center justify-between space-y-4">
      <div class="space-y-2.5 flex flex-col items-center">
        <!-- Category Pill -->
        <span class="inline-block px-3.5 py-1 rounded-md bg-[#E8F8F0] text-[#065F46] text-[11px] font-extrabold tracking-wide">
          {{ destination.badgeLabel }}
        </span>

        <!-- Title -->
        <h3 class="text-lg font-extrabold text-[#022C22] leading-snug">
          {{ destination.name }}
        </h3>

        <!-- Rating & Location -->
        <p class="text-xs font-bold text-slate-500 flex items-center justify-center space-x-1">
          <span class="text-amber-500">★</span>
          <span>{{ destination.rating }}</span>
          <span>•</span>
          <span>{{ destination.location }}</span>
        </p>
      </div>

      <!-- Green CTA Button -->
      <router-link
        :to="`/detail/${destination.id}`"
        class="w-full py-2.5 px-4 rounded-xl bg-[#005A5F] hover:bg-[#00383b] text-white font-extrabold text-sm text-center transition-colors shadow-xs"
      >
        Lihat Detail
      </router-link>
    </div>
  </article>
</template>

<script setup>
import fallbackImage from '../assets/images/card-forest.jpg'

defineProps({
  destination: {
    type: Object,
    required: true
  }
})

const handleImgError = (event) => {
  event.target.src = fallbackImage
}
</script>
