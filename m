Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DAE606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 18:10:42 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF3BF10E964;
	Thu,  3 Dec 2026 18:10:41 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3697A10E964;
 Thu,  3 Dec 2026 18:10:40 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2EKUnit=3A_failure_for_drm/xe/ras=3A_Configure_USP_AE?=
 =?utf-8?q?R_via_system_controller_mailbox?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Soham Purkait" <soham.purkait@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 03 Dec 2026 18:10:40 -0000
Message-ID: <179632144021.36223.6617102210275705528@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261203174452.1398280-4-soham.purkait@intel.com>
In-Reply-To: <20261203174452.1398280-4-soham.purkait@intel.com>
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

Series: drm/xe/ras: Configure USP AER via system controller mailbox
URL   : https://patchwork.freedesktop.org/series/180455/
State : failure

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[18:09:27] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[18:09:32] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[18:09:53] Starting KUnit Kernel (1/1)...
[18:09:53] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[18:09:53] ================= gpu_buddy (15 subtests) ==================
[18:09:53] [PASSED] gpu_test_buddy_alloc_limit
[18:09:53] [PASSED] gpu_test_buddy_alloc_optimistic
[18:09:53] [PASSED] gpu_test_buddy_alloc_pessimistic
[18:09:53] [PASSED] gpu_test_buddy_alloc_pathological
[18:09:53] [PASSED] gpu_test_buddy_alloc_contiguous
[18:09:53] [PASSED] gpu_test_buddy_alloc_clear
[18:09:53] [PASSED] gpu_test_buddy_alloc_range
[18:09:53] [PASSED] gpu_test_buddy_alloc_range_bias
[18:09:53] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[18:09:54] [PASSED] gpu_test_buddy_fragmentation_performance
[18:09:55] [PASSED] gpu_test_buddy_dirty_tracker_performance
[18:09:55] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[18:09:55] [PASSED] gpu_test_buddy_offset_aligned_allocation
[18:09:55] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[18:09:55] [PASSED] gpu_test_buddy_addr_to_block
[18:09:55] ==================== [PASSED] gpu_buddy ====================
[18:09:55] ============================================================
[18:09:55] Testing complete. Ran 15 tests: passed: 15
[18:09:55] Elapsed time: 28.047s total, 5.193s configuring, 20.786s building, 1.995s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
ERROR:root:../drivers/gpu/drm/xe/xe_ras.c: In function ‘ras_config’:
../drivers/gpu/drm/xe/xe_ras.c:546:17: error: implicit declaration of function ‘xe_debug’; did you mean ‘pr_debug’? [-Werror=implicit-function-declaration]
  546 |                 xe_debug(xe, "[RAS]: %s config %u, data (%u bytes): %*ph\n",
      |                 ^~~~~~~~
      |                 pr_debug
cc1: some warnings being treated as errors
make[7]: *** [../scripts/Makefile.build:290: drivers/gpu/drm/xe/xe_ras.o] Error 1
make[7]: *** Waiting for unfinished jobs....
make[6]: *** [../scripts/Makefile.build:572: drivers/gpu/drm/xe] Error 2
make[5]: *** [../scripts/Makefile.build:572: drivers/gpu/drm] Error 2
make[4]: *** [../scripts/Makefile.build:572: drivers/gpu] Error 2
make[3]: *** [../scripts/Makefile.build:572: drivers] Error 2
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/kernel/Makefile:2244: .] Error 2
make[1]: *** [/kernel/Makefile:248: __sub-make] Error 2
make: *** [Makefile:248: __sub-make] Error 2

[18:09:55] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[18:09:58] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


