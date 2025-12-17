#include <security/pam_appl.h>
#include <security/pam_misc.h>
#include <iostream>
#include <string>

static int pam_conv_callback(int num_msg, const struct pam_message **msg,
                             struct pam_response **resp, void *appdata_ptr) {
    if (num_msg <= 0) return PAM_CONV_ERR;

    *resp = (pam_response*)calloc(num_msg, sizeof(struct pam_response));
    if (*resp == NULL) return PAM_CONV_ERR;

    const char *password = (const char*)appdata_ptr;

    for (int i = 0; i < num_msg; i++) {
        if (msg[i]->msg_style == PAM_PROMPT_ECHO_OFF) {
            (*resp)[i].resp = strdup(password);
        } else {
            (*resp)[i].resp = strdup("");
        }
    }
    return PAM_SUCCESS;
}

int main() {
    std::string username;
    std::string password;

    std::getline(std::cin, username);
    std::getline(std::cin, password);

    pam_conv conv = { pam_conv_callback, (void*)password.c_str() };
    pam_handle_t* pamh = nullptr;

    int result = pam_start("login", username.c_str(), &conv, &pamh);
    if (result != PAM_SUCCESS) return 1;

    result = pam_authenticate(pamh, 0);

    pam_end(pamh, result);

    if (result == PAM_SUCCESS)
        std::cout << "OK\n";
    else
        std::cout << "FAIL\n";

    return 0;
}
