#!/usr/bin/env python3
# DESCRIPTION: Verilator: Verilog Test driver/expect definition
#
# This program is free software; you can redistribute it and/or modify it
# under the terms of either the GNU Lesser General Public License Version 3
# or the Perl Artistic License Version 2.0.
# SPDX-FileCopyrightText: 2026 Wilson Snyder
# SPDX-License-Identifier: LGPL-3.0-only OR Artistic-2.0

import vltest_bootstrap

test.scenarios('simulator')
test.top_filename = 't/t_savable.v'

test.compile(v_flags2=["--savable", "--output-split-cfuncs", "10", "--output-groups", "4"])

test.glob_some(test.obj_dir + "/*__Vserialize__*.cpp")
test.glob_some(test.obj_dir + "/*__Vdeserialize__*.cpp")

groups_with_helpers = 0
for filename in test.glob_some(test.obj_dir + "/*_vm_classes_Slow_*.cpp"):
    with open(filename, 'r', encoding="utf8") as fh:
        contents = fh.read()
    if "__Vserialize__" in contents or "__Vdeserialize__" in contents:
        groups_with_helpers += 1
if groups_with_helpers < 3:
    test.error("Savable helpers were not distributed across output groups")

test.execute()

test.passes()
