#ifndef MYPROJECT_VERSION_HPP
#define MYPROJECT_VERSION_HPP

#include <string_view>

namespace myproject {
[[nodiscard]] auto version() noexcept -> std::string_view;
} // namespace myproject

#endif
