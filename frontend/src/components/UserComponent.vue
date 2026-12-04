<template>
  <Layout />
  <v-breadcrumbs :items="['API Manager', 'Users']"> </v-breadcrumbs>
  <v-container style="max-width: 90%" fluid>
    <div class="top-bar">
      <h2 class="mt-2 headline title-usertab mb-3 font-weight-bold">
        User Manager
      </h2>
      <v-btn
        @click="showDialog = true"
        class="ml-auto d-right"
        color="yellow-accent-3"
      >
        <span class="material-symbols-outlined mr-1"> person_add </span>
        Add User
      </v-btn>
    </div>
    <v-divider></v-divider>
    <v-table height="600px">
      <thead>
        <tr>
          <th class="text-left">Id</th>
          <th class="text-left">Username</th>
          <th class="text-left">Email</th>
          <th class="text-left">Job</th>
          <th class="text-left">Role</th>
          <th class="text-right">Actions</th>
        </tr>
      </thead>

      <tbody>
        <tr v-for="user in users" :key="user.id">
          <td>{{ user.id }}</td>
          <td>{{ user.username }}</td>
          <td>{{ user.email }}</td>
          <td>{{ user.job }}</td>
          <td>{{ user.role }}</td>
          <td class="text-right" v-if="user.role != 'super_admin'">
            <v-btn
              @click="openUpdateDialog(user)"
              class="ml-2"
              size="small"
              color="blue-grey-darken-1"
            >
              <span class="material-symbols-outlined"> edit </span></v-btn
            >
            <v-btn
              @click="openDeleteDialog(user)"
              class="ml-2"
              size="small"
              color="red-darken-1"
            >
              <span class="material-symbols-outlined">delete_forever</span>
            </v-btn>
          </td>
          <td class="text-right" v-else></td>
        </tr>
      </tbody>
    </v-table>
  </v-container>

  <v-dialog v-model="showDialog" max-width="500px">
    <v-card>
      <form>
        <v-card-title>
          <span class="headline">Add User</span>
        </v-card-title>
        <v-card-text>
          <v-text-field label="Username" v-model="username"></v-text-field>
          <v-text-field label="Email" v-model="email"></v-text-field>
          <v-select
            label="Job"
            v-model="job"
            :items="[
              'Cleaner',
              'Union Rep',
              'Manager',
              'Police Officer',
              'Software Developer',
            ]"
          ></v-select>
        </v-card-text>
        <v-card-actions class="justify-end mt-2">
          <v-btn class="bg-blue-grey-darken-3" text @click="cancel"
            >Cancel</v-btn
          >
          <v-btn @click="submitForm" class="bg-yellow-accent-3">Send</v-btn>
        </v-card-actions>
      </form>
    </v-card>
  </v-dialog>

  <v-dialog v-model="updateDialog" max-width="500px">
    <v-card>
      <form>
        <v-card-title>
          <span class="headline">Update User</span>
        </v-card-title>
        <v-card-text>
          <v-text-field label="Username" v-model="username"></v-text-field>
          <v-text-field label="Email" v-model="email"></v-text-field>
          <v-select
            label="Job"
            v-model="job"
            :items="[
              'Cleaner',
              'Union Rep',
              'Manager',
              'Police Officer',
              'Software Developer',
            ]"
          ></v-select>
        </v-card-text>
        <v-card-actions class="justify-end mt-2">
          <v-btn class="bg-blue-grey-darken-3" text @click="cancel"
            >Cancel</v-btn
          >
          <v-btn @click="updateForm" class="bg-yellow-accent-3">Send</v-btn>
        </v-card-actions>
      </form>
    </v-card>
  </v-dialog>

  <v-dialog v-model="deleteDialog" max-width="500px">
    <v-card>
      <form>
        <v-card-title>
          <span class="headline">Delete User</span>
        </v-card-title>
        <v-card-text> Want to delete {{ username }} ? </v-card-text>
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
import axios from "axios";
import { toast } from "vue3-toastify";
import "vue3-toastify/dist/index.css";

const apiUrl = process.env.VUE_APP_ROOT_API;

export default {
  name: "UserComponent",
  components: {
    Layout,
  },
  data() {
    return {
      users: [],
      username: "",
      email: "",
      job: "",
      showDialog: false,
      updateDialog: false,
      deleteDialog: false,
      requiredError: false,
    };
  },
  beforeUpdate() {
    axios
      .get(`${apiUrl}/users`)
      .then((response) => {
        this.users = response.data.data;
      })
      .catch((error) => {
        toast.error(error.message, { rtl: false, theme: "dark" });
        console.error(error);
      });
  },
  methods: {
    openUpdateDialog(user) {
      this.username = user.username;
      this.email = user.email;
      this.userid = user.id;
      this.job = user.job;
      this.updateDialog = true;
    },
    openDeleteDialog(user) {
      this.username = user.username;
      this.userid = user.id;
      this.deleteDialog = true;
    },
    cancel() {
      this.username = "";
      this.email = "";
      this.job = "";
      this.showDialog = false;
      this.updateDialog = false;
      this.deleteDialog = false;
      this.requiredError = false;
    },
    submitForm() {
      const formData = {
        user: {
          username: this.username,
          email: this.email,
          job: this.job,
        },
      };
      axios
        .post(`${apiUrl}/users`, formData)
        .then(() => {
          toast.success("Successfully.", {
            rtl: false,
            theme: "dark",
          });
          this.showDialog = false;
          this.$forceUpdate();
          this.cancel();
        })
        .catch((error) => {
          toast.error(error.message, { rtl: false, theme: "dark" });
          console.error(error);
        });
    },
    updateForm() {
      const formData = {
        user: {
          username: this.username,
          email: this.email,
          job: this.job,
        },
      };
      axios
        .put(`${apiUrl}/users/${this.userid}`, formData)
        .then(() => {
          toast.success("Successfully.", {
            rtl: false,
            theme: "dark",
          });
          this.updateDialog = false;
          this.cancel();
        })
        .catch((error) => {
          toast.error(error.message, { rtl: false, theme: "dark" });
          console.error(error);
        });
    },
    deleteForm() {
      axios
        .delete(`${apiUrl}/users/${this.userid}`)
        .then(() => {
          toast.success("Successfully.", {
            rtl: false,
            theme: "dark",
          });
          this.$forceUpdate();
          this.cancel();
        })
        .catch((error) => {
          toast.error(error.message, { rtl: false, theme: "dark" });
          console.error(error);
        });
    },
  },
};
</script>

<style>
.top-bar {
  justify-content: right;
  display: flex;
}
</style>
