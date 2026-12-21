#include <myproject/version.hpp>

#include <gtest/gtest.h>

TEST(Version, IsNotEmpty) {
    EXPECT_FALSE(myproject::version().empty());
}
