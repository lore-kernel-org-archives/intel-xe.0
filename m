Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E17C606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 23:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GDVhBFE2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5131112765;
	Wed,  9 Dec 2026 23:53:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E3AC10ECFC
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 23:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796860383; x=1828396383;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=vuAqkJMgMj9GdP3foZclGM/fJ7ScYKvivon3DNboQ/U=;
 b=GDVhBFE2l0WYu4NVLkbavDXtcl0Y55p/iTrWQBWsNL6+v92Ys9ivYjz6
 ze2bhwwBW3kKVriTH/s9WlvwKlqgInn2Ne359MYFQyCQAts+oJcbA5tkz
 m0NFNeV3xLnN/BWofsr1ffk53y0DrEESYDY7dCM6nQSCHA/qbv1ixbv2A
 AahR3k0pnL4QkFCApifnFUqgpWRnItG7LAuOtwDVmpByS8vQqELd/bhXA
 ddZ4VaqCnf737m0X3tfrUj5+PUoezc6bQULs6Iuq+YugWRzmcdlp5mWl4
 dcyRsj1Ebtg6aFk7W93pXp2Qmc04wF6T41hIkYmuclHIFhkaDtdM+XkgU w==;
X-CSE-ConnectionGUID: rRlOOvj5QhCFPXtlVewWQg==
X-CSE-MsgGUID: JhRxCpLnThSlUvYZjoyFpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5861379"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5861379"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:52:52 -0800
X-CSE-ConnectionGUID: jkCpgc1aR4ieNCmgRheiYA==
X-CSE-MsgGUID: j7UkKeB7SEGx3m/FVl4kEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15219256"
Received: from mdroper-desk1.fm.intel.com (HELO [127.0.1.1]) ([10.121.64.167])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:52:53 -0800
From: Matt Roper <matthew.d.roper@intel.com>
Date: Wed, 09 Dec 2026 15:52:44 -0800
Subject: [PATCH 4/5] drm/xe/mcr: Determine OADDRM steering from first
 engine's SCMI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-engines_per_scmi-v1-4-727f612b7bc0@intel.com>
References: <20261209-engines_per_scmi-v1-0-727f612b7bc0@intel.com>
In-Reply-To: <20261209-engines_per_scmi-v1-0-727f612b7bc0@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matt Roper <matthew.d.roper@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2171;
 i=matthew.d.roper@intel.com; h=from:subject:message-id;
 bh=dIHU+4aVpF13CpU4YlUsQ1L5Adxd+GSz8Jzu9l1Ecbs=;
 b=owEBbQKS/ZANAwAKAU15JAXIcpAEAcsmYgBrGenTKvmjnVEzQkbW16aCoJZtnBcsjGanjqTQ6
 fALbzi+m5eJAjMEAAEKAB0WIQTCZ8MJRH/rTz8hbaxNeSQFyHKQBAUCaxnp0wAKCRBNeSQFyHKQ
 BPkfD/0Zmh07g/V13yayIbHrL7ZVIHzPW7uMBgcKZv6Of7Q2nojfwa/aJnRc0jyEy9rl8HgzKut
 CAlgRi8FOToALRODoFDVEKmJD4+2eOvTikEi7dnxqW2i8gFUG5w+gUNYsuP77U1HpqxfTlKrodW
 RmowBw9hSaNZjMC8qAHPRZq/vrDsAIdL2+xdO9Cs1pQRS98WBPiv/ufb127PPsDocRB3Mo0HNr8
 6ZNJUTLLn5KC9uROTq2pHjwpr9B/nFGVuc5GIPDowJbgQrWVSQj9Ra7/b7kJxmviAQ6ykixP7Mp
 I6GZYtgxHu5H9LZxKza3hHMIvQtQVU34n0JwkPkOIK2SFtU+ulGUi/5cnufQ5WEKBzp1hASBGto
 /J5j+4fT9b6uKCIP/NdCQybx6vXhhATTSMNJ8NANPB9GZE4d24gY+XqIiFvdW5+4ZtA7Oa62GLe
 0hM/egbC2aa/uVDydaTFvEehJEjtudFTHzHgZmeGu/T0d5GyVl1TAsa0lvAAlpZuyW5fhu6jfVS
 Sqyn3Gx0bnebiiqhJYSELNiZEyMwzplDjfyEaEt+Q/ZdbGzDK1MZ5NGLn0HVtQaNrA1s27FsyzR
 Rk/sI0tBW28vbRGGsbXJD/zF0yPQyV0Th3Refy3yP3xsURb2Vfl8Su86+qGZydRGIL6y8Pf1pl7
 /18DdzzatB97j5w==
X-Developer-Key: i=matthew.d.roper@intel.com; a=openpgp;
 fpr=C267C309447FEB4F3F216DAC4D792405C8729004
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The groupid used for steering of OADDRM register ranges corresponds to
the SCMI number; the simplest way to find a non-terminated steering
target is to just use the SCMI number associated with the first media
engine.

If we somehow wind up with _all_ media engines fused off, then it
doesn't matter what target we pick since all SCMIs are fused off and all
possible targets will result in terminated MCR reads.

Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_mcr.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_mcr.c b/drivers/gpu/drm/xe/xe_gt_mcr.c
index 1949bf7d370ac..3119b11270acd 100644
--- a/drivers/gpu/drm/xe/xe_gt_mcr.c
+++ b/drivers/gpu/drm/xe/xe_gt_mcr.c
@@ -443,19 +443,23 @@ static void init_steering_dss(struct xe_gt *gt)
 
 static void init_steering_oaddrm(struct xe_gt *gt)
 {
-	u64 hwe_mask = XE_HW_ENGINE_VCS0 | XE_HW_ENGINE_VECS0;
+	u32 vcs_mask = gt->info.engine_mask & XE_HW_ENGINE_VCS_MASK;
+	u32 vecs_mask = gt->info.engine_mask & XE_HW_ENGINE_VECS_MASK;
 
-	/* TODO: Add 'VD per SCMI' and 'VE per SCMI' values into 'struct xe_media_desc' */
-	if (MEDIA_VERx100(gt_to_xe(gt)) >= 3500)
-		hwe_mask |= XE_HW_ENGINE_VCS1 | XE_HW_ENGINE_VECS1;
 	/*
-	 * First instance is only terminated if the entire first media slice
-	 * is absent (i.e., no engines in hwe_mask).
+	 * If all media engines are fused off, OADDRM steering doesn't matter
+	 * since all register instances will be terminated.
 	 */
-	if (gt->info.engine_mask & hwe_mask)
-		gt->steering[OADDRM].group_target = 0;
-	else
-		gt->steering[OADDRM].group_target = 1;
+	if (!vcs_mask && !vecs_mask)
+		return;
+
+	/*
+	 * OADDRM steering group targets the SCMI number.  Just use the
+	 * SCMI associated with the first non-fused-off media engine.
+	 */
+	gt->steering[OADDRM].group_target = vcs_mask ?
+		__ffs(vcs_mask >> XE_HW_ENGINE_VCS0) / gt->info.physical_vd_per_scmi :
+		__ffs(vecs_mask >> XE_HW_ENGINE_VECS0) / gt->info.physical_ve_per_scmi;
 
 	gt->steering[OADDRM].instance_target = 0;	/* unused */
 }

-- 
2.43.0

