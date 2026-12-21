#include <myproject/version.hpp>

#include <string_view>

#ifndef MYPROJECT_VERSION
#define MYPROJECT_VERSION "unknown"
#endif

namespace myproject {
auto version() noexcept -> std::string_view {
    return MYPROJECT_VERSION;
}
} // namespace myproject
