Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA32A606A33D
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 14:59:38 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66EC111297E;
	Thu,  3 Dec 2026 14:59:38 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 963E111297E;
 Thu,  3 Dec 2026 14:59:37 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2EKUnit=3A_failure_for_drm/intel=3A_add_intel-display?=
 =?utf-8?q?=2Eko_kernel_module?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Jani Nikula" <jani.nikula@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 03 Dec 2026 14:59:37 -0000
Message-ID: <179630997761.35279.7699330371831336267@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <cover.1796304421.git.jani.nikula@intel.com>
In-Reply-To: <cover.1796304421.git.jani.nikula@intel.com>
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

Series: drm/intel: add intel-display.ko kernel module
URL   : https://patchwork.freedesktop.org/series/180420/
State : failure

== Summary ==

+ trap cleanup EXIT
+ kunitconfigs=('/kernel/drivers/gpu/tests/.kunitconfig' '/kernel/drivers/gpu/drm/xe/.kunitconfig' '/kernel/drivers/gpu/drm/tests/.kunitconfig' '/kernel/drivers/gpu/drm/ttm/tests/.kunitconfig' '/kernel/drivers/dma-buf/.kunitconfig')
+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/tests/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/tests/.kunitconfig
[14:58:24] Configuring KUnit Kernel ...
Generating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[14:58:29] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
[14:58:50] Starting KUnit Kernel (1/1)...
[14:58:50] ============================================================
Running tests with:
$ .kunit/linux kunit.enable=1 mem=1G console=tty kunit_shutdown=halt
[14:58:50] ================= gpu_buddy (15 subtests) ==================
[14:58:50] [PASSED] gpu_test_buddy_alloc_limit
[14:58:50] [PASSED] gpu_test_buddy_alloc_optimistic
[14:58:50] [PASSED] gpu_test_buddy_alloc_pessimistic
[14:58:50] [PASSED] gpu_test_buddy_alloc_pathological
[14:58:50] [PASSED] gpu_test_buddy_alloc_contiguous
[14:58:50] [PASSED] gpu_test_buddy_alloc_clear
[14:58:50] [PASSED] gpu_test_buddy_alloc_range
[14:58:50] [PASSED] gpu_test_buddy_alloc_range_bias
[14:58:50] [PASSED] gpu_test_buddy_alloc_range_clear_guard
[14:58:51] [PASSED] gpu_test_buddy_fragmentation_performance
[14:58:52] [PASSED] gpu_test_buddy_dirty_tracker_performance
[14:58:52] [PASSED] gpu_test_buddy_alloc_exceeds_max_order
[14:58:52] [PASSED] gpu_test_buddy_offset_aligned_allocation
[14:58:52] [PASSED] gpu_test_buddy_subtree_offset_alignment_stress
[14:58:52] [PASSED] gpu_test_buddy_addr_to_block
[14:58:52] ==================== [PASSED] gpu_buddy ====================
[14:58:52] ============================================================
[14:58:52] Testing complete. Ran 15 tests: passed: 15
[14:58:52] Elapsed time: 27.764s total, 5.119s configuring, 20.576s building, 2.025s running

+ for kcfg in "${kunitconfigs[@]}"
+ [[ ! -f /kernel/drivers/gpu/drm/xe/.kunitconfig ]]
+ /kernel/tools/testing/kunit/kunit.py run --kunitconfig /kernel/drivers/gpu/drm/xe/.kunitconfig
ERROR:root:In file included from ../arch/um/include/asm/io.h:24,
                 from ../include/linux/io.h:12,
                 from ../include/linux/irq.h:20,
                 from ../arch/um/include/asm/hardirq.h:24,
                 from ../include/linux/hardirq.h:11,
                 from ../include/linux/interrupt.h:11,
                 from ../include/linux/pci.h:39,
                 from ../drivers/gpu/drm/i915/display/intel_vga.c:7:
../drivers/gpu/drm/i915/display/intel_vga.c: In function ‘intel_vga_read’:
../include/asm-generic/io.h:576:14: error: call to ‘_inb’ declared with attribute error: inb()) requires CONFIG_HAS_IOPORT
  576 | #define _inb _inb
../include/asm-generic/io.h:677:13: note: in expansion of macro ‘_inb’
  677 | #define inb _inb
      |             ^~~~
../drivers/gpu/drm/i915/display/intel_vga.c:167:24: note: in expansion of macro ‘inb’
  167 |                 return inb(reg);
      |                        ^~~
In function ‘intel_vga_write’,
    inlined from ‘intel_vga_disable’ at ../drivers/gpu/drm/i915/display/intel_vga.c:242:2:
../include/asm-generic/io.h:630:15: error: call to ‘_outb’ declared with attribute error: outb() requires CONFIG_HAS_IOPORT
  630 | #define _outb _outb
../include/asm-generic/io.h:689:14: note: in expansion of macro ‘_outb’
  689 | #define outb _outb
      |              ^~~~~
../drivers/gpu/drm/i915/display/intel_vga.c:175:17: note: in expansion of macro ‘outb’
  175 |                 outb(val, reg);
      |                 ^~~~
In function ‘intel_vga_read’,
    inlined from ‘intel_vga_disable’ at ../drivers/gpu/drm/i915/display/intel_vga.c:243:8:
../include/asm-generic/io.h:576:14: error: call to ‘_inb’ declared with attribute error: inb()) requires CONFIG_HAS_IOPORT
  576 | #define _inb _inb
../include/asm-generic/io.h:677:13: note: in expansion of macro ‘_inb’
  677 | #define inb _inb
      |             ^~~~
../drivers/gpu/drm/i915/display/intel_vga.c:167:24: note: in expansion of macro ‘inb’
  167 |                 return inb(reg);
      |                        ^~~
In function ‘intel_vga_write’,
    inlined from ‘intel_vga_disable’ at ../drivers/gpu/drm/i915/display/intel_vga.c:245:2:
../include/asm-generic/io.h:630:15: error: call to ‘_outb’ declared with attribute error: outb() requires CONFIG_HAS_IOPORT
  630 | #define _outb _outb
../include/asm-generic/io.h:689:14: note: in expansion of macro ‘_outb’
  689 | #define outb _outb
      |              ^~~~~
../drivers/gpu/drm/i915/display/intel_vga.c:175:17: note: in expansion of macro ‘outb’
  175 |                 outb(val, reg);
      |                 ^~~~
In function ‘intel_vga_read’,
    inlined from ‘intel_vga_disable’ at ../drivers/gpu/drm/i915/display/intel_vga.c:247:8:
../include/asm-generic/io.h:576:14: error: call to ‘_inb’ declared with attribute error: inb()) requires CONFIG_HAS_IOPORT
  576 | #define _inb _inb
../include/asm-generic/io.h:677:13: note: in expansion of macro ‘_inb’
  677 | #define inb _inb
      |             ^~~~
../drivers/gpu/drm/i915/display/intel_vga.c:167:24: note: in expansion of macro ‘inb’
  167 |                 return inb(reg);
      |                        ^~~
In function ‘intel_vga_write’,
    inlined from ‘intel_vga_disable’ at ../drivers/gpu/drm/i915/display/intel_vga.c:267:2:
../include/asm-generic/io.h:630:15: error: call to ‘_outb’ declared with attribute error: outb() requires CONFIG_HAS_IOPORT
  630 | #define _outb _outb
../include/asm-generic/io.h:689:14: note: in expansion of macro ‘_outb’
  689 | #define outb _outb
      |              ^~~~~
../drivers/gpu/drm/i915/display/intel_vga.c:175:17: note: in expansion of macro ‘outb’
  175 |                 outb(val, reg);
      |                 ^~~~
make[7]: *** [../scripts/Makefile.build:290: drivers/gpu/drm/i915/display/intel_vga.o] Error 1
make[7]: *** Waiting for unfinished jobs....
make[6]: *** [../scripts/Makefile.build:572: drivers/gpu/drm/i915/display] Error 2
make[6]: *** Waiting for unfinished jobs....
make[5]: *** [../scripts/Makefile.build:572: drivers/gpu/drm] Error 2
make[4]: *** [../scripts/Makefile.build:572: drivers/gpu] Error 2
make[3]: *** [../scripts/Makefile.build:572: drivers] Error 2
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/kernel/Makefile:2244: .] Error 2
make[1]: *** [/kernel/Makefile:248: __sub-make] Error 2
make: *** [Makefile:248: __sub-make] Error 2

[14:58:52] Configuring KUnit Kernel ...
Regenerating .config ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
[14:58:55] Building KUnit Kernel ...
Populating config with:
$ make ARCH=um O=.kunit olddefconfig
Building with:
$ make all compile_commands.json scripts_gdb ARCH=um O=.kunit --jobs=48
+ cleanup
++ stat -c %u:%g /kernel
+ chown -R 1003:1003 /kernel


