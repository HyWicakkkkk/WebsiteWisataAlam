<template>
  <div class="bg-white rounded-2xl p-6 sm:p-10 shadow-[0_8px_28px_rgba(0,0,0,0.06)] border border-slate-100">
    <!-- Success Feedback State -->
    <div
      v-if="isSubmitted"
      class="py-12 px-6 text-center space-y-4 bg-emerald-50/70 rounded-2xl border border-emerald-200"
    >
      <div class="w-16 h-16 mx-auto rounded-full bg-[#065F46] text-white flex items-center justify-center text-2xl shadow-md">
        <i class="fa-solid fa-check"></i>
      </div>
      <h3 class="text-xl font-extrabold text-[#022C22]">Pesan Berhasil Dikirim!</h3>
      <p class="text-sm text-slate-600 max-w-md mx-auto leading-relaxed">
        Terima kasih <strong class="text-slate-900">{{ form.name }}</strong>. Pesan kategori
        <span class="font-bold text-[#065F46]">{{ form.category }}</span> telah diterima oleh tim Basecamp SiWicak dan akan dibalas ke
        <strong class="text-slate-900">{{ form.email }}</strong>.
      </p>
      <button
        @click="resetForm"
        class="mt-2 px-6 py-2.5 rounded-xl bg-[#005A5F] hover:bg-[#00383b] text-white font-extrabold text-xs transition-colors cursor-pointer"
      >
        Kirim Pesan Lainnya
      </button>
    </div>

    <!-- Contact Input Form -->
    <form v-else @submit.prevent="handleSubmit" class="space-y-5">
      <div>
        <label class="block text-xs font-extrabold text-[#0F172A] mb-2">
          Nama Lengkap
        </label>
        <input
          v-model="form.name"
          type="text"
          required
          placeholder="Masukkan nama lengkapmu"
          class="w-full px-4 py-3 rounded-xl bg-[#F8FAFC] border border-slate-200 text-sm text-slate-800 placeholder:text-slate-400 focus:outline-hidden focus:bg-white focus:border-[#065F46]"
        />
      </div>

      <div>
        <label class="block text-xs font-extrabold text-[#0F172A] mb-2">
          Alamat Email
        </label>
        <input
          v-model="form.email"
          type="email"
          required
          placeholder="nama@email.com"
          class="w-full px-4 py-3 rounded-xl bg-[#F8FAFC] border border-slate-200 text-sm text-slate-800 placeholder:text-slate-400 focus:outline-hidden focus:bg-white focus:border-[#065F46]"
        />
      </div>

      <div>
        <label class="block text-xs font-extrabold text-[#0F172A] mb-2">
          Kategori Pertanyaan
        </label>
        <select
          v-model="form.category"
          required
          class="w-full px-4 py-3 rounded-xl bg-[#F8FAFC] border border-slate-200 text-sm text-slate-700 focus:outline-hidden focus:bg-white focus:border-[#065F46]"
        >
          <option value="" disabled>Pilih Kategori (Info Wisata / Kerjasama / Masukan) ▾</option>
          <option value="Info Wisata">Info Wisata &amp; Rute Perjalanan</option>
          <option value="Kerjasama Pengelola">Kerjasama Pengelola Ekowisata</option>
          <option value="Laporan Konservasi">Laporan &amp; Masukan Konservasi</option>
        </select>
      </div>

      <div>
        <label class="block text-xs font-extrabold text-[#0F172A] mb-2">
          Pesan
        </label>
        <textarea
          v-model="form.message"
          rows="4"
          required
          placeholder="Tuliskan pesanmu di sini secara detail"
          class="w-full px-4 py-3 rounded-xl bg-[#F8FAFC] border border-slate-200 text-sm text-slate-800 placeholder:text-slate-400 focus:outline-hidden focus:bg-white focus:border-[#065F46]"
        ></textarea>
      </div>

      <div class="pt-1">
        <button
          type="submit"
          class="w-full py-3.5 rounded-xl bg-[#005A5F] hover:bg-[#00383b] text-white font-extrabold text-sm transition-colors cursor-pointer shadow-xs"
        >
          Kirim Pesan
        </button>
      </div>
    </form>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const isSubmitted = ref(false)
const form = ref({
  name: '',
  email: '',
  category: '',
  message: ''
})

const handleSubmit = () => {
  isSubmitted.value = true
}

const resetForm = () => {
  form.value = {
    name: '',
    email: '',
    category: '',
    message: ''
  }
  isSubmitted.value = false
}
</script>
