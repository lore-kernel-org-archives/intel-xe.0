Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8117B606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 23:58:16 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44AA310EA88;
	Tue,  1 Dec 2026 23:58:16 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69DBF10E473;
 Tue,  1 Dec 2026 23:58:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/ttm=2C_drm/xe=3A_Avoi?=
 =?utf-8?q?d_foreground_high-order_reclaim_and_defragment_sub-optimally_back?=
 =?utf-8?q?ed_BOs?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Matthew Brost" <matthew.brost@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 01 Dec 2026 23:58:14 -0000
Message-ID: <179616949442.21954.6329649058079600105@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261201234915.3305331-1-matthew.brost@intel.com>
In-Reply-To: <20261201234915.3305331-1-matthew.brost@intel.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: drm/ttm, drm/xe: Avoid foreground high-order reclaim and defragment sub-optimally backed BOs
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
commit c29bf668244e886100419d8ec17f49df93df839d
Author: Matthew Brost <matthew.brost@intel.com>
Date:   Tue Dec 1 15:49:15 2026 -0800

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
    Assisted-by: LLM
    Signed-off-by: Matthew Brost <matthew.brost@intel.com>
    Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
+ /mt/dim checkpatch 0d10a311349e0383a0abf441c749733f26a17041 drm-intel
862fed4847d3 drm/ttm/pool: Allow backing off reclaim at the beneficial order
-:39: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#39: 
Assisted-by: LLM

-:39: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#39: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 45 lines checked
2be041eac1e1 drm/ttm/pool: Add ttm_pool_page_order_nodma() helper
-:41: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#41: 
Assisted-by: LLM

-:41: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#41: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 45 lines checked
dba9e9c37373 drm/ttm: Record sub-optimal page order allocations in ttm_tt
-:37: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#37: 
Assisted-by: LLM

-:37: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#37: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 80 lines checked
68424c82f229 drm/ttm: Introduce ttm_pool_alloc_iter for __ttm_pool_alloc()
-:38: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#38: 
Assisted-by: LLM

-:38: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#38: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 188 lines checked
a2bb981c005b drm/ttm: Support defragmentation moves
-:63: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#63: 
Assisted-by: LLM

-:63: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#63: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 223 lines checked
14293ff97c7d drm/ttm: Add fault injection for beneficial-order allocation failures
-:40: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#40: 
Assisted-by: LLM

-:40: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#40: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 89 lines checked
894fab8aa8ef drm/ttm: Harvest beneficial-order pages on defragmentation moves
-:69: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#69: 
Assisted-by: LLM

-:69: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#69: 
Assisted-by: LLM

-:315: WARNING:PREFER_FALLTHROUGH: Prefer 'fallthrough;' over fallthrough comment
#315: FILE: drivers/gpu/drm/ttm/ttm_pool.c:990:
+ * fall through to a fresh allocation, or a negative errno.

total: 1 errors, 2 warnings, 0 checks, 467 lines checked
83cadeff1a8a drm/ttm: Bound page (re)allocation per defragmentation move
-:51: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#51: 
Assisted-by: LLM

-:51: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#51: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 200 lines checked
1527e97c52ec drm/ttm: Preallocate beneficial-order defrag pages outside the lock
-:39: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#39: 
 - skip p->count check in ttm_pool_iter_defrag_exhausted (Sashiko, Niranjana)

-:55: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#55: 
Assisted-by: LLM

-:55: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#55: 
Assisted-by: LLM

-:359: WARNING:PREFER_FALLTHROUGH: Prefer 'fallthrough;' over fallthrough comment
#359: FILE: drivers/gpu/drm/ttm/ttm_pool.c:1294:
+	 * reclaim/compaction). Falls through once the bag is empty.

total: 1 errors, 3 warnings, 0 checks, 453 lines checked
036f2811f42d drm/ttm: Add full out-of-lock preallocation for ttm_pool_alloc()
-:75: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#75: 
Assisted-by: LLM

-:75: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#75: 
Assisted-by: LLM

-:316: WARNING:PREFER_FALLTHROUGH: Prefer 'fallthrough;' over fallthrough comment
#316: FILE: drivers/gpu/drm/ttm/ttm_pool.c:1471:
+	 * taking its order from the page. Falls through to in-line allocation

total: 1 errors, 2 warnings, 0 checks, 345 lines checked
8fd3d526aa27 drm/gpusvm: Add a DMA-mapping accounting callback
-:35: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#35: 
Assisted-by: LLM

-:35: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#35: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 100 lines checked
b46fa78d61e5 drm/xe: Add debugfs stats for DMA-mapped pages per order
-:54: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#54: 
Assisted-by: LLM

-:54: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#54: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 319 lines checked
ce5f5b59f3f6 drm/xe: Flush L2 asynchronously in xe_bo_trigger_rebind()
-:37: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#37: 
Assisted-by: GitHub_Copilot:claude-opus-4.8

-:37: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'GitHub_Copilot:claude-opus-4.8'
#37: 
Assisted-by: GitHub_Copilot:claude-opus-4.8

total: 1 errors, 1 warnings, 0 checks, 173 lines checked
b62f07d6aaf8 drm/xe: Track BOs backed at a sub-optimal page order
-:49: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#49: 
Assisted-by: LLM

-:49: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#49: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 259 lines checked
5e1c0b1c7074 drm/xe: Add xe_migrate_copy_defrag() for on-GPU defrag copies
-:54: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#54: 
Assisted-by: LLM

-:54: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#54: 
Assisted-by: LLM

-:65: CHECK:LINE_SPACING: Please use a blank line after function/struct/union/enum declarations
#65: FILE: drivers/gpu/drm/xe/xe_migrate.c:1295:
 }
+/**

total: 1 errors, 1 warnings, 1 checks, 233 lines checked
24da7ced1285 drm/xe: Handle defrag moves in xe_bo_move()
-:38: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#38: 
Assisted-by: LLM

-:38: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#38: 
Assisted-by: LLM

-:72: WARNING:PREFER_FALLTHROUGH: Prefer 'fallthrough;' over fallthrough comment
#72: FILE: drivers/gpu/drm/xe/xe_bo.c:1395:
+	 * For a defrag move the old and new tt differ, so fallthrough to the

total: 1 errors, 2 warnings, 0 checks, 45 lines checked
8d7fa25c36f1 drm/xe: Skip self-copies for borrowed pages on defrag moves
-:57: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#57: 
Assisted-by: LLM

-:57: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#57: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 310 lines checked
b0d2635239fc drm/xe: Add a page defragmentation worker
-:62: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#62: 
Assisted-by: LLM

-:62: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#62: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 461 lines checked
2a782f553b26 drm/xe: Add defrag GT stats
-:33: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#33: 
Assisted-by: LLM

-:33: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#33: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 77 lines checked
5979e2834dc1 drm/xe: Add Kconfig.profile options for BO defrag configuration
-:45: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#45: 
Assisted-by: LLM

-:45: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#45: 
Assisted-by: LLM

-:128: WARNING:CONSTANT_COMPARISON: Comparisons should place the constant on the right side of the test
#128: FILE: drivers/gpu/drm/xe/xe_bo.c:1282:
+	BUILD_BUG_ON(XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M &&

-:156: WARNING:CONSTANT_COMPARISON: Comparisons should place the constant on the right side of the test
#156: FILE: drivers/gpu/drm/xe/xe_bo.c:1356:
+	return XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M && !IS_VF_CCS_READY(xe);

total: 1 errors, 3 warnings, 0 checks, 123 lines checked
83cf4c83c1be drm/xe: Defrag using out-of-lock page preallocation
-:39: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#39: 
Assisted-by: LLM

-:39: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#39: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 73 lines checked
43dc75be4b52 drm/xe: Add defrag profiling tracepoints
-:40: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#40: 
Assisted-by: LLM

-:40: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#40: 
Assisted-by: LLM

-:135: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#135: FILE: drivers/gpu/drm/xe/xe_trace_bo.h:96:
+	    TP_STRUCT__entry(

-:140: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#140: FILE: drivers/gpu/drm/xe/xe_trace_bo.h:101:
+	    TP_fast_assign(

-:156: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#156: FILE: drivers/gpu/drm/xe/xe_trace_bo.h:117:
+	    TP_STRUCT__entry(

-:168: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#168: FILE: drivers/gpu/drm/xe/xe_trace_bo.h:129:
+	    TP_fast_assign(

total: 1 errors, 1 warnings, 4 checks, 132 lines checked
0900dc909323 drm/xe: Preallocate system BO backing outside the dma-resv lock
-:65: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#65: 
Assisted-by: LLM

-:65: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#65: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 415 lines checked
239202f83c5d drm/xe: Add tracepoint for xe_gem_create_ioctl
-:36: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#36: 
Assisted-by: LLM

-:36: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#36: 
Assisted-by: LLM

-:89: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#89: FILE: drivers/gpu/drm/xe/xe_bo.c:4643:
+				  div_u64(ktime_to_ns(ktime_sub(ktime_get(),
+							ioctl_start)), 1000),

-:108: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#108: FILE: drivers/gpu/drm/xe/xe_trace_bo.h:154:
+	    TP_STRUCT__entry(

-:118: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#118: FILE: drivers/gpu/drm/xe/xe_trace_bo.h:164:
+	    TP_fast_assign(

total: 1 errors, 1 warnings, 3 checks, 84 lines checked
516f23644883 drm/xe: Add IOVA-based xe_res_cursor variant
-:37: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#37: 
Assisted-by: LLM

-:37: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#37: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 100 lines checked
bb200bad9072 drm/xe: Use IOVA-based DMA mapping for eligible tt BOs
-:52: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#52: 
Assisted-by: LLM

-:52: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#52: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 528 lines checked
a32f12f3e76f drm/xe: Add per-device dependency scheduler for IOVA defrag finalize
-:39: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#39: 
Assisted-by: LLM

-:39: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#39: 
Assisted-by: LLM

-:69: CHECK:BRACES: Blank lines aren't necessary after an open brace '{'
#69: FILE: drivers/gpu/drm/xe/xe_bo.c:1601:
 {
+

total: 1 errors, 1 warnings, 1 checks, 59 lines checked
ca3f72163b14 drm/xe: Add packed copy-step IOVA mapping for defrag
-:34: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#34: 
Assisted-by: LLM

-:34: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#34: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 389 lines checked
88b1f8f7d671 drm/xe: Blit src-natural to dst-packed for defrag-IOVA copies
-:56: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#56: 
Assisted-by: LLM

-:56: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#56: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 452 lines checked
fc36d6271e90 drm/xe: Finalize defrag-IOVA moves with post-copy job
-:44: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#44: 
Assisted-by: LLM

-:44: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#44: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 450 lines checked
15c4f00651bd drm/xe: Grow the USM batch pool to 2M and map it via a single PDE
-:29: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#29: 
Assisted-by: LLM

-:29: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#29: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 60 lines checked
2db90976d45d drm/xe: Add bo_defrag debugfs entry
-:31: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#31: 
Assisted-by: LLM

-:31: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#31: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 130 lines checked
c29bf668244e drm/xe: Make BO defrag tunables configurable via sysfs
-:28: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#28: 
Assisted-by: LLM

-:28: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#28: 
Assisted-by: LLM

-:30: WARNING:BAD_SIGN_OFF: Non-standard signature: Co-authored-by:
#30: 
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>

total: 1 errors, 2 warnings, 0 checks, 473 lines checked


