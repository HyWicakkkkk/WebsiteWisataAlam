<template>
  <div
    class="rounded-3xl p-8 text-center border transition-transform hover:-translate-y-1 flex flex-col items-center justify-center space-y-3 min-h-[170px]"
    :class="item.bgClass"
  >
    <h3 class="text-xl font-extrabold text-white">
      {{ item.title }}
    </h3>
    <p class="text-sm text-[#A7F3D0] font-medium leading-relaxed max-w-xs">
      {{ item.description }}
    </p>
  </div>
</template>

<script setup>
defineProps({
  item: {
    type: Object,
    required: true
  }
})
</script>
