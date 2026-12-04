<template>
  <Layout />
  <v-breadcrumbs :items="['API Manager', 'Working Time']"> </v-breadcrumbs>

  <v-container fluid>
    <v-row>
      <v-col cols="2">
        <!-- Contenu du conteneur de 1/12 de la page (collé à gauche de l'écran) -->
        <UserSideBarComponent
          :url="urlComponent"
          v-on:userEmited="getUserWorktime"
          @reset="resetUser"
          @call-SetUser-method="getUserWorktime"
        />
      </v-col>
      <v-col cols="8">
        <div class="header-content">
          <h2 class="mt-2 headline title-usertab mb-3 font-weight-bold">
            Working Time
            <span class="username" v-if="active">{{ user.username }}</span>
          </h2>
          <div v-if="active">
            <v-btn
              @click="addDialog = true"
              class="ml-auto"
              color="yellow-accent-3"
            >
              <span class="material-symbols-outlined"> schedule </span>
            </v-btn>
          </div>
        </div>
        <v-divider></v-divider>
        <v-table v-if="active">
          <thead>
            <tr>
              <th class="text-left">Id</th>
              <th class="text-left">Date</th>
              <th class="text-left">Heure de début</th>
              <th class="text-left">Heure de fin</th>
              <th class="text-left">Durée de travail</th>
              <th class="text-right">Actions</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="wt in workingTimes" :key="wt.id">
              <td>{{ wt.id }}</td>
              <td>{{ formatStartDate(wt.start) }}</td>
              <td>{{ formatTime(wt.start) }}</td>
              <td>{{ formatTime(wt.end) }}</td>
              <td>{{ calculateInterval(wt) }}</td>
              <td class="text-right">
                <v-btn
                  @click="openUpdateDialog(wt)"
                  class="ml-2"
                  size="small"
                  color="blue-grey-darken-1"
                >
                  <span class="material-symbols-outlined"> edit </span></v-btn
                >
                <v-btn
                  @click="openDeleteDialog(wt.id)"
                  class="ml-2"
                  size="small"
                  color="red-darken-1"
                >
                  <span class="material-symbols-outlined">delete_forever</span>
                </v-btn>
              </td>
            </tr>
          </tbody>
        </v-table>
        <v-alert
          width="70%"
          color="grey-darken-3"
          class="mt-5 ml-5"
          v-else
          text="Please select a user in the sidebar to view their working times"
        ></v-alert>
      </v-col>
    </v-row>
  </v-container>

  <v-dialog v-model="addDialog" max-width="500px">
    <v-card style="overflow: visible">
      <form action="">
        <v-card-title>
          <span class="headline">Create workind time</span>
        </v-card-title>
        <v-card-text>
          <div class="mt-2">
            <label for="date">Start Date</label>
            <VueDatePicker
              class="gotham-picker"
              v-model="workingtime.start"
              no-minutes-overlay
            />
          </div>
          <div class="mt-2">
            <label for="time">End Date</label>
            <VueDatePicker v-model="workingtime.end" no-minutes-overlay />
          </div>
        </v-card-text>
        <v-card-actions class="justify-end mt-2">
          <v-btn class="bg-blue-grey-darken-3" text @click="cancel"
            >Cancel</v-btn
          >
          <v-btn class="bg-yellow-accent-3" @click="createWorktime">Save</v-btn>
        </v-card-actions>
      </form>
    </v-card>
  </v-dialog>

  <v-dialog v-model="updateDialog" max-width="500px">
    <v-card style="overflow: visible">
      <form>
        <v-card-title>
          <span class="headline">Edit</span>
        </v-card-title>
        <v-card-text>
          <div class="mt-2">
            <label for="date">Start Date</label>
            <VueDatePicker v-model="workingtime.start" no-minutes-overlay />
          </div>
          <div class="mt-2">
            <label for="time">End Date</label>
            <VueDatePicker v-model="workingtime.end" no-minutes-overlay />
          </div>
        </v-card-text>
        <v-card-actions class="justify-end mt-2">
          <v-btn class="bg-blue-grey-darken-3" text @click="cancel"
            >Cancel</v-btn
          >
          <v-btn class="bg-yellow-accent-3" @click="updateWorktime">Save</v-btn>
        </v-card-actions>
      </form>
    </v-card>
  </v-dialog>

  <v-dialog v-model="deleteDialog" max-width="500px">
    <v-card>
      <form>
        <v-card-title>
          <span class="headline">Delete working time</span>
        </v-card-title>

        <v-card-text> Want to delete this working time ? </v-card-text>

        <v-card-actions class="justify-end">
          <v-btn class="bg-blue-grey-darken-3" text @click="cancel"
            >Cancel</v-btn
          >
          <v-btn
            class="ml-2"
            style="background-color: #e53935"
            color="white"
            text
            @click="deleteForm"
          >
            <span class="material-symbols-outlined">delete_forever</span>
            Delete
          </v-btn>
        </v-card-actions>
      </form>
    </v-card>
  </v-dialog>
</template>
<script>
import Layout from "./Layout.vue";
import UserSideBarComponent from "./UserSideBarComponent.vue";
import axios from "axios";
import {
  format,
  parseISO,
  intervalToDuration,
  add,
  startOfWeek,
  setHours,
  setMinutes,
  formatISO,
} from "date-fns";
import { toast } from "vue3-toastify";
import "vue3-toastify/dist/index.css";

import VueDatePicker from "@vuepic/vue-datepicker";
const apiUrl = process.env.VUE_APP_ROOT_API;

export default {
  name: "WorkingTimeComponent",
  components: {
    Layout,
    UserSideBarComponent,
    VueDatePicker,
  },
  data() {
    const nextMonday = startOfWeek(add(new Date(), { days: 1 }), {
      weekStartsOn: 1,
    }); // Le prochain lundi
    const start = setMinutes(setHours(nextMonday, 9), 0); // 9h du matin
    const end = setMinutes(setHours(nextMonday, 17), 30); // 17h30

    return {
      users: [],
      user: {
        id: "",
        username: "",
      },
      workingTimes: [],
      workingtime: {
        start: formatISO(start),
        end: formatISO(end),
        id: "",
      },
      active: false,
      search: "",
      urlComponent: "worktimes",
      updateDialog: false,
      deleteDialog: false,
      addDialog: false,
    };
  },
  methods: {
    getUserWorktime(user) {
      this.callParentMethod();
      axios
        .get(`${apiUrl}/workingTimes/${user.id}`)
        .then((response) => {
          this.user.username = user.username;
          this.user.id = user.id;
          this.active = true;
          this.workingTimes = response.data.data;
        })
        .catch((error) => {
          toast.error(error.message, { rtl: false, theme: "dark" });
          console.error(error);
        });
    },
    createWorktime() {
      const formData = {
        workingtime: {
          start: this.workingtime.start,
          end: this.workingtime.end,
        },
      };
      axios
        .post(`${apiUrl}/workingTime/${this.user.id}`, formData)
        .then(() => {
          toast.success("Successfully.", {
            rtl: false,
            theme: "dark",
          });
          this.cancel();
          this.getUserWorktime(this.user);
        })
        .catch((error) => {
          toast.error(error.message, { rtl: false, theme: "dark" });
          console.error(error);
        });
    },
    updateWorktime() {
      const formData = {
        workingtime: {
          start: this.workingtime.start,
          end: this.workingtime.end,
        },
      };
      axios
        .put(`${apiUrl}/workingTime/${this.workingtime.id}`, formData)
        .then(() => {
          toast.success("Successfully.", {
            rtl: false,
            theme: "dark",
          });
          this.cancel();
          this.getUserWorktime(this.user);
        })
        .catch((error) => {
          toast.error(error.message, { rtl: false, theme: "dark" });
          console.error(error);
        });
    },
    deleteForm() {
      axios
        .delete(`${apiUrl}/workingTime/${this.user.id}/${this.workingTimeId}`)
        .then(() => {
          toast.success("Successfully.", {
            rtl: false,
            theme: "dark",
          });
          this.cancel();
          this.getUserWorktime(this.user);
        })
        .catch((error) => {
          toast.error(error.message, { rtl: false, theme: "dark" });
          console.error(error);
        });
    },
    callParentMethod() {
      this.$emit("call-SetUser-method");
    },
    calculateInterval(wt) {
      const duration = intervalToDuration({
        start: new Date(wt.start),
        end: new Date(wt.end),
      });
      return `${duration.hours}h ${duration.minutes}m`;
    },
    formatStartDate(dateString) {
      const date = parseISO(dateString);
      return format(date, "dd/MM/yyyy");
    },
    formatTime(timeString) {
      const date = parseISO(timeString);
      return format(date, "HH:mm:ss");
    },
    openUpdateDialog(wt) {
      this.workingtime.start = wt.start;
      this.workingtime.end = wt.end;
      this.workingtime.id = wt.id;
      this.updateDialog = true;
    },
    openDeleteDialog(id) {
      this.workingTimeId = id;
      this.deleteDialog = true;
    },
    cancel() {
      this.addDialog = false;
      this.updateDialog = false;
      this.deleteDialog = false;
      this.requiredError = false;
    },
    resetUser() {
      this.active = false;
      this.user = { username: null, id: null };
    },
  },
};
</script>
<style>
span.username {
  font-weight: normal;
  font-size: 1.3rem;
}
.header-content {
  display: flex;
  align-items: center;
  justify-content: space-between;
}
</style>
