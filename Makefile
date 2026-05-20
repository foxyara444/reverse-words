CXX := $(shell which g++ 2>/dev/null)
ifeq ($(CXX),)
$(error "g++ не найден! Установите g++ командой: sudo apt install g++")
endif

EXEC = build/reverse_words
SRC = src/main.cpp

all: $(EXEC)

$(EXEC): $(SRC) | build
	@echo "Сборка программы..."
	$(CXX) -o $(EXEC) $(SRC)
	@echo "Сборка завершена."

build:
	@mkdir -p build

clean:
	@echo "Очистка..."
	rm -rf build deb_package
	@echo "Готово."

deb: $(EXEC) | deb_structure
	@echo "Создание deb-пакета..."
	mkdir -p deb_package/usr/local/bin
	cp $(EXEC) deb_package/usr/local/bin/
	printf "Package: reverse-words\nVersion: 1.0\nSection: utils\nPriority: optional\nArchitecture: amd64\nDepends: g++\nMaintainer: Student <student@example.com>\nDescription: Обратный порядок слов в строке\n" > deb_package/DEBIAN/control
	dpkg-deb --build deb_package
	@echo "Пакет создан: deb_package.deb"

deb_structure:
	@mkdir -p deb_package/DEBIAN

.PHONY: all clean deb deb_structure
