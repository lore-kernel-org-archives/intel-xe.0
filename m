Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E30C606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 02:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dL+Ywesd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C14988CE4;
	Wed, 16 Dec 2026 02:56:47 +0000 (UTC)
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com
 [209.85.210.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DF0110E323
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 02:56:40 +0000 (UTC)
Received: by mail-ot1-f69.google.com with SMTP id
 46e09a7af769-863475627f7so1611203a34.0
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 18:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797389799; x=1797994599;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oCPfuehTX2wpUEU8ZZ7kViHUrlAh7aEdkMLWDJeyqSc=;
 b=dL+Ywesdh8BXIsuYua7ZWNZ+OG18sZwYfZTP4c2fYA38Lj5WsqwXyIlk8Mxlps9PF+
 8Jkdf579/ISBhQ6URuPJDZGD+VLhlxNt/Fm2QO8DA5imE8JhUH2Ip2mNMuwKydD1b+uD
 jbz92N4nZVwg9kW0RT4Wz4lliY1HHxBJtRYEDiJGIS8gWDMZZue4Z0WQMBVvm7u82LNU
 sMdfO92xA7qRec8ZnW75vvGB8ubbMxcd/m7udgIb7DLfwwcyXMziRDwVp0rBxjoB1SyS
 sNIp3npL/Ru2r6ValE9mPiXt6NjSKgT6HYKbqOUvaPbvoCaST2b80k45jz0Vf9y+FDEQ
 iIrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797389799; x=1797994599;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oCPfuehTX2wpUEU8ZZ7kViHUrlAh7aEdkMLWDJeyqSc=;
 b=VME6ibJVTpmnl5CNqGCML8ntgxCPGBMHojSpn+4TndtMA0+Lruz8+CdyhFoLCoVedu
 yh1YXw6voJq5QqVl+JKJjedRhUGkqp2v8xmvb83rrYowfQ4rA38Sd9/VHi6ddib3reJl
 0PBJGsO/pyq1amYKLQwckCRgVj++nm/BWYq4+YXnLtyl1OS5ijFz7ls0uqR9T2mkuqeN
 IGlP+QffZCBm3bNz5UUjdXczbzsQFam6HVjiiQLy718V2IfXz6vSv8qYEXCG0u/b+VaF
 jtUZ9SneGMtd1WLu6nCtISOdxLD/fP8aOXOwWLP8UoAl1ZNLNjFSEu16rpcHg2pjtBzm
 ySdw==
X-Gm-Message-State: AB4q+uHH1pUsxjonZ8ldwvZbrLTyCuRQRu6/SzGOujQ3DLi2t83ade0F
 Su63Fl1GxI7I2bjqA+S+IdXBoMric0xfbwvJdPTSQBtNE/o/EpsJXBVWeTrTVnrYiuIaFRsILQM
 WTBv3JgFSDz4DC8kg5VtqGhgfZ1ZTtBgg5kpfLx3HB2ya009tfHzUtJPxpDn5jkMuxAGCgX92D7
 nMRkSXTw6slM2y2Mrz8D2GPYpjXwh164NP+DrlCIudsa/yauXY3r+UONuDKg==
X-Received: from iobim12.prod.google.com
 ([2002:a05:6602:6d0c:b0:9c4:a4a1:b54d])
 (user=ryanneph job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1e8c:b0:71c:5a4f:cb with SMTP id
 006d021491bc7-71ff7ec51cfmr555024eaf.87.1797389798759; 
 Tue, 15 Dec 2026 18:56:38 -0800 (PST)
Date: Tue, 15 Dec 2026 18:56:09 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAMn9IWsC/x3MQQqAIBBA0avErBNSKaKrRIhOkw2FhVJE0d2Tl
 m/x/wOJIlOCrngg0smJt5AhywJwtsGT4DEbVKUaqWQt/IFm3bzB+QiLSXyT0NTiJJ22rXaQwz3
 SxNc/7Yf3/QCT2CGqZAAAAA==
X-Change-Id: 20261215-guc_log_chunk_size-3e8cf1b3a83b
X-Developer-Key: i=ryanneph@google.com; a=openpgp;
 fpr=10046FDF459A0F9DD68C9C04313B8636EEDD116A
X-Developer-Signature: v=1; a=openpgp-sha256; l=1872; i=ryanneph@google.com;
 h=from:subject:message-id; bh=y17qeLti7HxUOI/zHhsoBeL0qKw5Uu6XgVnkTmqVcsM=;
 b=owEBbQKS/ZANAwAKATE7hjbu3RFqAcsmYgBrIf3k42OBxu1lqq1DFV7bGFtcugCn5j6UfvITm
 JNbWA6pqJmJAjMEAAEKAB0WIQQQBG/fRZoPndaMnAQxO4Y27t0RagUCayH95AAKCRAxO4Y27t0R
 aiNGEACHT+ULOf4AbiTnTooNEoxE/uz7Itdoy6zCoV9I9be0PD6gzUPpIr9K9NXXI/D2W0zD+TX
 ErBqdf3zTMNhSX988cJ9Q+Ov3ixjfvyKH2ZJtDkjmoqsLYcFNlWeh+MBc4jY8M3C5M2mQPj359z
 FIYc8YUTlS7y5zV9awun7JvsXVWrCYwn86ou0KnsbKfkJxjS8urRVKo8XeHnyGBXwwi+8g4qKJx
 PshFiw1oElTY2yNhIrTl6rUcqZkbFyMFNXTPDbSpC8Ee5rlkDaDmJm/VvoiwkArvNY3IJSS/Ew2
 HtZ5uuIMKwGboVijLscOi18/h3kJKznlhgTpJjXpsQjQk0rxe4avEztLxUSIgRmX9+QjAld1PUn
 CMpq5PGk/638GRoLW/Ky3SadylU5S/aRryKVVGY0dfCI53xBeSfjQnXMVcIykcyQCPkUDCffWXt
 pc5291hfvjOtJ8Fg/lRuTvDbBXHOIc52gnNMHmgY9MOsS0LIotxAKe6L0MhCrKgcf+MISWTwQ9J
 CPtMR2Ea8cctXkkkfG4+WayK/qspbT0oHZb5yMZPVYbueMr5sd3e/JO2Jg4nnvAdJUHGHapC33i
 J7hZqEn/j1KMqGo+Ct52fiFjD4h3GQhYQ2l00U2en6ABHhaRyzIedjKUbcNgIUofvsQyhFK+hep
 wWi+L0sO84qBuvw==
X-Mailer: b4 0.14.3
Message-ID: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
Subject: [PATCH 0/3] drm/xe/guc: Fix crash dump chunk overrun and lower chunk
 size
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

GuC log snapshot capture currently allocates GUC_LOG_CHUNK_SIZE (SZ_2M,
order-9) buffers. During GPU hang devcoredump capture, this runs under
GFP_ATOMIC and fails reliably on memory-fragmented systems, dropping
the GuC log from devcoredumps.

Lowering GUC_LOG_CHUNK_SIZE to SZ_16K avoids high-order atomic
allocation failures, but exposes a latent out-of-bounds read in
xe_guc_log_add_crash_dump(), which scanned past the end of the first
chunk instead of walking chunk boundaries.

This series:
1. Fixes the chunk-boundary overrun in xe_guc_log_add_crash_dump().
2. Adds KUnit tests covering single-chunk, multi-chunk, and
   chunk-aligned snapshot-end crash dump ranges.
3. Reduces GUC_LOG_CHUNK_SIZE from SZ_2M to SZ_16K with compile-time
   bounds checks and __GFP_RETRY_MAYFAIL on non-atomic allocations to
   prevent allocation during crash dumps from triggering OOM kills.

Testing:
- KUnit: `./tools/testing/kunit/kunit.py run --kunitconfig drivers/gpu/drm/xe xe_guc_log`
  (verified all cases fail as expected on the unpatched OOB bug and pass
  at both SZ_2M and SZ_16K after Patch 1).
- Hardware: On ADL-N and PTL, force order-9/-10 fragmentation, then
  trigger gpu hang to exercise devcoredump capture.

Signed-off-by: Ryan Neph <ryanneph@google.com>
---
Ryan Neph (3):
      drm/xe/guc: Fix chunk boundary overrun in crash dump check
      drm/xe/tests: Add KUnit tests for GuC log crash dump
      drm/xe/guc: Reduce GuC log snapshot chunk size to 16 KiB

 drivers/gpu/drm/xe/tests/xe_guc_log_kunit.c | 199 ++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_log.c             |  87 +++++++-----
 2 files changed, 252 insertions(+), 34 deletions(-)
---
base-commit: 58a892034de79697e6bb5015841d04ac529cc440
change-id: 20261215-guc_log_chunk_size-3e8cf1b3a83b

Best regards,
-- 
Ryan Neph <ryanneph@google.com>

