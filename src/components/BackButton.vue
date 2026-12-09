<template>
  <button
    type="button"
    @click="goBack"
    class="inline-flex items-center space-x-2 px-4 py-2 rounded-xl bg-white hover:bg-[#005A5F] text-[#005A5F] hover:text-white border border-[#005A5F]/25 text-xs sm:text-sm font-extrabold shadow-xs transition-all cursor-pointer group"
  >
    <i class="fa-solid fa-arrow-left text-xs transition-transform group-hover:-translate-x-0.5"></i>
    <span>{{ label }}</span>
  </button>
</template>

<script setup>
import { useRouter } from 'vue-router'

const props = defineProps({
  label: {
    type: String,
    default: 'Kembali'
  },
  fallbackTo: {
    type: String,
    default: '/'
  }
})

const router = useRouter()

const goBack = () => {
  if (window.history.state && window.history.state.back) {
    router.back()
  } else {
    router.push(props.fallbackTo)
  }
}
</script>
