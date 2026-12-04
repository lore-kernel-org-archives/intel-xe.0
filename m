Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88409606A696
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 19:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SuYzgDfx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4ED0910EC67;
	Fri,  4 Dec 2026 19:42:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D384B10EC73
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 19:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796413347; x=1827949347;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=FXae1nMlv7VLRrp+spwvFV/uPYWRBaj26zo0OTFQuac=;
 b=SuYzgDfxXnIlzT/iBh206Wfafq8SLAc02+Bgc6LNLfquagKCbAeQ8Rll
 jfDe5J1lmh/ICjnBzm83j1z1dGg6uUFZi3Xkv5hXzK2vcae5zMVVeSfqH
 hqvLUHVNthezaZRFUvlI7kvBd3xHOlwTRRFCxfeDEisBwWqBxDZJOXqoE
 zs5g3WH7DZLjMUhBQCq2wAwvsv3VkbdytJ1TLHwV7+5R04Q48y04mqaLI
 xR46IoZqkgOevyoBKHmR3zoFV0ra1rnrKegYhjFDF5NWNwNafL2Ze2Q/8
 NoP87Fr3w9+cKaNMfKfzu8eUc3q6k+ZCoMPl+uNZdzfYtuOFfGlRi6ipp Q==;
X-CSE-ConnectionGUID: ZeUHkYS6QxOVBxpJvdBsZA==
X-CSE-MsgGUID: q2HrNw6uSE2DjjDCocOGIw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="20206"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="20206"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:35:16 -0800
X-CSE-ConnectionGUID: mlCufltuQcCa5nJH8A5rDw==
X-CSE-MsgGUID: WsciPY9xQqKXlYVJhk8lkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="13974360"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:35:15 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v3 6/6] drm/xe/gsc: define GSC for WCL
Date: Fri,  4 Dec 2026 19:35:03 +0000
Message-ID: <20261204193456.1035581-14-daniele.ceraolospurio@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204193456.1035581-8-daniele.ceraolospurio@intel.com>
References: <20261204193456.1035581-8-daniele.ceraolospurio@intel.com>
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 0e892d55b830..19bb0130f845 100644
--- a/drivers/gpu/drm/xe/xe_uc_fw.c
+++ b/drivers/gpu/drm/xe/xe_uc_fw.c
@@ -151,6 +151,7 @@ struct fw_blobs_by_type {
 #define XE_GSC_FIRMWARE_DEFS(fw_def, major_ver)		\
 	fw_def(NOVALAKE_P,	SUBPLATFORM_ANY,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\
 	fw_def(NOVALAKE_S,	SUBPLATFORM_ANY,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\
+	fw_def(PANTHERLAKE,	SUBPLATFORM_WILDCATLAKE, major_ver(xe,	gsc,	wcl,	105, 1, 0))	\
 	fw_def(PANTHERLAKE,	SUBPLATFORM_ANY,	major_ver(xe,	gsc,	ptl,	105, 1, 0))	\
 	fw_def(LUNARLAKE,	SUBPLATFORM_ANY,	major_ver(xe,	gsc,	lnl,	104, 1, 0))	\
 	fw_def(METEORLAKE,	SUBPLATFORM_ANY,	major_ver(i915,	gsc,	mtl,	102, 1, 0))
-- 
2.53.0

