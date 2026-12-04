<template>
  <v-container>
    <v-card class="mx-auto">
      <v-card-title>
        <span class="material-symbols-outlined"> public </span>
        Public info
      </v-card-title>
      <v-card-text>
        <form @submit.prevent="updatePublicInfo">
          <v-text-field
            v-model="user.username"
            :counter="10"
            label="Username"
            aria-required="true"
          ></v-text-field>
          <v-text-field
            v-model="user.email"
            :counter="10"
            label="Email"
            aria-required="true"
          ></v-text-field>
          <v-text-field
            v-model="user.firstname"
            :counter="10"
            label="Firstname"
            aria-required="true"
          ></v-text-field>
          <v-text-field
            v-model="user.lastname"
            :counter="10"
            label="Lastname"
            aria-required="true"
          ></v-text-field>
          <v-select
            label="Job"
            v-model="user.job"
            :items="[
              'Cleaner',
              'Union Rep',
              'Manager',
              'Police Officer',
              'Software Developer',
            ]"
          ></v-select>

          <v-btn class="bg-yellow-accent-3" type="submit"> Save change </v-btn>
        </form>
      </v-card-text>
    </v-card>
  </v-container>
  <v-container>
    <v-card class="mx-auto">
      <v-card-title>
        <span class="material-symbols-outlined"> lock </span>
        Private info
      </v-card-title>
      <v-card-text>
        <form @submit.prevent="updatePrivateInfo">
          <v-text-field
            v-model="user.adress"
            :counter="10"
            label="Adresse"
            aria-required="true"
          ></v-text-field>

          <v-text-field
            v-model="user.postal_code"
            :counter="10"
            label="Code Postal"
            aria-required="true"
          ></v-text-field>

          <v-text-field
            v-model="user.city"
            :counter="10"
            label="Ville"
            aria-required="true"
          ></v-text-field>

          <v-btn class="bg-yellow-accent-3" type="submit"> Save change </v-btn>
        </form>
      </v-card-text>
    </v-card>
  </v-container>
</template>
<script>
import axios from "axios";
import { toast } from "vue3-toastify";
import "vue3-toastify/dist/index.css";

const apiUrl = process.env.VUE_APP_ROOT_API;

export default {
  name: "AccountComponent",
  data() {
    return {
      user: [],
    };
  },
  methods: {
    getUser() {
      const user = JSON.parse(localStorage.getItem('user'))
      axios
        .get(`${apiUrl}/users/${user.id}`)
        .then((response) => {
          this.user = response.data.data;
        })
        .catch((error) => {
          toast.error(error.message, { rtl: false, theme: "dark" });
          console.error(error);
        });
    },
    updatePublicInfo() {
      const formData = {
        user: {
          username: this.user.username,
          email: this.user.email,
          firstname: this.user.firstname,
          lastname: this.user.lastname,
          job: this.user.job,
        },
      };
      axios
        .put(`${apiUrl}/users/${this.user.id}`, formData)
        .then(() => {
          toast.success("Your profile has been successfully updated.", {
            rtl: false,
            theme: "dark",
          });
        })
        .catch((error) => {
          toast.error(error.message, { rtl: false, theme: "dark" });
          console.error(error);
        });
    },
    updatePrivateInfo() {
      const formData = {
        user: {
          adress: this.user.adress,
          city: this.user.city,
          postal_code: this.user.postal_code,
        },
      };
      axios
        .put(`${apiUrl}/users/1`, formData)
        .then(() => {
          toast.success("Your profile has been successfully updated.", {
            rtl: false,
            theme: "dark",
          });
        })
        .catch((error) => {
          toast.error(error.message, { rtl: false, theme: "dark" });
          console.error(error);
        });
    },
  },
  mounted() {
    this.getUser();
  },
};
</script>
<style>

</style>
