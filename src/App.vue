<template>
  <div class="min-h-screen flex flex-col bg-[#F6F8F5] text-slate-900">
    <!-- Floating Capsule Navbar -->
    <Navbar :savedCount="savedPlans.length" @open-modal="openModalWithId(1)" />

    <!-- Main Router Page Content -->
    <main class="flex-1">
      <router-view @open-modal="openModalWithId" />
    </main>

    <!-- Dark Green Footer -->
    <Footer />

    <!-- Interactive Visit / Ticket Calculator Modal -->
    <VisitModal
      :isOpen="isModalOpen"
      :initialDestinationId="modalDestinationId"
      :savedPlans="savedPlans"
      @close="isModalOpen = false"
      @save-plan="addPlan"
      @remove-plan="removePlan"
      @clear-plans="clearPlans"
    />
  </div>
</template>

<script setup>
import { ref, watch } from 'vue'
import Navbar from './components/Navbar.vue'
import Footer from './components/Footer.vue'
import VisitModal from './components/VisitModal.vue'

const STORAGE_KEY = 'siwicak_saved_plans'

const loadInitialPlans = () => {
  try {
    const raw = localStorage.getItem(STORAGE_KEY)
    return raw ? JSON.parse(raw) : []
  } catch {
    return []
  }
}

const isModalOpen = ref(false)
const modalDestinationId = ref(1)
const savedPlans = ref(loadInitialPlans())

watch(
  savedPlans,
  (val) => {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(val))
    } catch {
      // Ignore storage quota errors
    }
  },
  { deep: true }
)

const openModalWithId = (id = 1) => {
  modalDestinationId.value = typeof id === 'number' ? id : 1
  isModalOpen.value = true
}

const addPlan = (plan) => {
  savedPlans.value.unshift(plan)
}

const removePlan = (planId) => {
  savedPlans.value = savedPlans.value.filter((p) => p.uid !== planId)
}

const clearPlans = () => {
  savedPlans.value = []
}
</script>
