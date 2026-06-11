import qrcode

# Texto con los datos de la red Wi-Fi
wifi_data = "WIFI:T:WPA;S:MiRedWiFi;P:MiContraseña123;;"

# Generar el código QR
qr = qrcode.QRCode(
    version=1,
    error_correction=qrcode.constants.ERROR_CORRECT_L,
    box_size=10,
    border=4,
)
qr.add_data(wifi_data)
qr.make(fit=True)

# Crear una imagen del código QR
img = qr.make_image(fill_color="black", back_color="white")

# Guardar la imagen en un archivo
img.save("codigo_qr_wifi.png")

