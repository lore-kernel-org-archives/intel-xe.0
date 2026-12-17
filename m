Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434DB606A323
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:07:18 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DECC410EFC8;
	Thu, 17 Dec 2026 15:07:17 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AC1010EFC8;
 Thu, 17 Dec 2026 15:07:17 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2EKUnit=3A_failure_for_drm/ttm=2C_drm/xe=3A_Rework_sh?=
 =?utf-8?q?rinker_backup_and_fix_TTM_partial_backups?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 17 Dec 2026 15:07:17 -0000
Message-ID: <179752003717.22211.4411192701927034228@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
In-Reply-To: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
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

Series: drm/ttm, drm/xe: Rework shrinker backup and fix TTM partial backups
URL   : https://patchwork.freedesktop.org/series/182017/
State : failure

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[15:06:04] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:06:09] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[15:06:30] Starting KUnit Kernel (1/1)...
[15:06:30] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[15:06:30] ================= gpu_buddy (15 subtests) ==================
[15:06:30] [PASSED] gpu_test_buddy_alloc_limit
[15:06:30] [PASSED] gpu_test_buddy_alloc_optimistic
[15:06:30] [PASSED] gpu_test_buddy_alloc_pessimistic
[15:06:30] [PASSED] gpu_test_buddy_alloc_pathological
[15:06:30] [PASSED] gpu_test_buddy_alloc_contiguous
[15:06:30] [PASSED] gpu_test_buddy_alloc_clear
[15:06:30] [PASSED] gpu_test_buddy_alloc_range
[15:06:30] [PASSED] gpu_test_buddy_alloc_range_bias
[15:06:30] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[15:06:31] [PASSED] gpu_test_buddy_fragmentation_performance
[15:06:32] [PASSED] gpu_test_buddy_dirty_tracker_performance
[15:06:32] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[15:06:32] [PASSED] gpu_test_buddy_offset_aligned_allocation
[15:06:32] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[15:06:32] [PASSED] gpu_test_buddy_addr_to_block
[15:06:32] ==================== [PASSED] gpu_buddy ====================
[15:06:32] ============================================================
[15:06:32] Testing complete. Ran 15 tests: passed: 15
[15:06:32] Elapsed time: 28.329s total, 5.159s configuring, 20.852s building, 2.261s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
[15:06:32] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[15:06:35] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
ERROR:root:../drivers/gpu/drm/xe/xe_sync.c: In function ‘xe_sync_entry_add_deps’:
../drivers/gpu/drm/xe/xe_sync.c:253:60: error: macro "dma_fence_unwrap_for_each" passed 3 arguments, but takes just 2
  253 |         dma_fence_unwrap_for_each(fence, &iter, sync->fence) {
      |                                                            ^
In file included from ../drivers/gpu/drm/xe/xe_sync.c:9:
../include/linux/dma-fence-unwrap.h:72: note: macro "dma_fence_unwrap_for_each" defined here
   72 | #define dma_fence_unwrap_for_each(fence, head) \
      | 
../drivers/gpu/drm/xe/xe_sync.c:253:9: error: ‘dma_fence_unwrap_for_each’ undeclared (first use in this function); did you mean ‘dma_fence_unwrap_first’?
  253 |         dma_fence_unwrap_for_each(fence, &iter, sync->fence) {
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
      |         dma_fence_unwrap_first
../drivers/gpu/drm/xe/xe_sync.c:253:9: note: each undeclared identifier is reported only once for each function it appears in
../drivers/gpu/drm/xe/xe_sync.c:253:34: error: expected ‘;’ before ‘{’ token
  253 |         dma_fence_unwrap_for_each(fence, &iter, sync->fence) {
      |                                  ^                           ~
      |                                  ;
../drivers/gpu/drm/xe/xe_sync.c:240:13: warning: unused variable ‘err’ [-Wunused-variable]
  240 |         int err = 0;
      |             ^~~
../drivers/gpu/drm/xe/xe_sync.c:239:27: warning: unused variable ‘fence’ [-Wunused-variable]
  239 |         struct dma_fence *fence;
      |                           ^~~~~
../drivers/gpu/drm/xe/xe_sync.c:238:33: warning: unused variable ‘iter’ [-Wunused-variable]
  238 |         struct dma_fence_unwrap iter;
      |                                 ^~~~
../drivers/gpu/drm/xe/xe_sync.c:267:1: error: control reaches end of non-void function [-Werror=return-type]
  267 | }
      | ^
cc1: some warnings being treated as errors
make[7]: *** [../scripts/Makefile.build:290: drivers/gpu/drm/xe/xe_sync.o] Error 1
make[7]: *** Waiting for unfinished jobs....
make[6]: *** [../scripts/Makefile.build:572: drivers/gpu/drm/xe] Error 2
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


