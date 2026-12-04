<template>
  <Layout />
  <v-breadcrumbs :items="['Profile', 'Settings', activeTab]"> </v-breadcrumbs>
  <v-container fluid>
    <v-container class="profile-box">
      <SettingNavComponent v-if=!isMobile @tabChange="handleTabChange" />
      <v-container fluid class="pt-0" >
        <component :is="activeTabComponent" />
      </v-container>
    </v-container>
    <SettingNavMobileComponent v-if="isMobile" @tabChange="handleTabChange" />
  </v-container>
</template>
<script>
import Layout from "../Layout.vue";
import SettingNavComponent from "../NavComponents/SettingNavComponent.vue"
import SettingNavMobileComponent from "../NavComponents/SettingNavComponentMobile.vue"
import AccountComponent from "./AccountComponent.vue";
import PasswordComponent from "./PasswordComponent.vue"

export default {
  name: "ProfileComponent",
  components: {
    Layout,
    SettingNavComponent,
    AccountComponent,
    SettingNavMobileComponent
  },
  data() {
    return {
      isMobile: window.innerWidth <= 768,
      activeTab: "Account",
    };
  },
  computed: {
    activeTabComponent() {
      switch (this.activeTab) {
        case "Account":
          console.log("Switch account");
          return AccountComponent;
        case "Password":
          console.log("Switch password");
          return PasswordComponent;
        default:
          return AccountComponent;
      }
    },
  },
  methods: {
    handleTabChange(tabName) {
      this.activeTab = tabName;
    },
    handleResize() {
      this.isMobile = window.innerWidth <= 768;
    },
  },
  mounted() {
    window.addEventListener('resize', this.handleResize);
  },
  
};
</script>
<style scope>
.profile-box {
  display: flex;
}

</style>
