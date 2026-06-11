#ifndef QR_H
#define QR_H

#include <string>

void generate_qr_console(const std::string& data);
void generate_qr_file(const std::string& data, const std::string& filename);

#endif
