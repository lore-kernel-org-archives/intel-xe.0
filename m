Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C4A606A33D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NsYae7fc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE30E10FDDF;
	Thu, 17 Dec 2026 04:43:31 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAA0F10F8E2
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 04:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482595;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Q/XDDoZXMiU+fmq91fLmkQtKvLvtjUMd2CEt/kz9y2g=;
 b=NsYae7fc08Ti3H2JBhLcHAFO/AiPydzgCSSdTYREa72ydXw4D6ySK4r7CabmlM65QPiGc8
 m+IVuIrUCqjuK2OErFK90J6tAzgqFw5HnPL0O2b82mHdpB0GKTE82KicjXm9G3vACV+9Xm
 p3GgDkaTZl5451yIlPLYXxxbR7vqQwc=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-611-vkxE-fM7Oay3UZD75gVXJA-1; Thu, 17 Dec 2026 04:43:13 +0000
X-MC-Unique: vkxE-fM7Oay3UZD75gVXJA-1
X-Mimecast-MFC-AGG-ID: vkxE-fM7Oay3UZD75gVXJA_1797482592
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-5c161d05adfso90295e87.1
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 20:43:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482592; x=1798087392;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q/XDDoZXMiU+fmq91fLmkQtKvLvtjUMd2CEt/kz9y2g=;
 b=zUQ+CQ8OsVeOi3GSUEfJPq8XBDJjsXuZNsp8LUQ6xlQmwJKIN3n+SlpNzOY0ABl1s6
 qfasCqvTRdl+drH0AF0bNaTaizgBE4sAGRhIqSyEEgdcF446WXtz3kU96wKvptV5cC6F
 +tdUNPOdlQRvUnFmsy7yG/VUQR0r6dtJqMeDbWA03p0eJzvCy67kixGOiTKLxMG1f6kS
 3AqOSjimoRytj4yx8Xv7qEofGskHk8MUfCy0J7Cn1VSsm9fKsOjcd8l9lAn3rIMVvjOK
 8kpKBBhUWsy+2qpxYGyyy5GAadiH+/lTgPdxkZ9RyQqPQQjX4/ak2nRe+IsHhrXqfkAq
 jQTw==
X-Forwarded-Encrypted: i=1;
 AL+hErEeLwTziv7SkDMcraW6y3/mOuoiuhexz00fukdkB3TH8ltk7ZpnUyY5ZcgbHvQaGLLmrj2Fv1LbhQ==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEL0XSzbc7B9MMGlDUTVctn2f188RTFWVkhkg6Tj4P/Rg4Wd0ix
 Eb7yoG1TAtx3Nkieq7eZTK1TvMZZA8uXCnCrp3pZXHVz9gihT9QU9ZINDcW/Zfa5tARYJ5JoL5I
 A3fXsLKVs84E+4ilN1duZivm6o+D2+zXdV1VMvhhdQ3cmZd/4VogRyXwSP1Na9fuZsX4=
X-Gm-Gg: AZFdTZclReMCfTrgiRmZh1q11TiP4A10nS/VK2oiCwVdtAtND4FQYBc7zf+NG1BJAUk
 PBrTpoCUOe2l/+bkgX/tETsZZxL08S7vjBS83GIqrlF8I5n/iOZAkpw3NUY/NcfjYExkRdqUtH+
 K/zKdm/5J6QQFwFikxnrpRaKNswhkl/p7ux6aXdQsi5/Dusp/kC843PBLkkJydFKi2OBCFJxOaY
 mWmhzOLB9xAutoTUoy71diW9mW0K4ILLbl4g12QcAbPGWhwN9K28LaFzqF3lD3VeXvo8lBeKGPk
 kkZyxhL3xRmxYpmxAvoEXnARDB+frrmBNKlGD4mFnr+d39VJc9W/IUGh7cFjYXWBF1DSVgKjOdl
 fGFiK9lw5S+IKhSPpH6vE542E7eIEIP2RFsOH9802S2t8vmjDTYPyI6kl+wKfNgWr90pGWK06ov
 t9/Wck
X-Received: by 2002:a05:6512:3d8e:b0:5c5:1c97:6502 with SMTP id
 2adb3069b0e04-5c55ac765a2mr169430e87.2.1797482591895; 
 Wed, 16 Dec 2026 20:43:11 -0800 (PST)
X-Received: by 2002:a05:6512:3d8e:b0:5c5:1c97:6502 with SMTP id
 2adb3069b0e04-5c55ac765a2mr169415e87.2.1797482591375; 
 Wed, 16 Dec 2026 20:43:11 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:43:08 -0800 (PST)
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
Subject: [PATCH v19 11/19] lib/test_hmm: skip only a dmirror's own MIGRATE
 invalidations
Date: Thu, 17 Dec 2026 06:42:00 +0200
Message-ID: <20261217044208.3464597-12-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: -NerV2NcY-puWZDypG_FcbLS8Nki0g15c_jDlTjeP9c_1797482592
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

Every dmirror of a device skips MMU_NOTIFY_MIGRATE invalidations owned
by the device, since the migrating dmirror updates its page table
itself. But a second dmirror of the same device (a second open) never
updates its page table on a migration it doesn't run: after a CPU fault
migrates a device private page back, its entry still points at the
freed backing page, and a read through it is a use after free.

Record the task running a migration in the dmirror, and skip only the
invalidations of that migration; a dmirror's ioctls now run one at a
time, so no other thread on the same fd overwrites the record, or fills
the page table while the migration skips its invalidation. Other
dmirrors, and every dmirror for a CPU fault back, now invalidate.
Migrations back to system memory don't skip at all: the invalidation
clears the range from every dmirror, so the xa_erase() of
dmirror_devmem_fault_alloc_and_copy() is no longer needed. That clearing
shows in hmm-tests' benchmark_thp_migration: about 0.13 ms per 2 MB
migrated back to system memory.

A second dmirror reads the device's own device private pages through
hmm_range_fault(), and dmirror_do_fault() stored the device private page
itself, which has no memory behind it: dmirror_do_read() and
dmirror_do_write() would access a pfn without RAM. Map its backing page
instead, as dmirror_migrate_finalize_and_map() does.

Fixes: 7d17e83abec1 ("mm/hmm/test: use the new migration invalidation")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 lib/test_hmm.c | 43 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 35 insertions(+), 8 deletions(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 545e4d39e621..914dc212f53e 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -93,6 +93,10 @@ struct dmirror {
 	struct mmu_interval_notifier	notifier;
 	struct mutex			mutex;
 	__u64			flags;
+	/* Task running a migration for this dmirror, see invalidate */
+	struct task_struct		*migrating;
+	/* One ioctl at a time: none runs during a migration of this dmirror */
+	struct mutex			ioctl_mutex;
 };
 
 /*
@@ -172,6 +176,7 @@ static int dmirror_fops_open(struct inode *inode, struct file *filp)
 
 	dmirror->mdevice = container_of(cdev, struct dmirror_device, cdevice);
 	mutex_init(&dmirror->mutex);
+	mutex_init(&dmirror->ioctl_mutex);
 	xa_init(&dmirror->pt);
 
 	ret = mmu_interval_notifier_insert(&dmirror->notifier, current->mm,
@@ -290,6 +295,20 @@ static int dmirror_do_fault(struct dmirror *dmirror, struct hmm_range *range)
 		page = hmm_pfn_to_page(*pfns);
 		WARN_ON(!page);
 
+		/*
+		 * Device private pages are backed by system pages: map those.
+		 * The entry holds no reference: when the page migrates away,
+		 * every dmirror but the one running the migration invalidates
+		 * it, and that one updates its page table itself.
+		 */
+		if (is_device_private_page(page)) {
+			struct folio *folio = page_folio(page);
+			struct page *rpage = BACKING_PAGE(folio_page(folio, 0));
+
+			page = folio_page(page_folio(rpage),
+					  folio_page_idx(folio, page));
+		}
+
 		entry = page;
 		if (*pfns & HMM_PFN_WRITE)
 			entry = xa_tag_pointer(entry, DPT_XA_TAG_WRITE);
@@ -326,11 +345,15 @@ static bool dmirror_interval_invalidate(struct mmu_interval_notifier *mni,
 	struct dmirror *dmirror = container_of(mni, struct dmirror, notifier);
 
 	/*
-	 * Ignore invalidation callbacks for device private pages since
-	 * the invalidation is handled as part of the migration process.
+	 * Ignore the invalidation of a migration this dmirror is running
+	 * itself: its page table is updated as part of that migration. Every
+	 * other dmirror of the device, and every migration this dmirror isn't
+	 * running (another dmirror's, a CPU fault back), still invalidates,
+	 * so no dmirror keeps a page that is migrated away and freed.
 	 */
 	if (range->event == MMU_NOTIFY_MIGRATE &&
-	    range->owner == dmirror->mdevice)
+	    range->owner == dmirror->mdevice &&
+	    READ_ONCE(dmirror->migrating) == current)
 		return true;
 
 	if (mmu_notifier_range_blockable(range))
@@ -1194,7 +1217,6 @@ static vm_fault_t dmirror_devmem_fault_alloc_and_copy(struct migrate_vma *args,
 
 			src_page = pfn_to_page(page_to_pfn(spage) + i);
 
-			xa_erase(&dmirror->pt, addr >> PAGE_SHIFT);
 			addr += PAGE_SIZE;
 			copy_highpage(dst_page, src_page);
 		}
@@ -1320,6 +1342,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 
 	ret = 0;
 	mmap_read_lock(mm);
+	WRITE_ONCE(dmirror->migrating, current);
 	for (addr = start; addr < end; addr = next) {
 		vma = vma_lookup(mm, addr);
 		if (!vma || !(vma->vm_flags & VM_READ)) {
@@ -1348,6 +1371,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 		dmirror_migrate_finalize_and_map(&args, dmirror);
 		migrate_vma_finalize(&args);
 	}
+	WRITE_ONCE(dmirror->migrating, NULL);
 	mmap_read_unlock(mm);
 	mmput(mm);
 
@@ -1371,6 +1395,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 	goto free_mem;
 
 out:
+	WRITE_ONCE(dmirror->migrating, NULL);
 	mmap_read_unlock(mm);
 	mmput(mm);
 free_mem:
@@ -1634,6 +1659,7 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
 	cmd.cpages = 0;
 	cmd.faults = 0;
 
+	mutex_lock(&dmirror->ioctl_mutex);
 	switch (command) {
 	case HMM_DMIRROR_READ:
 		ret = dmirror_read(dmirror, &cmd);
@@ -1676,8 +1702,9 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
 		ret = dmirror_read_unlocked(dmirror, &cmd, 0);
 		break;
 	default:
-		return -EINVAL;
+		ret = -EINVAL;
 	}
+	mutex_unlock(&dmirror->ioctl_mutex);
 	if (ret)
 		return ret;
 
@@ -1820,9 +1847,9 @@ static vm_fault_t dmirror_devmem_fault(struct vm_fault *vmf)
 	}
 	migrate_vma_pages(&args);
 	/*
-	 * No device finalize step is needed since
-	 * dmirror_devmem_fault_alloc_and_copy() will have already
-	 * invalidated the device page table.
+	 * No device finalize step is needed: the MMU_NOTIFY_MIGRATE
+	 * invalidation of migrate_vma_setup() already cleared the range from
+	 * the page table of every dmirror.
 	 */
 	migrate_vma_finalize(&args);
 err:
-- 
2.55.0

