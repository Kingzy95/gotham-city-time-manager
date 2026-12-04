<template>
  <Layout />
  <div class="d-flex align-center justify-center" style="height: 60vh">
    <v-sheet style="padding: 1rem" width="400" class="mx-auto">
      <v-form fast-fail @submit.prevent="performRegister">
        <v-text-field v-model="username" label="User Name"> </v-text-field>

        <v-text-field v-model="email" label="Email"> </v-text-field>

        <v-text-field v-model="password" :type="'password'" label="password">
        </v-text-field>

        <v-text-field
          v-model="confirmPassword"
          :type="'password'"
          label="password confirm"
        >
        </v-text-field>
        <a href="#" class="text-body-2 font-weight-regular">Forgot Password?</a>

        <v-btn type="submit" color="yellow-accent-3" block class="mt-2"
          >Sign in</v-btn
        >
      </v-form>
      <div class="mt-2">
        <p class="text-body-2">Have an account? <a href="/login">Login</a></p>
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
    name: "RegisterComponent",
    components: {
      Layout
    },
    data() {
    return {
      username: '',
      email: '',
      password: '',
      confirmPassword: '',
    };
  },
  methods: {
    async performRegister() {
        try {
          const user = {
            username: this.username,
            email: this.email,
            password: this.password,
            confirmPassword: this.passwordConfirmation,
          };
          const response = await AuthService.register( user );
          if (response?.data) {
            this.$router.push('/login');
          } else {
            alert('Register error: Response data is missing or invalid');
          }
        } catch (error) {
          console.error('An error occurred:', error);
          toast.error(error.message, { rtl: false, theme: "dark" });
        }
    },
  },
}
</script>
<style></style>
