Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF531606A686
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 19:36:01 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6755A10F9D2;
	Mon, 14 Dec 2026 19:36:01 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 848C410F9D2;
 Mon, 14 Dec 2026 19:35:59 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2EKUnit=3A_failure_for_drm=2C_i915_=26_xe=3A_remove_l?=
 =?utf-8?q?ocal_Makefile_header_tests?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Jani Nikula" <jani.nikula@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 14 Dec 2026 19:35:59 -0000
Message-ID: <179727695953.10669.12622829360054767100@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <cover.1797275828.git.jani.nikula@intel.com>
In-Reply-To: <cover.1797275828.git.jani.nikula@intel.com>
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

Series: drm, i915 & xe: remove local Makefile header tests
URL   : https://patchwork.freedesktop.org/series/181559/
State : failure

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[19:34:53] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[19:34:58] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[19:35:19] Starting KUnit Kernel (1/1)...
[19:35:19] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[19:35:19] ================= gpu_buddy (15 subtests) ==================
[19:35:19] [PASSED] gpu_test_buddy_alloc_limit
[19:35:19] [PASSED] gpu_test_buddy_alloc_optimistic
[19:35:19] [PASSED] gpu_test_buddy_alloc_pessimistic
[19:35:19] [PASSED] gpu_test_buddy_alloc_pathological
[19:35:19] [PASSED] gpu_test_buddy_alloc_contiguous
[19:35:19] [PASSED] gpu_test_buddy_alloc_clear
[19:35:19] [PASSED] gpu_test_buddy_alloc_range
[19:35:19] [PASSED] gpu_test_buddy_alloc_range_bias
[19:35:19] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[19:35:20] [PASSED] gpu_test_buddy_fragmentation_performance
[19:35:21] [PASSED] gpu_test_buddy_dirty_tracker_performance
[19:35:21] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[19:35:21] [PASSED] gpu_test_buddy_offset_aligned_allocation
[19:35:21] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[19:35:21] [PASSED] gpu_test_buddy_addr_to_block
[19:35:21] ==================== [PASSED] gpu_buddy ====================
[19:35:21] ============================================================
[19:35:21] Testing complete. Ran 15 tests: passed: 15
[19:35:21] Elapsed time: 28.330s total, 5.074s configuring, 20.988s building, 2.211s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
ERROR:root:../drivers/gpu/drm/xe/xe_device.c:89:10: fatal error: generated/xe_device_wa_oob.h: No such file or directory
   89 | #include <generated/xe_device_wa_oob.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[7]: *** [../scripts/Makefile.build:290: drivers/gpu/drm/xe/xe_device.o] Error 1
make[7]: *** Waiting for unfinished jobs....
../drivers/gpu/drm/xe/xe_eu_stall.c:13:10: fatal error: generated/xe_wa_oob.h: No such file or directory
   13 | #include <generated/xe_wa_oob.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[7]: *** [../scripts/Makefile.build:290: drivers/gpu/drm/xe/xe_eu_stall.o] Error 1
make[6]: *** [../scripts/Makefile.build:572: drivers/gpu/drm/xe] Error 2
make[5]: *** [../scripts/Makefile.build:572: drivers/gpu/drm] Error 2
make[4]: *** [../scripts/Makefile.build:572: drivers/gpu] Error 2
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [../scripts/Makefile.build:572: drivers] Error 2
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/kernel/Makefile:2244: .] Error 2
make[1]: *** [/kernel/Makefile:248: __sub-make] Error 2
make: *** [Makefile:248: __sub-make] Error 2

[19:35:21] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[19:35:24] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


