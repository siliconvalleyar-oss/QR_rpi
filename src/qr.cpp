#include "../include/qr.h"
#include <qrencode.h>
#include <iostream>
#include <cstdio>
#include <cstring>
#include <vector>

void generate_qr_console(const std::string& data) {
    QRcode* qr = QRcode_encodeString(data.c_str(), 0, QR_ECLEVEL_L, QR_MODE_8, 1);
    if (!qr) {
        std::cerr << "Error al generar QR" << std::endl;
        return;
    }

    for (int y = 0; y < qr->width; y++) {
        for (int x = 0; x < qr->width; x++) {
            std::cout << (qr->data[y * qr->width + x] & 1 ? "\u2588\u2588" : "  ");
        }
        std::cout << std::endl;
    }

    QRcode_free(qr);
}

void generate_qr_file(const std::string& data, const std::string& filename) {
    QRcode* qr = QRcode_encodeString(data.c_str(), 0, QR_ECLEVEL_L, QR_MODE_8, 1);
    if (!qr) {
        std::cerr << "Error al generar QR" << std::endl;
        return;
    }

    int scale = 4;
    int size = qr->width * scale;
    std::vector<unsigned char> ppm(size * size * 3, 255);

    for (int y = 0; y < qr->width; y++) {
        for (int x = 0; x < qr->width; x++) {
            if (!(qr->data[y * qr->width + x] & 1)) continue;
            for (int sy = 0; sy < scale; sy++)
                for (int sx = 0; sx < scale; sx++) {
                    int px = (y * scale + sy) * size + (x * scale + sx);
                    ppm[px * 3] = 0;
                    ppm[px * 3 + 1] = 0;
                    ppm[px * 3 + 2] = 0;
                }
        }
    }

    FILE* f = fopen(filename.c_str(), "wb");
    if (f) {
        fprintf(f, "P6\n%d %d\n255\n", size, size);
        fwrite(ppm.data(), 1, ppm.size(), f);
        fclose(f);
        std::cout << "QR guardado en: " << filename << std::endl;
    }

    QRcode_free(qr);
}
