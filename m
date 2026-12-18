Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0200D606A32C
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 06:30:20 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA7C511213F;
	Fri, 18 Dec 2026 06:30:19 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E1E51122B0;
 Fri, 18 Dec 2026 06:30:18 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Fix_issues_foun?=
 =?utf-8?q?d_by_syzkaller_in_VM_bind_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Baoli Zhang" <baoli.zhang@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 18 Dec 2026 06:30:18 -0000
Message-ID: <179757541864.26758.5402097727137754988@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218062243.106482-1-baoli.zhang@linux.intel.com>
In-Reply-To: <20261218062243.106482-1-baoli.zhang@linux.intel.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: drm/xe: Fix issues found by syzkaller in VM bind (rev2)
URL   : https://patchwork.freedesktop.org/series/181199/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
f56d643d727e9ff0d3bb67916b2e0ac33290c04c
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 0a6a7b289aca5c122525887143b8e4f80c38059e
Author: Baoli Zhang <baoli.zhang@linux.intel.com>
Date:   Fri Dec 18 14:22:43 2026 +0800

    drm/xe: Don't add fences to the BO of a never bound VMA on unbind
    
    Syzkaller hit the BUG_ON() in dma_resv_add_fence() that catches a fence
    added without a reserved slot:
    
      kernel BUG at drivers/dma-buf/dma-resv.c:319!
      RIP: 0010:dma_resv_add_fence+0x783/0x840 drivers/dma-buf/dma-resv.c:319
      Call Trace:
       unbind_op_commit+0x34a/0x7f0 drivers/gpu/drm/xe/xe_pt.c:2576 [xe]
       op_commit+0x796/0xa30 drivers/gpu/drm/xe/xe_pt.c:2650 [xe]
       xe_pt_update_ops_run+0xfcf/0x1de0 drivers/gpu/drm/xe/xe_pt.c:2861 [xe]
       ops_execute+0x2f0/0x470 drivers/gpu/drm/xe/xe_vm.c:3446 [xe]
       vm_bind_ioctl_ops_execute+0x39a/0x770 drivers/gpu/drm/xe/xe_vm.c:3615 [xe]
       xe_vm_bind_ioctl+0x1ebc/0x2460 drivers/gpu/drm/xe/xe_vm.c:4118 [xe]
    
    unbind_op_prepare() skips a VMA that isn't bound on the tile, so it
    doesn't reserve fence slots on the VMA's BO. But once any operation in
    the bind updates the page tables, op_commit() runs for all of them, and
    unbind_op_commit() adds the bind fences to the BO of an external BO VMA
    anyway. If the BO's resv has no free slot left, this hits the BUG_ON().
    
    This happens, for example, when a BO is bound to a fault mode VM without
    DRM_XE_VM_BIND_FLAG_IMMEDIATE and then unbound, before the GPU faults it
    in, in the same bind ioctl as an unbind of a bound VMA.
    
    Add the fences only if the VMA was bound on one of the tiles, the same
    condition the userptr handling below already uses. Nothing was unbound
    from the BO otherwise, so there is nothing for it to wait for.
    
    Fixes: e8babb280b5e ("drm/xe: Convert multiple bind ops into single job")
    Cc: stable@vger.kernel.org # v6.12+
    Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
+ /mt/dim checkpatch 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e drm-intel
dbde5875f349 drm/xe: Reject binding a VM-private BO into another VM
9ce908ac09f3 drm/xe/sync: Do not WARN when a user fence address is not writable
c461f99126c1 drm/gpusvm: Do not WARN when a user-sized pages array cannot be allocated
e1e7cf61ef00 drm/xe: Fix notifier_lock assert when unbinding a never bound userptr
0a6a7b289aca drm/xe: Don't add fences to the BO of a never bound VMA on unbind
-:17: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#17: 
   vm_bind_ioctl_ops_execute+0x39a/0x770 drivers/gpu/drm/xe/xe_vm.c:3615 [xe]

total: 0 errors, 1 warnings, 0 checks, 13 lines checked


