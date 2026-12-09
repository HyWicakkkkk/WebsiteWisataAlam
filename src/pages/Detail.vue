<template>
  <div v-if="destination" class="max-w-7xl mx-auto px-6 sm:px-10 lg:px-16 py-6 space-y-8">
    <!-- Top Bar: Back Button & Breadcrumb -->
    <div class="flex flex-wrap items-center justify-between gap-3">
      <BackButton fallbackTo="/explore" />

      <nav class="flex flex-wrap items-center gap-1.5 text-xs sm:text-[13px] font-extrabold text-[#64748B]">
        <router-link to="/" class="hover:text-[#065F46] transition-colors">Beranda</router-link>
        <span>/</span>
        <router-link to="/explore" class="hover:text-[#065F46] transition-colors">Jelajahi</router-link>
        <span>/</span>
        <span class="text-[#065F46]">{{ destination.name }}</span>
      </nav>
    </div>

    <!-- 3-Photo Gallery Layout (Matching Mockup: 1 Large Left, 2 Stacked Right) -->
    <section class="grid grid-cols-1 lg:grid-cols-12 gap-6">
      <!-- Main Featured Photo -->
      <div class="lg:col-span-8">
        <div class="rounded-[20px] overflow-hidden shadow-md bg-slate-200 h-[280px] sm:h-[420px]">
          <img
            :src="activePhoto"
            :alt="destination.name"
            loading="lazy"
            @error="handleImgError"
            class="w-full h-full object-cover transition-all duration-300"
            :style="activePhoto?.includes('Air_Terjun_Tangga_Bidadari') ? { objectPosition: 'center 70%' } : {}"
          />
        </div>
      </div>

      <!-- 2 Side Photos (Click to switch main photo) -->
      <div class="lg:col-span-4 grid grid-cols-2 lg:grid-cols-1 gap-5">
        <button
          v-for="(imgUrl, idx) in sidePhotos"
          :key="idx"
          @click="selectPhoto(idx)"
          class="rounded-[20px] overflow-hidden shadow-sm bg-slate-200 h-[140px] sm:h-[198px] relative group cursor-pointer focus:outline-hidden border-2 transition-all"
          :class="activePhotoIndex === idx + 1 ? 'border-[#005A5F]' : 'border-transparent hover:border-emerald-500'"
        >
          <img
            :src="imgUrl"
            :alt="`${destination.name} galeri ${idx + 1}`"
            loading="lazy"
            @error="handleImgError"
            class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
            :style="imgUrl?.includes('Air_Terjun_Tangga_Bidadari') ? { objectPosition: 'center 100%' } : {}"
          />
          <span class="absolute bottom-2.5 right-2.5 px-2.5 py-1 rounded-lg bg-slate-950/65 text-white text-[11px] font-bold backdrop-blur-xs">
            Lihat Foto {{ idx + 1 }}
          </span>
        </button>
      </div>
    </section>

    <!-- Destination Heading & Rating -->
    <section class="space-y-2 pt-1">
      <h1 class="text-3xl sm:text-4xl font-extrabold text-[#065F46]">
        {{ destination.name }}
      </h1>
      <p class="text-xs sm:text-sm font-extrabold text-[#065F46] flex flex-wrap items-center gap-2">
        <span>{{ destination.fullLocation }}</span>
        <span class="hidden sm:inline">•</span>
        <span>⭐ {{ destination.rating }} ({{ destination.reviewsCount }})</span>
      </p>
    </section>

    <!-- Content Columns: Left (Tentang Wisata + Fasilitas) & Right (Informasi & Kunjungan + Peta Lokasi) -->
    <section class="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
      <!-- Left Column -->
      <div class="lg:col-span-8 space-y-8">
        <!-- Tentang Wisata Card -->
        <div class="bg-white rounded-[20px] p-6 sm:p-10 shadow-[0_8px_24px_rgba(0,0,0,0.04)] border border-slate-100 space-y-5">
          <div class="text-center border-b border-[#005A5F] pb-3">
            <h2 class="text-lg sm:text-xl font-extrabold text-[#065F46]">
              Tentang Wisata
            </h2>
          </div>

          <div class="space-y-4 text-slate-800 text-sm sm:text-base leading-relaxed text-left sm:text-justify">
            <p
              v-for="(para, pIdx) in destination.paragraphs"
              :key="pIdx"
              class="indent-8"
            >
              {{ para }}
            </p>
          </div>
        </div>

        <!-- Fasilitas Wisata Section -->
        <div class="space-y-4">
          <h3 class="text-lg font-extrabold text-slate-950">
            Fasilitas Wisata
          </h3>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 max-w-2xl">
            <div
              v-for="(fac, fIdx) in destination.facilities"
              :key="fIdx"
              class="px-5 py-3.5 rounded-xl bg-[#005A5F] text-white font-extrabold text-sm flex items-center justify-center space-x-2.5 shadow-xs"
            >
              <i :class="fac.icon" class="text-[#A7F3D0]"></i>
              <span>{{ fac.name }}</span>
            </div>
          </div>
        </div>
      </div>

      <!-- Right Column -->
      <div class="lg:col-span-4 space-y-6">
        <!-- Informasi & Kunjungan Card -->
        <div class="bg-white rounded-[20px] p-6 sm:p-8 shadow-[0_8px_24px_rgba(0,0,0,0.04)] border border-slate-100 space-y-6">
          <h2 class="text-lg font-extrabold text-[#065F46] text-center">
            Informasi &amp; Kunjungan
          </h2>

          <div class="space-y-4 text-sm">
            <div class="flex items-center justify-between gap-4 py-2 border-b border-slate-100">
              <span class="text-slate-700 font-medium">Jam Operasional</span>
              <span class="font-extrabold text-slate-950 text-right whitespace-nowrap">{{ destination.operationalHours }}</span>
            </div>

            <div class="flex items-center justify-between gap-4 py-2 border-b border-slate-100">
              <span class="text-slate-700 font-medium">Tiket</span>
              <span class="font-extrabold text-slate-950 text-right whitespace-nowrap">{{ destination.ticketPrice }}</span>
            </div>

            <div class="flex items-center justify-between gap-4 py-2">
              <span class="text-slate-700 font-medium">{{ destination.boatRentalLabel }}</span>
              <span class="font-extrabold text-slate-950 text-right whitespace-nowrap">{{ destination.boatRentalPrice }}</span>
            </div>
          </div>

          <button
            @click="$emit('open-modal', destination.id)"
            class="w-full py-3 rounded-xl bg-[#005A5F] hover:bg-[#00383b] text-white font-extrabold text-xs sm:text-sm transition-colors cursor-pointer shadow-xs flex items-center justify-center space-x-2"
          >
            <i class="fa-solid fa-calculator"></i>
            <span>Hitung Estimasi Kunjungan</span>
          </button>
        </div>

        <!-- Peta Lokasi Card -->
        <div class="bg-white rounded-[20px] p-6 shadow-[0_8px_24px_rgba(0,0,0,0.04)] border border-slate-100 space-y-3">
          <div class="flex items-center justify-between">
            <h3 class="text-base font-extrabold text-slate-950 flex items-center gap-2">
              <i class="fa-solid fa-map-location-dot text-[#005A5F]"></i>
              <span>Peta Lokasi Ekowisata</span>
            </h3>
            <span class="text-[11px] font-bold text-[#065F46] bg-[#E8F8F0] px-2.5 py-1 rounded-md">
              {{ destination.coordinates }}
            </span>
          </div>

          <!-- Interactive Map Container -->
          <div class="rounded-xl overflow-hidden border border-slate-200 h-60 sm:h-64 bg-slate-100 relative">
            <div ref="mapContainer" class="w-full h-full z-0"></div>
            
            <!-- Fallback iframe if interactive map script not ready -->
            <iframe
              v-if="!isInteractiveMapReady"
              :src="destination.mapEmbedUrl"
              class="w-full h-full border-0 absolute inset-0 z-0"
              loading="lazy"
              title="Peta Lokasi Wisata"
            ></iframe>
          </div>

          <!-- Petunjuk & Tombol Buka di Google Maps -->
          <div class="flex flex-wrap items-center justify-between gap-2 pt-1 text-xs">
            <span class="text-slate-500 flex items-center gap-1.5">
              <i class="fa-solid fa-hand-pointer text-[#005A5F]"></i>
              <span>Geser peta & zoom untuk jelajah area sekitar</span>
            </span>
            <a
              :href="destination.googleMapsUrl"
              target="_blank"
              rel="noopener noreferrer"
              class="inline-flex items-center gap-1.5 font-bold text-[#005A5F] hover:text-[#00383b] bg-[#E8F8F0] hover:bg-[#d8f3e5] px-2.5 py-1 rounded-md transition-colors"
            >
              <span>Buka di Google Maps</span>
              <i class="fa-solid fa-arrow-up-right-from-square text-[10px]"></i>
            </a>
          </div>
        </div>
      </div>
    </section>
  </div>

  <!-- Fallback if invalid ID -->
  <div v-else class="max-w-3xl mx-auto px-6 py-20 text-center space-y-4">
    <h2 class="text-2xl font-extrabold text-[#022C22]">Destinasi Tidak Ditemukan</h2>
    <router-link
      to="/explore"
      class="inline-block px-6 py-3 rounded-xl bg-[#005A5F] hover:bg-[#00383b] text-white font-extrabold text-sm transition-colors"
    >
      Kembali ke Katalog Ekowisata
    </router-link>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted, onUnmounted, nextTick } from 'vue'
import { useRoute } from 'vue-router'
import { destinationsData } from '../data/destinations'
import BackButton from '../components/BackButton.vue'
import fallbackDetail from '../assets/images/card-forest.jpg'

defineEmits(['open-modal'])

const handleImgError = (event) => {
  event.target.src = fallbackDetail
}

const route = useRoute()
const activePhotoIndex = ref(0)
const mapContainer = ref(null)
const isInteractiveMapReady = ref(false)
let mapInstance = null
let markerInstance = null

const destination = computed(() => {
  const id = Number(route.params.id) || 1
  return destinationsData.find((d) => d.id === id) || destinationsData[0]
})

const googlePinHtml = `
  <div style="position: relative; width: 34px; height: 34px; display: flex; align-items: center; justify-content: center; cursor: pointer;">
    <svg width="34" height="34" viewBox="0 0 24 24" fill="none" style="filter: drop-shadow(0 3px 5px rgba(0,0,0,0.38));">
      <path d="M12 2C8.13 2 5 5.13 5 9C5 14.25 12 22 12 22C12 22 19 14.25 19 9C19 5.13 15.87 2 12 2Z" fill="#EA4335"/>
      <circle cx="12" cy="9" r="3.2" fill="#FFFFFF"/>
    </svg>
  </div>
`

function buildPopupHtml(dest) {
  return `
    <div style="font-family: inherit; font-size: 12px; line-height: 1.4; padding: 2px; min-width: 170px;">
      <span style="display: inline-block; font-size: 10px; font-weight: 700; color: #005A5F; background: #E8F8F0; padding: 2px 6px; border-radius: 4px; margin-bottom: 4px;">
        ${dest.badgeLabel || dest.category}
      </span>
      <div style="font-weight: 800; font-size: 13px; color: #0f172a; margin-bottom: 4px;">
        ${dest.name}
      </div>
      <a href="${dest.googleMapsUrl}" target="_blank" rel="noopener noreferrer" style="color: #005A5F; font-weight: 700; text-decoration: underline; font-size: 11px; display: inline-flex; align-items: center; gap: 3px;">
        Buka di Google Maps ↗
      </a>
    </div>
  `
}

function initOrUpdateMap() {
  if (!mapContainer.value || !destination.value) return
  if (!window.L) {
    // Retry shortly if Leaflet is still loading from CDN
    setTimeout(initOrUpdateMap, 200)
    return
  }

  const { lat, lng } = destination.value
  if (lat === undefined || lng === undefined) return

  try {
    if (!mapInstance) {
      const map = window.L.map(mapContainer.value, {
        center: [lat, lng],
        zoom: 13,
        scrollWheelZoom: true,
        dragging: true,
        touchZoom: true
      })

      window.L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        maxZoom: 19,
        attribution: '© OpenStreetMap contributors'
      }).addTo(map)

      const pinIcon = window.L.divIcon({
        className: 'google-maps-pin',
        html: googlePinHtml,
        iconSize: [34, 34],
        iconAnchor: [17, 34],
        popupAnchor: [0, -32]
      })

      const marker = window.L.marker([lat, lng], { icon: pinIcon }).addTo(map)
      marker.bindPopup(buildPopupHtml(destination.value)).openPopup()

      mapInstance = map
      markerInstance = marker
      isInteractiveMapReady.value = true

      setTimeout(() => {
        map.invalidateSize()
      }, 300)
    } else {
      mapInstance.setView([lat, lng], 13)
      if (markerInstance) {
        markerInstance.setLatLng([lat, lng])
        markerInstance.setPopupContent(buildPopupHtml(destination.value))
        markerInstance.openPopup()
      }
      setTimeout(() => {
        mapInstance.invalidateSize()
      }, 200)
    }
  } catch (err) {
    console.error('Interactive map error:', err)
  }
}

onMounted(() => {
  nextTick(() => {
    initOrUpdateMap()
  })
})

onUnmounted(() => {
  if (mapInstance) {
    mapInstance.remove()
    mapInstance = null
    markerInstance = null
  }
})

watch(
  () => route.params.id,
  () => {
    activePhotoIndex.value = 0
    nextTick(() => {
      initOrUpdateMap()
    })
  }
)

const activePhoto = computed(() => {
  const gal = destination.value?.gallery || []
  return gal[activePhotoIndex.value] || destination.value?.image
})

const sidePhotos = computed(() => {
  const gal = destination.value?.gallery || []
  return gal.slice(1, 3)
})

const selectPhoto = (sideIdx) => {
  const targetIdx = sideIdx + 1
  activePhotoIndex.value = activePhotoIndex.value === targetIdx ? 0 : targetIdx
}
</script>
