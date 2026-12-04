import ClockComponentVue from "@/components/ClockComponent.vue";
import ManagerComponentVue from "@/components/ManagerComponent.vue";
import UserComponentVue from "@/components/UserComponent.vue";
import WorkingTimeComponentVue from "@/components/WorkingTimeComponent.vue";
import ChartComponentVue from "@/components/ChartComponent.vue";
import LoginComponentVue from "@/components/LoginComponent.vue";
import RegisterComponentVue from "@/components/RegisterComponent.vue";
import ProfileComponentVue from "@/components/ProfileComponents/ProfileComponent.vue";
import { createRouter, createWebHistory } from "vue-router";

const router = createRouter({
  history: createWebHistory(),
  routes: [
    {
      path: "/",
      name: "ManagerComponent",
      component: ManagerComponentVue,
      meta: {
        fetchData: true,
      },
    },
    {
      path: "/users",
      name: "UserComponent",
      component: UserComponentVue,
      meta: {
        fetchData: true,
        requiresAuth: true,
      },
    },
    {
      path: "/clock",
      name: "ClockComponent",
      component: ClockComponentVue,
      meta: {
        fetchData: true,
        requiresAuth: true,
      },
    },
    {
      path: "/worktimes",
      name: "WorkTimesComponent",
      component: WorkingTimeComponentVue,
      meta: {
        fetchData: true,
        requiresAuth: true,
      },
    },
    {
      path: "/chart",
      name: "ChartComponent",
      component: ChartComponentVue,
      meta: {
        fetchData: true,
        requiresAuth: true,
      },
    },
    {
      path: "/login",
      name: "LoginComponent",
      component: LoginComponentVue,
      meta: {
        fetchData: true,
      },
    },
    {
      path: "/register",
      name: "RegisterComponent",
      component: RegisterComponentVue,
      meta: {
        fetchData: true,
      },
    },
    {
      path: "/profile",
      name: "ProfileComponent",
      component: ProfileComponentVue,
      meta: {
        fetchData: true,
        requiresAuth: true,
      },
    },
  ],
});

router.beforeEach((to, from, next) => {
  if (to.meta.requiresAuth) {
    const token = localStorage.getItem("user-token");
    if (token) {
      next();
    } else {
      next("/login");
    }
  } else {
    next();
  }
});

export default router;
