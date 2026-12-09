<template>
  <div class="max-w-6xl mx-auto px-6 sm:px-10 lg:px-16 py-10 space-y-10">
    <!-- Back Button & Top Header -->
    <div class="space-y-4">
      <div class="flex justify-start">
        <BackButton fallbackTo="/" />
      </div>
      <div class="text-center space-y-2">
        <h1 class="text-2xl sm:text-3xl font-extrabold text-[#022C22]">
          Hubungi Kami
        </h1>
        <p class="text-sm sm:text-base font-medium text-slate-600">
          Punya pertanyaan atau masukan? Tim SiWicak siap membantu kamu.
        </p>
      </div>
    </div>

    <!-- Form (Left) & Official Info Card (Right) -->
    <div class="grid grid-cols-1 lg:grid-cols-12 gap-8 items-stretch">
      <div class="lg:col-span-7">
        <ContactForm />
      </div>

      <div class="lg:col-span-5 flex">
        <div class="w-full bg-[#005A5F] text-white rounded-3xl p-8 sm:p-10 shadow-xl flex flex-col justify-between space-y-8">
          <div class="space-y-8">
            <div class="space-y-1.5">
              <h2 class="text-2xl font-extrabold text-white">
                Informasi Resmi
              </h2>
              <p class="text-xs sm:text-sm font-medium text-[#A7F3D0]">
                Saluran komunikasi langsung layanan ekowisata SiWicak.
              </p>
            </div>

            <div class="space-y-5 text-sm">
              <div class="space-y-1">
                <h3 class="font-extrabold text-white text-xs sm:text-sm">Alamat Basecamp</h3>
                <p class="text-slate-200 text-xs sm:text-sm">Balikpapan, Kalimantan Timur, Indonesia</p>
              </div>

              <div class="space-y-1">
                <h3 class="font-extrabold text-white text-xs sm:text-sm">Email Support</h3>
                <p class="text-slate-200 text-xs sm:text-sm">support@siwicak.id</p>
              </div>

              <div class="space-y-1">
                <h3 class="font-extrabold text-white text-xs sm:text-sm">Customer Service (WA)</h3>
                <p class="text-slate-200 text-xs sm:text-sm">+62 878-8443-8581</p>
              </div>

              <div class="space-y-1">
                <h3 class="font-extrabold text-white text-xs sm:text-sm">Jam Operasional</h3>
                <p class="text-slate-200 text-xs sm:text-sm">Senin - Jumat (08.00 - 17.00 WITA)</p>
              </div>
            </div>
          </div>

          <div class="pt-4 border-t border-emerald-800/70">
            <button
              type="button"
              @click="handleWhatsAppAlert"
              class="w-full flex items-center justify-between text-xs font-bold text-[#A7F3D0] hover:text-white hover:bg-emerald-900/60 px-3.5 py-2.5 -mx-1 rounded-xl transition-all cursor-pointer"
            >
              <span>Respon cepat via WhatsApp Resmi</span>
              <i class="fa-brands fa-whatsapp text-lg"></i>
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import ContactForm from '../components/ContactForm.vue'
import BackButton from '../components/BackButton.vue'

const handleWhatsAppAlert = () => {
  window.alert('Akan dialihkan ke whatsapp')
}
</script>
