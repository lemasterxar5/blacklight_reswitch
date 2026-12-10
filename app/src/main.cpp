
// renut - ReXGlue Recompiled Project
//
// This file is yours to edit. 'rexglue migrate' will NOT overwrite it.

#include "generated/renut_init.h"

#include "renut_app.h"

// Base port 395 (Gears-NX), taken at the 2026-12-09 sync with renut_app.h's use of it.
REXCVAR_DEFINE_BOOL(switch_apm_on_thread, true, "Switch",
                    "The handheld GPU profile's request and check on a thread of its own, so the start does not wait "
                    "about 1.5 s for it (Gears-NX). false: on the start's own thread, as before")
    .lifecycle(rex::cvar::Lifecycle::kInitOnly);

REX_DEFINE_APP(renut, RenutApp::Create)
