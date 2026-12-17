Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0C3606A33B
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gye/i4Bi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F006B10F8A4;
	Thu, 17 Dec 2026 04:43:07 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E28C610ECC6
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 04:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482571;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/ifApK/lB0mGon4vCBeh0Vww03mfz5KM7B0PDsyPSD4=;
 b=Gye/i4BiVu7MceEn9fcqJg1F60/R0H6dlhmlTQ3endbSNVWQR+ExsGgFA78tF6OJzo80rl
 nMVLXodd1q6A0eu7+Xe+gybKGBaH4F1W/z51lA4f6v3SJ0Q8xGgzT5KoFOTD/ID7AE38O7
 iZwPkg3h45Rd972lOcAhAW7GlNGJOug=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-452-aHZQprscMOWa8c-OUGpkNA-1; Thu, 17 Dec 2026 04:42:45 +0000
X-MC-Unique: aHZQprscMOWa8c-OUGpkNA-1
X-Mimecast-MFC-AGG-ID: aHZQprscMOWa8c-OUGpkNA_1797482560
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-5c161813a6fso109181e87.3
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 20:42:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482560; x=1798087360;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/ifApK/lB0mGon4vCBeh0Vww03mfz5KM7B0PDsyPSD4=;
 b=p8yUZlUNGaiM6fo05YnRtp/xIXdx9FiZS5S5DxGLFK1r2GWvqVBAK+CsRHD41pFIwm
 zhllB5VhKeU09d3jJ9fMisGCVviql829/hMRP7b8bUK+AMxeC5ZYsb3XYHu5o0CP77ti
 bgjLKAav0EB0wUZYXZuisThtjtVLFkjEk+DoaJYqOICDu4Gd1PGrM4EhFPDXTOBmQz63
 oVUto2TD5hjKFjNdArM957bc9tQZpAeq70XRXT0/28JY1HoZKxOZLtnt23dmMhzzOcz6
 +oi+vAt9ukP//4tjfY0oo5v0i4YvhisHXzt/1wWC6ZwUM3rcKOKtW8SLkVulcvyG3Z6L
 Ppog==
X-Forwarded-Encrypted: i=1;
 AL+hErHJ875gcCsDvLdaKnJDoIvVUQwCRzUSOzIIBUPMdYlSO2YLEwaG2eUeU96/SyPnJ5a6NBmlzoiO0Q==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFLnw82wa44HWm9X1sR50PkLVbhBzY8Dc8Iv345ekE9InKmd34f
 7ZHSHh1pgGhnNA8Lhh3zw7L9AvVglz81DdSfbmBqqQtFfvABjUMAO6FftiIfh7dEkjVZwlylshk
 WL1QQt7ctaX/xP3zTMBrLXMecYdoIk0dUKMBSd8JncfM+4ftVTNRHwh24/ROh5B0//o8=
X-Gm-Gg: AZFdTZd93vygE3oN7CKs+jeY4DnjLDy3uUtG8ZTTgUIFrLXvWFe+1eCRFbnixR+gVT5
 bR6vzoB3mRh+oqCZcNo/29Jul3svm2ZeN4JR0ttus/ysmbH4ILOamlxsaZ7NfNoK34+uipTch7a
 N1ZgbN4tV+SGa13QIwmttXetMndEydvIn2u/1hFtSUMaiYVMjkrQN2qtQiX1RiyV7mV9Y3XRJiw
 hc04X/q04jBeg/Ohgjl/fIEgHSMfJ3CuYFpCl8ppAmNeAsolJnXdQ+TZ96GVoYQfKUMCLwXAbBV
 L4oZB7dRXgfyxMlGS/IFKqnrG0sLDrjdRc2P36lN4i4nD0CZ3JFsac02TS8vbWqL9z7L6cCnoki
 dYF3BJoG+M8jchrsxpRThbGlFHOdycfQJXUTazS5Pe5eCaJPJ815kNAHNKHRyHnttwhA0SpT8Ue
 IL5lHC
X-Received: by 2002:a05:6512:10c2:b0:5c5:5203:7054 with SMTP id
 2adb3069b0e04-5c55af17dc5mr173007e87.53.1797482560143; 
 Wed, 16 Dec 2026 20:42:40 -0800 (PST)
X-Received: by 2002:a05:6512:10c2:b0:5c5:5203:7054 with SMTP id
 2adb3069b0e04-5c55af17dc5mr172983e87.53.1797482559697; 
 Wed, 16 Dec 2026 20:42:39 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:42:39 -0800 (PST)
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
Subject: [PATCH v19 02/19] mm: add helper to convert HMM pfn to migrate pfn
Date: Thu, 17 Dec 2026 06:41:51 +0200
Message-ID: <20261217044208.3464597-3-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jduWP0ItW0aPsmSngY2uKrsxQidA_BGCJiAxHZ5pknI_1797482560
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

The unified HMM/migrate_device pagewalk does the "collecting"
on the HMM side, so we need a helper to transfer pfns to the
migrate_vma world.

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Suggested-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 include/linux/hmm.h     | 39 ++++++++++++++++++++++----
 include/linux/migrate.h |  3 +-
 mm/migrate_device.c     | 61 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 97 insertions(+), 6 deletions(-)

diff --git a/include/linux/hmm.h b/include/linux/hmm.h
index 6f04e3932f5b..0ff4b4a69282 100644
--- a/include/linux/hmm.h
+++ b/include/linux/hmm.h
@@ -13,6 +13,8 @@
 
 struct mmu_interval_notifier;
 
+struct migrate_vma;
+
 /*
  * On output:
  * 0             - The page is faultable and a future call with 
@@ -27,13 +29,25 @@ struct mmu_interval_notifier;
  * HMM_PFN_P2PDMA_BUS - Bus mapped P2P transfer
  * HMM_PFN_DMA_MAPPED - Flag preserved on input-to-output transformation
  *                      to mark that page is already DMA mapped
+ * HMM_PFN_MIGRATE    - The entry is to be migrated. Note, HMM_PFN_MIGRATE
+ *                      alone without HMM_PFN_VALID denotes the
+ *                      empty page.
+ *                      This flag optionally together with HMM_PFN_COMPOUND
+ *                      are indicators for migrate_hmm_range_setup() to
+ *                      setup the migrate pfns.
+ * HMM_PFN_COMPOUND   - With HMM_PFN_MIGRATE: the entry is collected whole, a
+ *                      large folio or, without HMM_PFN_VALID, a pmd sized
+ *                      hole (the map order only tells how the CPU maps a
+ *                      page, and holes have none)
  *
  * On input:
- * 0                 - Return the current state of the page, do not fault it.
- * HMM_PFN_REQ_FAULT - The output must have HMM_PFN_VALID or hmm_range_fault()
- *                     will fail
- * HMM_PFN_REQ_WRITE - The output must have HMM_PFN_WRITE or hmm_range_fault()
- *                     will fail. Must be combined with HMM_PFN_REQ_FAULT.
+ * 0                   - Return the current state of the page, do not fault it.
+ * HMM_PFN_REQ_FAULT   - The output must have HMM_PFN_VALID or hmm_range_fault()
+ *                       will fail
+ * HMM_PFN_REQ_WRITE   - The output must have HMM_PFN_WRITE or hmm_range_fault()
+ *                       will fail. Must be combined with HMM_PFN_REQ_FAULT.
+ * HMM_PFN_REQ_MIGRATE - For default_flags only, request to migrate the range,
+ *                       according to hmm_range.migrate.flags
  */
 enum hmm_pfn_flags {
 	/* Output fields and flags */
@@ -48,11 +62,24 @@ enum hmm_pfn_flags {
 	HMM_PFN_P2PDMA     = 1UL << (BITS_PER_LONG - 5),
 	HMM_PFN_P2PDMA_BUS = 1UL << (BITS_PER_LONG - 6),
 
+	/*
+	 * Migrate request. Device migration needs ZONE_DEVICE, only 64 bit:
+	 * elsewhere the flags are 0 and the pfn field keeps its width.
+	 */
+#ifdef CONFIG_DEVICE_MIGRATION
+	HMM_PFN_MIGRATE    = 1UL << (BITS_PER_LONG - 7),
+	HMM_PFN_COMPOUND   = 1UL << (BITS_PER_LONG - 8),
+	HMM_PFN_ORDER_SHIFT = (BITS_PER_LONG - 13),
+#else
+	HMM_PFN_MIGRATE    = 0,
+	HMM_PFN_COMPOUND   = 0,
 	HMM_PFN_ORDER_SHIFT = (BITS_PER_LONG - 11),
+#endif
 
 	/* Input flags */
 	HMM_PFN_REQ_FAULT = HMM_PFN_VALID,
 	HMM_PFN_REQ_WRITE = HMM_PFN_WRITE,
+	HMM_PFN_REQ_MIGRATE = HMM_PFN_MIGRATE,
 
 	HMM_PFN_FLAGS = ~((1UL << HMM_PFN_ORDER_SHIFT) - 1),
 };
@@ -107,6 +134,7 @@ static inline unsigned int hmm_pfn_to_map_order(unsigned long hmm_pfn)
  * @default_flags: default flags for the range (write, read, ... see hmm doc)
  * @pfn_flags_mask: allows to mask pfn flags so that only default_flags matter
  * @dev_private_owner: owner of device private pages
+ * @migrate: structure for migrating a range of a VMA
  */
 struct hmm_range {
 	struct mmu_interval_notifier *notifier;
@@ -117,6 +145,7 @@ struct hmm_range {
 	unsigned long		default_flags;
 	unsigned long		pfn_flags_mask;
 	void			*dev_private_owner;
+	struct migrate_vma      *migrate;
 };
 
 /*
diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index c6cce7925b9b..b778f8bba5a3 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -3,6 +3,7 @@
 #define _LINUX_MIGRATE_H
 
 #include <linux/mm.h>
+#include <linux/hmm.h>
 #include <linux/mempolicy.h>
 #include <linux/migrate_mode.h>
 #include <linux/hugetlb.h>
@@ -203,7 +204,7 @@ void migrate_device_pages(unsigned long *src_pfns, unsigned long *dst_pfns,
 			unsigned long npages);
 void migrate_device_finalize(unsigned long *src_pfns,
 			unsigned long *dst_pfns, unsigned long npages);
-
+void migrate_hmm_range_setup(struct hmm_range *range);
 #endif /* CONFIG_MIGRATION */
 
 #endif /* _LINUX_MIGRATE_H */
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index b4660eeb975a..1afd146b71ce 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1567,3 +1567,64 @@ int migrate_device_coherent_folio(struct folio *folio)
 		return 0;
 	return -EBUSY;
 }
+
+/**
+ * migrate_hmm_range_setup() - prepare to migrate a range of memory
+ * @range: contains pointer to struct migrate_vma to be set up.
+ *
+ * When collecting has been done with hmm_range_fault(), this
+ * should be called next, and completes range->migrate by
+ * populating migrate->src[] and migrate->dst[]
+ * using range->hmm_pfns[].
+ * Also, migrate->cpages and migrate->npages get initialized.
+ * After migrate_hmm_range_setup(), range->migrate is good
+ * for the rest of the migrate_vma_* flow.
+ *
+ * Called with the mmap lock still held from hmm_range_fault(), which must
+ * stay held until migrate_vma_finalize(), in sleepable context and without
+ * the driver's notifier lock: unmapping the collected pages can sleep and
+ * invalidate. Each collected entry holds a locked folio reference, released
+ * by migrate_vma_pages() and migrate_vma_finalize().
+ */
+void migrate_hmm_range_setup(struct hmm_range *range)
+{
+	struct migrate_vma *migrate = range->migrate;
+
+	if (!migrate)
+		return;
+
+	migrate->npages = (migrate->end - migrate->start) >> PAGE_SHIFT;
+	migrate->cpages = 0;
+
+	for (unsigned long i = 0; i < migrate->npages; i++) {
+		unsigned long pfn = range->hmm_pfns[i];
+
+		/*
+		 * We are only interested in entries to be
+		 * migrated.
+		 */
+		if (!(pfn & HMM_PFN_MIGRATE)) {
+			migrate->src[i] = 0;
+			migrate->dst[i] = 0;
+			continue;
+		}
+
+		migrate->cpages++;
+
+		/* HMM_PFN_MIGRATE without HMM_PFN_VALID denotes the special zero page */
+		if (pfn & HMM_PFN_VALID)
+			migrate->src[i] = migrate_pfn(pfn & ~HMM_PFN_FLAGS);
+		else
+			migrate->src[i] = 0;
+
+		migrate->src[i] |= MIGRATE_PFN_MIGRATE;
+		migrate->src[i] |= (pfn & HMM_PFN_WRITE) ? MIGRATE_PFN_WRITE : 0;
+		migrate->src[i] |= (pfn & HMM_PFN_COMPOUND) ? MIGRATE_PFN_COMPOUND : 0;
+		migrate->dst[i] = 0;
+	}
+
+	if (migrate->cpages)
+		migrate_vma_unmap(migrate);
+
+}
+EXPORT_SYMBOL(migrate_hmm_range_setup);
-- 
2.55.0

