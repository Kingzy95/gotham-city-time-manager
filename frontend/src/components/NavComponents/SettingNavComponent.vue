<template>
  <v-col class="menu-column" :md="2">
    <v-list density="compact">
      <v-list-subheader>SETTINGS</v-list-subheader>
      <v-list-item @click="changeTab('Account')">
        <v-list-item-title>Account</v-list-item-title>
      </v-list-item>
      <v-list-item @click="changeTab('Password')">
        <v-list-item-title>Password</v-list-item-title>
      </v-list-item>
      <v-list-item @click="logout">
        <v-list-item-title>Logout</v-list-item-title>
      </v-list-item>
    </v-list>
  </v-col>
</template>
<script>
import authService from "@/services/auth-service";

export default {
  name: "SettingNavComponent",
  methods: {
    changeTab(tabName) {
      this.$emit("tabChange", tabName);
    },
    logout() {
      authService.logout();
      this.$router.push("/login");
    },
  },
};
</script>
<style></style>
