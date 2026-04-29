#pragma once

#include <merklecpp.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include "util.h"

namespace Tornado
{
    class Mixer
    {
    public:
        Mixer() {};
        void deposit(merkle::Hash &hash);
        bool withdrawal(const Withdrawal &withdrawal);
        merkle::Tree &getTree()
        {
            return merkle_tree;
        }

    private:
        merkle::Tree merkle_tree;
        std::vector<std::vector<uint8_t>> nullifiers;
    };
};