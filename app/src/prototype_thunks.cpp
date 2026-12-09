// prototype-nx (2026-11-28): the one-instruction thunks (`b target`) the code generation did not take for function
// starts, registered in the function table before the game starts. Code reaches them by address (vtables, function
// pointer tables), so an indirect call stopped at "Call to invalid or unregistered function" (play1: 0x827D3078 =
// `b 0x827D2760`, past the menus). A `b` keeps lr, so the thunk is its target. The list: tools/branch_thunks.py
// (prototype_thunks.inc, generated from the image and the function table; run it again after a new code generation).
#include <rex/logging.h>
#include <rex/ppc.h>
#include <rex/system/kernel_state.h>
#include <rex/system/xmemory.h>

#define PROTOTYPE_THUNK(address, target) REX_EXTERN(target);
#include "prototype_thunks.inc"
#undef PROTOTYPE_THUNK

namespace prototype {

void RegisterBranchThunks() {
  auto *memory = REX_KERNEL_MEMORY();
  int registered = 0, failed = 0;
#define PROTOTYPE_THUNK(address, target) (memory->SetFunction(address, target) ? ++registered : ++failed);
#include "prototype_thunks.inc"
#undef PROTOTYPE_THUNK
  if (failed)
    REXLOG_WARN("prototype-nx: {} branch thunks registered, {} refused", registered, failed);
  else
    REXLOG_INFO("prototype-nx: {} branch thunks registered", registered);
}

}  // namespace prototype
