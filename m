Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C517606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 18:01:55 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F249B10E403;
	Thu, 17 Dec 2026 18:01:54 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8577610E09C;
 Thu, 17 Dec 2026 18:01:53 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2EKUnit=3A_failure_for_PCI=3A_Guard_device_accesses_d?=
 =?utf-8?q?uring_reset_recovery?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Richard Cheng" <icheng@nvidia.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 17 Dec 2026 18:01:53 -0000
Message-ID: <179753051353.23548.7000737974399333785@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261217091617.24097-1-icheng@nvidia.com>
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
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

Series: PCI: Guard device accesses during reset recovery
URL   : https://patchwork.freedesktop.org/series/182031/
State : failure

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[18:00:39] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[18:00:45] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[18:01:05] Starting KUnit Kernel (1/1)...
[18:01:05] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[18:01:06] ================= gpu_buddy (15 subtests) ==================
[18:01:06] [PASSED] gpu_test_buddy_alloc_limit
[18:01:06] [PASSED] gpu_test_buddy_alloc_optimistic
[18:01:06] [PASSED] gpu_test_buddy_alloc_pessimistic
[18:01:06] [PASSED] gpu_test_buddy_alloc_pathological
[18:01:06] [PASSED] gpu_test_buddy_alloc_contiguous
[18:01:06] [PASSED] gpu_test_buddy_alloc_clear
[18:01:06] [PASSED] gpu_test_buddy_alloc_range
[18:01:06] [PASSED] gpu_test_buddy_alloc_range_bias
[18:01:06] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[18:01:07] [PASSED] gpu_test_buddy_fragmentation_performance
[18:01:07] [PASSED] gpu_test_buddy_dirty_tracker_performance
[18:01:07] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[18:01:07] [PASSED] gpu_test_buddy_offset_aligned_allocation
[18:01:07] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[18:01:07] [PASSED] gpu_test_buddy_addr_to_block
[18:01:07] ==================== [PASSED] gpu_buddy ====================
[18:01:07] ============================================================
[18:01:07] Testing complete. Ran 15 tests: passed: 15
[18:01:08] Elapsed time: 28.186s total, 5.227s configuring, 20.890s building, 2.010s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
ERROR:root:../drivers/gpu/drm/xe/xe_pci_error.c:332:27: error: initialization of ‘void (*)(struct pci_dev *, int)’ from incompatible pointer type ‘void (*)(struct pci_dev *)’ [-Werror=incompatible-pointer-types]
  332 |         .reset_done     = xe_pci_reset_done,
      |                           ^~~~~~~~~~~~~~~~~
../drivers/gpu/drm/xe/xe_pci_error.c:332:27: note: (near initialization for ‘xe_pci_error_handlers.reset_done’)
cc1: some warnings being treated as errors
make[7]: *** [../scripts/Makefile.build:290: drivers/gpu/drm/xe/xe_pci_error.o] Error 1
make[7]: *** Waiting for unfinished jobs....
make[6]: *** [../scripts/Makefile.build:572: drivers/gpu/drm/xe] Error 2
make[5]: *** [../scripts/Makefile.build:572: drivers/gpu/drm] Error 2
make[4]: *** [../scripts/Makefile.build:572: drivers/gpu] Error 2
make[3]: *** [../scripts/Makefile.build:572: drivers] Error 2
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/kernel/Makefile:2244: .] Error 2
make[1]: *** [/kernel/Makefile:248: __sub-make] Error 2
make: *** [Makefile:248: __sub-make] Error 2

[18:01:08] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[18:01:10] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


