#include "../include/qr.h"
#include <iostream>
#include <cstring>

int main(int argc, char* argv[]) {
    std::string data;
    bool saveFile = false;

    if (argc > 1) {
        data = argv[1];
        if (argc > 2 && strcmp(argv[2], "-f") == 0)
            saveFile = true;
    } else {
        data = "WIFI:T:WPA;S:MiRedWiFi;P:MiContraseña123;;";
    }

    std::cout << "Datos del QR: " << data << std::endl << std::endl;

    generate_qr_console(data);

    if (saveFile)
        generate_qr_file(data, "qrcode.ppm");

    return 0;
}
