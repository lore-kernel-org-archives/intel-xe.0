Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B29606A692
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 04:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ekcer91q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D2AD10E4F1;
	Fri,  4 Dec 2026 04:17:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AC2410E4F8
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 04:16:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796357817; x=1827893817;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ZRG+GmFeO1SBmCwDby/xLRFmfO58sP+ybBNYAZZpzYA=;
 b=Ekcer91qzPerQpEArhj5JPInWvunbHqAXi0mdzupJrHSTpmEpv6G/P6P
 9EZb64bSvt+FKSBDaSyP8uwr9DAJu7oWbyvw34yGVpTVH7Lsn3GPXGGjP
 VGxIy908B0cwTW5b4ukt6ObOMk43RCs+rvw4fKaW7f24AkhGuO9Eo1vAu
 0FbAqH3uQm/O5j+fnYhwXRf9L10je3kr+HVbIq1ulGXS48SvifqDPkq4H
 q8kmirFoJz9lt8Tq2BHqS95cAMzJyk0ravp6GO+6yiZhBZjYM7FX9wwWd
 yTVbm9UCVsSCltZr9t2G/lcoMZcWfOo4tLOel7p+uGavHI96uwzCrl6E0 w==;
X-CSE-ConnectionGUID: r6dfb7SkS/uRZPgcIU69Sg==
X-CSE-MsgGUID: W+1NaN5iT9mSIv52A/rAdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5411198"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5411198"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 20:16:57 -0800
X-CSE-ConnectionGUID: BwurcFPoS6WoQDdad7j4GQ==
X-CSE-MsgGUID: 0ftpzBE9Q2id+OfW0YAjNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14353219"
Received: from danielcm-desk1.jf.intel.com ([10.24.81.120])
 by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 20:16:57 -0800
From: Daniel Charles <daniel.charles@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniel Charles <daniel.charles@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH] drm/xe/cri: Drop force_probe requirement
Date: Thu,  3 Dec 2026 20:11:37 -0800
Message-ID: <20261204041137.3798734-1-daniel.charles@intel.com>
X-Mailer: git-send-email 2.43.0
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

Enable Crescent Island support by default by removing its force_probe
requirement. Results on internal CI look stable.

Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Base-commit: f9b8124c80c95744f0510148991dab1a3befffab
Signed-off-by: Daniel Charles <daniel.charles@intel.com>
---
 drivers/gpu/drm/xe/xe_pci.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 9a88520aae3c..00d66ae15407 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -508,7 +508,6 @@ static const struct xe_device_desc cri_desc = {
 			  BIT(XE_LB_FW_OCODE),
 	.max_gt_per_tile = 2,
 	MULTI_LRC_MASK,
-	.require_force_probe = true,
 	.va_bits = 57,
 	.vm_max_level = 4,
 };
-- 
2.43.0

