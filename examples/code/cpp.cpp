// comment
/* block comment */
#include <iostream>
#include <vector>
#include <memory>
#include <string>

#define MAX_SIZE 100

namespace app {

template <typename T>
class Stack {
public:
    explicit Stack(std::size_t capacity = MAX_SIZE) : data_(), capacity_{capacity} {}
    virtual ~Stack() = default;

    void push(const T &value) {
        if (data_.size() >= capacity_) throw std::overflow_error("full");
        data_.push_back(value);
    }

    [[nodiscard]] T pop() noexcept(false) {
        T last = std::move(data_.back());
        data_.pop_back();
        return last;
    }

private:
    std::vector<T> data_;
    std::size_t capacity_;
};

enum class Color : int { Red, Green, Blue };

}  // namespace app

int main() {
    auto stack = std::make_unique<app::Stack<std::string>>(10);
    constexpr double RATIO = 3.14;
    const char *raw = R"(raw "string" \n)";
    auto lambda = [&](int x) -> int { return x * 2; };

    try {
        stack->push("hello");
        for (const auto &item : {1, 2, 3}) std::cout << lambda(item) << '\n';
    } catch (const std::exception &e) {
        std::cerr << e.what() << std::endl;
    }
    return nullptr == stack ? 1 : 0;
}
