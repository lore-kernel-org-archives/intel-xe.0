Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EB8606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 02:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P2ux7zzX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3B2F10E323;
	Wed, 16 Dec 2026 02:56:53 +0000 (UTC)
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 679AA10E323
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 02:56:45 +0000 (UTC)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386a0f79047so1816726eec.1
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 18:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797389805; x=1797994605;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HO5evMa5uLg+zZ69EDRWi/FRid8nB/9HRBlj90/+3F4=;
 b=P2ux7zzX+WpusfwNpfH2kRU8kTGf16WZScnXuNy+3O0Duek6xnwR4V6SW19PbQdt2T
 mlNRZIPRiK1elOyCm2e+6G77mZ5iOEWhn1mPbX/EcxCJtggHRdmGoxlXWXLsRVF0u2g5
 0D47lgl6Vlx3sInsTtnzj6S4c0VSEO8w+3zLv8DsQF8QDej8glNlBi4tujPvGlx81MvA
 4V2ShVxOy0GYYvQnK8NavPg6B0P/4oX/U4kpagO+qTX4dbFtVyty9Lrs/+OhorWnRVc4
 RK8iZoDZsZivBt0hAv7JPFvNJwnaazsJ1wIb8eJ6h8phFnqxKeJ4FbyiOnzjOIHMD6Ga
 pbPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797389805; x=1797994605;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HO5evMa5uLg+zZ69EDRWi/FRid8nB/9HRBlj90/+3F4=;
 b=eltHkRDuOqFIUgpzA3K1PhBu67p1Zb891mpexfcdIjk2XS+osbXqrjUkuf8T4xHu6x
 FhMhf2C3kerT43eTM47j7dr7Pk33Ws2uHm9Zb7F8fG/skXRv1OAoFjgBaoCknODLJOrv
 FS1SWh49S96EspKG8w1nSO0TOm4lwiDOjk5khxpl5NYj8ScN45cWfDEwjIQE2hlH2ng6
 ipZ8vXmwxHCHGvrCca7JQkmVFy8EnRAmZEZZmUh0rLew86kJTuR9UaudWadiT8uKeZGP
 3ZAQzAh8QxrV/3BApRzeC7hPQvbjPFaB0AagCDtTv44gwiGX938aY62n9oRBVuwBjOf9
 D3Hw==
X-Gm-Message-State: AB4q+uGi5kH8R6fd0+8UpFVdOq49y4FG3MZKck3ggQbNt9UlTI6z1L6T
 8jNamisbUDd9pT8iip2jY63Y7Ps27/wU8R+5Cq+irHbpl4f+9ScU7P6a1rwBG1fnj0dFk0AlXGi
 gub0YH+BfJb+ZHWwPjtX2xjelr8o4HYiWELYODWigYJk7qp4+Yy7pVflcmQrgzPCcMay8Mi/Qrj
 ZLOGuvGZin6t8qHYG2/SAQqsujkleZ4FNqWOc8vtLTP9eJ38j6grUh3qnt4A==
X-Received: from dycnn11.prod.google.com
 ([2002:a05:7301:140b:b0:381:e4bb:7fb7])
 (user=ryanneph job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:a78b:20b0:386:de41:be4e with SMTP id
 5a478bee46e88-38a5430c4abmr1488008eec.27.1797389804236; 
 Tue, 15 Dec 2026 18:56:44 -0800 (PST)
Date: Tue, 15 Dec 2026 18:56:11 -0800
In-Reply-To: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
X-Developer-Key: i=ryanneph@google.com; a=openpgp;
 fpr=10046FDF459A0F9DD68C9C04313B8636EEDD116A
X-Developer-Signature: v=1; a=openpgp-sha256; l=7186; i=ryanneph@google.com;
 h=from:subject:message-id; bh=bub4RryW8K9sT4Y+lJW+W9s9+s4kH5jhoeIgQgg/b+w=;
 b=owEBbQKS/ZANAwAKATE7hjbu3RFqAcsmYgBrIf3kk4Sd02VeCwd3QYRGFzGyp6W29q+u21lcf
 o/G/mvqo+2JAjMEAAEKAB0WIQQQBG/fRZoPndaMnAQxO4Y27t0RagUCayH95AAKCRAxO4Y27t0R
 alkFEACk5k7UXjP8YZry3RP+Qw1NgyD2qpGF1Ddgyg0ByUY/FKYEaQuND4yiwMwfyBcJRUTEFxD
 H6w/ELPAMtimJYER5Hxe9JgRdFQLJMLoElkpv1QpUQO87051NnEIFA6hwcxeVcp18Wgre4T6xKv
 2dlpo3FnUnIgQBe8UYx+bcqpLcyohuB9cQyghJD8nHzQUGKTm3OGMo9gn92zXWmIOfztsxxxU6C
 PSBbX16jQ2+XhJ44aiY0XdySiuWRbkwUoh3bfOjBSlb57WWSr44uc1Awl6l2iiwCETOulRWOMJ8
 5U4MduvRh+pDCtErRFwZiSNbBXzYGjAZqHFyw9umY7OY5+4H3BnEiNMSYWXC3b7GOWsIqm5HNAe
 0N7AuG0IbI5idU4/ltUzyclDAB+/lCuX0h7UzD2cgElRiuMVWaqcglX8c5wLZWxyYdOzkTf1Kma
 Qh8WvW7WYcKSF7y1vWTJusD4TMuMFiROAkvOoO3hclYdKPT9k6jrNeHJZRo8JcMl5K+2IYl2thh
 u7WaGvCo1CSHBXuGicz95ACsokEKSjYlKG6AEo9E6o4ACT4sWUhMY9Pg2nWY2lIEaxiMNPLe1sa
 S19ND5uijZP9aISnhztz1UDuqRr0zM8q0HxhCCYaTjwTlPt/U9zjIpd01T7p3gePjaSfHX4ANVt
 s5U0kLJtmlOTOvw==
X-Mailer: b4 0.14.3
Message-ID: <20261215-guc_log_chunk_size-v1-2-5e9ee67f0db0@google.com>
Subject: [PATCH 2/3] drm/xe/tests: Add KUnit tests for GuC log crash dump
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
Content-Transfer-Encoding: quoted-printable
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

Add parameterized KUnit tests for xe_guc_log_add_crash_dump() covering
zero-sized, single-chunk, multi-chunk (2- and 3-chunk), and
chunk-aligned snapshot-end crash dump ranges for both all-zero and
non-zero payloads.

Chunks are allocated with vzalloc() so each chunk is followed by an
unmapped guard page, and neighbor bytes immediately outside all-zero
ranges are poisoned to catch boundary overruns, underruns, and chunk
indexing errors.

Assisted-by: Gemini
Signed-off-by: Ryan Neph <ryanneph@google.com>
---
 drivers/gpu/drm/xe/tests/xe_guc_log_kunit.c | 199 ++++++++++++++++++++++++=
++++
 drivers/gpu/drm/xe/xe_guc_log.c             |   4 +
 2 files changed, 203 insertions(+)

diff --git a/drivers/gpu/drm/xe/tests/xe_guc_log_kunit.c b/drivers/gpu/drm/=
xe/tests/xe_guc_log_kunit.c
new file mode 100644
index 000000000000..acd8caab4476
--- /dev/null
+++ b/drivers/gpu/drm/xe/tests/xe_guc_log_kunit.c
@@ -0,0 +1,199 @@
+// SPDX-License-Identifier: GPL-2.0 AND MIT
+/*
+ * Copyright =C2=A9 2026 Google LLC
+ */
+
+#include <kunit/test.h>
+#include <linux/seq_file.h>
+#include <linux/vmalloc.h>
+
+#define TEST_NUM_CHUNKS 3
+#define SENTINEL_VALUE 0xaa
+#define GUARD_VALUE 0xff
+
+static void action_vfree(void *ptr)
+{
+	vfree(ptr);
+}
+
+static void *test_vzalloc(struct kunit *test, size_t size)
+{
+	void *ptr =3D vzalloc(size);
+
+	KUNIT_ASSERT_NOT_NULL(test, ptr);
+	KUNIT_ASSERT_EQ(test, 0, kunit_add_action_or_reset(test, action_vfree, pt=
r));
+	return ptr;
+}
+
+static struct xe_guc_log_snapshot *
+alloc_test_snapshot(struct kunit *test, int num_chunks)
+{
+	struct xe_guc_log_snapshot *snapshot;
+	int i;
+
+	snapshot =3D kunit_kzalloc(test, sizeof(*snapshot), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, snapshot);
+
+	snapshot->num_chunks =3D num_chunks;
+	snapshot->size =3D (size_t)num_chunks * GUC_LOG_CHUNK_SIZE;
+	snapshot->copy =3D kunit_kcalloc(test, num_chunks, sizeof(*snapshot->copy=
),
+				       GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, snapshot->copy);
+
+	/* use vzalloc() to place guard page after every chunk */
+	for (i =3D 0; i < num_chunks; i++)
+		snapshot->copy[i] =3D test_vzalloc(test, GUC_LOG_CHUNK_SIZE);
+
+	return snapshot;
+}
+
+static void snapshot_write(struct xe_guc_log_snapshot *snapshot, size_t of=
fset,
+			   u8 value)
+{
+	u32 chunk_id =3D offset / GUC_LOG_CHUNK_SIZE;
+	u8 *chunk =3D snapshot->copy[chunk_id];
+
+	chunk[offset % GUC_LOG_CHUNK_SIZE] =3D value;
+}
+
+struct add_crash_dump_param {
+	const char *name;
+	size_t offset;
+	size_t buf_size;
+	ssize_t sentinel_offset;
+	bool guard_region;
+};
+
+/* tests xe_guc_log_add_crash_dump buffer access safety */
+static void test_add_crash_dump(struct kunit *test)
+{
+	size_t guc_lfd_hdr_size =3D offsetof(struct guc_lfd_data, data);
+	const struct add_crash_dump_param *param =3D test->param_value;
+	struct xe_guc_log_snapshot *snapshot;
+	struct guc_lic_save config =3D {};
+	struct seq_file seq =3D {};
+	struct drm_printer p;
+	int ret;
+
+	snapshot =3D alloc_test_snapshot(test, TEST_NUM_CHUNKS);
+
+	if (param->guard_region) {
+		if (param->offset > 0)
+			snapshot_write(snapshot, param->offset - 1, GUARD_VALUE);
+		if (param->offset + param->buf_size < snapshot->size)
+			snapshot_write(snapshot, param->offset + param->buf_size,
+				       GUARD_VALUE);
+	}
+
+	if (param->sentinel_offset >=3D 0) {
+		snapshot_write(snapshot, param->offset + param->sentinel_offset,
+			       SENTINEL_VALUE);
+	}
+
+	/* setup fake crash dump region */
+	config.entry[GUC_LOG_TYPE_CRASH_DUMP].offset =3D param->offset;
+	config.entry[GUC_LOG_TYPE_CRASH_DUMP].buf_size =3D param->buf_size;
+
+	seq.size =3D guc_lfd_hdr_size + param->buf_size + 1;
+	seq.buf =3D test_vzalloc(test, seq.size);
+	p =3D drm_seq_file_printer(&seq);
+
+	ret =3D xe_guc_log_add_crash_dump(&p, snapshot, &config);
+	KUNIT_EXPECT_FALSE(test, seq_has_overflowed(&seq));
+
+	if (param->sentinel_offset < 0) {
+		/* empty crash dump should not print anything. */
+		KUNIT_ASSERT_EQ(test, 0, ret);
+		KUNIT_ASSERT_EQ(test, 0, seq.count);
+	} else {
+		const struct guc_lfd_data *lfd =3D (const struct guc_lfd_data *)seq.buf;
+
+		/* checks for crash dump buffer underrun/overrun, header
+		 * validity, and sentinel value placement.
+		 */
+		KUNIT_EXPECT_EQ(test, guc_lfd_hdr_size, ret);
+		KUNIT_EXPECT_EQ(test, guc_lfd_hdr_size + param->buf_size, seq.count);
+		KUNIT_EXPECT_EQ(test, GUC_LFD_DATA_HEADER_MAGIC,
+				FIELD_GET(GUC_LFD_DATA_HEADER_MASK_MAGIC, lfd->header));
+		KUNIT_EXPECT_EQ(test, GUC_LFD_TYPE_FW_CRASH_DUMP,
+				FIELD_GET(GUC_LFD_DATA_HEADER_MASK_TYPE, lfd->header));
+		KUNIT_EXPECT_EQ(test, DIV_ROUND_UP(param->buf_size, sizeof(u32)),
+				lfd->data_count);
+		KUNIT_EXPECT_EQ(test, SENTINEL_VALUE,
+				(u8)seq.buf[guc_lfd_hdr_size + param->sentinel_offset]);
+	}
+}
+
+static const struct add_crash_dump_param add_crash_dump_params[] =3D {
+	{
+		.name =3D "zero_size",
+		.offset =3D 0,
+		.buf_size =3D 0,
+		.sentinel_offset =3D -1,
+	},
+	{
+		.name =3D "single_chunk_all_zero",
+		.offset =3D SZ_4K,
+		.buf_size =3D SZ_4K,
+		.sentinel_offset =3D -1,
+		.guard_region =3D true,
+	},
+	{
+		.name =3D "single_chunk_nonzero",
+		.offset =3D SZ_4K,
+		.buf_size =3D SZ_4K,
+		.sentinel_offset =3D 12,
+	},
+	{
+		.name =3D "span_two_chunks_all_zero",
+		.offset =3D GUC_LOG_CHUNK_SIZE - SZ_4K,
+		.buf_size =3D 2 * SZ_4K,
+		.sentinel_offset =3D -1,
+		.guard_region =3D true,
+	},
+	{
+		.name =3D "span_two_chunks_nonzero_in_first",
+		.offset =3D GUC_LOG_CHUNK_SIZE - SZ_4K,
+		.buf_size =3D 2 * SZ_4K,
+		.sentinel_offset =3D 0,
+	},
+	{
+		.name =3D "span_two_chunks_nonzero_in_second",
+		.offset =3D GUC_LOG_CHUNK_SIZE - SZ_4K,
+		.buf_size =3D 2 * SZ_4K,
+		.sentinel_offset =3D SZ_4K,
+	},
+	{
+		.name =3D "span_three_chunks_nonzero_last_byte",
+		.offset =3D GUC_LOG_CHUNK_SIZE - 64,
+		.buf_size =3D GUC_LOG_CHUNK_SIZE + 128,
+		.sentinel_offset =3D GUC_LOG_CHUNK_SIZE + 127,
+	},
+	{
+		.name =3D "end_at_snapshot_size_all_zero",
+		.offset =3D GUC_LOG_CHUNK_SIZE,
+		.buf_size =3D 2 * GUC_LOG_CHUNK_SIZE,
+		.sentinel_offset =3D -1,
+		.guard_region =3D true,
+	},
+	{
+		.name =3D "end_at_snapshot_size_nonzero",
+		.offset =3D GUC_LOG_CHUNK_SIZE,
+		.buf_size =3D 2 * GUC_LOG_CHUNK_SIZE,
+		.sentinel_offset =3D 2 * GUC_LOG_CHUNK_SIZE - 1,
+	},
+};
+
+KUNIT_ARRAY_PARAM_DESC(add_crash_dump, add_crash_dump_params, name);
+
+static struct kunit_case xe_guc_log_test_cases[] =3D {
+	KUNIT_CASE_PARAM(test_add_crash_dump, add_crash_dump_gen_params),
+	{},
+};
+
+static struct kunit_suite xe_guc_log_suite =3D {
+	.name =3D "xe_guc_log",
+	.test_cases =3D xe_guc_log_test_cases,
+};
+
+kunit_test_suites(&xe_guc_log_suite);
diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_lo=
g.c
index fb21874af8b5..78d291ff2cbc 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.c
+++ b/drivers/gpu/drm/xe/xe_guc_log.c
@@ -879,3 +879,7 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *l=
og, enum guc_log_type typ
=20
 	return overflow;
 }
+
+#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_guc_log_kunit.c"
+#endif

--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

