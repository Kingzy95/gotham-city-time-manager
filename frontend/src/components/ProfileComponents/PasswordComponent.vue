<template>
  <v-container>
    <v-card class="mx-auto">
      <v-card-title>
        <span class="material-symbols-outlined">lock</span>
        Password
      </v-card-title>
      <v-card-text>
        <form @submit.prevent="submit">
          <v-text-field
            v-model="oldPassword"
            label="Last Password"
            aria-required="true"
            type="password"
          ></v-text-field>

          <v-text-field
            v-model="newPassword"
            label="New Password"
            aria-required="true"
            :type="showPassword ? 'text' : 'password'"
            :messages="passwordStrengthText ? passwordStrengthText : passwordStrengthText"
            @input="checkPasswordStrength"
          ></v-text-field>

          <v-text-field
            v-model="confirmPassword"
            label="Confirm Password"
            aria-required="true"
            :type="showPassword ? 'text' : 'password'"
            append-icon="mdi-eye"
            :class="{ 'error-input': submitted && passwordsMismatch }"

            @click:append="togglePasswordVisibility"
          ></v-text-field>

          <v-btn class="bg-yellow-accent-3" type="submit">Save changes</v-btn>
        </form>
      </v-card-text>
    </v-card>
  </v-container>
</template>

<script>
export default {
  name: "PasswordComponent",
  data() {
    return {
      oldPassword: "",
      newPassword: "",
      confirmPassword: "",
      showPassword: false,
      passwordStrengthText: "",
      passwordStrengthColor: "",
      passwordsMismatch: false,
    };
  },
  methods: {
    submit() {

    },
    togglePasswordVisibility() {
      this.showPassword = !this.showPassword;
    },
    checkPasswordStrength() {
      const strength = this.calculatePasswordStrength(this.newPassword);
      this.updatePasswordStrengthText(strength);
    },
    calculatePasswordStrength(password) {
      const length = password.length;
      let score = 0;

      score += Math.min(length, 10);

      if (/\d/.test(password)) {
        score += 5;
      }

      return score;
    },
    updatePasswordStrengthText(strength) {
      if (strength >= 15) {
        this.passwordStrengthText = "Strong";
      } else if (strength >= 10) {
        this.passwordStrengthText = "Moderate";
      } else {
        this.passwordStrengthText = "Weak";
      }
    },
  },
};
</script>
<style>
.error-input .v-messages__message {
  display: none;
}
.error-input .v-input--has-state .v-text-field__box {
  border-color: red;
}
.error-input .v-input__control {
  background-color: #ffeded;
}
</style>
