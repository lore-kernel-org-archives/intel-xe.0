Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECA3606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SIACtzPY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 010B610E913;
	Tue,  1 Dec 2026 04:56:38 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D313B10E8BA
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 04:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796100990;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NJ2/Cu5GCvUZgPHrvRiDUgRSF2HPXptkSiqEP7Q/uN8=;
 b=SIACtzPYEdPi1L8DvEAD8Hj38kn7qBkuzCmRZBdDW8Yekt3K9hf9bQYnHGLmQsMvM9XAcc
 uncz8sM4C7EUAex8DaD13BqmtveegEp0X3VBAtoLi0jIZZn1TGpQYpEdj+HCGMlHXUmQdQ
 gNLqingxnwbECGFjWyTnt866HcYFFLw=
X-MC-Rep: binary re single
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-463-gjlBi-BNOFKPBNQB8YI1uw-1; Tue, 1 Dec 2026 04:56:28 +0000
X-MC-Unique: gjlBi-BNOFKPBNQB8YI1uw-1
X-Mimecast-MFC-AGG-ID: gjlBi-BNOFKPBNQB8YI1uw_1796100986
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-5c335feae45so648833e87.1
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 20:56:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796100986; x=1796705786;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NJ2/Cu5GCvUZgPHrvRiDUgRSF2HPXptkSiqEP7Q/uN8=;
 b=P7MatrvB4/HKqB2C1yFxKPV612Rdb71n3qv9JLQ56CpJyRC2RnvrCKj42WvK0GYl6v
 /15RxRs/sQc4grZhiP9TC0umsnpeKvETurmW9BMDp1ak1krXWI5dNZSTrF16PKS1zM//
 HZOxw/Ob9kLdSfai/wR3XZ9VFpNbopu6HLvHKNu01b9iS9d92ekCmKdRThyQe1OrodLd
 sze3IwA7r26KkZkAOoMOGgzdTAzchlD7WqqrvB0XdIVtBMvO7kQJEK71287R19v90jhD
 nIMYjKk0qRvjSaDeVyULaoUxs9wIHlfssWgtxaM3iUJ/DbOEtgN7EW3eHbf2tD+LJEIQ
 jFnw==
X-Forwarded-Encrypted: i=1;
 AL+hErHa/NslhYF7n5ex8UJWdLE72TiHfBk/Rp7jpX5X7mZhphuZ7jauq7qWOf+FIzMwRX6akD0cHs2UEw==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+ZJJvUMeWaFPENPba+Bw0t9usd/qqIvUIOPsI1kaQgfuUEovZK
 lh7s/98cMEYRkpehyRT30exMoUFLn48ODo6v0L8BG+uuoMkftamFBfLgMER2DFzBISGA6ccRHZC
 lVKG3pXWGyGUGpPRLdQ76XW0vMqNZQ9WKwBWttchTL43UtgEhwLMpQeBsNGMdyO9frt8=
X-Gm-Gg: AZFdTZdMWHGTcWxgcBxDHCy4h1JZ+PT2qnPEkKFxtArmmk1gcy71uZ+IAV4oLJaf+Sw
 a+y3Ow142IKYVucVvrDI9H1jbpVj7pR4pW5B/I12qcbreNHQKAo4wrt9FN0khBN4JPBLhZE5a8X
 Wiaf6WcxrP+MuvFCitVgTTQFV6Q9hKKEQ/YoCV7rNhqGiXBN14zxso63vouMsL+pl0IvmVxJLLX
 ah111bXrD9ooNyEmQeoLdXChsu9bmBB0hmiZQkyzd6WE+6N4uZ2PCzGw9QMNNuQm5/8XXta3IO/
 CgqUAo9/KKFAJGzAho4LPHeFD8Opy9ENfOp6gy6bUYVM74nNr7A4J40Q7k4ST5k/n6MZ8Sfelq8
 u68uvbrtdogVGf6vlxL4FPrNvnI/Zm4le6aZNS2PH7Vfv2eXczftATDFJP1YKUeY4HXXmLA==
X-Received: by 2002:a05:6512:401b:b0:5c3:384d:e2c4 with SMTP id
 2adb3069b0e04-5c3384de3cfmr4734353e87.61.1796100986376; 
 Mon, 30 Nov 2026 20:56:26 -0800 (PST)
X-Received: by 2002:a05:6512:401b:b0:5c3:384d:e2c4 with SMTP id
 2adb3069b0e04-5c3384de3cfmr4734349e87.61.1796100985869; 
 Mon, 30 Nov 2026 20:56:25 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 20:56:25 -0800 (PST)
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
Subject: [PATCH v18 12/14] drm/nouveau/dmem: serialize the copy channel users
Date: Tue,  1 Dec 2026 06:55:29 +0200
Message-ID: <20261201045531.3622535-13-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RdlDwAW6Il10eJgPAPkf_oRuVBO9qIWnAfiPXzOB1wM_1796100986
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

The dmem users of the migration copy channel (CPU faults in
migrate_to_ram(), bulk migration and chunk eviction) write copy and
clear commands to its push buffer and emit fences without any
serialization, so concurrent users can interleave their pushes.

Add drm->dmem->migrate.lock and the wrappers nouveau_dmem_copy(),
nouveau_dmem_clear() and nouveau_dmem_fence_new(), which take it only
around the pushes and the fence emit. It is never held across memory
allocation: migrate_to_ram() copies under svmm->mutex, and reclaim can
take svmm->mutex through the mmu notifier, so the fence is allocated
before taking the lock.

The channel is shared with TTM, which serializes its own use with
cli->mutex. dmem and TTM stay unserialized against each other, as
before: dmem can't take cli->mutex, since TTM allocates memory under it.

Fixes: 5be73b690875 ("drm/nouveau/dmem: device memory helpers for SVM")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_dmem.c | 81 ++++++++++++++++++++++----
 1 file changed, 71 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index eacac8055834..6824f5401d00 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -76,6 +76,22 @@ struct nouveau_dmem_migrate {
 	nouveau_migrate_copy_t copy_func;
 	nouveau_clear_page_t clear_func;
 	struct nouveau_channel *chan;
+	/*
+	 * Serializes the dmem users of chan (CPU faults in migrate_to_ram(),
+	 * bulk migration, eviction): the copy and clear
+	 * commands they write to its push buffer and the fences they emit.
+	 * Held only around those writes, never across memory allocation
+	 * (fences are allocated before taking it).
+	 *
+	 * chan is shared with TTM (drm->ttm.chan), which serializes its own
+	 * use with cli->mutex instead. dmem and TTM are therefore not
+	 * serialized against each other, as before this lock was added.
+	 * dmem can't take cli->mutex: dmem copies run under svmm->mutex,
+	 * while TTM may allocate memory under cli->mutex, and an allocation
+	 * can enter reclaim, whose mmu notifier invalidation takes
+	 * svmm->mutex.
+	 */
+	struct mutex lock;
 };
 
 struct nouveau_dmem {
@@ -93,6 +109,51 @@ struct nouveau_dmem_dma_info {
 	size_t size;
 };
 
+static int nouveau_dmem_copy(struct nouveau_drm *drm, u64 npages,
+			     enum nouveau_aper dst_aper, u64 dst_addr,
+			     enum nouveau_aper src_aper, u64 src_addr)
+{
+	int ret;
+
+	mutex_lock(&drm->dmem->migrate.lock);
+	ret = drm->dmem->migrate.copy_func(drm, npages, dst_aper, dst_addr,
+					   src_aper, src_addr);
+	mutex_unlock(&drm->dmem->migrate.lock);
+	return ret;
+}
+
+static int nouveau_dmem_clear(struct nouveau_drm *drm, u32 length,
+			      enum nouveau_aper dst_aper, u64 dst_addr)
+{
+	int ret;
+
+	mutex_lock(&drm->dmem->migrate.lock);
+	ret = drm->dmem->migrate.clear_func(drm, length, dst_aper, dst_addr);
+	mutex_unlock(&drm->dmem->migrate.lock);
+	return ret;
+}
+
+static int nouveau_dmem_fence_new(struct nouveau_drm *drm,
+				  struct nouveau_fence **fence)
+{
+	int ret;
+
+	/*
+	 * nouveau_fence_new() without the allocation under migrate.lock:
+	 * the fence is allocated first, the lock only covers the emit.
+	 */
+	ret = nouveau_fence_create(fence, drm->dmem->migrate.chan);
+	if (ret)
+		return ret;
+
+	mutex_lock(&drm->dmem->migrate.lock);
+	ret = nouveau_fence_emit(*fence);
+	mutex_unlock(&drm->dmem->migrate.lock);
+	if (ret)
+		nouveau_fence_unref(fence);
+	return ret;
+}
+
 static struct nouveau_dmem_chunk *nouveau_page_to_chunk(struct page *page)
 {
 	return container_of(page_pgmap(page), struct nouveau_dmem_chunk,
@@ -168,10 +229,10 @@ static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
 	if (dma_mapping_error(dev, dma_info->dma_addr))
 		return -EIO;
 
-	if (drm->dmem->migrate.copy_func(drm, folio_nr_pages(sfolio),
-					 NOUVEAU_APER_HOST, dma_info->dma_addr,
-					 NOUVEAU_APER_VRAM,
-					 nouveau_dmem_page_addr(spage))) {
+	if (nouveau_dmem_copy(drm, folio_nr_pages(sfolio),
+			      NOUVEAU_APER_HOST, dma_info->dma_addr,
+			      NOUVEAU_APER_VRAM,
+			      nouveau_dmem_page_addr(spage))) {
 		dma_unmap_page(dev, dma_info->dma_addr, page_size(dpage),
 					DMA_BIDIRECTIONAL);
 		return -EIO;
@@ -183,7 +244,6 @@ static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
 static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 {
 	struct nouveau_drm *drm = page_to_drm(vmf->page);
-	struct nouveau_dmem *dmem = drm->dmem;
 	struct nouveau_fence *fence;
 	struct nouveau_svmm *svmm;
 	struct page *dpage;
@@ -264,7 +324,7 @@ static vm_fault_t nouveau_dmem_migrate_to_ram(struct vm_fault *vmf)
 		goto done;
 	}
 
-	nouveau_fence_new(&fence, dmem->migrate.chan);
+	nouveau_dmem_fence_new(drm, &fence);
 	migrate_vma_pages(&args);
 	nouveau_dmem_fence_done(&fence);
 	dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
@@ -528,7 +588,7 @@ nouveau_dmem_evict_chunk(struct nouveau_dmem_chunk *chunk)
 		}
 	}
 
-	nouveau_fence_new(&fence, chunk->drm->dmem->migrate.chan);
+	nouveau_dmem_fence_new(chunk->drm, &fence);
 	migrate_device_pages(src_pfns, dst_pfns, npages);
 	nouveau_dmem_fence_done(&fence);
 	migrate_device_finalize(src_pfns, dst_pfns, npages);
@@ -729,6 +789,7 @@ nouveau_dmem_init(struct nouveau_drm *drm)
 	INIT_LIST_HEAD(&drm->dmem->chunks);
 	mutex_init(&drm->dmem->mutex);
 	spin_lock_init(&drm->dmem->lock);
+	mutex_init(&drm->dmem->migrate.lock);
 
 	/* Initialize migration dma helpers before registering memory */
 	ret = nouveau_dmem_migrate_init(drm);
@@ -764,13 +825,13 @@ static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
 		dma_info->size = page_size(spage);
 		if (dma_mapping_error(dev, dma_info->dma_addr))
 			goto out_free_page;
-		if (drm->dmem->migrate.copy_func(drm, folio_nr_pages(page_folio(spage)),
+		if (nouveau_dmem_copy(drm, folio_nr_pages(page_folio(spage)),
 			NOUVEAU_APER_VRAM, paddr, NOUVEAU_APER_HOST,
 			dma_info->dma_addr))
 			goto out_dma_unmap;
 	} else {
 		dma_info->dma_addr = DMA_MAPPING_ERROR;
-		if (drm->dmem->migrate.clear_func(drm, page_size(dpage),
+		if (nouveau_dmem_clear(drm, page_size(dpage),
 			NOUVEAU_APER_VRAM, paddr))
 			goto out_free_page;
 	}
@@ -820,7 +881,7 @@ static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
 		addr += (1 << order) * PAGE_SIZE;
 	}
 
-	nouveau_fence_new(&fence, drm->dmem->migrate.chan);
+	nouveau_dmem_fence_new(drm, &fence);
 	migrate_vma_pages(args);
 	nouveau_dmem_fence_done(&fence);
 	nouveau_pfns_map(svmm, args->vma->vm_mm, args->start, pfns, i, order);
-- 
2.55.0

