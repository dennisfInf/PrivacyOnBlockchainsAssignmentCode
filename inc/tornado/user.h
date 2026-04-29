#pragma once

#include <merklecpp.h>
#include <vector>
#include <iostream>
#include "tornado/util.h"
#include <algorithm>
#include "util.h"

#include <stdexcept>

namespace Tornado
{
    class User
    {
    public:
        merkle::Tree::Hash deposit();

        Withdrawal withdrawal(merkle::Tree &tree, size_t &index)
        {
            // Implement from here
            Withdrawal withdrawal = {};
            // To here
            return withdrawal;
        };

    private:
        std::vector<uint8_t> secret;
        std::vector<uint8_t> nullifier;
        std::vector<uint8_t> commitment;
    };
};