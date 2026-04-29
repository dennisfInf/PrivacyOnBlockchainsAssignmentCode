
#include <merklecpp.h>
#include "tornado/user.h"
#include "tornado/util.h"
#include "tornado/mixer.h"

int main(int argc, char **argv)
{

  Tornado::Mixer mixer;
  Tornado::User user;

  merkle::Hash commitment = user.deposit();
  mixer.deposit(commitment);
  Tornado::User user2;
  merkle::Hash commitment2 = user2.deposit();
  mixer.deposit(commitment2);
  merkle::Tree &tree = mixer.getTree();

  size_t index = 0;
  Tornado::Withdrawal withdraw = user.withdrawal(tree, index);

  if (mixer.withdrawal(withdraw))
  {
    std::cout << "I withdrew my coins!" << std::endl;
  }
  else
  {
    std::cout << "withdrawal failed.." << std::endl;
  }

  // Creates a config object from the command line arguments
  return 0;
}
