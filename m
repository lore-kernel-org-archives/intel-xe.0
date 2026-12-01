Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7E6606A32F
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LOx564Nz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BD8910E8B9;
	Tue,  1 Dec 2026 04:56:35 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DB7010E7E9
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 04:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796100988;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=l9s4u/w158L5rE/R90VfTQRsX/eto/UX5fDHEHQ431A=;
 b=LOx564NzG67k6M/il2DCqvRkSzv0QGLCvhhNozRrMULyCMOxzqfZP3P0p0ygaN4mn4UeAA
 Matg7HOxCuECG/+vUBU5o1y8fO9IumSUHtk0AnjifvA6nxYMYq6q/b8+R8ekwuq9OJ3n9M
 TAvTQmNwXQHzGY9Z658x5G359SGGT9w=
X-MC-Rep: binary re single
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-425-7hbqto_vO0G0unr5oP6VPA-1; Tue, 1 Dec 2026 04:56:26 +0000
X-MC-Unique: 7hbqto_vO0G0unr5oP6VPA-1
X-Mimecast-MFC-AGG-ID: 7hbqto_vO0G0unr5oP6VPA_1796100985
Received: by mail-lj1-f200.google.com with SMTP id
 38308e7fff4ca-3acd4b46482so8577821fa.2
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 20:56:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796100984; x=1796705784;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=l9s4u/w158L5rE/R90VfTQRsX/eto/UX5fDHEHQ431A=;
 b=sdh+Zi4re1zZdXauINhi9FY0bOHpPKfmhWcA3sJeWf49EHcIAFzCDEvNwb+5yzyFnf
 VYYqCtzONYKrUPrTyyasBayGavjzP5xx+gfHy3fyhbhP0kR4kGkgyqsrxahD0FnD519Z
 BDU9IhqnReRAzGFzuP66WOXg3RDthPgjzi5QXTol1hA0e1K4rRMhu5cEg+uzO0nwoOOv
 LYYegLB1GQwjJiypfXOCglPAwVjsvad+NU8STwAz+zVqAt5nbpelbQdR9y8qFZtthtTV
 L8ACrbe5lvX6tBixFa4DrnbKnbXMrrDQeKjKiAKnb/h2Vxje6k00R2aSs/2gIDgTkzXx
 F+JA==
X-Forwarded-Encrypted: i=1;
 AL+hErHhkt3S3DxaWFxdoFfmPULLJ+IMNLMuEs8/k7BXS+Dedbr2lpWeX1BlaaZmK1jX9F1F4Y8OXabw9w==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/zUjdjKabQE7hqmNOAcuhCTklMgvlTtmbgKJ+29vMCCl25mc/l
 P8EJyTPCspELtKSYh8RaD+Z+usHovhXJnUIOhoUHblQofDb4popwYn+j0av7H0NZBCu8W5ifpAX
 vDpmkElwVtWiEcShnFk/nHbLoXMRxGwGtJc4fymAyppBX3Y9mFbKJkBo0miEVdN2KxK0=
X-Gm-Gg: AZFdTZe3nB898IhsQlNs/u4ZaTZKCt3Lz8EWinSLVB/Jwb6KQ40HLLUHGSsFYh0FmMQ
 IzX9pL5VQEf4rtiiSruUiX2a1vZs1xdWTz4aA1Q1tNwvDL3UnktNQs5Z+0WgEq9otS6mCGA6PnB
 118WBAxoyvA/u8A9M4ClMLYZNNiQKfBT08q8/swi4XdJvodM1InmZZFREaNE1Njg/lCUVuhNwrM
 oiw/Kr79+1Nw2WBGxYMyfZjqByKOdXRIzToiBVdertX0TfolklSkKjRSK/+aWD1M0WPrDVyw7fM
 s1MSQSNieukqnB5oEXiAx8v6cg/dhAvKEGUkCmlEFxrtR8kY/9wel9vmy09XP+/tUcakhxvUbdX
 x3JLwOf1b7CE2KTr3EOLVJbIR1jc8DHfzbqEPPR/4HujH1128xRlMO9cBQlgFj5Di/s+y4g==
X-Received: by 2002:a05:6512:3d27:b0:5bf:c2fa:3261 with SMTP id
 2adb3069b0e04-5c1bc8507bbmr10663493e87.62.1796100984419; 
 Mon, 30 Nov 2026 20:56:24 -0800 (PST)
X-Received: by 2002:a05:6512:3d27:b0:5bf:c2fa:3261 with SMTP id
 2adb3069b0e04-5c1bc8507bbmr10663478e87.62.1796100983889; 
 Mon, 30 Nov 2026 20:56:23 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 20:56:20 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v18 11/14] Documentation/mm/hmm: document migration through
 hmm_range_fault()
Date: Tue,  1 Dec 2026 06:55:28 +0200
Message-ID: <20261201045531.3622535-12-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 35kaQVZnBrPIF_hpSrc8qsbrHpJnuBabP-CI-GGXZ0s_1796100985
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

With this series migrate_vma_setup() collects through the
hmm_range_fault() page table walk, and drivers can collect directly
from hmm_range_fault() for migrate on fault. Update hmm.rst to match:

Describe the two new MIGRATE_VMA_FAULT / MIGRATE_VMA_WRITE flags of
migrate_vma_setup(), what is collected without them, and that a failed
fault aborts the whole range.

Correct the lock_page() wording: collection only trylocks the pages,
and a page that can't be locked is not migrated. Note that
migrate_vma_setup() now uses the hmm_range_fault() walk.

Add a section on driving the migration collection phase directly from
hmm_range_fault() via HMM_PFN_REQ_MIGRATE and migrate_hmm_range_setup():
the range and notifier requirements, how collected entries and holes are
marked, rollback, the mmu_interval_read_retry() duty, best effort
collection (shared pages aren't collected when faulting), the rule not
to hold locks across the call that the driver takes again before
finalizing, and the abort contract.

Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 Documentation/mm/hmm.rst | 123 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 121 insertions(+), 2 deletions(-)

diff --git a/Documentation/mm/hmm.rst b/Documentation/mm/hmm.rst
index fc1b8dc19825..1ba7086ca888 100644
--- a/Documentation/mm/hmm.rst
+++ b/Documentation/mm/hmm.rst
@@ -348,6 +348,33 @@ between device driver specific code and shared common code:
    Currently only anonymous private VMA ranges can be migrated to or from
    system memory and device private memory.
 
+   By default nothing is faulted in: present pages are collected, empty
+   entries of anonymous vmas are collected as holes to be filled with new
+   pages, and pages that are not present (swapped out, or another device's
+   private pages) are skipped. Two additional flags ask migrate_vma_setup()
+   to fault in such pages first:
+
+   * ``MIGRATE_VMA_FAULT`` faults in missing pages with read access.
+   * ``MIGRATE_VMA_WRITE`` faults in missing pages with write access
+     (implies faulting), breaking any sharing first, so the device gets an
+     exclusive writable copy.
+
+   When faulting, pages shared with other processes (e.g. after fork) are
+   only collected once a write fault has given this process its own copy:
+   with ``MIGRATE_VMA_FAULT`` alone they stay in place. Device private pages
+   owned by ``args->pgmap_owner`` are never faulted, so a write fault doesn't
+   unshare them either. The faults are those the CPU would take, so empty
+   anonymous entries get system pages that are then copied, instead of being
+   collected as holes.
+
+   With either flag, a fault that fails aborts the whole range: the partial
+   collection is undone, ``args->src`` is cleared, ``args->cpages`` and
+   ``args->npages`` are zero, and migrate_vma_setup() returns the error
+   (for example ``-EFAULT`` or ``-ENOMEM``). Pages that just can't be
+   collected don't abort the range. The ``MMU_NOTIFY_MIGRATE`` invalidation
+   described below is then ended around each fault and reopened over the
+   rest of the range.
+
    One of the first steps migrate_vma_setup() does is to invalidate other
    device's MMUs with the ``mmu_notifier_invalidate_range_start()`` and
    ``mmu_notifier_invalidate_range_end()`` calls around the page table
@@ -364,11 +391,14 @@ between device driver specific code and shared common code:
    entry results in a valid "zero" PFN stored in the ``args->src`` array.
    This lets the driver allocate device private memory and clear it instead
    of copying a page of zeros. Valid PTE entries to system memory or
-   device private struct pages will be locked with ``lock_page()``, isolated
+   device private struct pages will be locked (only trylocked: a page that
+   can't be locked is not migrated), isolated
    from the LRU (if system memory since device private pages are not on
    the LRU), unmapped from the process, and a special migration PTE is
    inserted in place of the original PTE.
-   migrate_vma_setup() also clears the ``args->dst`` array.
+   migrate_vma_setup() also clears the ``args->dst`` array. It does all of
+   this through the hmm_range_fault() page table walk, see "Migration
+   collection through hmm_range_fault()" below.
 
 3. The device driver allocates destination pages and copies source pages to
    destination pages.
@@ -427,6 +457,95 @@ between device driver specific code and shared common code:
 
    The lock can now be released.
 
+Migration collection through hmm_range_fault()
+==============================================
+
+The collection phase of migration (steps 1 and 2 above) can also be driven by
+hmm_range_fault() directly, sharing its page table walk. This lets a driver
+fault in and collect a range for migration in one walk, which is useful for
+migrate on fault.
+
+To do so, the driver sets ``HMM_PFN_REQ_MIGRATE`` in ``range->default_flags``
+and points ``range->migrate`` at a ``struct migrate_vma`` it has filled in
+(``flags``, ``src``, ``dst``, ``pgmap_owner``; ``src``, ``dst`` and
+``range->hmm_pfns`` have one entry per page of the range). ``range->notifier``
+must be set and ``range->notifier_seq`` must come from
+mmu_interval_read_begin(); hmm_range_fault() fills in ``migrate->vma``,
+``start`` and ``end``. ``migrate->flags`` needs at least one
+``MIGRATE_VMA_SELECT_*`` bit. The range must lie within a single vma, otherwise
+``-ERANGE`` is returned (``-EFAULT`` if it starts in a hole); vmas
+migrate_vma_setup() doesn't handle (not mm backed, hugetlb, DAX, shadow stack)
+get ``-EINVAL``.
+
+The mmap_read_lock() has to be held for the whole migration, since the vma
+must stay stable. hmm_range_fault_unlocked_timeout() can't be used: it fails
+without collecting anything (don't call migrate_hmm_range_setup() after it).
+
+Usually ``HMM_PFN_REQ_FAULT`` (and ``HMM_PFN_REQ_WRITE``) is set as well, so
+missing pages are faulted in before being collected. ``MIGRATE_VMA_FAULT`` and
+``MIGRATE_VMA_WRITE`` in ``migrate->flags`` have no effect here: only
+migrate_vma_setup() reads them.
+
+Migration requests come only from ``range->default_flags``:
+``range->pfn_flags_mask`` must be 0 and ``range->dev_private_owner`` must
+equal ``migrate->pgmap_owner``. ``range->hmm_pfns`` is cleared at the start of
+hmm_range_fault(), so per-pfn input, including ``HMM_PFN_INOUT_FLAGS`` such as
+``HMM_PFN_DMA_MAPPED``, is not preserved across a migrating call.
+
+hmm_range_fault() collects the entries the same way migrate_vma_setup() does,
+taking a folio reference, locking it and installing a migration PTE. Collected
+pages are marked with ``HMM_PFN_VALID | HMM_PFN_MIGRATE`` in
+``range->hmm_pfns``. When a large folio is collected whole, only its first
+entry is marked, with ``HMM_PFN_COMPOUND`` added, and the following entries are
+0, as with ``MIGRATE_PFN_COMPOUND`` in ``migrate->src``. An entry with
+``HMM_PFN_MIGRATE`` but without ``HMM_PFN_VALID`` is a collected hole (empty or
+zero page) that the driver may fill with a new page. If the page tables change
+while locks are dropped, entries collected earlier are rolled back when the
+walk visits them again; entries it doesn't revisit stay collected and are
+released by migrate_vma_pages() and migrate_vma_finalize().
+
+The ``MMU_NOTIFY_MIGRATE`` invalidation covering the collected range is ended
+while hmm_range_fault() faults pages in. As with any hmm_range_fault() use, the
+driver must check mmu_interval_read_retry() under its own lock before mapping
+the destination pages on the device, and abort the migration if it reports a
+change.
+
+Collection is best effort when migrating: a folio that can't be locked is left
+as reported, and if a large folio can't be locked for splitting or can't be
+split, the rest of its pmd range is not walked further (not faulted or
+collected), as migrate_vma_setup() does, even with ``HMM_PFN_REQ_FAULT``.
+Entries under another migration are left 0, since waiting for them while
+holding collected folios could deadlock. For the same reason, when faulting,
+only pages mapped by this process alone are collected: a page shared with other
+processes (after fork, or KSM) is left as reported. A write fault gives this
+process its own copy first, so this only leaves shared pages in place for read
+faults. That is the price of faulting in the same walk. Drivers check
+``HMM_PFN_MIGRATE`` (and ``HMM_PFN_VALID``, see above) per entry.
+
+Faults by other tasks on collected pages wait until the migration is finalized.
+The driver must therefore not hold locks across a migrating hmm_range_fault()
+call that it takes again before migrate_vma_finalize().
+
+After hmm_range_fault() returns, the driver calls::
+
+    void migrate_hmm_range_setup(struct hmm_range *range);
+
+to translate ``range->hmm_pfns`` into ``migrate->src[]`` (``migrate->dst[]`` is
+zeroed), initialize ``migrate->cpages`` and ``migrate->npages``, and unmap the
+collected pages as migrate_vma_setup() does (migrate_vma_unmap()). From here on
+the ``range->migrate`` struct is ready for the rest of the flow (steps 3
+onwards): the driver either completes the migration or aborts it as below,
+and either way calls migrate_vma_pages() and migrate_vma_finalize().
+
+migrate_hmm_range_setup() must be called even when hmm_range_fault() fails,
+since it may have collected part of the range before failing. On any error,
+including ``-EBUSY``, the driver then aborts the partial migration: it skips
+step 3, so ``migrate->dst[]`` stays zeroed, and calls migrate_vma_pages() and
+migrate_vma_finalize(), which restore the original PTEs and release the
+collected folios. A migrating call does not resume a previous attempt, so
+the previous one, completed or aborted, must be finished before calling
+hmm_range_fault() again.
+
 Exclusive access memory
 =======================
 
-- 
2.55.0

