import axios from "axios";

const apiUrl = process.env.VUE_APP_ROOT_API;

class AuthService {
  login(user) {
    return axios
      .post(`${apiUrl}/users/login`, {
        user: {
          email: user.email,
          password: user.password,
        },
      })
      .then((response) => {
        if (response?.data?.accessToken) {
          localStorage.setItem("user-token", response.data.accessToken);
          this.getCurrentUser(user.email);
          axios.defaults.headers.common[
            "Authorization"
          ] = `Bearer ${response.data.accessToken}`;
        }
        return response;
      });
  }

  logout() {
    localStorage.removeItem("user-token");
    localStorage.removeItem("user-email");
    localStorage.removeItem("user");
  }

  register(user) {
    return axios
      .post(`${apiUrl}/users/register`, {
        user: {
          username: user.username,
          email: user.email,
          password: user.password,
          confirmPassword: user.confirmPassword,
        },
      })
      .then((response) => {
        if (response?.data) {
          return response.data;
        } else {
          throw new Error("Response data is missing or invalid");
        }
      });
  }

  getCurrentUser(email) {
    axios
      .get(`${apiUrl}/userByEmail/${email}`)
      .then((response) => {
        localStorage.setItem("user", JSON.stringify(response.data.data));
      })
      .catch((error) => {
        console.error(error);
      });
  }
}

export default new AuthService();
