Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB1D606A32F
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 07:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gFrO7QX5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4791710E3A4;
	Sat, 19 Dec 2026 07:31:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7B2910E3A4
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 07:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797665477; x=1829201477;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/euHkOPvzYzdQFRFbNXnFCBvh/SY2kSoCO1uH6FW7y0=;
 b=gFrO7QX5hBgd60a5fQm4cf1jWxs1qocqyVUAxaaFxvGcJ4SMHMGyJaND
 lmLL7BLUBYMOiA1so+eAH51jICVClz+Dj+K2wOmReszY3D6cGJxKnV0xD
 YghLosoFTsW2HTnqCQkxJ7+U9ffYPXl/uXLJ0d8jDCyWpvutdcB8Ru4Y5
 YDx7cAWwfSWJ+d0KBlb7DfX1/kGkkDF3XhkWi2/DSTesKOz7ysMK12qQ1
 vX3cWl6GvoRM4yOJYUtdyKFtxemi7prQEMSqa9lO1VHS15jDHNa3ailM8
 QLJKhQM7heHxA7F8ne72ZJ2ZBb8n4f9z63LvouhkM7dR3LD3qCYQWX8MK g==;
X-CSE-ConnectionGUID: z0moNYmuRo6nn5u//7zbPQ==
X-CSE-MsgGUID: 5J/XzMfQQ+amYXOwm6WVNw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6832381"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6832381"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 23:31:17 -0800
X-CSE-ConnectionGUID: 4VQjZHuqTZ2iBrVqUxur9w==
X-CSE-MsgGUID: RdoB/gI3RXSXRDnA5PaKVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18349006"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 23:31:14 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 badal.nilawar@intel.com, mallesh.koujalagi@intel.com,
 ravi.kishore.koppuravuri@intel.com,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH 2/2] drm/xe/ras: Ignore errors in reserved stolen memory
Date: Sat, 19 Dec 2026 13:00:54 +0530
Message-ID: <20261219073053.3005934-6-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261219073053.3005934-4-riana.tauro@intel.com>
References: <20261219073053.3005934-4-riana.tauro@intel.com>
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

An uncorrectable error in active stolen memory causes the driver to
request a reset. Firmware then handles the faulty page for the stolen
address, adding it to the permanent offline list and removing it from
the queue.

After the reset, this faulty page lies within reserved stolen memory and
is no longer in use. When reading the permanent list or handling a later
report for the same page, the VRAM fault handler returns -EEXIST. Ignore
the error in this case, since the page is already in firmware's
permanent offline list and is not in active stolen memory.

Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index b759fb11de6d..606d45f0a0af 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -351,10 +351,10 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
 	/*
 	 * Handle return code from address fault handling function:
 	 *  0: Page softofflined, remove from firmware queue
-	 * -EIO: Address belongs to a critical BO/stolen area that cannot be offlined
+	 * -EIO: Address belongs to a critical BO/active stolen memory that cannot be offlined
 	 * -ENOMEM: Failed to allocate BO for soft-offlining the page
-	 * -EEXIST: Address is soft offlined but yet to be offlined by firmware for second
-	 * occurrence
+	 * -EEXIST: Address is already soft offlined and pending firmware offlining on a second
+	 * occurrence, or lies in reserved stolen memory and is ignored
 	 */
 
 	switch (ret) {
@@ -365,6 +365,13 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
 		xe_err(xe, "[RAS]: Page address 0x%llx belongs to critical BO\n", page_address);
 		return ret;
 	case -EEXIST:
+		/* Reserved stolen memory is no longer in use, no action is needed */
+		if (xe_ttm_vram_stolen_reserved(xe, addr)) {
+			xe_dbg(xe, "[RAS]: Page address 0x%llx in reserved stolen memory\n",
+			       page_address);
+			return 0;
+		}
+
 		xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page address 0x%llx\n",
 		       page_address);
 		if (xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT))
-- 
2.47.1

