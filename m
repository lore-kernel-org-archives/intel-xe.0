Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1572C606A696
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 22:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R02nIPyF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3ED210E2BE;
	Mon,  7 Dec 2026 22:36:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5F7210E62F
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 22:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796682971; x=1828218971;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=sqQjehj0GcNnmsguG/ygDFijV0Wf6xa2Pzaim6J0oTU=;
 b=R02nIPyFctsinwqY+EkEe/ghOGDqz98BgDEu0e0ANTVd9T2y6EVEc2OE
 wCstaN7JhGLqS0nD18J212yi5N98aerMuKg6RdYeusgzAUa3wrqFaRrV1
 IpSvG/nBM9mY19hej9Ph+YZwCe9T7i/UA55fqtR1BXBByJl0p72hZFx3g
 b7EJnb3ELCNUp189SvnDGNhXV6VOZYKQI0jMg08PE5I3c+0jj+Bh5QlJA
 zqHdhhhAV7rOenTYZ/X1MLNCDibh4p2VJHfu1C0Q+42/PdzM+jNkWHDi2
 Zm+8J3Vp+QXedVNz4NzqmXDmFIJHMy4sx1mKTD/eQNnTIvpyce3ep7YdX Q==;
X-CSE-ConnectionGUID: AF5bNuq+TFmkM2qcpiRSWg==
X-CSE-MsgGUID: MVZg2XFZQ/+fTQOIbrnLgg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5528284"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5528284"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:36:06 -0800
X-CSE-ConnectionGUID: L576JzIpRZOcUSuW9XhVtA==
X-CSE-MsgGUID: iQ7R3b8hS/S1A84a3kjReg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15065451"
Received: from dut4459arlhx.fm.intel.com ([10.105.8.213])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:36:05 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org, rodrigo.vivi@intel.com,
 matthew.brost@intel.com, umesh.nerlige.ramappa@intel.com,
 gustavo.sousa@intel.com, matthew.d.roper@intel.com,
 daniele.ceraolospurio@intel.com, shuicheng.lin@intel.com,
 Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 1/7] drm/xe: Drop redundant CONFIG_CONFIGFS_FS check from
 xe_configfs_debug.h
Date: Mon,  7 Dec 2026 22:36:02 +0000
Message-ID: <20261207223603.74942-10-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207223603.74942-9-stuart.summers@intel.com>
References: <20261207223603.74942-9-stuart.summers@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DRM_XE selects CONFIGFS_FS, so checking CONFIG_DRM_XE_DEBUG alone is
sufficient.

Fixes: 7943f84bdfcf ("drm/xe: Add a new debug focused configfs group")
Signed-off-by: Stuart Summers <stuart.summers@intel.com>
---
 drivers/gpu/drm/xe/xe_configfs_debug.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_configfs_debug.h b/drivers/gpu/drm/xe/xe_configfs_debug.h
index 5f938450aed2..7636bd0187d3 100644
--- a/drivers/gpu/drm/xe/xe_configfs_debug.h
+++ b/drivers/gpu/drm/xe/xe_configfs_debug.h
@@ -5,7 +5,7 @@
 #ifndef _XE_CONFIGFS_DEBUG_H_
 #define _XE_CONFIGFS_DEBUG_H_
 
-#if IS_ENABLED(CONFIG_DRM_XE_DEBUG) && IS_ENABLED(CONFIG_CONFIGFS_FS)
+#if IS_ENABLED(CONFIG_DRM_XE_DEBUG)
 struct config_item_type;
 extern const struct config_item_type xe_configfs_debug_type;
 #endif
-- 
2.43.0

