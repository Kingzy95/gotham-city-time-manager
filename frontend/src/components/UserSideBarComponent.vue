<template>
  <!-- Contenu du conteneur de 1/12 de la page (collé à gauche de l'écran) -->
  <div>
    <v-text-field v-model="search" label="Search user" single-line hide-details></v-text-field>
    <v-table height="700px">
      <tbody>
      <tr @click="resetUser" class="hover-blue" :class="{ 'active-user': !user }" >
        <td>
         Reset
        </td>
      </tr>
        <tr @click="callParentMethod(u)" class="hover-blue" :class="{ 'active-user': u.id === user.id }" v-for="u in filteredUsers.length > 0 ? filteredUsers : users" :key="u.id">
          <td>
            {{ u.id }} - {{ u.username }}
          </td>
        </tr>
      </tbody>
    </v-table>
  </div>
</template>
<script>
import axios from "axios";
const apiUrl = process.env.VUE_APP_ROOT_API;

export default {
  name: 'UserSideBarComponent',
  props: ['url'],
  data() {
    return {
      users: [],
      user: {
        id: "",
        username: "",
      },
      active: false,
      search: "",
      filteredUsers: [],
    };
  },
  methods: {
    getUserFromSearchParams() {
      const searchParams = new URLSearchParams(window.location.search)
      if (searchParams.has('userId')) {
        const userId = searchParams.get('userId')
        const user = this.users.find(user => user.id == userId);
        this.$emit('userEmited', user)
      }
      return null;
    },
    callParentMethod(user) {
      this.$router.push(`/${this.url}?userId=${user.id}`);
      this.$emit('call-SetUser-method', user);
    },
    resetUser() {
      this.$emit('reset')
    }
  },
  mounted() {
    axios
      .get(`${apiUrl}/users`)
      .then((response) => {
        this.users = response.data.data;
      })
      .catch((error) => {
        console.error(error);
      });
  },
  watch: {
    search: function(newSearch) {
      if (newSearch === "") {
        this.filteredUsers = this.users;
      } else {
        this.filteredUsers = this.users.filter(user =>
          user.username.toLowerCase().includes(newSearch.toLowerCase())
        );
      }
    }
  },
};
</script>
<style>
  .hover-blue:hover {
    background-color: #80c1bb5c;
    cursor: pointer;
  }
  .active-user {
    background-color: #80c1bb5c
  }
</style>
