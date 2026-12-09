<template>
  <div class="max-w-7xl mx-auto px-6 sm:px-10 lg:px-16 py-10 space-y-14">
    <!-- Back Button & Top Heading -->
    <div class="space-y-4">
      <div class="flex justify-start">
        <BackButton fallbackTo="/" />
      </div>
      <section class="text-center space-y-2.5">
        <h1 class="text-3xl sm:text-4xl font-extrabold text-[#022C22]">
          Tentang SiWicak
        </h1>
        <p class="text-sm sm:text-base font-bold text-slate-600">
          Platform Informasi Ekowisata Berkelanjutan Kalimantan
        </p>
      </section>
    </div>

    <!-- Visi & Misi Cards -->
    <section class="grid grid-cols-1 lg:grid-cols-2 gap-8">
      <!-- Visi Kami Card -->
      <div class="bg-white rounded-3xl p-8 sm:p-10 shadow-[0_8px_24px_rgba(0,0,0,0.04)] border border-slate-100 flex flex-col justify-start space-y-5">
        <div>
          <span class="inline-block px-4 py-1.5 rounded-xl bg-[#005A5F] text-white text-lg font-extrabold">
            Visi Kami
          </span>
        </div>
        <p class="text-base sm:text-lg font-extrabold text-slate-900 leading-relaxed">
          "Menjadi pusat informasi ekowisata terdepan dalam menjaga kelestarian alam dan budaya Kalimantan."
        </p>
      </div>

      <!-- Misi Kami Card -->
      <div class="bg-white rounded-3xl p-8 sm:p-10 shadow-[0_8px_24px_rgba(0,0,0,0.04)] border border-slate-100 space-y-5">
        <div>
          <span class="inline-block px-4 py-1.5 rounded-xl bg-[#005A5F] text-white text-lg font-extrabold">
            Misi Kami
          </span>
        </div>
        <ul class="space-y-3 text-sm sm:text-[15px] font-extrabold text-slate-800 leading-relaxed">
          <li class="flex items-start space-x-2.5">
            <span class="text-[#005A5F]">•</span>
            <span>Mengenalkan destinasi ekowisata lokal secara terpadu</span>
          </li>
          <li class="flex items-start space-x-2.5">
            <span class="text-[#005A5F]">•</span>
            <span>Mengedukasi wisatawan mengenai etika ramah lingkungan</span>
          </li>
          <li class="flex items-start space-x-2.5">
            <span class="text-[#005A5F]">•</span>
            <span>Memberdayakan ekonomi masyarakat &amp; komunitas lokal</span>
          </li>
        </ul>
      </div>
    </section>

    <!-- Nilai Utama Kami Section -->
    <section class="space-y-8 pt-2">
      <div class="text-center space-y-2">
        <h2 class="text-2xl sm:text-3xl font-extrabold text-[#022C22]">
          Nilai Utama Kami
        </h2>
        <p class="text-sm sm:text-base text-slate-700 font-medium">
          Prinsip dasar yang menjadi landasan pengembangan platform SiWicak
        </p>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
        <ValueCard
          v-for="(val, idx) in coreValues"
          :key="idx"
          :item="val"
        />
      </div>
    </section>
  </div>
</template>

<script setup>
import ValueCard from '../components/ValueCard.vue'
import BackButton from '../components/BackButton.vue'
import { coreValues } from '../data/destinations'
</script>
