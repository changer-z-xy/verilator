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

test.compile(v_flags2=["--output-split-cfuncs", "10", "--output-groups", "4"])

test.glob_some(test.obj_dir + "/*sub__ctor__*.cpp")
test.glob_some(test.obj_dir + "/*sub__dtor__*.cpp")
test.glob_some(test.obj_dir + "/*__Syms__ctor__*.cpp")
test.glob_some(test.obj_dir + "/*__Syms__dtor__*.cpp")

classes_mk = test.obj_dir + "/" + test.vm_prefix + "_classes.mk"
test.file_grep(classes_mk, r"__Syms__ctor__\d+")
test.file_grep(classes_mk, r"__Syms__dtor__\d+")

ctor_groups = 0
dtor_groups = 0
for filename in test.glob_some(test.obj_dir + "/*_vm_classes_Slow_*.cpp"):
    with open(filename, 'r', encoding="utf8") as fh:
        contents = fh.read()
    if test.vm_prefix + "_sub__ctor__" in contents:
        ctor_groups += 1
    if test.vm_prefix + "_sub__dtor__" in contents:
        dtor_groups += 1
    if "__Syms__ctor__" in contents or "__Syms__dtor__" in contents:
        test.error("Syms ctor/dtor helpers should not be in output groups")
if ctor_groups < 2 or dtor_groups < 2:
    test.error("Ctor/dtor helpers were not distributed across output groups")

test.execute()

test.passes()
