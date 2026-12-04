<template>
  <div>
    <Layout />
    <v-breadcrumbs :items="['API Manager', 'Home']"></v-breadcrumbs>

    <v-container class="text-center">
      <v-row align="center">
        <v-col>
          <img src="@/assets/LOGO2.svg" alt="Logo Batman" class="rotate-center" />
        </v-col>
      </v-row>

      <v-divider class="my-5"></v-divider>

      <h2 class="mt-2 headline title-usertab mb-3 font-weight-bold">
        Working Time Manager
      </h2>

      <v-divider></v-divider>
    </v-container>
  </div>
</template>

<script>
import Layout from "./Layout.vue";

export default {
  name: "HomePage",
  components: {
    Layout,
  },
};
</script>

<style scoped>
body {
  font-family: "Arial", sans-serif;
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

.main-container {
  max-width: 50%;
  margin: auto;
  text-align: center;
}

.headline {
  font-size: 24px;
}

/**
* Animation generate with : https://animista.net/play/basic/rotate
*/
.rotate-center {
  -webkit-animation: rotate-center 1s cubic-bezier(0.645, 0.045, 0.355, 1) 0s
    reverse both;
  animation: rotate-center 1s cubic-bezier(0.645, 0.045, 0.355, 1) 0s reverse
    both;
    max-width: 30%;
    max-height: 30%;
}

@-webkit-keyframes rotate-center {
  0% {
    -webkit-transform: rotate(0);
            transform: rotate(0);
  }
  100% {
    -webkit-transform: rotate(360deg);
            transform: rotate(360deg);
  }
}
@keyframes rotate-center {
  0% {
    -webkit-transform: rotate(0);
            transform: rotate(0);
  }
  100% {
    -webkit-transform: rotate(360deg);
            transform: rotate(360deg);
  }
}

</style>
