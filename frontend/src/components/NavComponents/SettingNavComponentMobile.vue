<template>
  <v-bottom-nav class="fixed-bottom-nav">
    <v-btn @click="changeTab('Account')"  class="nav-button">
      <v-icon>mdi-account</v-icon>
    </v-btn>
    <v-btn @click="changeTab('Password')"  class="nav-button">
      <v-icon>mdi-lock</v-icon>
    </v-btn>
    <v-list-item @click="logout">
      <v-icon>account-remove</v-icon>
    </v-list-item>
  </v-bottom-nav>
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
<style scoped>
.fixed-bottom-nav {
  position: fixed;
  bottom: 0;
  width: 100%;
  background-color: black; /* Fond noir */
}

.nav-button {
  width: 33.33%;
  text-align: center;
}
button.v-btn.v-btn--elevated.v-theme--dark.v-btn--density-default.v-btn--size-default.v-btn--variant-elevated.nav-button {
    background-color: black;
    color: #FFEA00;
}
</style>