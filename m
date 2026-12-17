Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8DD1606A329
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jd9ENO/i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67BAC10FD0D;
	Thu, 17 Dec 2026 04:43:26 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3122510F934
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 04:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482598;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=sIcZEKLS8A4qYWH+Nvm+atiY3+xflz0SkGHt2VcqoF0=;
 b=Jd9ENO/iXO3ELiafbUYEvKb71trMMXsOT0/PgpcQovnZai92P3qqfC1wy3fFDl+LZfMHAI
 HH1GeUbjFNrsWwvydKp93ijdQSpmsiCYMMfcEh9sUZY0BErqS5ZsqDPvz6zvS51tSoo6FO
 54fFbI+4GJT+JPrylj9maOkvr6cDops=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-642-gBhHbso1NaWoTCTvgZmIqQ-1; Thu, 17 Dec 2026 04:43:16 +0000
X-MC-Unique: gBhHbso1NaWoTCTvgZmIqQ-1
X-Mimecast-MFC-AGG-ID: gBhHbso1NaWoTCTvgZmIqQ_1797482595
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-5c3b24a8b89so83280e87.2
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 20:43:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482595; x=1798087395;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sIcZEKLS8A4qYWH+Nvm+atiY3+xflz0SkGHt2VcqoF0=;
 b=yvzfpGhFpZ6DR1a3cqB5A4dCI9EJ8rVjtMH8kYO0DKz0B+aTfY9RXlHTuxpD4/9GKC
 /pDT7OI/4ceAaT8ZzRL7IhBDMcLwiwlAEnXF6bFo/nQ5WLGLn5wiRPEITsNRDQXy3dnf
 A4pAz11/7S5ISsUes7mnHVqmN74FPOgbkRTLsyspzGxSqMh0+hwmyttZbzfhYL3GvBdb
 Teukqgm/eGHtyERjy0JTZDyJv1cscngrlSiRmmrbIhpOy4ZmkOJ7e0X+lJDXdGxuYCs/
 wyYcaJNH0CSpVI9nrW72h+M1vGIkJ3CtONJUZZdh8qWgpWRHLpszkysDwskzyQ4tE1GZ
 us6g==
X-Forwarded-Encrypted: i=1;
 AL+hErGHbDqt9gwgWKcOU5zRy4MaO6gC3xkEltiAoLGvEWpAobpq1UPn7yIbzHOpC4NdyHIwMEVmIRLQoA==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEU4yFuFrDMLIlTxEGJ2N0MDkfa6UDOjYsx8afP5F+rcvMdwkGL
 n/LzJG8FBlq+GxPDGHBG1a4up3+1wELvQMegonmxiwKw25Q/06YjKq/01BEK4c9Lp3VjjyLTmnK
 BVOE2sVEQYgU+XxQuLInj3OMYEq4j/xnENjE6EWmL4EXIcPSl0ehI9ELqMS3S2a1VfKE=
X-Gm-Gg: AZFdTZduRLawAnjPC6n4Jn6+ue/jby3GwVVWVL6+Vciizo7UNxgzTYJB0OmigjTQ097
 qgzEJJ+f1jSt75FCyASa9NQW20Yhwzm75bzfVNRYvpcLwoDCY0rA2NUeaCvj3N7YVMPYZIx2De7
 7oYoNc5C+tt4b3HEcmAraqkTkRpNhu+pY91gJuiCP3aqARTWSIgWeyF7fvpuJQa76Xj/6GxoP3o
 Tcnb/2DpCYERASDY+BEs/gGZ0v1T0NvzC0Iw7qni8tCO0A1q3qkVfxlXrERxrz2eq85njSCeh9x
 A7+O75DVe3rwjON0+TloCRBtbzKkdbKvYicUO/58nBPMSOCPJGkBfTJUgyTDiFeqIo8cWfVEElk
 Th/kgwYyr/M6gB103ShEI4jKG83V0U/e7W13298xjYjkM1hmt92MSLU+4Zg7YERi4F4ASGU7A7S
 7Mi4Ux
X-Received: by 2002:a05:6512:b98:b0:5c3:3776:a345 with SMTP id
 2adb3069b0e04-5c55af1f37dmr188702e87.61.1797482595126; 
 Wed, 16 Dec 2026 20:43:15 -0800 (PST)
X-Received: by 2002:a05:6512:b98:b0:5c3:3776:a345 with SMTP id
 2adb3069b0e04-5c55af1f37dmr188684e87.61.1797482594615; 
 Wed, 16 Dec 2026 20:43:14 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:43:13 -0800 (PST)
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
Subject: [PATCH v19 12/19] selftests/mm: hmm-tests: read through a second
 mirror after fault back
Date: Thu, 17 Dec 2026 06:42:01 +0200
Message-ID: <20261217044208.3464597-13-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: fGtYsEJIZuKkHPVwEZAb7xjEtOYT8zxHcEB43H4p9f4_1797482595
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

Migrate pages to device memory through the fixture's mirror, read them
through a second open of the device, fault them back from the CPU and
change them, then read again through the second mirror. It has to
fault the pages again and see the new data, not keep the backing pages
of the device memory that was freed.

Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 tools/testing/selftests/mm/hmm-tests.c | 59 ++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/tools/testing/selftests/mm/hmm-tests.c b/tools/testing/selftests/mm/hmm-tests.c
index e5f273ca84c1..6f2b1950376e 100644
--- a/tools/testing/selftests/mm/hmm-tests.c
+++ b/tools/testing/selftests/mm/hmm-tests.c
@@ -937,6 +937,65 @@ TEST_F(hmm, migrate)
 	hmm_buffer_free(buffer);
 }
 
+/*
+ * A second open of the device is a second mirror. After reading device
+ * private pages migrated by the first one, it must not keep their backing
+ * pages once the CPU faults the pages back: it has to fault them again.
+ */
+TEST_F(hmm, migrate_second_fd)
+{
+	struct hmm_buffer *buffer;
+	unsigned long npages;
+	unsigned long size;
+	unsigned long i;
+	int *ptr;
+	int fd2;
+	int ret;
+
+	if (hmm_is_coherent_type(variant->device_number))
+		SKIP(return, "CPU accesses don't migrate device coherent pages back");
+
+	npages = 4;
+	size = npages << self->page_shift;
+
+	buffer = hmm_buffer_alloc(size, size,
+				  PROT_READ | PROT_WRITE,
+				  MAP_PRIVATE | MAP_ANONYMOUS, -1);
+	ASSERT_NE(buffer, NULL);
+
+	for (i = 0, ptr = buffer->ptr; i < size / sizeof(*ptr); ++i)
+		ptr[i] = i;
+
+	/* Migrate to device memory through the first mirror. */
+	ret = hmm_migrate_sys_to_dev(self->fd, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+
+	/* Read the device private pages through a second mirror. */
+	fd2 = hmm_open(variant->device_number);
+	ASSERT_GE(fd2, 0);
+	ret = hmm_dmirror_cmd(fd2, HMM_DMIRROR_READ, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+	for (i = 0, ptr = buffer->mirror; i < size / sizeof(*ptr); ++i)
+		ASSERT_EQ(ptr[i], i);
+
+	/* Fault the pages back to system memory and change them. */
+	for (i = 0, ptr = buffer->ptr; i < size / sizeof(*ptr); ++i)
+		ptr[i] = -i;
+
+	/* The second mirror must fault again and see the new data. */
+	ret = hmm_dmirror_cmd(fd2, HMM_DMIRROR_READ, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+	ASSERT_EQ(buffer->faults, 1);
+	for (i = 0, ptr = buffer->mirror; i < size / sizeof(*ptr); ++i)
+		ASSERT_EQ(ptr[i], -i);
+
+	ASSERT_EQ(close(fd2), 0);
+	hmm_buffer_free(buffer);
+}
+
 /*
  * Migrate private file memory to device private memory.
  */
-- 
2.55.0

