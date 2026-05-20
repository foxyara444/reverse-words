#include <iostream>
#include <string>
#include <sstream>
#include <vector>

std::string reverseWords(const std::string& input) {
    std::istringstream iss(input);
    std::vector<std::string> words;
    std::string word;
    while (iss >> word) {
        words.push_back(word);
    }
    if (words.empty()) {
        return "";
    }
    std::string result;
    for (int i = static_cast<int>(words.size()) - 1; i >= 0; --i) {
        if (!result.empty()) result += " ";
        result += words[i];
    }
    return result;
}

int main() {
    std::string input;
    std::cout << "Введите строку: ";
    if (!std::getline(std::cin, input)) {
        std::cerr << "Ошибка: не удалось прочитать ввод.\n";
        return 1;
    }
    if (input.empty()) {
        std::cerr << "Ошибка: строка не должна быть пустой.\n";
        return 1;
    }
    if (input.length() > 1000) {
        std::cerr << "Ошибка: строка слишком длинная (максимум 1000 символов).\n";
        return 1;
    }
    std::cout << "Результат: " << reverseWords(input) << "\n";
    return 0;
}
