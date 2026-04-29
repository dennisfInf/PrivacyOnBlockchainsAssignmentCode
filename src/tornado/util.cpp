#pragma once
#include <openssl/rand.h>
#include "tornado/util.h"
#include <iostream>

namespace Tornado
{

    std::vector<uint8_t> random_256_bits()
    {
        std::vector<uint8_t> out(32); // 256 bits

        if (RAND_bytes(out.data(), out.size()) != 1)
        {
            throw std::runtime_error("OpenSSL RAND_bytes failed");
        }
        return out;
    };
}