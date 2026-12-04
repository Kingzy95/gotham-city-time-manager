<template>
  <v-toolbar>
    <template v-slot:prepend>
      <router-link to="/" class="text-h5 link-style yellow-texte">
      <v-avatar class="mr-2">
        <img style="width: 40px;" src="@/assets/LOGO2.svg" alt="John" />
      </v-avatar>
      {{ !this.isMobile ? 'Time Manager' : '' }} 
    </router-link>
    </template>

    <v-divider class="ms-3" inset vertical></v-divider>

    <v-spacer></v-spacer>
    <v-toolbar-items class="yellow-texte">
      <v-divider vertical></v-divider>

      <v-btn link="true" :to="`/users`" variant="text">
        <span v-if="this.isMobile" class="material-symbols-outlined"> group </span>
        {{ !this.isMobile ? 'Users' : '' }}
      </v-btn>
      <v-divider vertical></v-divider>

      <v-btn link="true" :to="`/worktimes`" variant="text">
        <span v-if="this.isMobile" class="material-symbols-outlined"> assured_workload </span>
        {{ !this.isMobile ? 'Working Times' : '' }}
      </v-btn>
      <v-divider vertical></v-divider>

      <v-btn link="true" :to="`/clock`" variant="text">
        <span v-if="this.isMobile" class="material-symbols-outlined"> schedule </span>
        {{ !this.isMobile ? 'Clock Manager' : '' }}
      </v-btn>
      <v-divider vertical></v-divider>

      <v-btn link="true" :to="`/chart`" variant="text">
        <span v-if="this.isMobile" class="material-symbols-outlined"> monitoring </span>
        {{ !this.isMobile ? 'Chart Manager' : '' }}
      </v-btn>
      <v-divider vertical></v-divider>

      <v-btn link="true" :to="isUserLoggedIn ? '/profile' : '/login'" variant="text"><span class="material-symbols-outlined"> account_circle </span></v-btn>

    </v-toolbar-items>
  </v-toolbar>
</template>

<script>
export default {
  name: "LayoutComposant",
  props: {
    msg: String,
  },
  data() {
    return {
      isMobile: window.innerWidth <= 768,
    };
  },
  computed: {
    isUserLoggedIn() {
      console.log("user token", !!localStorage.getItem('user-token'));
      return !!localStorage.getItem('user-token');
    }
  },
  mounted() {
    window.addEventListener("resize", this.handleResize);
  },
};
</script>

<style>
.link-style {
  color: #fff;
  text-decoration: none;
}
.yellow-texte {
  color: #ffea00;
}
.title-usertab {
  color: #afada5;
}

input.dp__pointer.dp__input_readonly.dp__input.dp__input_icon_pad.dp__input_reg {
  color: white;
  background-color: black;
}

.v-container {
  padding: 1%;
}

@media (max-width: 1024px) {
  .v-btn--size-default {
    min-width: 0px;
    padding: 0 7px;
  }
}
</style>
