<template>
  <Layout />
  <div class="d-flex align-center justify-center" style="height: 60vh">
    <v-sheet width="400" style="padding: 1rem" class="mx-auto">
      <v-form fast-fail @submit.prevent="performLogin">
        <v-text-field v-model="email" label="Email"></v-text-field>
        <v-text-field v-model="password" :type="'password'" label="password">
        </v-text-field>
        <a href="#" class="text-body-2 font-weight-regular">Forgot Password?</a>

        <v-btn type="submit" color="yellow-accent-3" block class="mt-2"
          >Sign in</v-btn
        >
      </v-form>
      <div class="mt-2">
        <p class="text-body-2">
          Don't have an account? <a href="/register">Sign Up</a>
        </p>
      </div>
    </v-sheet>
  </div>
</template>
<script>
import Layout from "./Layout.vue";
import AuthService from "@/services/auth-service";
import { toast } from "vue3-toastify";
import "vue3-toastify/dist/index.css";

export default {
  name: "LoginComponent",
  components: {
    Layout,
  },
  data() {
    return {
      email: "",
      password: "",
    };
  },
  methods: {
    async performLogin() {
      try {
        const user = {
          email: this.email,
          password: this.password,
        };
        const response = await AuthService.login(user);
        localStorage.setItem("user-token", response.data.accessToken);
        localStorage.setItem("user-email", user.email);
        localStorage.setItem("user", user);
        this.$router.push("/users");
      } catch (error) {
        let message;
        if (error.response?.data) {
          message = error.response.data.message || "Register failed";
        } else {
          message =
            error.message ||
            "Register error: Response data is missing or invalid";
        }
        console.error("Register error:", message);
        toast.error(message, { rtl: false, theme: "dark" });
      }
    },
  },
};
</script>
<style></style>
