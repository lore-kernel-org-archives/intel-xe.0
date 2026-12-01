Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A79606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 05:03:22 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E1DB10E7C7;
	Tue,  1 Dec 2026 05:03:22 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43CC610E6AD;
 Tue,  1 Dec 2026 05:03:21 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Migrate_on_fault_for_devi?=
 =?utf-8?q?ce_pages_=28rev10=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: mpenttil@redhat.com
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 01 Dec 2026 05:03:21 -0000
Message-ID: <179610140127.15334.12675347002604419988@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261201045531.3622535-1-mpenttil@redhat.com>
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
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

Series: Migrate on fault for device pages (rev10)
URL   : https://patchwork.freedesktop.org/series/165953/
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
commit 810d0dd82c73704e54edc868593dfb2a91edff81
Author: Mika Penttilä <mpenttil@redhat.com>
Date:   Tue Dec 1 06:55:31 2026 +0200

    drm/nouveau/svm: add support for migrate on fault
    
    Add a direct user for the new HMM_PFN_REQ_MIGRATE flag and
    implement migrate on fault for nouveau driver. It is gated
    by the svm_migrate_on_fault module parameter, default off.
    When enabled, the policy is fully lazy: pages are migrated to
    VRAM on GPU fault, and SVM_BIND no longer migrates the bound
    range up front.
    
    Added nouveau_dmem_migrate_fault() that faults a range in and
    does migrate collecting in a single hmm_range_fault() walk.
    
    It uses the copy channel lock, the fence poll and the abort handling
    added by the previous two patches.
    
    The migrate on fault path faults a single page and doesn't use
    MIGRATE_VMA_SELECT_COMPOUND, so a THP covering it is split first and
    stays split if the migration fails. Faulting in whole THPs is left for
    later.
    
    As an optimization, a migration policy - deciding which faulting
    ranges are worth migrating to VRAM and which are better left
    mirrored in system memory - would be useful. This patch
    establishes the migrate-on-fault mechanism as a basis for later
    refinement.
    
    A GPU write fault on a read-only device private page owned by nouveau
    is mapped read-only and refaults, because hmm_range_fault() reports the
    caller's own device private pages without faulting them. This is
    pre-existing (nouveau_range_fault() behaves the same) and needs a fix
    in hmm_range_fault().
    
    Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
+ /mt/dim checkpatch 97aca5859161fed6c75c5838e43ccc45ae7cc3d5 drm-intel
72ce0e44ff4a mm/Kconfig: changes for migrate on fault for device pages
cb202139ca16 mm: add helper to convert HMM pfn to migrate pfn
-:179: CHECK:BRACES: Blank lines aren't necessary before a close brace '}'
#179: FILE: mm/migrate_device.c:1623:
+
+}

total: 0 errors, 0 warnings, 1 checks, 138 lines checked
f4a89a78a807 mm/hmm: preparations for HMM to participate in migration
98b1d5e956a8 mm/hmm: do the plumbing for HMM to participate in migration
-:65: CHECK:UNCOMMENTED_DEFINITION: spinlock_t definition without comment
#65: FILE: mm/hmm.c:54:
+	spinlock_t			*ptl;

-:73: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'hmm_vma_walk' - possible side-effects?
#73: FILE: mm/hmm.c:76:
+#define HMM_ASSERT_UNLOCKED(hmm_vma_walk)			\
+	WARN_ON_ONCE((hmm_vma_walk)->ptelocked ||		\
+		     (hmm_vma_walk)->pmdlocked)

-:104: CHECK:SPACING: spaces preferred around that '-' (ctx:VxV)
#104: FILE: mm/hmm.c:112:
+		end-addr == HPAGE_PMD_SIZE) {
 		   ^

-:221: CHECK:BRACES: braces {} should be used on all arms of this statement
#221: FILE: mm/hmm.c:464:
+		if (softleaf_is_device_private(entry)) {
[...]
 		else
[...]

-:325: CHECK:BRACES: braces {} should be used on all arms of this statement
#325: FILE: mm/hmm.c:633:
+	if (minfo) {
[...]
+	} else
[...]

-:329: CHECK:BRACES: Unbalanced braces around else statement
#329: FILE: mm/hmm.c:637:
+	} else

total: 0 errors, 0 warnings, 6 checks, 455 lines checked
af929913da5d mm/hmm: implement rollback for device page migration in HMM pagewalk
04ef9f56b80f mm/hmm: migrate collection in HMM pagewalk - pte level
91e52c240f78 mm/hmm: migrate collection in HMM pagewalk - pmd level
71ae4bd26711 mm/hmm: add lazy MMU mode support for migration in HMM pagewalk
ce772fbef63a mm: enable device page migration from HMM pagewalk
8c936dade656 lib/test_hmm: add a new testcase for the migrate on fault
-:395: CHECK:LINE_SPACING: Please don't use multiple blank lines
#395: FILE: tools/testing/selftests/mm/hmm-tests.c:947:
 
+

total: 0 errors, 0 warnings, 1 checks, 390 lines checked
dde155435c9d Documentation/mm/hmm: document migration through hmm_range_fault()
69153ab7d5fc drm/nouveau/dmem: serialize the copy channel users
-:162: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#162: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:829:
+		if (nouveau_dmem_copy(drm, folio_nr_pages(page_folio(spage)),
 			NOUVEAU_APER_VRAM, paddr, NOUVEAU_APER_HOST,

-:169: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#169: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:835:
+		if (nouveau_dmem_clear(drm, page_size(dpage),
 			NOUVEAU_APER_VRAM, paddr))

total: 0 errors, 0 warnings, 2 checks, 140 lines checked
a6ad2857e718 drm/nouveau/dmem: commit migrate_to_ram() only after the copy is confirmed
810d0dd82c73 drm/nouveau/svm: add support for migrate on fault
-:69: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#69: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:952:
+nouveau_dmem_migrate_alloc_and_copy(struct nouveau_drm *drm,
 		struct nouveau_svmm *svmm, struct migrate_vma *args,

-:88: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#88: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:983:
+static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
+		struct nouveau_svmm *svmm, struct migrate_vma *args,

-:303: CHECK:PARENTHESIS_ALIGNMENT: Alignment should match open parenthesis
#303: FILE: drivers/gpu/drm/nouveau/nouveau_dmem.c:1203:
+				pfns[0] = nouveau_dmem_hmm_pfn_to_map(hmm_pfn0,
+						start, &map_addr, &page_shift);

total: 0 errors, 0 warnings, 3 checks, 601 lines checked


