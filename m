Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2C6606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 15:13:49 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9E1110E74D;
	Thu,  3 Dec 2026 15:13:48 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29D5110E74D;
 Thu,  3 Dec 2026 15:13:48 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2EKUnit=3A_failure_for_drm/xe=3A_build_related_cleanu?=
 =?utf-8?q?ps?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Micha=C5=82_Grzelak?= <michal.grzelak@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 03 Dec 2026 15:13:48 -0000
Message-ID: <179631082816.35361.15001891520000026322@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261203133819.1425896-1-michal.grzelak@linux.intel.com>
In-Reply-To: <20261203133819.1425896-1-michal.grzelak@linux.intel.com>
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

Series: drm/xe: build related cleanups
URL   : https://patchwork.freedesktop.org/series/180424/
State : failure

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[15:12:42] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:12:47] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[15:13:08] Starting KUnit Kernel (1/1)...
[15:13:08] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[15:13:08] ================= gpu_buddy (15 subtests) ==================
[15:13:08] [PASSED] gpu_test_buddy_alloc_limit
[15:13:08] [PASSED] gpu_test_buddy_alloc_optimistic
[15:13:08] [PASSED] gpu_test_buddy_alloc_pessimistic
[15:13:08] [PASSED] gpu_test_buddy_alloc_pathological
[15:13:08] [PASSED] gpu_test_buddy_alloc_contiguous
[15:13:08] [PASSED] gpu_test_buddy_alloc_clear
[15:13:08] [PASSED] gpu_test_buddy_alloc_range
[15:13:08] [PASSED] gpu_test_buddy_alloc_range_bias
[15:13:08] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[15:13:09] [PASSED] gpu_test_buddy_fragmentation_performance
[15:13:10] [PASSED] gpu_test_buddy_dirty_tracker_performance
[15:13:10] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[15:13:10] [PASSED] gpu_test_buddy_offset_aligned_allocation
[15:13:10] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[15:13:10] [PASSED] gpu_test_buddy_addr_to_block
[15:13:10] ==================== [PASSED] gpu_buddy ====================
[15:13:10] ============================================================
[15:13:10] Testing complete. Ran 15 tests: passed: 15
[15:13:10] Elapsed time: 28.018s total, 5.182s configuring, 20.768s building, 1.997s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
ERROR:root:make[7]: *** No rule to make target 'drivers/gpu/drm/xe/generated/xe_wa_oob.h', needed by 'drivers/gpu/drm/xe/xe_bb.o'.  Stop.
make[7]: *** Waiting for unfinished jobs....
make[6]: *** [../scripts/Makefile.build:572: drivers/gpu/drm/xe] Error 2
make[6]: *** Waiting for unfinished jobs....
make[5]: *** [../scripts/Makefile.build:572: drivers/gpu/drm] Error 2
make[4]: *** [../scripts/Makefile.build:572: drivers/gpu] Error 2
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [../scripts/Makefile.build:572: drivers] Error 2
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/kernel/Makefile:2244: .] Error 2
make[1]: *** [/kernel/Makefile:248: __sub-make] Error 2
make: *** [Makefile:248: __sub-make] Error 2

[15:13:10] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:13:12] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


