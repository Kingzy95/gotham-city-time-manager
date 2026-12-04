<template>
  <Layout/>
  <v-breadcrumbs :items="['API Manager', 'Chart Manager']"></v-breadcrumbs>

  <v-container fluid>
    <v-row>
      <v-col cols="2">
        <UserSideBarComponent :url="urlComponent" v-on:userEmited="getUserWorktime" @reset="resetUser"
        @call-SetUser-method="getUserWorktime"/>
      </v-col>
      <v-col cols="8">
        <div class="header-content">
          <h2 class="mt-2 headline title-usertab mb-3 font-weight-bold">
            Chart Manager
            <span class="username" v-if="active">{{ user.username }}</span>
          </h2>
        </div>
        <v-divider></v-divider>
        <div v-if="active">
          <div>
            <Bar
              id="my-chart-id"
              :options="chartOptions"
              :data="chartData"
            />
          </div>
          <div>
            <Pie
              :options="chartOptions"
              :data="chartData"
            />
          </div>
        </div>
        <div v-else>
          <h3>number of hours worked per user</h3>
          <Bar class="mt-5"
            id="my-chart-id"
            :options="chartAllOptions"
            :data="chartAllData"
          />
        </div>
      </v-col>
    </v-row>
  </v-container>

</template>
<script>
import Layout from "./Layout.vue";
import UserSideBarComponent from "./UserSideBarComponent.vue";
import axios from "axios";
import {Bar, Pie} from 'vue-chartjs';
import {Chart as ChartJS, ArcElement, Title, Tooltip, Legend, BarElement, CategoryScale, LinearScale} from 'chart.js';

ChartJS.register(ArcElement, Title, Tooltip, Legend, BarElement, CategoryScale, LinearScale)

import {format, parseISO, intervalToDuration} from 'date-fns';
const apiUrl = process.env.VUE_APP_ROOT_API;

export default {
  name: "ChartComponent",
  components: {
    Layout,
    UserSideBarComponent,
    Bar,
    Pie
  },
  data() {
    return {
      user: {
        id: null,
        username: null,
      },
      chartOptions: {
        responsive: true,
        maintainAspectRatio: false
      },
      chartAllOptions: {
        responsive: true,
      },
      chartData: null,
      chartAllData: {
        labels: ["A","B"],
        datasets: [{
          label: 'Worked Hours',
          backgroundColor: '#26a69a',
          data: [1,2]
        }]
      },
      users: [],
      workingTimes: [],
      active: false,
      search: "",
      urlComponent: "chart",
      updateDialog: false,
      deleteDialog: false,
      addDialog: false,
    };
  },
  mounted() {
    this.getAllWorkingTimes()
  },
  methods: {
    getAllWorkingTimes() {
      axios.get(`${apiUrl}/workingTimes`)
          .then((response) => {
            const groupedData = {};
            response.data.data.forEach(dt => {
              const userId = dt.user_id;
              if (!groupedData[userId]) {
                groupedData[userId] = [];
              }
              const hoursWorked = intervalToDuration({
                start: new Date(dt.start),
                end: new Date(dt.end)
              }).hours;
              groupedData[userId].push(hoursWorked);
            });
            const barLabelsList = Object.keys(groupedData);
            const barDataList = barLabelsList.map(userId => {
              return groupedData[userId].reduce((acc, hours) => acc + hours, 0);
            });
            this.chartAllData = {
              labels: barLabelsList,
              datasets: [{
                label: 'Worked Hours',
                backgroundColor: '#26a69a',
                data: barDataList
              }]
            };
          })
          .catch((error) => {
            console.error(error);
          });
    },
    getUserWorktime(user) {
      this.callParentMethod();
      let barLabelsList = [];
      let barDataList = [];
      let userWorkingTimes = {};

      axios.get(`${apiUrl}/workingTimes/${user.id}`)
          .then((response) => {
            this.user.username = user.username;
            this.user.id = user.id;
            this.active = true;
            this.workingTimes = response.data.data;

            response.data.data.forEach(dt => {
              const start = new Date(dt.start);
              const end = new Date(dt.end);
              const day = start.toDateString(); // Group by day

              if (!userWorkingTimes[day]) {
                userWorkingTimes[day] = 0;
              }

              userWorkingTimes[day] += intervalToDuration({ start, end }).hours;
            });

            // Prepare the data for the chart
            Object.keys(userWorkingTimes).forEach(day => {
              barLabelsList.push(day);
              barDataList.push(userWorkingTimes[day]);
            });

            this.chartData = {
              labels: barLabelsList,
              datasets: [{
                label: 'Worked Hours',
                backgroundColor: '#26a69a',
                data: barDataList
              }]
            };
          })
          .catch((error) => {
            console.error(error);
          });
    },
    callParentMethod() {
      // Émettez un événement personnalisé pour appeler la méthode du parent.
      this.$emit('call-SetUser-method');
    },
    resetUser() {
      this.active = false;
      this.user = {username: null, id: null}
    },
    calculateInterval(wt) {
      const duration = intervalToDuration({
        start: new Date(wt.start),
        end: new Date(wt.end)
      })
      return `${duration.hours}h ${duration.minutes}m`;
    },
    formatStartDate(dateString) {
      const date = parseISO(dateString); // Convertit la chaîne en objet Date
      return format(date, 'dd/MM/yyyy');
    },
    formatTime(timeString) {
      const date = parseISO(timeString); // Convertit la chaîne en objet Date
      return format(date, 'HH:mm:ss');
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
