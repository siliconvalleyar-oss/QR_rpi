TARGET = generate_qr_code
CXX = g++
CXXFLAGS = -O2 -std=c++11 -Wall -Iinclude
LDFLAGS = -lqrencode

SRCDIR = src
OBJDIR = obj
BINDIR = bin

SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET_BIN = $(BINDIR)/$(TARGET)

GREEN = \033[0;32m
RED = \033[0;31m
YELLOW = \033[1;33m
NC = \033[0m

.PHONY: all clean run debug help

all: $(TARGET_BIN)

$(TARGET_BIN): $(OBJECTS)
	@echo -e "$(GREEN)Linkeando...$(NC)"
	@mkdir -p $(BINDIR)
	$(CXX) $(OBJECTS) -o $@ $(LDFLAGS)
	@echo -e "$(GREEN)Compilado: $@$(NC)"

$(OBJDIR)/%.o: $(SRCDIR)/%.cpp
	@echo -e "$(YELLOW)Compilando $<...$(NC)"
	@mkdir -p $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	@echo -e "$(RED)Limpiando...$(NC)"
	@rm -rf $(OBJDIR)/*.o $(BINDIR)/$(TARGET)
	@echo -e "$(GREEN)Limpieza completada$(NC)"

run: $(TARGET_BIN)
	@echo -e "$(GREEN)Ejecutando...$(NC)"
	$(TARGET_BIN)

run-wifi: $(TARGET_BIN)
	@echo -e "$(GREEN)QR para WiFi...$(NC)"
	$(TARGET_BIN) "WIFI:T:WPA;S:MiRed;P:MiClave;;" -f

debug: CXXFLAGS += -g -DDEBUG
debug: $(TARGET_BIN)
	@echo -e "$(GREEN)Modo debug...$(NC)"
	$(TARGET_BIN)

help:
	@echo "make            - Compilar"
	@echo "make run        - Ejecutar con datos por defecto"
	@echo "make run-wifi   - Ejecutar con QR WiFi y guardar .ppm"
	@echo "make clean      - Limpiar"
	@echo "make debug      - Modo debug"
	@echo ""
	@echo "Uso directo: bin/generate_qr_code \"texto\" [-f]"
