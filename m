Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DFF606A330
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 11:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KcHHwUoi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 695FB10F0D4;
	Tue, 29 Dec 2026 11:28:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A97410ED9D
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 11:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798543681; x=1830079681;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=jooAEtboK/oIZvXPONnsks2bSBJNmE+L9h8WZ0UnAFE=;
 b=KcHHwUoikEC8XC46kZ4ADiB0dXyStrzD9bxXNcpqQzmSd2+/8+tL8r92
 E7m1V2sznBFgorxOof8t2UGGK2KAbEu6h5WCH2Ltuv5IsVqM4sBGsYjah
 fNXMg25SK0lo26CuyWBO0k6o3YAhc0UVNL4cXfoxR5mbP7bp2G5n3nLxm
 +o3Gj/Agg2+lxU8SNYjfMekV0HoKFJ/lrtgWsE6Uva8kGjT9kSTqQ5iNV
 LbuRipV1vdf2Zb5lzidLKUjIosFkHl9aGj8Wtb2GcljQQW99uzkM6tl6Y
 3fddUW1Sy+DgWmkz/vxPg3Wc92Urnuc3xQsRMD/rS9ThiHTRLJPomFNZY A==;
X-CSE-ConnectionGUID: ToV05DPTQx+4Y8OZoVCKqw==
X-CSE-MsgGUID: /K9JfFxCShmfPZwYQiGtPw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7476577"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7476577"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:27:59 -0800
X-CSE-ConnectionGUID: i+HOTPWLSZ+eSrrGdyaCSg==
X-CSE-MsgGUID: M0/dc89ASWu3zHdj9+066Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22392409"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 03:27:58 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC v3 01/11] drm/xe/guc: Skip GuC timestamp reads on VFs for
 unsupported GFX families
Date: Tue, 29 Dec 2026 16:57:47 +0530
Message-ID: <20261229112745.3342836-14-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GuC timestamp registers are not accessible to VFs on current GFX
families. Skip reading these registers when capturing GuC log snapshots on
current GFX families. Use ~0ULL to indicate an unavailable timestamp, as is
already done when forcewake acquisition fails.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
V2->V3:
- New commit.
---
 drivers/gpu/drm/xe/xe_guc_log.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
index 550b16f7cfa2..2e384befcc62 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.c
+++ b/drivers/gpu/drm/xe/xe_guc_log.c
@@ -224,7 +224,8 @@ struct xe_guc_log_snapshot *xe_guc_log_snapshot_capture(struct xe_guc_log *log,
 	}
 
 	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FW_GT);
-	if (!fw_ref.domains)
+	if (!fw_ref.domains ||
+	    (IS_SRIOV_VF(xe) && GRAPHICS_VER(xe) < 40))
 		snapshot->stamp = ~0ULL;
 	else
 		snapshot->stamp = xe_mmio_read64_2x32(&gt->mmio, GUC_PMTIMESTAMP_LO);
-- 
2.53.0

