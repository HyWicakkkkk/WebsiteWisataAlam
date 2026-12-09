<template>
  <footer class="bg-[#022C22] text-white mt-16">
    <div class="max-w-7xl mx-auto px-6 sm:px-10 lg:px-16 py-12">
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-10 items-start">
        <!-- Brand Info -->
        <div class="space-y-2.5">
          <router-link to="/" class="inline-flex items-center space-x-2">
            <span class="text-2xl font-extrabold tracking-tight text-white">SiWicak</span>
          </router-link>
          <p class="text-sm font-medium text-[#A7F3D0] leading-relaxed max-w-sm">
            Sistem Informasi Wisata Istimewa - Cari Alam Kalimantan
          </p>
        </div>

        <!-- Navigasi -->
        <div class="space-y-3 lg:text-center">
          <h4 class="text-base font-bold text-white">Navigasi</h4>
          <div class="flex flex-wrap lg:justify-center items-center gap-x-2.5 gap-y-1 text-sm text-[#CBD5E1]">
            <router-link to="/" class="hover:text-[#6EE7B7] transition-colors">Beranda</router-link>
            <span>&bull;</span>
            <router-link to="/explore" class="hover:text-[#6EE7B7] transition-colors">Jelajahi</router-link>
            <span>&bull;</span>
            <router-link to="/about" class="hover:text-[#6EE7B7] transition-colors">Tentang</router-link>
            <span>&bull;</span>
            <router-link to="/contact" class="hover:text-[#6EE7B7] transition-colors">Kontak</router-link>
          </div>
        </div>

        <!-- Hubungi Kami -->
        <div class="space-y-2 lg:text-right">
          <h4 class="text-base font-bold text-white">Hubungi Kami</h4>
          <p class="text-sm text-[#CBD5E1]">Info Ekowisata &amp; Layanan Pengelola</p>
          <p class="text-sm font-semibold text-[#A7F3D0]">WA: +62 878-8443-8581</p>
        </div>
      </div>

      <!-- Bottom Copyright -->
      <div class="mt-10 pt-6 border-t border-emerald-900/80 text-center">
        <p class="text-xs sm:text-sm font-bold text-[#6EE7B7]">
          &copy; 2026 SiWicak. Hak Cipta Dilindungi.
        </p>
      </div>
    </div>
  </footer>
</template>
