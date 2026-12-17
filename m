Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815CD606A320
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EFbhXQW9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4845010ED5D;
	Thu, 17 Dec 2026 04:43:44 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E57010FB76
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 04:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482616;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=g6DsabmFyHwGGteMbXSI7vdeT9jWju8gmGL0wF/90bw=;
 b=EFbhXQW9DltWk9c7yIP7y5kjuyeKh+QCcx7lXYFwtcHoo2I9OKKFzqCiSvdqIUndZPn485
 VZmDzW2NNzt8BEyVJC04LHKZkoTiHePad5HjuNMxffaX6CASROa/fHSn9aeosksit6Gz50
 LXLDqWsbItdAjFevLMb8FIqYx/NBYkM=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-266-6XyhbITvNA-Z8xCGws1_Dg-1; Thu, 17 Dec 2026 04:43:34 +0000
X-MC-Unique: 6XyhbITvNA-Z8xCGws1_Dg-1
X-Mimecast-MFC-AGG-ID: 6XyhbITvNA-Z8xCGws1_Dg_1797482613
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-5c31c624c20so93446e87.2
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 20:43:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482613; x=1798087413;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g6DsabmFyHwGGteMbXSI7vdeT9jWju8gmGL0wF/90bw=;
 b=qG7b7br1Sa1aHQSjB98q3EkO1BFqVmKictZc7EKbi1/ETFDW+CE/cNsPW003aIlXXf
 scDmvw5Nt9nu5YKrLqo0gE/kwFrHa06hCkBmTPYqjz28CfqGxwdL0vklP8cdbjq7+ozS
 CC+HTpQ3oq9fAt6xfc9hP2O2YtnJYlGWHK85qTju2OKn9wtA2qSKslMwPLbP8haQE7JB
 pc0FXdTjEsgqaQc/keHCmJYHWvofGyjEgo/vDfXwyyuhgPlhz9a+wwdiiEA1Ns3qomRY
 g+UK00rmMogrrK0HM+2ygtUGwSqW468IZ5fZBs7W0p3ME2UBVgebL48VfmUhTtpjKWmH
 zzWg==
X-Forwarded-Encrypted: i=1;
 AL+hErEDdQ8KHm6VeF0mk96k3Y+LYwhDnOYBW6RCfIOspzkW40gcpQjJElw1rQxspt/1Xq1qT66JGTerBA==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH1KNajsYcM7kzGateWVZ4clY/AVUNAv7Zsa+vhUwR0uLD9q6s5
 YbGHntVrdBj17Wc3raYLF6Dn4SUoRmNAPrVOX/4aXvn2sNrM8I6x072McNLIp7VE+tTgxOy+s7X
 M2Nwq1PzJr7EvC61NvYTbZPtphgRbqx63L8d4GrC/va1YJevxwXpFXug24aAd5tMdahA=
X-Gm-Gg: AZFdTZetNAFFXxu0stLpmnuu18x6lxFLsaljv3yHoDaNzpbV3wkFyfK4ecDA2P2AzM+
 fmMrWOzqHBAnnCyPvfGtuScEuTYbZPIO6jzIcU6zxKlMKMnGa8UluuTbV0dHWazZHMMcoatSUwa
 DuuY1GTpDA5/9z6EOdkXH6g9RfSl0F91VUXyKDpvsHtrv+9I5wXNWSzqrFdq+fk549xAP8U95Oo
 qaqnRqoExZARuROsfcFozE70HENPZ4omC260nUyUjsQSbqlzOv5bsccAQ28W96nrrKKU6T8GvbP
 dKfdY/K6GmNgwVYrE4ZSFtF0qEUpXIejIu3Gdvdl03bnrknci9YInqX7fl35SHShBkpqK9Uso5f
 5ME2nVtwUfSsdTieW6CojaXwSOy6JQe74hFmjdymyuQ3bKqPLqthMcXct/QxrEEpL+4BbpYV0cd
 V9w4cU
X-Received: by 2002:a05:6512:b97:b0:5c3:a441:2ebc with SMTP id
 2adb3069b0e04-5c55ac8495dmr169174e87.25.1797482613313; 
 Wed, 16 Dec 2026 20:43:33 -0800 (PST)
X-Received: by 2002:a05:6512:b97:b0:5c3:a441:2ebc with SMTP id
 2adb3069b0e04-5c55ac8495dmr169150e87.25.1797482612788; 
 Wed, 16 Dec 2026 20:43:32 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:43:31 -0800 (PST)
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
Subject: [PATCH v19 18/19] drm/nouveau/svm: skip only the migrating svmm's own
 MIGRATE invalidations
Date: Thu, 17 Dec 2026 06:42:07 +0200
Message-ID: <20261217044208.3464597-19-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tqMQ6Ix4AUr386CX775S_PLZHWfke9WDosAmZoyGO9U_1797482613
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Every svmm of a device skips MMU_NOTIFY_MIGRATE invalidations owned by
the device, since the migrating svmm updates its GPU page table itself.
But a process that opens the device twice has two svmms on one mm, and
the one not running the migration keeps its GPU mapping of the source
page, which is freed once the page is migrated. The same goes for every
svmm when a CPU fault migrates a device private page back.

Record the task running a migration (bind, per chunk) in the svmm, and
skip only the invalidations of that migration. Every other svmm, and
every svmm for a CPU fault back, now invalidates, so migrate_to_ram() no
longer invalidates the owning svmm itself, and the svmm stored in a VRAM
page's zone_device_data for it, which went stale once the svmm was
freed, is no longer stored, nor copied to the tails on a split. No
migration holds svmm->mutex across its invalidation, so invalidating
more can't deadlock, and a concurrent migration of the same svmm
overwriting the record only costs extra invalidations; each task clears
only its own record.

Fixes: f8477ce6b592 ("nouveau/svm: use the new migration invalidation")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_dmem.c | 21 ++++++++++-----------
 drivers/gpu/drm/nouveau/nouveau_svm.c  | 12 ++++++++----
 drivers/gpu/drm/nouveau/nouveau_svm.h  |  7 ++++++-
 3 files changed, 24 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index 218e016475f0..2b92f9f89663 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -283,7 +283,6 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 	struct nouveau_drm *drm = page_to_drm(vmf->page);
 	struct nouveau_dmem *dmem = drm->dmem;
 	struct nouveau_fence *fence = NULL;
-	struct nouveau_svmm *svmm;
 	struct page *dpage;
 	vm_fault_t ret = 0;
 	int err, fret = 0;
@@ -367,9 +366,7 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 		args.dst[0] |= MIGRATE_PFN_COMPOUND;
 	dfolio = page_folio(dpage);
 
-	svmm = folio_zone_device_data(sfolio);
-	mutex_lock(&svmm->mutex);
-	nouveau_svmm_invalidate(svmm, args.start, args.end);
+	/* migrate_vma_setup()'s MIGRATE invalidation unmapped it from the GPU */
 	err = nouveau_dmem_map_folio(drm, dfolio, &dma_info);
 	if (!err) {
 		/* Held across copy and fence: nothing is pushed in between */
@@ -383,7 +380,6 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 				       dma_info.size, DMA_BIDIRECTIONAL);
 		}
 	}
-	mutex_unlock(&svmm->mutex);
 	if (err) {
 		kfree(fence);	/* not emitted */
 		/*
@@ -433,7 +429,6 @@ static void nouveau_dmem_folio_split(struct folio *head, struct folio *tail)
 		return;
 	tail->pgmap = head->pgmap;
 	tail->mapping = head->mapping;
-	folio_set_zone_device_data(tail, folio_zone_device_data(head));
 
 	/*
 	 * The split hands out a new independently-freeable folio that will
@@ -891,7 +886,7 @@ nouveau_dmem_init(struct nouveau_drm *drm)
 }
 
 static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
-		struct nouveau_svmm *svmm, unsigned long src,
+		unsigned long src,
 		struct nouveau_dmem_dma_info *dma_info, u64 *pfn)
 {
 	struct device *dev = drm->dev->dev;
@@ -927,7 +922,6 @@ static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
 			goto out_free_page;
 	}
 
-	dpage->zone_device_data = svmm;
 	*pfn = NVIF_VMM_PFNMAP_V0_V | NVIF_VMM_PFNMAP_V0_VRAM |
 		((paddr >> PAGE_SHIFT) << NVIF_VMM_PFNMAP_V0_ADDR_SHIFT);
 	if (src & MIGRATE_PFN_WRITE)
@@ -957,8 +951,8 @@ static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
 	for (i = 0; addr < args->end; ) {
 		struct folio *folio;
 
-		args->dst[i] = nouveau_dmem_migrate_copy_one(drm, svmm,
-				args->src[i], dma_info + nr_dma, pfns + i);
+		args->dst[i] = nouveau_dmem_migrate_copy_one(drm, args->src[i],
+				dma_info + nr_dma, pfns + i);
 		if (!args->dst[i]) {
 			i++;
 			addr += PAGE_SIZE;
@@ -1035,15 +1029,20 @@ nouveau_dmem_migrate_vma(struct nouveau_drm *drm,
 		else
 			args.end = args.start + (max << PAGE_SHIFT);
 
+		/* Again per chunk: a concurrent bind may have cleared it */
+		WRITE_ONCE(svmm->migrating, current);
 		ret = migrate_vma_setup(&args);
-		if (ret)
+		if (ret) {
+			cmpxchg(&svmm->migrating, current, NULL);
 			goto out_free_pfns;
+		}
 
 		if (args.cpages)
 			nouveau_dmem_migrate_chunk(drm, svmm, &args, dma_info,
 						   pfns);
 		args.start = args.end;
 	}
+	cmpxchg(&svmm->migrating, current, NULL);
 
 	ret = 0;
 out_free_pfns:
diff --git a/drivers/gpu/drm/nouveau/nouveau_svm.c b/drivers/gpu/drm/nouveau/nouveau_svm.c
index c519c28164fa..870574847ecc 100644
--- a/drivers/gpu/drm/nouveau/nouveau_svm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_svm.c
@@ -236,7 +236,7 @@ nouveau_svmm_join(struct nouveau_svmm *svmm, u64 inst)
 }
 
 /* Invalidate SVMM address-range on GPU. */
-void
+static void
 nouveau_svmm_invalidate(struct nouveau_svmm *svmm, u64 start, u64 limit)
 {
 	if (limit > start) {
@@ -267,11 +267,15 @@ nouveau_svmm_invalidate_range_start(struct mmu_notifier *mn,
 		goto out;
 
 	/*
-	 * Ignore invalidation callbacks for device private pages since
-	 * the invalidation is handled as part of the migration process.
+	 * Ignore the invalidation of a migration this svmm is running itself:
+	 * its GPU page table is updated as part of that migration. Every other
+	 * svmm of the device, and every migration this svmm isn't running
+	 * (another svmm's, a CPU fault back), still invalidates, so no GPU
+	 * page table keeps a page that is migrated away and freed.
 	 */
 	if (update->event == MMU_NOTIFY_MIGRATE &&
-	    update->owner == svmm->vmm->cli->drm->dev)
+	    update->owner == svmm->vmm->cli->drm->dev &&
+	    READ_ONCE(svmm->migrating) == current)
 		goto out;
 
 	if (limit > svmm->unmanaged.start && start < svmm->unmanaged.limit) {
diff --git a/drivers/gpu/drm/nouveau/nouveau_svm.h b/drivers/gpu/drm/nouveau/nouveau_svm.h
index 3fd78662f17e..b44ab068be36 100644
--- a/drivers/gpu/drm/nouveau/nouveau_svm.h
+++ b/drivers/gpu/drm/nouveau/nouveau_svm.h
@@ -15,6 +15,12 @@ struct nouveau_svmm {
 	} unmanaged;
 
 	struct mutex mutex;
+	/*
+	 * Task running a migration for this svmm, see invalidate_range_start.
+	 * Cleared with cmpxchg(): only by the task that set it. Overwritten
+	 * by a concurrent migration, it only costs extra invalidations.
+	 */
+	struct task_struct *migrating;
 };
 
 #if IS_ENABLED(CONFIG_DRM_NOUVEAU_SVM)
@@ -29,7 +35,6 @@ int nouveau_svmm_join(struct nouveau_svmm *, u64 inst);
 void nouveau_svmm_part(struct nouveau_svmm *, u64 inst);
 int nouveau_svmm_bind(struct drm_device *, void *, struct drm_file *);
 
-void nouveau_svmm_invalidate(struct nouveau_svmm *svmm, u64 start, u64 limit);
 u64 *nouveau_pfns_alloc(unsigned long npages);
 void nouveau_pfns_free(u64 *pfns);
 void nouveau_pfns_map(struct nouveau_svmm *svmm, struct mm_struct *mm,
-- 
2.55.0

