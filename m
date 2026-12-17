Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E4B606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 00:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gSW9Fz3T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C329112C1E;
	Thu, 17 Dec 2026 00:25:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58B6210EF7A
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 00:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797467110; x=1829003110;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=sqQjehj0GcNnmsguG/ygDFijV0Wf6xa2Pzaim6J0oTU=;
 b=gSW9Fz3Tw4ZFFhhOu1PpUzZ9jqNVsd2liK+elxDCdh5NvKFEcMV/VMen
 2fSP9sX2uyDEUVVpRSyxB8kq7AWdCkKidlKRoQ8CkgptikKa0Fcb8O7B2
 JyWDu8vR+VxFp3xTUYlJ0PEBZdtNpzfX1PsF2PXVyjZrZv6FB/Cg0vUYD
 /LROQFKfmgO1HWpBucjYl08yQDmFGZEG3if54xrSY+P72ODhB9Y2hIrWd
 zv3Zaj13rlgK3zb6DCRyDBZJFn5KBJe6iglSxpM7gTfj3utU7qRcFX+gt
 yM4Xh35uT0uUwL55Suojh/NabsPbxYVvvp/F4hqq6kQflwgMh+XmqcO9p g==;
X-CSE-ConnectionGUID: YeNTwBFuTfqmtyRyA+I5xQ==
X-CSE-MsgGUID: 0fU+DvRRRZiKmn4q1x/c3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6454782"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6454782"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 16:25:09 -0800
X-CSE-ConnectionGUID: eLCCC/Y9Sry3MoGM9yhUKA==
X-CSE-MsgGUID: rc75p9C5SyuJgqxav/Cfiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17562961"
Received: from dut4463arlhx.fm.intel.com ([10.105.10.112])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 16:25:08 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org, rodrigo.vivi@intel.com,
 matthew.brost@intel.com, umesh.nerlige.ramappa@intel.com,
 gustavo.sousa@intel.com, matthew.d.roper@intel.com,
 daniele.ceraolospurio@intel.com, shuicheng.lin@intel.com,
 fei.yang@intel.com, Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 1/7] drm/xe: Drop redundant CONFIG_CONFIGFS_FS check from
 xe_configfs_debug.h
Date: Thu, 17 Dec 2026 00:25:05 +0000
Message-ID: <20261217002505.916684-10-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217002505.916684-9-stuart.summers@intel.com>
References: <20261217002505.916684-9-stuart.summers@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

