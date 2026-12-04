Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D280C606A32D
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PsXaJWMG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94929112FE6;
	Fri,  4 Dec 2026 14:47:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41149112FE2
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796395643; x=1827931643;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=erGBoU2/d+BoT57FOhmqDg8Yu/K04X9LMWvwGKkbqxg=;
 b=PsXaJWMGlnZAJJ0jt0Kw464fzy1yxewDiecX67Yqp6FDoVKTzPhaRmw8
 q+DdyFnmEdt8ndQpkfuam3rEgseaGenVsmcveclqUxhMjVxbqQzrR2oxd
 aMyDE9NHFadTS5QKR+zgRPRDfIS6EXEnSQzRork/+Wj8HntTQAP5rCJeF
 JQVUj/htoWN2cvzvzjKc/drpeJEj5MzmgcVeKnjC7EdYJrZQH5sQGc2u+
 2NthUK94/LOtRX3cySMnWqfNgjvz87auZpgroVdt6iIEgaRScMGxYog5g
 0y6ApRmqdFw2p8gffRRaVk5MMXMshqGTxD1ZYP0BRki6aMJtlirlkrsk9 A==;
X-CSE-ConnectionGUID: ni735yw0S3Sud1DCHhiZKw==
X-CSE-MsgGUID: AyMJTwunTw+UKS9Fn1ZoOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5235270"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5235270"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:47:23 -0800
X-CSE-ConnectionGUID: 9KHl7y0lRHix9ONQJETLQw==
X-CSE-MsgGUID: Or8NYZgdTFCvcXPtZ7u+Tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14095719"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by orviesa002.jf.intel.com with ESMTP; 04 Dec 2026 06:47:22 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: daniele.ceraolospurio@intel.com,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC 01/11] drm/xe/pf: Allow VF access to GuC timestamp registers
Date: Fri,  4 Dec 2026 20:17:14 +0530
Message-ID: <20261204144712.3520695-14-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
References: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GuC log snapshot reads registers to record the GuC timestamp for the
captured log. Add both registers to the PF runtime register allowlist
so VFs can read the timestamp.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
index fba2d5e1e94c..29249e6f7d41 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
@@ -115,6 +115,8 @@ static const struct xe_reg ver_35_runtime_regs[] = {
 	XE3P_XPC_GT_COMPUTE_DSS_3,	/* _MMIO(0x9160) */
 	SERVICE_COPY_ENABLE,		/* _MMIO(0x9170) */
 	RESOURCE_COPY_ENABLE,		/* _MMIO(0x9174) */
+	GUC_PMTIMESTAMP_LO,             /* _MMIO(0xc3e8) */
+	GUC_PMTIMESTAMP_HI,             /* _MMIO(0xc3ec) */
 };
 
 static const struct xe_reg *pick_runtime_regs(struct xe_device *xe, unsigned int *count)
-- 
2.53.0

