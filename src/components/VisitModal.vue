<template>
  <Teleport to="body">
    <div
      v-if="isOpen"
      class="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-950/60 backdrop-blur-xs"
      @click.self="closeModal"
    >
      <div class="bg-white rounded-3xl max-w-lg w-full p-5 sm:p-6 shadow-2xl border border-slate-100 relative max-h-[92vh] overflow-y-auto">
        <!-- Header with bottom divider -->
        <div class="flex items-center justify-between pb-3.5 mb-4 border-b border-slate-100">
          <div class="flex items-center space-x-3.5">
            <div class="w-10 h-10 rounded-2xl bg-[#E8F8F0] text-[#005A5F] flex items-center justify-center text-lg shrink-0 shadow-2xs">
              <i class="fa-solid fa-compass"></i>
            </div>
            <div>
              <h3 class="text-base sm:text-lg font-extrabold text-[#022C22] leading-snug">
                Simulasi Rencana Kunjungan
              </h3>
              <p class="text-xs font-medium text-slate-500">
                Kalkulator estimasi tiket &amp; layanan ekowisata SiWicak
              </p>
            </div>
          </div>

          <button
            @click="closeModal"
            class="w-8 h-8 rounded-full bg-slate-100 hover:bg-slate-200 text-slate-500 hover:text-slate-700 flex items-center justify-center transition-colors cursor-pointer shrink-0"
            aria-label="Tutup Modal"
          >
            <i class="fa-solid fa-xmark"></i>
          </button>
        </div>

        <!-- Tab Switcher (Buat Rencana vs Daftar Tersimpan) -->
        <div class="grid grid-cols-2 gap-1.5 p-1 rounded-2xl bg-slate-100 mb-4">
          <button
            type="button"
            @click="activeTab = 'create'; confirmed = false"
            class="py-2 px-3 rounded-xl text-xs font-extrabold transition-all cursor-pointer flex items-center justify-center gap-1.5"
            :class="activeTab === 'create' ? 'bg-[#005A5F] text-white shadow-xs' : 'text-slate-600 hover:text-slate-900'"
          >
            <i class="fa-solid fa-plus text-[11px]"></i>
            <span>Buat Rencana</span>
          </button>
          <button
            type="button"
            @click="activeTab = 'saved'; confirmed = false"
            class="py-2 px-3 rounded-xl text-xs font-extrabold transition-all cursor-pointer flex items-center justify-center gap-1.5"
            :class="activeTab === 'saved' ? 'bg-[#005A5F] text-white shadow-xs' : 'text-slate-600 hover:text-slate-900'"
          >
            <i class="fa-solid fa-bookmark text-[11px]"></i>
            <span>Daftar Tersimpan</span>
            <span
              class="px-1.5 py-0.5 rounded-full text-[10px] font-extrabold leading-none"
              :class="activeTab === 'saved' ? 'bg-white text-[#005A5F]' : 'bg-[#005A5F] text-white'"
            >
              {{ savedPlans.length }}
            </span>
          </button>
        </div>

        <!-- Saved Plans View ("Keranjang" Rencana Kunjungan) -->
        <div v-if="activeTab === 'saved'" class="space-y-4">
          <!-- Empty State -->
          <div v-if="savedPlans.length === 0" class="py-10 text-center space-y-3">
            <div class="w-14 h-14 mx-auto rounded-2xl bg-[#E8F8F0] text-[#005A5F] flex items-center justify-center text-2xl">
              <i class="fa-regular fa-bookmark"></i>
            </div>
            <div class="space-y-1">
              <h4 class="text-sm font-extrabold text-[#022C22]">Belum Ada Rencana Tersimpan</h4>
              <p class="text-xs text-slate-500 max-w-xs mx-auto">
                Rencana kunjungan yang Anda simpan akan muncul di sini layaknya keranjang perjalanan.
              </p>
            </div>
            <button
              type="button"
              @click="activeTab = 'create'"
              class="inline-flex items-center gap-2 px-4 py-2.5 rounded-xl bg-[#005A5F] hover:bg-[#00383b] text-white text-xs font-extrabold transition-colors cursor-pointer"
            >
              <i class="fa-solid fa-plus"></i>
              <span>Buat Rencana Baru</span>
            </button>
          </div>

          <!-- List of Saved Plans -->
          <template v-else>
            <div class="space-y-3 max-h-[46vh] overflow-y-auto pr-1">
              <div
                v-for="plan in savedPlans"
                :key="plan.uid"
                class="p-3.5 rounded-2xl bg-slate-50 border border-slate-200/90 space-y-2.5"
              >
                <div class="flex items-start justify-between gap-2">
                  <div class="space-y-0.5">
                    <span class="inline-block text-[10px] font-mono font-extrabold text-[#005A5F] bg-[#E8F8F0] px-2 py-0.5 rounded">
                      {{ plan.code }}
                    </span>
                    <h4 class="text-xs sm:text-sm font-extrabold text-[#022C22] leading-snug pt-0.5">
                      {{ plan.destinationName }}
                    </h4>
                    <p class="text-[11px] font-medium text-slate-500">
                      {{ plan.location }}
                    </p>
                  </div>
                  <button
                    type="button"
                    @click="$emit('remove-plan', plan.uid)"
                    class="w-7 h-7 rounded-lg bg-white border border-slate-200 hover:border-red-300 hover:bg-red-50 text-slate-400 hover:text-red-600 flex items-center justify-center text-xs transition-colors cursor-pointer shrink-0"
                    title="Hapus rencana ini"
                    aria-label="Hapus rencana ini"
                  >
                    <i class="fa-regular fa-trash-can"></i>
                  </button>
                </div>

                <div class="grid grid-cols-3 gap-2 pt-2 border-t border-slate-200/70 text-[11px]">
                  <div>
                    <div class="text-slate-400 font-bold text-[10px] uppercase">Ketua</div>
                    <div class="font-bold text-slate-800 truncate" :title="plan.visitorName">{{ plan.visitorName }}</div>
                  </div>
                  <div>
                    <div class="text-slate-400 font-bold text-[10px] uppercase">Tanggal</div>
                    <div class="font-bold text-slate-800">{{ plan.visitDate }}</div>
                  </div>
                  <div>
                    <div class="text-slate-400 font-bold text-[10px] uppercase">Peserta</div>
                    <div class="font-bold text-slate-800">{{ plan.visitors }} orang</div>
                  </div>
                </div>

                <div class="flex items-center justify-between pt-2 border-t border-dashed border-slate-200 text-xs">
                  <span class="text-[11px] font-medium text-slate-600 truncate pr-2">
                    {{ plan.includeBoat ? '+ ' + plan.boatRentalLabel : 'Tanpa layanan tambahan' }}
                  </span>
                  <span class="font-extrabold text-[#005A5F] whitespace-nowrap">
                    Rp {{ plan.totalAmount.toLocaleString('id-ID') }}
                  </span>
                </div>
              </div>
            </div>

            <!-- Grand Total Summary -->
            <div class="p-3.5 rounded-2xl bg-[#E8F8F0] border border-emerald-200 flex items-center justify-between">
              <div>
                <div class="text-[10px] font-extrabold uppercase tracking-wider text-[#065F46]">
                  Total Estimasi ({{ savedPlans.length }} Rencana)
                </div>
                <div class="text-[11px] font-medium text-slate-600">
                  Akumulasi seluruh rencana perjalanan Anda
                </div>
              </div>
              <div class="text-base sm:text-lg font-extrabold text-[#005A5F] whitespace-nowrap">
                Rp {{ grandTotal.toLocaleString('id-ID') }}
              </div>
            </div>

            <!-- Action Buttons -->
            <div class="grid grid-cols-2 gap-2.5">
              <button
                type="button"
                @click="$emit('clear-plans')"
                class="py-2.5 rounded-xl bg-slate-100 hover:bg-red-50 text-slate-600 hover:text-red-600 text-xs font-extrabold transition-colors cursor-pointer"
              >
                Kosongkan Daftar
              </button>
              <button
                type="button"
                @click="activeTab = 'create'"
                class="py-2.5 rounded-xl bg-[#005A5F] hover:bg-[#00383b] text-white text-xs font-extrabold transition-colors cursor-pointer"
              >
                + Tambah Rencana
              </button>
            </div>
          </template>
        </div>

        <!-- Confirmation View -->
        <div v-else-if="confirmed" class="py-4 text-center space-y-5">
          <div class="w-16 h-16 mx-auto rounded-full bg-[#E8F8F0] text-[#005A5F] flex items-center justify-center text-3xl shadow-xs">
            <i class="fa-solid fa-circle-check"></i>
          </div>

          <div class="space-y-1.5">
            <h4 class="text-xl font-extrabold text-[#022C22]">Rencana Kunjungan Tersimpan!</h4>
            <p class="text-xs sm:text-sm text-slate-600 leading-relaxed max-w-md mx-auto">
              Rencana kunjungan atas nama <strong class="text-slate-900">{{ lastSavedPlan?.visitorName }}</strong>
              untuk <strong class="text-slate-900">{{ lastSavedPlan?.visitors }} orang</strong> ke
              <strong class="text-[#005A5F]">{{ lastSavedPlan?.destinationName }}</strong>
              pada <strong class="text-slate-900">{{ lastSavedPlan?.visitDate }}</strong> telah dimasukkan ke Daftar Tersimpan.
            </p>
          </div>

          <div class="p-4 rounded-2xl bg-[#F6F8F5] border border-emerald-200/90 text-left space-y-2 text-xs">
            <div class="flex items-center justify-between text-slate-600">
              <span>Kode Panduan Ekowisata</span>
              <span class="font-mono font-extrabold text-[#005A5F] bg-white px-2 py-0.5 rounded border border-emerald-200">
                {{ lastSavedPlan?.code }}
              </span>
            </div>
            <div class="flex items-center justify-between text-slate-600">
              <span>Lokasi Tujuan</span>
              <span class="font-bold text-slate-800">{{ lastSavedPlan?.location }}</span>
            </div>
            <div class="pt-2 border-t border-dashed border-emerald-200 flex items-center justify-between text-sm font-extrabold text-[#022C22]">
              <span>Total Estimasi Biaya</span>
              <span class="text-[#005A5F]">Rp {{ lastSavedPlan?.totalAmount.toLocaleString('id-ID') }}</span>
            </div>
          </div>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
            <button
              type="button"
              @click="activeTab = 'saved'; confirmed = false"
              class="w-full py-3 rounded-xl bg-[#005A5F] hover:bg-[#00383b] text-white text-xs sm:text-sm font-extrabold transition-colors cursor-pointer shadow-xs"
            >
              Lihat Daftar Tersimpan ({{ savedPlans.length }})
            </button>
            <button
              type="button"
              @click="resetModal"
              class="w-full py-3 rounded-xl bg-slate-100 hover:bg-slate-200 text-slate-700 text-xs sm:text-sm font-extrabold transition-colors cursor-pointer"
            >
              Selesai &amp; Tutup
            </button>
          </div>
        </div>

        <!-- Calculator & Form -->
        <form v-else @submit.prevent="handleSavePlan" class="space-y-3.5">
          <!-- 1. Pilih Destinasi -->
          <div class="space-y-1.5">
            <label class="block text-xs font-extrabold text-slate-800">
              Pilih Destinasi Ekowisata
            </label>
            <div class="relative">
              <select
                v-model.number="selectedId"
                class="w-full pl-3.5 pr-10 py-2.5 rounded-xl bg-slate-50 hover:bg-slate-100/70 border border-slate-200 text-xs sm:text-sm font-bold text-slate-800 appearance-none focus:outline-hidden focus:bg-white focus:border-[#005A5F] transition-colors cursor-pointer"
              >
                <option v-for="dest in destinationsData" :key="dest.id" :value="dest.id">
                  {{ dest.name }} — {{ dest.location }}
                </option>
              </select>
              <i class="fa-solid fa-chevron-down absolute right-3.5 top-1/2 -translate-y-1/2 text-slate-400 text-xs pointer-events-none"></i>
            </div>

            <!-- Quick Info Grid (3 Kolom Simetris & Bersih Tanpa Ikon) -->
            <div class="grid grid-cols-3 gap-2 pt-1 text-center">
              <div class="py-2 px-1 rounded-xl bg-slate-50 border border-slate-200/80">
                <div class="text-[10px] font-extrabold text-slate-400 uppercase tracking-wider mb-0.5">
                  Lokasi
                </div>
                <div class="text-[11px] font-bold text-slate-800 truncate px-1" :title="currentDestination.location">
                  {{ currentDestination.location }}
                </div>
              </div>
              <div class="py-2 px-1 rounded-xl bg-slate-50 border border-slate-200/80">
                <div class="text-[10px] font-extrabold text-slate-400 uppercase tracking-wider mb-0.5">
                  Jam Buka
                </div>
                <div class="text-[11px] font-bold text-slate-800 truncate px-1">
                  {{ currentDestination.operationalHours }}
                </div>
              </div>
              <div class="py-2 px-1 rounded-xl bg-[#E8F8F0] border border-emerald-200">
                <div class="text-[10px] font-extrabold text-[#065F46] uppercase tracking-wider mb-0.5">
                  Tiket Masuk
                </div>
                <div class="text-[11px] font-extrabold text-[#005A5F] truncate px-1">
                  {{ currentDestination.ticketPrice }}
                </div>
              </div>
            </div>
          </div>

          <!-- 2. Nama Ketua Rombongan (Baris Penuh) -->
          <div>
            <label class="block text-xs font-extrabold text-slate-800 mb-1.5">
              Nama Ketua Rombongan
            </label>
            <input
              v-model="visitorName"
              type="text"
              required
              placeholder="Masukkan nama lengkap"
              class="w-full px-3.5 py-2.5 rounded-xl bg-slate-50 border border-slate-200 text-xs sm:text-sm font-medium text-slate-800 placeholder:text-slate-400 focus:outline-hidden focus:bg-white focus:border-[#005A5F]"
            />
          </div>

          <!-- 3. Tanggal Kunjungan (Baris Penuh di Bawahnya) -->
          <div>
            <label class="block text-xs font-extrabold text-slate-800 mb-1.5">
              Tanggal Kunjungan
            </label>
            <input
              v-model="visitDate"
              type="date"
              required
              class="w-full px-3.5 py-2.5 rounded-xl bg-slate-50 border border-slate-200 text-xs sm:text-sm font-semibold text-slate-800 focus:outline-hidden focus:bg-white focus:border-[#005A5F] cursor-pointer"
            />
          </div>

          <!-- 4. Jumlah Wisatawan (Stepper Rapi & Seimbang) -->
          <div class="flex items-center justify-between p-3 rounded-2xl bg-slate-50 border border-slate-200/80">
            <div>
              <div class="text-xs font-extrabold text-slate-800">Jumlah Wisatawan</div>
              <div class="text-[11px] font-medium text-slate-500">
                Tarif tiket masuk: {{ currentDestination.ticketPrice }}
              </div>
            </div>

            <div class="flex items-center space-x-2">
              <button
                type="button"
                @click="decrementVisitors"
                class="w-8 h-8 rounded-lg bg-white border border-slate-200 hover:border-[#005A5F] text-slate-700 hover:text-[#005A5F] flex items-center justify-center text-xs font-bold transition-colors cursor-pointer shadow-2xs"
                aria-label="Kurangi wisatawan"
              >
                <i class="fa-solid fa-minus"></i>
              </button>

              <input
                v-model.number="visitors"
                type="number"
                min="1"
                max="50"
                required
                class="w-14 py-1 text-center rounded-lg bg-white border border-slate-200 text-xs sm:text-sm font-extrabold text-[#022C22] focus:outline-hidden focus:border-[#005A5F]"
              />

              <button
                type="button"
                @click="incrementVisitors"
                class="w-8 h-8 rounded-lg bg-white border border-slate-200 hover:border-[#005A5F] text-slate-700 hover:text-[#005A5F] flex items-center justify-center text-xs font-bold transition-colors cursor-pointer shadow-2xs"
                aria-label="Tambah wisatawan"
              >
                <i class="fa-solid fa-plus"></i>
              </button>
            </div>
          </div>

          <!-- 5. Layanan Ekowisata Tambahan (Kartu Interaktif Rapi) -->
          <label
            class="flex items-center justify-between p-3 rounded-2xl border transition-all cursor-pointer select-none"
            :class="
              includeBoat
                ? 'bg-[#E8F8F0]/60 border-emerald-400/80 shadow-2xs'
                : 'bg-slate-50 border-slate-200/80 hover:border-slate-300'
            "
          >
            <div class="flex items-center space-x-3 pr-2">
              <input
                v-model="includeBoat"
                type="checkbox"
                class="w-4 h-4 accent-[#005A5F] rounded-sm cursor-pointer shrink-0"
              />
              <div>
                <div class="text-xs font-extrabold text-slate-800 leading-snug">
                  {{ currentDestination.boatRentalLabel }}
                </div>
                <div class="text-[11px] font-medium text-slate-500">
                  Layanan pemandu / fasilitas lokal opsional
                </div>
              </div>
            </div>

            <span
              class="text-xs font-extrabold px-2.5 py-1 rounded-lg shrink-0 whitespace-nowrap"
              :class="includeBoat ? 'bg-[#005A5F] text-white' : 'bg-slate-200/80 text-slate-600'"
            >
              {{ currentDestination.boatRentalPrice }}
            </span>
          </label>

          <!-- 6. Rincian Estimasi Biaya (Struk Ringkas) -->
          <div class="p-3.5 rounded-2xl bg-[#E8F8F0]/90 border border-emerald-200 space-y-1.5">
            <div class="text-[11px] font-extrabold uppercase tracking-wider text-[#065F46]">
              Rincian Estimasi Biaya
            </div>

            <div class="space-y-1 text-xs">
              <div class="flex items-center justify-between font-semibold text-slate-700">
                <span>Tiket Masuk ({{ visitors }} orang &times; {{ currentDestination.ticketPrice }})</span>
                <span class="font-bold text-slate-900">
                  Rp {{ (visitors * currentDestination.ticketPriceNum).toLocaleString('id-ID') }}
                </span>
              </div>

              <div class="flex items-center justify-between font-semibold text-slate-700">
                <span>{{ currentDestination.boatRentalLabel }}</span>
                <span class="font-bold text-slate-900">
                  {{ includeBoat ? 'Rp ' + currentDestination.boatRentalNum.toLocaleString('id-ID') : 'Rp 0 (Tidak dipilih)' }}
                </span>
              </div>
            </div>

            <div class="pt-2 border-t border-dashed border-emerald-300 flex items-center justify-between">
              <span class="text-xs sm:text-sm font-extrabold text-[#022C22]">Estimasi Total</span>
              <span class="text-base sm:text-lg font-extrabold text-[#005A5F]">{{ formattedTotal }}</span>
            </div>
          </div>

          <!-- Submit Button -->
          <button
            type="submit"
            class="w-full py-3 rounded-xl bg-[#005A5F] hover:bg-[#00383b] text-white font-extrabold text-sm shadow-sm transition-colors cursor-pointer flex items-center justify-center space-x-2"
          >
            <i class="fa-solid fa-bookmark text-xs"></i>
            <span>Simpan Rencana Kunjungan</span>
          </button>
        </form>
      </div>
    </div>
  </Teleport>
</template>

<script setup>
import { ref, computed, watch } from 'vue'
import { destinationsData } from '../data/destinations'

const props = defineProps({
  isOpen: Boolean,
  initialDestinationId: {
    type: Number,
    default: 1
  },
  savedPlans: {
    type: Array,
    default: () => []
  }
})

const emit = defineEmits(['close', 'save-plan', 'remove-plan', 'clear-plans'])

const activeTab = ref('create')
const selectedId = ref(props.initialDestinationId || 1)
const visitorName = ref('')
const visitDate = ref('2026-10-28')
const visitors = ref(2)
const includeBoat = ref(true)
const confirmed = ref(false)
const lastSavedPlan = ref(null)

watch(
  () => props.initialDestinationId,
  (newVal) => {
    if (newVal) selectedId.value = newVal
  }
)

watch(
  () => props.isOpen,
  (opened) => {
    if (opened) {
      confirmed.value = false
    }
  }
)

const currentDestination = computed(() => {
  return destinationsData.find((d) => d.id === selectedId.value) || destinationsData[0]
})

const incrementVisitors = () => {
  if (visitors.value < 50) visitors.value++
}

const decrementVisitors = () => {
  if (visitors.value > 1) visitors.value--
}

const totalNumeric = computed(() => {
  const count = Math.max(1, Number(visitors.value) || 1)
  const ticketTotal = count * currentDestination.value.ticketPriceNum
  const boatTotal = includeBoat.value ? currentDestination.value.boatRentalNum : 0
  return ticketTotal + boatTotal
})

const formattedTotal = computed(() => {
  return 'Rp ' + totalNumeric.value.toLocaleString('id-ID')
})

const grandTotal = computed(() => {
  return props.savedPlans.reduce((sum, item) => sum + (item.totalAmount || 0), 0)
})

const handleSavePlan = () => {
  const count = Math.max(1, Number(visitors.value) || 1)
  const plan = {
    uid: Date.now().toString(36) + Math.random().toString(36).slice(2, 6),
    code: `SWK-2026-${selectedId.value}0${count}`,
    destinationId: currentDestination.value.id,
    destinationName: currentDestination.value.name,
    location: currentDestination.value.location,
    visitorName: visitorName.value.trim(),
    visitDate: visitDate.value,
    visitors: count,
    includeBoat: includeBoat.value,
    boatRentalLabel: currentDestination.value.boatRentalLabel,
    totalAmount: totalNumeric.value
  }
  emit('save-plan', plan)
  lastSavedPlan.value = plan
  confirmed.value = true
  visitorName.value = ''
}

const closeModal = () => {
  emit('close')
}

const resetModal = () => {
  confirmed.value = false
  visitorName.value = ''
  emit('close')
}
</script>
