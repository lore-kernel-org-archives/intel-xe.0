Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A59606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 05:34:13 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6ADB10E1F1;
	Thu, 17 Dec 2026 05:34:13 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8588710E053;
 Thu, 17 Dec 2026 05:34:12 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Migrate_on_fault_for_devi?=
 =?utf-8?q?ce_pages_=28rev11=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: mpenttil@redhat.com
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 17 Dec 2026 05:34:12 -0000
Message-ID: <179748565254.17479.13952001450028611487@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261217044208.3464597-1-mpenttil@redhat.com>
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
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

Series: Migrate on fault for device pages (rev11)
URL   : https://patchwork.freedesktop.org/series/165953/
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
commit c7676967427029e0657db2481c72a47aea68b984
Author: Mika Penttilä <mpenttil@redhat.com>
Date:   Thu Dec 17 06:42:08 2026 +0200

    drm/nouveau/svm: add support for migrate on fault
    
    Add a user of HMM_PFN_REQ_MIGRATE: migrate on fault for nouveau, gated
    by the svm_migrate_on_fault module parameter (default off, documented in
    Documentation/gpu/nouveau.rst). When enabled the policy is fully lazy:
    pages are migrated to VRAM on GPU fault, and SVM_BIND no longer migrates
    up front. The parameter is latched per svmm when it is created, so one
    svmm never mixes the two policies.
    
    nouveau_dmem_migrate_fault() faults a page in and collects it for
    migration in a single hmm_range_fault() walk. It reuses the copy channel
    lock, the fence confirmation and the abort handling of the previous
    patches. On abort the source folios and their DMA mappings are kept as
    well, as the engine reads them; the destination VRAM folios kept pin
    their chunk, so unbinding the device then warns and waits. After such a
    failure, or on a dead or stalled copy channel, migrate on fault turns
    itself off, with a one-time warning in the kernel log.
    
    A GPU fault never waits for anything that may wait for the faulting
    work: the VRAM pool is grown by a work item, and the copy channel is
    only tried (a busy one is checked before the walk, so no THP is split
    for nothing); otherwise the page is mapped in place, and stays there
    (migrate on fault is best effort). Ring space for the copies and their
    fence is reserved before queuing. The copy engine may not progress while
    the fault is unreplayed, so a full ring may not drain until then: the
    reservation then times out and migrate on fault turns itself off. A full
    ring is rare; in testing (over 50 OpenCL runs with migrate on fault) it
    never happened. The faulting channel is replayed before waiting on the
    copy, once per migrated page. The replay is global, so warps still
    waiting on pages of the batch fault again: in testing (64 pages), the
    fault buffer got 3.6 times the entries it gets without migrate on fault,
    collapsing into about the same number of handled faults.
    
    An address space with migrate on fault maps system memory with 4 KiB
    GPU pages only, as nvkm ignores an unmap smaller than the GPU mapping.
    When migrate on fault can't help, the fault falls back to
    nouveau_range_fault(), except after a permission error or a fatal
    signal. Pool growth is disabled before the fault worker stops on
    teardown and suspend.
    
    The svmm and the fault's notifier record the walking task, so their own
    MIGRATE invalidations are skipped, and migrate_to_ram() declines a fault
    from that walk. The walk holds the mmap lock throughout, as migration
    needs, and waiting for each copy in the fault worker serializes SVM
    faults. Batching (one replay per fault batch), asynchronous completion,
    faulting in whole THPs (no MIGRATE_VMA_SELECT_COMPOUND: a covering THP
    is split first), growing the pool before it is empty, and a migration
    policy are left for later.
    
    Known pre-existing limits, shared with nouveau_range_fault(): mapping
    over a valid host PTE doesn't release its DMA mapping, and a GPU write
    fault on nouveau's own read-only device private page refaults, as
    hmm_range_fault() doesn't fault the caller's own device private pages.
    
    Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
+ /mt/dim checkpatch e1c284b6333c3073b495f3cfb599cee0d4194359 drm-intel
696d80a955b5 mm/Kconfig: changes for migrate on fault for device pages
738184985715 mm: add helper to convert HMM pfn to migrate pfn
-:196: CHECK:BRACES: Blank lines aren't necessary before a close brace '}'
#196: FILE: mm/migrate_device.c:1629:
+
+}

total: 0 errors, 0 warnings, 1 checks, 155 lines checked
b26224dc28e6 mm/hmm: preparations for HMM to participate in migration
2ad627be851d mm/hmm: do the plumbing for HMM to participate in migration
-:64: CHECK:UNCOMMENTED_DEFINITION: spinlock_t definition without comment
#64: FILE: mm/hmm.c:54:
+	spinlock_t			*ptl;

-:72: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'hmm_vma_walk' - possible side-effects?
#72: FILE: mm/hmm.c:76:
+#define HMM_ASSERT_UNLOCKED(hmm_vma_walk)			\
+	WARN_ON_ONCE((hmm_vma_walk)->ptelocked ||		\
+		     (hmm_vma_walk)->pmdlocked)

-:240: CHECK:BRACES: braces {} should be used on all arms of this statement
#240: FILE: mm/hmm.c:483:
+		if (softleaf_is_device_private(entry)) {
[...]
 		else
[...]

total: 0 errors, 0 warnings, 3 checks, 464 lines checked
b8f1afe30a2e mm/hmm: implement rollback for device page migration in HMM pagewalk
977c120b8de8 mm/hmm: migrate collection in HMM pagewalk - pte level
4a6ac3649bf4 mm/hmm: migrate collection in HMM pagewalk - pmd level
aa9aa2215f1c mm/hmm: add lazy MMU mode support for migration in HMM pagewalk
293f8e29d245 mm: enable device page migration from HMM pagewalk
3c66c9974e3f lib/test_hmm: don't invalidate the page past the end of the range
7d5e45991059 lib/test_hmm: skip only a dmirror's own MIGRATE invalidations
21500fe6a1fe selftests/mm: hmm-tests: read through a second mirror after fault back
8a76fe6052e8 lib/test_hmm: add a new testcase for the migrate on fault
-:473: CHECK:LINE_SPACING: Please don't use multiple blank lines
#473: FILE: tools/testing/selftests/mm/hmm-tests.c:947:
 
+

total: 0 errors, 0 warnings, 1 checks, 640 lines checked
c1a7c2ca7c65 Documentation/mm/hmm: document migration through hmm_range_fault()
5e1c5c534820 drm/nouveau: serialize the copy channel users
-:161: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#161: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:797:
+		if (nouveau_dmem_copy(drm, folio_nr_pages(page_folio(spage)),
 			NOUVEAU_APER_VRAM, paddr, NOUVEAU_APER_HOST,

-:168: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#168: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:803:
+		if (nouveau_dmem_clear(drm, page_size(dpage),
 			NOUVEAU_APER_VRAM, paddr))

total: 0 errors, 0 warnings, 2 checks, 168 lines checked
790167458e86 drm/nouveau/nvif: keep the pushbuffer clamped on a GPFIFO wait timeout
c6f7921d1856 drm/nouveau/dmem: commit migrate_to_ram() only after the copy is confirmed
-:134: CHECK:LINE_SPACING: Please don't use multiple blank lines
#134: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:244:
+
+

total: 0 errors, 0 warnings, 1 checks, 242 lines checked
04c9cb477fff drm/nouveau/svm: skip only the migrating svmm's own MIGRATE invalidations
-:94: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#94: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:955:
+		args->dst[i] = nouveau_dmem_migrate_copy_one(drm, args->src[i],
+				dma_info + nr_dma, pfns + i);

total: 0 errors, 0 warnings, 1 checks, 122 lines checked
c76769674270 drm/nouveau/svm: add support for migrate on fault
-:107: CHECK:UNCOMMENTED_DEFINITION: struct mutex definition without comment
#107: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:98:
+	struct mutex grow_lock;

-:351: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#351: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:1066:
+		if ((fault ? drm->dmem->migrate.copy_func : nouveau_dmem_copy)(

-:360: CHECK:OPEN_ENDED_LINE: Lines should not end with a '('
#360: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:1073:
+		if ((fault ? drm->dmem->migrate.clear_func : nouveau_dmem_clear)(

-:391: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#391: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:1099:
+nouveau_dmem_migrate_alloc_and_copy(struct nouveau_drm *drm,
+		struct migrate_vma *args,

-:406: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#406: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:1111:
+		args->dst[i] = nouveau_dmem_migrate_copy_one(drm, args->vma,
+				args->src[i], dma_info + nr_dma, pfns + i,

-:421: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#421: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:1132:
+static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
+		struct nouveau_svmm *svmm, struct migrate_vma *args,

-:640: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#640: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:1350:
+			n = nouveau_dmem_migrate_alloc_and_copy(drm, &migrate,
+					dma_info, pfns, &nr_dma, &order, true);

-:757: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#757: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:1467:
+				pfns[0] = nouveau_dmem_hmm_pfn_to_map(hmm_pfn0,
+						start, &map_addr, &page_shift,

-:817: WARNING:FUNCTION_ARGUMENTS: function definition argument 'struct nouveau_drm *' should also have an identifier name
#817: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.h:37:
+void nouveau_dmem_stop_grow(struct nouveau_drm *, bool final);

-:818: WARNING:FUNCTION_ARGUMENTS: function definition argument 'struct nouveau_drm *' should also have an identifier name
#818: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.h:38:
+void nouveau_dmem_start_grow(struct nouveau_drm *);

total: 0 errors, 2 warnings, 8 checks, 1136 lines checked


