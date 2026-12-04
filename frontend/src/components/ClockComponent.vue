<template>
  <Layout />
  <v-breadcrumbs :items="['API Manager', 'Clocks']"> </v-breadcrumbs>
  <v-container fluid>
    <v-row>
      <v-col cols="2">
        <UserSideBarComponent :url="urlComponent" v-on:userEmited="setUserClocks" @reset="resetUser" @call-SetUser-method="setUserClocks" />
      </v-col>
      <v-col cols="8">
        <div class="header-content">
          <h2 class="mt-2 headline title-usertab mb-3 font-weight-bold">
          Clock Manager
          <span class="username" v-if="active">{{ user.username }}</span>
          </h2>
          <div v-if="active">
            <v-btn @click="showModal(true)" class="ml-auto" color="yellow-accent-3">
              <span class="material-symbols-outlined"> more_time </span>
            </v-btn>
          </div>
        </div>
        <v-divider></v-divider>
        <v-table height="500px" v-if="active">
          <thead>
          <tr>
            <th class="text-left">
              Id
            </th>
            <th class="text-left">
              Time
            </th>
            <th class="text-left">
              Status
            </th>
          </tr>
          </thead>

          <tbody>
            <tr v-for="clock in clocks" :key="clock.id">
              <td>{{ clock.id }}</td>
              <td>{{ clock.time }}</td>
              <td>
                <span v-if="clock.status" style="color: #64DD17">Clock In</span>
                <span v-else style="color: #FF6E40">Clock Out</span>
              </td>
              </tr>
            </tbody>
        </v-table>
        <v-alert
            width="70%"
            color="grey-darken-3"
            class="mt-5 ml-5"
            v-else
            text="Please select a user in the sidebar to view their clocks"
        ></v-alert>
      </v-col>

    </v-row>
  </v-container>

  <v-dialog v-model="showDialog" max-width="500px">
    <v-card>
      <form class="text-center pb-4">
        <v-card-title>
          <h3 class="modal-title" >Time tracking</h3>
        </v-card-title>
        <v-divider></v-divider>
        <v-card-text>
          <v-card-text >
            <div class="text-h5">{{ getCurrentDate() }}</div>
            <div class="text-h5 rounded-time">{{ time }}</div>
            <div> Fuseau horaire : {{ currentTimezone }} </div>
          </v-card-text>
        </v-card-text>
        <v-card-footer>
            <v-btn size="x-large" @click="addClock(true)" class="ml-auto" color="teal-lighten-2">
              <span class="material-symbols-outlined"> login </span>
            </v-btn>
            <v-btn size="x-large" @click="addClock(false)" class="ml-2" color="red-darken-1">
              <span class="material-symbols-outlined"> logout </span>
            </v-btn>
        </v-card-footer>
      </form>
    </v-card>
  </v-dialog>
</template>
<script>

import Layout from './Layout.vue'
import UserSideBarComponent from "./UserSideBarComponent.vue";
import { toast } from "vue3-toastify";
import "vue3-toastify/dist/index.css";

import axios from 'axios';
import { format } from 'date-fns';
import { fr } from 'date-fns/locale';

const apiUrl = process.env.VUE_APP_ROOT_API;

export default {
  name: 'ClockComponent',
  components: {
    Layout,
    UserSideBarComponent

  },
  data() {
    return {
      users: [],
      user: {
        id: "",
        username: "",
      },
      clocks: [],
      status: true,
      showDialog: false,
      urlComponent: "clock",
      active: false,
      time: new Date().toLocaleTimeString("en-US", { hour12: false })
    };
  },
  computed: {
    currentTimezone() {
      return Intl.DateTimeFormat().resolvedOptions().timeZone;
    },
  },
  methods: {
    resetUser() {
      this.active = false;
      this.user = {username:null,id:null}
    },
    showModal(b) {
      this.showDialog = true;
      this.status = b;
    },
    setUserClocks(user) {
      axios.get(`${apiUrl}/clocks/${user.id}`)
        .then(response => {
          this.clocks = response.data.data;
          this.user.id = user.id;
          this.user.username = user.username;
          this.active = true;
        })
        .catch(error => {
          toast.error(error.message, { rtl: false, theme: "dark" });
          console.error(error);
        });
    },
    getCurrentDate() {
      const now = new Date();
      const formattedDate = format(now, "EEEE d MMMM yyyy", { locale: fr });
      return formattedDate;
    },
    addClock(status) {
      const formData = {
        clock: {
          status: status,
          time: this.time,
          user_id: this.user.id,
        }
      };
      axios.post(`${apiUrl}/clocks/${this.user.id}`, formData)
        .then(() => {
          toast.success("Successfully Clock !.", {
            rtl: false,
            theme: "dark",
          });
          this.showDialog = false;
          this.setUserClocks(this.user);
        })
        .catch(error => {
          toast.error(error.message, { rtl: false, theme: "dark" });
          console.error(error);
        });
    },
    updateTime() {
      setInterval(() => {
        this.time = new Date().toLocaleTimeString("en-US", { hour12: false });
      }, 1000);
    },
  },
  mounted() {
    this.updateTime();
  },
}
</script>

<style>
.d-right{
  justify-content: right;
  display: flex;
}
.header-content {
  display: flex;
  align-items: center;
  justify-content: space-between;
}
.rounded-time {
  font-weight: bold;
  background-color: #37474F;
  padding: 0.5rem;
  border-radius: 1rem;
  margin: 1rem 6rem;
}
</style>
