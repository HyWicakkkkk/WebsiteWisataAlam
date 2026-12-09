import { createRouter, createWebHistory } from 'vue-router'
import Home from '../pages/Home.vue'
import Explore from '../pages/Explore.vue'
import About from '../pages/About.vue'
import Contact from '../pages/Contact.vue'
import Detail from '../pages/Detail.vue'

const routes = [
  {
    path: '/',
    name: 'Home',
    component: Home
  },
  {
    path: '/explore',
    name: 'Explore',
    component: Explore
  },
  {
    path: '/about',
    name: 'About',
    component: About
  },
  {
    path: '/contact',
    name: 'Contact',
    component: Contact
  },
  {
    path: '/detail/:id',
    name: 'Detail',
    component: Detail
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior() {
    return { top: 0 }
  }
})

export default router
