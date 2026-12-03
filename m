Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA41606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 00:21:42 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5213C1126C8;
	Thu,  3 Dec 2026 00:21:42 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49C3E1126C8;
 Thu,  3 Dec 2026 00:21:41 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/ttm=2C_drm/xe=3A_Avoi?=
 =?utf-8?q?d_foreground_high-order_reclaim_and_defragment_sub-optimally_back?=
 =?utf-8?q?ed_BOs_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Matthew Brost" <matthew.brost@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 03 Dec 2026 00:21:41 -0000
Message-ID: <179625730129.30501.15146727585663094279@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261202233323.3743190-1-matthew.brost@intel.com>
In-Reply-To: <20261202233323.3743190-1-matthew.brost@intel.com>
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

Series: drm/ttm, drm/xe: Avoid foreground high-order reclaim and defragment sub-optimally backed BOs (rev2)
URL   : https://patchwork.freedesktop.org/series/180217/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
3009867cd31863246e4afc138520a7a8bd37bb11
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit f8632602d26620e69de8c3bfe90f515e03ff8ad9
Author: Matthew Brost <matthew.brost@intel.com>
Date:   Wed Dec 2 15:33:23 2026 -0800

    drm/xe: Make BO defrag tunables configurable via sysfs
    
    The BO defrag per-run size limit, default worker interval and maximum
    backed off worker interval are currently fixed at build time via
    Kconfig. Tuning them requires a rebuild, which makes experimenting with
    defrag behaviour on a running system painful.
    
    Add defrag_size_limit, defrag_interval_ms and defrag_interval_max_ms
    device sysfs attributes, defaulting to the Kconfig values. Writes are
    validated against the Kconfig ranges, the size limit must be 2M aligned,
    and the default interval may not exceed the maximum interval. Lowering
    the size limit below 2M (disabling defrag) remains a build time only
    decision, so the attributes are only exposed when defrag is supported.
    Report the runtime values in the bo_defrag debugfs entry.
    
    Cc: Carlos Santa <carlos.santa@intel.com>
    Cc: Ryan Neph <ryanneph@google.com>
    Cc: Matthew Auld <matthew.auld@intel.com>
    Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
    Cc: Natalie Vock <nat@pixelcluster.dev>
    Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
    Signed-off-by: Matthew Brost <matthew.brost@intel.com>
+ /mt/dim checkpatch acd75be5933b65fbec28b648d318128a8b26593a drm-intel
bf021fa06f05 drm/ttm/pool: Allow backing off reclaim at the beneficial order
835035329f90 drm/ttm/pool: Add ttm_pool_page_order_nodma() helper
3c3fa8183164 drm/ttm: Record sub-optimal page order allocations in ttm_tt
2646f4f3b75b drm/ttm: Introduce ttm_pool_alloc_iter for __ttm_pool_alloc()
9dba1b1b1468 drm/ttm: Support defragmentation moves
0eef0241cc96 drm/ttm: Add fault injection for beneficial-order allocation failures
c3ce9784df44 drm/ttm/pool: Keep chunks self-aligned when resuming an interrupted restore
fd4bd4d4e0bb drm/ttm: Harvest beneficial-order pages on defragmentation moves
-:327: WARNING:PREFER_FALLTHROUGH: Prefer 'fallthrough;' over fallthrough comment
#327: FILE: drivers/gpu/drm/ttm/ttm_pool.c:1001:
+ * fall through to a fresh allocation, or a negative errno.

total: 0 errors, 1 warnings, 0 checks, 488 lines checked
96e3ad60a1dd drm/ttm: Bound page (re)allocation per defragmentation move
54e902d8915f drm/ttm: Preallocate beneficial-order defrag pages outside the lock
-:39: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#39: 
 - skip p->count check in ttm_pool_iter_defrag_exhausted (Sashiko, Niranjana)

-:400: WARNING:PREFER_FALLTHROUGH: Prefer 'fallthrough;' over fallthrough comment
#400: FILE: drivers/gpu/drm/ttm/ttm_pool.c:1340:
+	 * reclaim/compaction). Falls through once the bag is empty.

total: 0 errors, 2 warnings, 0 checks, 502 lines checked
7939166cf8b7 drm/ttm: Add full out-of-lock preallocation for ttm_pool_alloc()
-:319: WARNING:PREFER_FALLTHROUGH: Prefer 'fallthrough;' over fallthrough comment
#319: FILE: drivers/gpu/drm/ttm/ttm_pool.c:1519:
+	 * taking its order from the page. Falls through to in-line allocation

total: 0 errors, 1 warnings, 0 checks, 351 lines checked
5472a612602e drm/gpusvm: Add a DMA-mapping accounting callback
3d93331eb919 drm/xe: Add debugfs stats for DMA-mapped pages per order
75be7d7af563 drm/xe: Track BOs backed at a sub-optimal page order
739326a545d7 drm/xe: Add xe_migrate_copy_defrag() for on-GPU defrag copies
-:67: CHECK:LINE_SPACING: Please use a blank line after function/struct/union/enum declarations
#67: FILE: drivers/gpu/drm/xe/xe_migrate.c:1295:
 }
+/**

total: 0 errors, 0 warnings, 1 checks, 235 lines checked
c18d5a8fc847 drm/xe: Handle defrag moves in xe_bo_move()
-:71: WARNING:PREFER_FALLTHROUGH: Prefer 'fallthrough;' over fallthrough comment
#71: FILE: drivers/gpu/drm/xe/xe_bo.c:1386:
+	 * For a defrag move the old and new tt differ, so fallthrough to the

total: 0 errors, 1 warnings, 0 checks, 45 lines checked
8120f9e63690 drm/xe: Skip self-copies for borrowed pages on defrag moves
6c3b35aacb96 drm/xe: Add a page defragmentation worker
a305f4d9c782 drm/xe: Add defrag GT stats
002d6bc34781 drm/xe: Add Kconfig.profile options for BO defrag configuration
-:127: WARNING:CONSTANT_COMPARISON: Comparisons should place the constant on the right side of the test
#127: FILE: drivers/gpu/drm/xe/xe_bo.c:1264:
+	BUILD_BUG_ON(XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M &&

-:155: WARNING:CONSTANT_COMPARISON: Comparisons should place the constant on the right side of the test
#155: FILE: drivers/gpu/drm/xe/xe_bo.c:1395:
+	return XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M && !IS_VF_CCS_NEEDED(xe);

total: 0 errors, 2 warnings, 0 checks, 123 lines checked
96e40a7b97d2 drm/xe: Defrag using out-of-lock page preallocation
c078d2ab72bb drm/xe: Add defrag profiling tracepoints
-:134: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#134: FILE: drivers/gpu/drm/xe/xe_trace_bo.h:96:
+	    TP_STRUCT__entry(

-:139: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#139: FILE: drivers/gpu/drm/xe/xe_trace_bo.h:101:
+	    TP_fast_assign(

-:155: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#155: FILE: drivers/gpu/drm/xe/xe_trace_bo.h:117:
+	    TP_STRUCT__entry(

-:167: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#167: FILE: drivers/gpu/drm/xe/xe_trace_bo.h:129:
+	    TP_fast_assign(

total: 0 errors, 0 warnings, 4 checks, 128 lines checked
bc5677002621 drm/xe: Preallocate system BO backing outside the dma-resv lock
d88b9d69d0d6 drm/xe: Add tracepoint for xe_gem_create_ioctl
-:89: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#89: FILE: drivers/gpu/drm/xe/xe_bo.c:4703:
+				  div_u64(ktime_to_ns(ktime_sub(ktime_get(),
+							ioctl_start)), 1000),

-:108: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#108: FILE: drivers/gpu/drm/xe/xe_trace_bo.h:154:
+	    TP_STRUCT__entry(

-:118: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#118: FILE: drivers/gpu/drm/xe/xe_trace_bo.h:164:
+	    TP_fast_assign(

total: 0 errors, 0 warnings, 3 checks, 84 lines checked
4bdc9fe97ae6 drm/xe: Add IOVA-based xe_res_cursor variant
afd3c507f0d9 drm/xe: Don't DMA map tt pages after device unplug
e26ad7831730 drm/xe/display: Flush cleanup work on unregister
9c89cf5ebbee drm/xe: Lock the bo in xe_bo_dma_unmap_pinned()
33c6fa734308 drm/xe: Use IOVA-based DMA mapping for eligible tt BOs
792913663170 drm/xe: Add per-device dependency scheduler for IOVA defrag finalize
-:69: CHECK:BRACES: Blank lines aren't necessary after an open brace '{'
#69: FILE: drivers/gpu/drm/xe/xe_bo.c:1593:
 {
+

total: 0 errors, 0 warnings, 1 checks, 59 lines checked
10644f24ec33 drm/xe: Add packed copy-step IOVA mapping for defrag
473c252c7bce drm/xe: Blit src-natural to dst-packed for defrag-IOVA copies
17fca5cca8f6 drm/xe: Finalize defrag-IOVA moves with post-copy job
e8b0b054dffb drm/xe: Grow the USM batch pool to 2M and map it via a single PDE
aafdd9b66ddb drm/xe: Add bo_defrag debugfs entry
f8632602d266 drm/xe: Make BO defrag tunables configurable via sysfs


