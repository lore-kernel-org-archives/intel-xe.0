Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E347606A31F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 09:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H0Bdzqgx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 482B610F0D2;
	Mon,  7 Dec 2026 09:16:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9A3410F0D2
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 09:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796634998; x=1828170998;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Fn0LwQoEZN6T+6ldWoEqZgDu+IRuUeuKOYcKpPolk3w=;
 b=H0BdzqgxzSXyB/fJJIWe7lzFbKwx9tBrcHp3UPh9Wv9C1+2H5TNiSUsO
 vwamWP7Isn7JARD77m1hCDOCJ4ouTBenqGQDG/Ez/VNBp+VoYF7oUE6Y3
 pXX6s4Se0hfyHY6jaqEG45IPdVR4ZrJr+V0b+rfkrODrzNQqMCLgglGrm
 +9y1Yp9H6WueQUMCM8l1rtNHnmiF2NJOEK0PYBScx/YbPk3AQ4AEuypSD
 WZ/DnIYMP3HimJ+nA2KWzsBRO4fWM3qosoB61ECHb5u5WLuTgi3+IL9VX
 rs/P+P6GYiEYZqoQ20NHMU0xvOYTCRFTGCGXA2LEU3D0mw6ktb4D/jRju A==;
X-CSE-ConnectionGUID: MXB1xwGDStOq2Am3tYxG+A==
X-CSE-MsgGUID: GvLKtEieS8iv2eXsyuFLtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5522062"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5522062"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 01:16:38 -0800
X-CSE-ConnectionGUID: 4yTfqdKuTPOLxIwMem/6hw==
X-CSE-MsgGUID: lDEysRP+SSePoNNSkyY+TA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14911204"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 01:16:35 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v4 3/4] drm/xe/ras: Reduce log level for page actions
Date: Mon,  7 Dec 2026 14:46:24 +0530
Message-ID: <20261207091620.2425242-9-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207091620.2425242-6-mallesh.koujalagi@intel.com>
References: <20261207091620.2425242-6-mallesh.koujalagi@intel.com>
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

Successful page offlining and queue removal messages do not indicate an
error and can generate unnecessary dmesg noise.

Log these messages at debug level instead of info level.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
v3:
- Change xe_info to xe_dbg. (Riana)
---
 drivers/gpu/drm/xe/xe_ras.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 117cec3d0f2e..fb78bc1f7743 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -301,7 +301,7 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 	}
 
 	if (action == XE_RAS_PAGE_ACTION_OFFLINE) {
-		xe_info(xe, "[RAS]: Page address 0x%llx offlined\n", page_address);
+		xe_dbg(xe, "[RAS]: Page address 0x%llx offlined\n", page_address);
 		ret = xa_err(xa_store(&state->offlined_pages,
 				      page_address >> XE_PTE_SHIFT,
 				      XE_RAS_PAGE_OFFLINED, GFP_KERNEL));
@@ -312,7 +312,7 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 		xe_dbg(xe, "[RAS]: Page address 0x%llx already offlined, removed from queue\n",
 		       page_address);
 	} else {
-		xe_info(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
+		xe_dbg(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
 	}
 
 	return 0;
-- 
2.48.1

