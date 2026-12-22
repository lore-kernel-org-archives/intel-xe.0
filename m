Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3FF606A333
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 16:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bj80g+G6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36C2710FB87;
	Tue, 22 Dec 2026 16:50:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 219FF10FB7F
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 16:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797958216; x=1829494216;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=iwMR7PYhMlAy62LQ2nbmxZbmNXESgsVWdQv8iaBKR1E=;
 b=bj80g+G6flmX787l7+REm0dymwsG3AT+Mym6Vrmq9ltMt6BjaI94FpTG
 i3o5xaphl8XAi/R0CHQ1Wkv0aYxbR5RqxERPX9vYym69ZtUREUbM14Q0q
 /Spz85uBhP2zKx6TD8QjX8YEoAoNEgkoaGtw5iFJfYheULbqqnNHiy5Pl
 1owQgb5JjunEbaPdlcH7YCPRPBHKIAmGiQFUUTV1Qpl9C+VOnIYOyUuEw
 xpCEplfhOUEOMlA8kic7jX+Gl3qRfE5naK8WBDVLtn0UInCmHg5hUOAFj
 UUsfa3UA3v3My9QgustyRIXyvVVZb7qmdP0wuf/JlBYAVhqKuC/ozFnd0 w==;
X-CSE-ConnectionGUID: djxx1/MLSwGiNmkqHGtFRA==
X-CSE-MsgGUID: Bo/VYDGIQsuqZAP5SXmTyg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7007298"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7007298"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 08:50:16 -0800
X-CSE-ConnectionGUID: 8dQYM5RoQkyZop+/7toN/A==
X-CSE-MsgGUID: Gd6AhRoURRaY64kD1WRB8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20810289"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa011.fm.intel.com with ESMTP; 22 Dec 2026 08:50:14 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v6 4/8] drm/xe/oa: Wait out the preemption hold-off when
 draining the stream
Date: Tue, 22 Dec 2026 22:25:23 +0530
Message-ID: <20261222165518.2200388-14-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TDR now holds off a job that has not started for up to the
preemption hold-off bound before escalating. On RCS with the 7.5s
compute preempt timeout this exceeds the job timeout plus one second
that xe_oa_stream_drain() waits for the last OA batch, so the stream can
be torn down while the batch is still pending and later reprograms OA.

Wait for the hold-off bound on top of the job timeout.

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_oa.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
index 081ff077ab45..8045dd33f330 100644
--- a/drivers/gpu/drm/xe/xe_oa.c
+++ b/drivers/gpu/drm/xe/xe_oa.c
@@ -898,6 +898,8 @@ static void xe_oa_stream_drain(struct xe_oa_stream *stream)
 	 * queue to prevent that, the TDR of a killed kernel exec queue resets the GT.
 	 */
 	timeout = msecs_to_jiffies(q->sched_props.job_timeout_ms) + HZ;
+	/* An unstarted batch may be held off by preemption before its TDR resolves it */
+	timeout += usecs_to_jiffies(xe_exec_queue_preempt_hold_off_us(q));
 	if (!dma_fence_wait_timeout(stream->last_fence, false, timeout))
 		drm_err(&stream->oa->xe->drm, "Timed out waiting for OA batch\n");
 }
-- 
2.43.0

