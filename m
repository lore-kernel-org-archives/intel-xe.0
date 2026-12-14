Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562A9606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 22:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HtEccwTU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22C5610ECA2;
	Mon, 14 Dec 2026 22:27:43 +0000 (UTC)
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com
 [209.85.167.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B41E810ECA3
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 22:27:37 +0000 (UTC)
Received: by mail-oi1-f198.google.com with SMTP id
 5614622812f47-57489477aabso112776b6e.1
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 14:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797287257; x=1797892057;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TKHhCVeTSWj23+jLd5Y2yY5lHdvqLGESOz8eWyBoDEI=;
 b=HtEccwTUixZwbUNyfI9d0RA2p6LlFCSQ/1iPWVC2V/slFGZTWFBX84bc69/k3DCdPY
 8E6R+q76WJanfAqqKZM8bcV7Av8T3yBH2Q9BZ1UpuHauFCgno7VgZLfCePKvjglt1AMW
 sciZzC4/CYJVub/JUsILvAq2z4ip3YmXwHxzSq+iKlNmYGQOrcEO4oUbe5jHllXpAJXS
 u7SqZl01ictHuTRdrraCMg5JzNKIuFH4uJLg3cNXCeAthgUS7GGSJTcgqHj85sx2P21Q
 4kVsYCK5bw3Upcyo8YROmCtST+GNgIkestQAZ4Ulm8M+GkQl+Et2t6idoscEl/MaNcsf
 icOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797287257; x=1797892057;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TKHhCVeTSWj23+jLd5Y2yY5lHdvqLGESOz8eWyBoDEI=;
 b=IB6f3AhROGq30USiWmq1/Wl43xUcyoh3U8QCUD5Q9fX68URY9QoI6JPO7mSs0T2QNg
 U/9UMfXrWcDHhqR3HIC8D6pPbRzCCSNQEal+jYp+uVUfT1XngpVoaqI1Mnwo5jYA6Fpe
 wIcvKRCJducoEZEg+N3o6CdN353b5i/zFhTMIrrl7LVPD3wPyiGv1uVOETcsaxCJ+EBw
 FtqyJEinBF7Hs7j0NdroghLMdtoVaVw7/f6NDQS4hd47MKY8J/aqoyZruu9bjO7NDlzf
 RDt9dlLZL5YkppUtzPQYvXMPvWftCXH3wG4yFB2Z76ws085D+Jefaj5WVbSW1FGZfRDH
 mwyw==
X-Gm-Message-State: APuU4Z87JAGYI42tt4Ji9ISx4UlwYOEvAlIfW6hmgzjo0VnIUv25+4LA
 tAT4qZVnkAGvFm5V6pz4Pe3URO/89gsGTLi0PdC2dvyxX3o7/D5G+8EpsXGQv5l5q8+5oxGe6c1
 ArQ==
X-Received: from oacdb25-n1.prod.google.com
 ([2002:a05:6871:cc19:10b0:4a2:ac48:4d59])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1985:b0:56a:bf02:e4aa
 with SMTP id 5614622812f47-57fedb97babmr8842564b6e.23.1797287256662; Mon, 14
 Dec 2026 14:27:36 -0800 (PST)
Date: Mon, 14 Dec 2026 22:27:34 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222734.2474195-1-elkin@google.com>
Subject: [PATCH v2] drm/xe: clear backup ERR_PTR before retrying in
 xe_bo_evict_pinned()
From: Elkin Cruz <elkin@google.com>
To: Matthew Brost <matthew.brost@intel.com>, 
 "=?UTF-8?q?Thomas=20Hellstr=C3=B6m?=" <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
 Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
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
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In xe_bo_evict_pinned(), backup is initialized to bo->backup_obj (NULL)
outside xe_validation_guard(). When xe_bo_init_locked() returns an
ERR_PTR on lock contention (-EDEADLK) or OOM (-ENOMEM),
drm_exec_retry_on_contention(&exec) or
xe_validation_retry_on_oom(&ctx, &ret) restarts the loop while backup
still holds the ERR_PTR. On the retried iteration, "if (!backup)" is
false, passing the ERR_PTR directly to xe_bo_evict_pinned_copy().

Extract ret = PTR_ERR(backup) and reset backup to NULL before
retrying.

Fixes: 844150c255c9 ("drm/xe: Convert pinned suspend eviction for exhaustive eviction")
Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Rebased onto drm-xe-next (7f95ee3475af) to resolve Intel CI ParentTagMismatch; no code changes.

v1: https://lore.kernel.org/r/20261120192050.2868566-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/gpu/drm/xe/xe_bo.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe..35d9df978522 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1768,8 +1768,9 @@ int xe_bo_evict_pinned(struct xe_bo *bo)
 						   XE_BO_FLAG_SYSTEM | XE_BO_FLAG_NEEDS_CPU_ACCESS |
 						   XE_BO_FLAG_PINNED, NULL, &exec);
 			if (IS_ERR(backup)) {
-				drm_exec_retry_on_contention(&exec);
 				ret = PTR_ERR(backup);
+				backup = NULL;
+				drm_exec_retry_on_contention(&exec);
 				xe_validation_retry_on_oom(&ctx, &ret);
 				break;
 			}
-- 
2.56.1.987.g2ec0ab4260-goog

