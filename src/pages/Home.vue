<template>
  <div class="space-y-10 pb-8">
    <!-- Hero Section -->
    <HeroSection @open-modal="$emit('open-modal', 1)" />

    <!-- Capsule Stats Bar -->
    <StatsBar :stats="statsList" />

    <!-- Destinasi Unggulan Section -->
    <section class="max-w-7xl mx-auto px-6 sm:px-10 lg:px-16 pt-4">
      <div class="flex flex-col sm:flex-row sm:items-end justify-between mb-8 gap-4">
        <div class="space-y-1.5">
          <h2 class="text-2xl sm:text-3xl font-extrabold text-[#022C22]">
            Destinasi Unggulan
          </h2>
          <p class="text-sm sm:text-base font-bold text-slate-600">
            Jelajahi tempat-tempat favorit dengan keaslian alam yang terjaga.
          </p>
        </div>

        <router-link
          to="/explore"
          class="inline-flex items-center space-x-2 text-sm font-extrabold text-[#065F46] hover:text-[#022C22] transition-colors"
        >
          <span>Lihat Semua Katalog</span>
          <i class="fa-solid fa-arrow-right text-xs"></i>
        </router-link>
      </div>

      <!-- 3 Featured Cards rendered with v-for -->
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
        <DestinationCard
          v-for="item in featuredDestinations"
          :key="item.id"
          :destination="item"
        />
      </div>
    </section>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import HeroSection from '../components/HeroSection.vue'
import StatsBar from '../components/StatsBar.vue'
import DestinationCard from '../components/DestinationCard.vue'
import { destinationsData, statsList } from '../data/destinations'

defineEmits(['open-modal'])

const featuredDestinations = computed(() =>
  destinationsData.filter((d) => d.isFeatured).slice(0, 3)
)
</script>
