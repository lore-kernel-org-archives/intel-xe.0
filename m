Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26C3606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 17:10:55 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A246610EE4C;
	Fri, 11 Dec 2026 17:10:55 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF33C10EE4C;
 Fri, 11 Dec 2026 17:10:54 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2EKUnit=3A_failure_for_Fix_min_frequency_setting_with?=
 =?utf-8?q?_smaller_rp0?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Balasubramani Vivekanandan" <balasubramani.vivekanandan@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 11 Dec 2026 17:10:54 -0000
Message-ID: <179700905490.10010.3209313814962725059@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211171307.2354707-4-balasubramani.vivekanandan@intel.com>
In-Reply-To: <20261211171307.2354707-4-balasubramani.vivekanandan@intel.com>
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: intel-xe@lists.freedesktop.org
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: Fix min frequency setting with smaller rp0
URL   : https://patchwork.freedesktop.org/series/181275/
State : failure

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[17:09:42] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[17:09:47] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[17:10:08] Starting KUnit Kernel (1/1)...
[17:10:08] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[17:10:08] ================= gpu_buddy (15 subtests) ==================
[17:10:08] [PASSED] gpu_test_buddy_alloc_limit
[17:10:08] [PASSED] gpu_test_buddy_alloc_optimistic
[17:10:08] [PASSED] gpu_test_buddy_alloc_pessimistic
[17:10:08] [PASSED] gpu_test_buddy_alloc_pathological
[17:10:08] [PASSED] gpu_test_buddy_alloc_contiguous
[17:10:08] [PASSED] gpu_test_buddy_alloc_clear
[17:10:08] [PASSED] gpu_test_buddy_alloc_range
[17:10:08] [PASSED] gpu_test_buddy_alloc_range_bias
[17:10:08] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[17:10:09] [PASSED] gpu_test_buddy_fragmentation_performance
[17:10:10] [PASSED] gpu_test_buddy_dirty_tracker_performance
[17:10:10] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[17:10:10] [PASSED] gpu_test_buddy_offset_aligned_allocation
[17:10:10] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[17:10:10] [PASSED] gpu_test_buddy_addr_to_block
[17:10:10] ==================== [PASSED] gpu_buddy ====================
[17:10:10] ============================================================
[17:10:10] Testing complete. Ran 15 tests: passed: 15
[17:10:10] Elapsed time: 28.177s total, 5.118s configuring, 20.992s building, 1.990s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[17:10:10] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[17:10:13] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
ERROR:root:In file included from <command-line>:
In function ‘pc_adjust_freq_bounds’,
    inlined from ‘pc_init_freqs’ at ../drivers/gpu/drm/xe/xe_guc_pc.c:1139:8,
    inlined from ‘xe_guc_pc_start’ at ../drivers/gpu/drm/xe/xe_guc_pc.c:1319:8:
./../include/linux/compiler_types.h:702:45: error: call to ‘__compiletime_assert_655’ declared with attribute error: min(pc_get_max_freq(pc), pc->rp0_freq) signedness error
  702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
      |                                             ^
./../include/linux/compiler_types.h:683:25: note: in definition of macro ‘__compiletime_assert’
  683 |                         prefix ## suffix();                             \
      |                         ^~~~~~
./../include/linux/compiler_types.h:702:9: note: in expansion of macro ‘_compiletime_assert’
  702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
      |         ^~~~~~~~~~~~~~~~~~~
../include/linux/build_bug.h:40:37: note: in expansion of macro ‘compiletime_assert’
   40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
      |                                     ^~~~~~~~~~~~~~~~~~
../include/linux/minmax.h:93:9: note: in expansion of macro ‘BUILD_BUG_ON_MSG’
   93 |         BUILD_BUG_ON_MSG(!__types_ok(ux, uy),           \
      |         ^~~~~~~~~~~~~~~~
../include/linux/minmax.h:98:9: note: in expansion of macro ‘__careful_cmp_once’
   98 |         __careful_cmp_once(op, x, y, __UNIQUE_ID(x_), __UNIQUE_ID(y_))
      |         ^~~~~~~~~~~~~~~~~~
../include/linux/minmax.h:105:25: note: in expansion of macro ‘__careful_cmp’
  105 | #define min(x, y)       __careful_cmp(min, x, y)
      |                         ^~~~~~~~~~~~~
../drivers/gpu/drm/xe/xe_guc_pc.c:928:20: note: in expansion of macro ‘min’
  928 |         max_freq = min(pc_get_max_freq(pc), pc->rp0_freq);
      |                    ^~~
make[7]: *** [../scripts/Makefile.build:290: drivers/gpu/drm/xe/xe_guc_pc.o] Error 1
make[7]: *** Waiting for unfinished jobs....
make[6]: *** [../scripts/Makefile.build:572: drivers/gpu/drm/xe] Error 2
make[6]: *** Waiting for unfinished jobs....
make[5]: *** [../scripts/Makefile.build:572: drivers/gpu/drm] Error 2
make[4]: *** [../scripts/Makefile.build:572: drivers/gpu] Error 2
make[3]: *** [../scripts/Makefile.build:572: drivers] Error 2
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/kernel/Makefile:2244: .] Error 2
make[1]: *** [/kernel/Makefile:248: __sub-make] Error 2
make: *** [Makefile:248: __sub-make] Error 2

+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


