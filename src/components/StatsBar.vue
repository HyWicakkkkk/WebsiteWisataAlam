<template>
  <section class="max-w-7xl mx-auto px-6 sm:px-10 lg:px-16 py-4">
    <div class="bg-white/85 backdrop-blur-md rounded-3xl sm:rounded-full border border-white shadow-[0_8px_24px_rgba(0,0,0,0.05)] py-5 px-6 sm:px-12">
      <div class="grid grid-cols-1 sm:grid-cols-3 gap-6 text-center divide-y sm:divide-y-0 sm:divide-x divide-slate-200/70">
        <div
          v-for="(stat, index) in stats"
          :key="index"
          class="pt-3 sm:pt-0 first:pt-0 flex flex-col items-center justify-center"
        >
          <span class="text-2xl sm:text-3xl font-extrabold text-slate-950 tracking-tight">
            {{ stat.value }}
          </span>
          <span class="text-xs sm:text-sm font-bold text-slate-500 mt-0.5">
            {{ stat.label }}
          </span>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup>
defineProps({
  stats: {
    type: Array,
    required: true
  }
})
</script>
