Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EA5606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 23:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCVCcaLg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E766510EB38;
	Wed, 23 Dec 2026 23:04:48 +0000 (UTC)
Received: from mgamail.intel.com (unknown [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5583E10EB35
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 23:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798067081; x=1829603081;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=53rx26Hn13oDS3qMTsu8kcU8oCAbL3D0bgAlolFEPkQ=;
 b=ZCVCcaLgk0Iv2CsrL0aOAubkucWS9b7KT3FQG74mY50GW96qXyuPCYTI
 Ejst4wy4kh7KoFK/iOvomWWVTdXTbwZ/XUG8Z8S8wAvFiXDVIy7/a8pVA
 MtM3QMgzzJp7mHXGgpe1ieA+uuIOdc7DCdbsZxMm1Bs93ZzJxaZsBZXna
 Ty7x8/CN3PLwyNR9GIiZ1ezgrniUYtgI1iyIkPKvKkvoN74pjBjoRHR+1
 LLjehKvbwyjkOrQSQyQ9gXkeABPOJLKBED037u0MsE95f+gEo7OvOAJ/8
 rGz2GLKLBRnyjC2gnYh2x/SUIk3KgRG4ovHc0CraSxnjzQV+GeQNS8GWn A==;
X-CSE-ConnectionGUID: vhC3E7HFTty4Gxpbpa5jiw==
X-CSE-MsgGUID: 6bglzvQmRnuPgX9PgcJ57Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7181856"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7181856"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:04:08 -0800
X-CSE-ConnectionGUID: ZZIUql8RQDWANomgxgDpNA==
X-CSE-MsgGUID: fnYLSP/JQ4yaqzwaJnzGKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="21057978"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:04:07 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v5 7/7] drm/xe/gsc: define GSC for WCL
Date: Wed, 23 Dec 2026 23:03:52 +0000
Message-ID: <20261223230344.241619-16-daniele.ceraolospurio@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
References: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The WCL GSC has the same compatibility version as the PTL one. The PTL
GSC works on WCL, but not the other way around, so the new define is
restricted to the WCL subplatform while the old one is left working on
all PTL and derivatives.

Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
Cc: Julia Filipchuk <julia.filipchuk@intel.com>
---
 drivers/gpu/drm/xe/xe_uc_fw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
index 189173b1886d..d6a22b709348 100644
--- a/drivers/gpu/drm/xe/xe_uc_fw.c
+++ b/drivers/gpu/drm/xe/xe_uc_fw.c
@@ -151,6 +151,7 @@ struct fw_blobs_by_type {
 #define XE_GSC_FIRMWARE_DEFS(fw_def, major_ver)		\
 	fw_def(NOVALAKE_P,	ANY,			major_ver(xe,	nvl,	108, 1, 0))	\
 	fw_def(NOVALAKE_S,	ANY,			major_ver(xe,	nvl,	108, 1, 0))	\
+	fw_def(PANTHERLAKE,	PANTHERLAKE_WCL,	major_ver(xe,	wcl,	105, 1, 0))	\
 	fw_def(PANTHERLAKE,	ANY,			major_ver(xe,	ptl,	105, 1, 0))	\
 	fw_def(LUNARLAKE,	ANY,			major_ver(xe,	lnl,	104, 1, 0))	\
 	fw_def(METEORLAKE,	ANY,			major_ver(i915,	mtl,	102, 1, 0))
-- 
2.53.0

