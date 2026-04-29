#pragma once
#include <vector>
#include <merklecpp.h>

namespace Tornado
{
    struct Path
    {
        bool sibling_is_left;
        merkle::Tree::Hash hash;
    };

    struct Withdrawal
    {
        std::vector<uint8_t> nullifier;
        std::vector<uint8_t> secret;
        std::vector<Path> inclusion_proof;
        merkle::Tree::Hash commitment;
    };

    std::vector<uint8_t> random_256_bits();
}