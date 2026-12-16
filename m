Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F87606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 02:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wk+XDUfr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E285610E3B0;
	Wed, 16 Dec 2026 02:56:49 +0000 (UTC)
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60D0A10E382
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 02:56:42 +0000 (UTC)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-341eff9e381so2493920eec.1
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 18:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797389802; x=1797994602;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uQgL3d6PMn00hLT/LG89MiGJjTB9a85NuuTwLXTHB/w=;
 b=Wk+XDUfrUFvwNI7HEbyuo4EBzdTQGomiI0ODu+6SQBuODxP51BZFxpsKkwMAgCJdHK
 O008RxmAZdQgvSZdSNFRtYVX7uLH3TaTMvRo0BMQk8G7qPzvx99bSqHtqhHzqxigYV5w
 ozL/nCsEAY+M5NvulI/sjbTN9LpEltGyzI/aqWbHd95UL0g6BIwECcZhVQUW+uShT1pY
 iKKRrR0c4xsnsOP28xSHDoEyxuYJSil5nBDbEn/PBOVKneE+JQQmEFc+bLiSoU+qmipt
 kxSZ4cgzp38fEZ5bAipS6ANkLQN+bpasJKFz7nro+dVKjnwK+SpW524d9NJJyqJV6J5f
 fd7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797389802; x=1797994602;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uQgL3d6PMn00hLT/LG89MiGJjTB9a85NuuTwLXTHB/w=;
 b=1X+zoiE6ld8Pb1D3qxUbOjn5ttjbl30sp6o93LeT54W2ms2TP27486AJ9Kd1z/psh7
 BiM1kuVPJWq71apkZM4nFay2MBbouAaPVQJw++rweXZMRrxLvzp/nLsA53iqw3XqAZSN
 kJYGNuiVKm/maJtqAuEg7rFWP/ZFDwxYtujA9ic3aJ+ZFjDD6NA2HjTgR91tej9ZRlJT
 YMxQs7MG14ipSpW6p5V5HrvbNaXdOplLpGpGQYFDgJV+ahSAQohRnVVCjl/LUrDJmceu
 25v7YGFxocd873HqKKebSHT5ZID56ePVTeqoGdyfhjH0fCTa8mnj7+vKARZ+YkLCnZc5
 xQoA==
X-Gm-Message-State: AB4q+uGBIV4+ZaBTpFkLfYAFeGGExq1U2iWbjKW7uIHDjgt/4cBe+bI5
 z0d2ssfDGbZFyMMUmAp/bCITdjvGoujxG4kH26MOTIcOvYC+16GYvqtjjs9Ay4V3mNUggRAlWsZ
 bxY+qe7YRKvstF+uD7i+rsIcPgJAnAFqhz5y/pfstutqjKjn2KeywSUXKhDSczV/PdtjQLj9jI5
 2hiVJiBxVrsrb50vf0kjsG/HaipL2OpLAbm1nrN2Xs0SYMbbclX3o/rF295Q==
X-Received: from dyay20.prod.google.com ([2002:a05:693c:62d4:b0:38a:4697:cb25])
 (user=ryanneph job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:510:b0:389:cc82:330b with SMTP id
 5a478bee46e88-38a577be4bamr819424eec.24.1797389800965; 
 Tue, 15 Dec 2026 18:56:40 -0800 (PST)
Date: Tue, 15 Dec 2026 18:56:10 -0800
In-Reply-To: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
X-Developer-Key: i=ryanneph@google.com; a=openpgp;
 fpr=10046FDF459A0F9DD68C9C04313B8636EEDD116A
X-Developer-Signature: v=1; a=openpgp-sha256; l=4175; i=ryanneph@google.com;
 h=from:subject:message-id; bh=qxsX5JBXQWhh50VEgVG7NspbPC3Xh0lPPHb9DvZ57EY=;
 b=owEBbQKS/ZANAwAKATE7hjbu3RFqAcsmYgBrIf3kEJylWHbIV+V1L8NQWcDI9T0d/yNcElRhG
 hbIvG3evMKJAjMEAAEKAB0WIQQQBG/fRZoPndaMnAQxO4Y27t0RagUCayH95AAKCRAxO4Y27t0R
 asCwEAC4ZuiD4LhtP+dyQxfgMNrhDShYAFEcMS83G22hqBLIHOC7eEbuqomCmif4YaYa21eyIKC
 gpHtVMMFJC5cNAJpWtowGGaf86YA8am3XRKoqv5ZWF2c+JLQQ0nwqUp4y454Mw5eFUlP3G/a8YT
 6qTwKJtvRihp7jnpiItogJWvNYUfD3N0xZAuD+rX5HHtwPxlkEC6kIEywr10hpcK2P1j5ZoVylH
 D9MMPiq7kXbuMJyE6nW9kIKqQeyDa2ggbh9u0e0KTarQy3/M4uFKgYs5efEzWYLiQIxTdGZG9Hq
 UvlfA4qGmVmNgClPAaeqC/So56QqTmvC06lmmCBH9a6aBg1LLkCMFI4GxyK4j/+8X2S/GoKWE5O
 sjD/+B6LZk9ZcIWnE6ctUKC3ZehmqkpypWUcWDKoYcLsTMhwAyWJDwMQ7KVSx2xI8iFW+cRO9sc
 fcPNynv67Gd1FYSVKUqVej2yMqNwmVVH7LjLCSiyvCWHf92n3r85hZmPkX3sg+Gv55X4o4+jxel
 Sq3lTQcf0KQuqUkXBslh9OkZqt9YeSqEInaaifxl57tnux1eJU1A3R+YpI4WkqRDlkJ02hAes9+
 mu+S2vyha4unfcQGAbnj5sAK8Yy6WQkGt7gy/s60KOsV1xr1YsATa+hwF6mKpabmRHt4Yx6kN98
 3vkSEXHNlHv73TQ==
X-Mailer: b4 0.14.3
Message-ID: <20261215-guc_log_chunk_size-v1-1-5e9ee67f0db0@google.com>
Subject: [PATCH 1/3] drm/xe/guc: Fix chunk boundary overrun in crash dump check
From: Ryan Neph <ryanneph@google.com>
To: intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>, 
 "=?utf-8?q?Thomas_Hellstr=C3=B6m?=" <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Zhanjun Dong <zhanjun.dong@intel.com>,
 John Harrison <John.C.Harrison@Intel.com>, 
 Julia Filipchuk <julia.filipchuk@intel.com>,
 Ashutosh Dixit <ashutosh.dixit@intel.com>, 
 fnu.vishwanatha@intel.com, Ryan Neph <ryanneph@google.com>
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_guc_log_snapshot_alloc() splits the GuC log snapshot into separate
GUC_LOG_CHUNK_SIZE allocations stored in snapshot->copy[]. While
xe_guc_log_print_chunks() walks ranges across chunk boundaries, the
all-zero check in xe_guc_log_add_crash_dump() starts at
snapshot->copy[chunk_id] + chunk_from and reads entry->buf_size bytes
linearly without advancing to subsequent chunks, causing out-of-bounds
buffer reads.

With GUC_LOG_CHUNK_SIZE set to SZ_2M, the current GuC log layouts
happened to keep the crash dump section within a single chunk, hiding
the bug. However, if the crash dump section crosses a chunk boundary
(for example when using the smaller SZ_16K chunk size), an all-zero
crash dump reads past the end of snapshot->copy[chunk_id].

Walk [offset, offset + buf_size) chunk by chunk using memchr_inv(),
matching the chunking logic in xe_guc_log_print_chunks().

Fixes: 09fb6bccef82 ("drm/xe/guc: Only add GuC crash dump if available")
Assisted-by: Gemini
Signed-off-by: Ryan Neph <ryanneph@google.com>
---
 drivers/gpu/drm/xe/xe_guc_log.c | 66 +++++++++++++++++++++++------------------
 1 file changed, 37 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
index 80d80393b05d..fb21874af8b5 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.c
+++ b/drivers/gpu/drm/xe/xe_guc_log.c
@@ -10,6 +10,7 @@
 #include <linux/zstd.h>
 #endif
 
+#include <linux/string.h>
 #include <linux/utsname.h>
 #include <drm/drm_managed.h>
 
@@ -688,47 +689,54 @@ xe_guc_log_add_log_event(struct drm_printer *p, struct xe_guc_log_snapshot *snap
 	return size;
 }
 
+static bool
+xe_guc_log_has_nonzero(struct xe_guc_log_snapshot *snapshot, size_t offset,
+		       size_t buf_size)
+{
+	size_t chunk_from = offset % GUC_LOG_CHUNK_SIZE;
+	u32 chunk_id = offset / GUC_LOG_CHUNK_SIZE;
+	size_t remain = buf_size;
+
+	while (remain) {
+		size_t len = min(GUC_LOG_CHUNK_SIZE - chunk_from, remain);
+
+		if (memchr_inv(snapshot->copy[chunk_id] + chunk_from, 0, len))
+			return true;
+
+		remain -= len;
+		chunk_id++;
+		chunk_from = 0;
+	}
+
+	return false;
+}
+
 static int
 xe_guc_log_add_crash_dump(struct drm_printer *p, struct xe_guc_log_snapshot *snapshot,
 			  struct guc_lic_save *config)
 {
 	struct guc_log_buffer_entry_list *entry;
-	int chunk_from, chunk_id;
-	int from, to, i;
-	size_t size = 0;
-	u32 *buf32;
+	struct guc_lfd_data lfd;
+	size_t size;
 
 	entry = &config->entry[GUC_LOG_TYPE_CRASH_DUMP];
 
-	/* Skip zero sized crash dump */
-	if (!entry->buf_size)
+	/* Skip zero sized or all-zero crash dump */
+	if (!entry->buf_size ||
+	    !xe_guc_log_has_nonzero(snapshot, entry->offset, entry->buf_size))
 		return 0;
 
-	/* Check if crash dump section are all zero */
-	from = entry->offset;
-	to = entry->offset + entry->buf_size;
-	chunk_from = from % GUC_LOG_CHUNK_SIZE;
-	chunk_id = from / GUC_LOG_CHUNK_SIZE;
-	buf32 = snapshot->copy[chunk_id] + chunk_from;
-
-	for (i = 0; i < entry->buf_size / sizeof(u32); i++)
-		if (buf32[i])
-			break;
-
-	/* Buffer has non-zero data? */
-	if (i < entry->buf_size / sizeof(u32)) {
-		struct guc_lfd_data lfd;
+	size = xe_guc_log_add_lfd_header(&lfd);
+	lfd.header |= FIELD_PREP(GUC_LFD_DATA_HEADER_MASK_TYPE, GUC_LFD_TYPE_FW_CRASH_DUMP);
+	/* Calculate data length */
+	lfd.data_count = DIV_ROUND_UP(entry->buf_size, sizeof(u32));
+	/* Output GUC_LFD_TYPE_FW_CRASH_DUMP header */
+	lfd_output_binary(p, (char *)&lfd, size);
 
-		size = xe_guc_log_add_lfd_header(&lfd);
-		lfd.header |= FIELD_PREP(GUC_LFD_DATA_HEADER_MASK_TYPE, GUC_LFD_TYPE_FW_CRASH_DUMP);
-		/* Calculate data length */
-		lfd.data_count = DIV_ROUND_UP(entry->buf_size, sizeof(u32));
-		/* Output GUC_LFD_TYPE_FW_CRASH_DUMP header */
-		lfd_output_binary(p, (char *)&lfd, size);
+	/* rd/wr ptr is not used for crash dump */
+	xe_guc_log_print_chunks(p, snapshot, entry->offset,
+				entry->offset + entry->buf_size);
 
-		/* rd/wr ptr is not used for crash dump */
-		xe_guc_log_print_chunks(p, snapshot, from, to);
-	}
 	return size;
 }
 

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

