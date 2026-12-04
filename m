Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4EA606A322
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C70h6/2I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9799910E845;
	Fri,  4 Dec 2026 14:12:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3317E10E845
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796393563; x=1827929563;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=GLD4arSG40h8hJGLi/VGGfOlp7oyctpHC20ndpgpXTM=;
 b=C70h6/2I+l+r0Lxe+nIwKwC6edFDYXPSOoCPZRONDNNgiDN3RQ6HEtWw
 tYX4yExox8y1dThoockyAlLA7sXxVdogfYelwK8b/Ox4I7wPNx+CrAwVr
 MaKvddfW8h4hj2NLy88d68AVhqlohvYuc8lYZFNGBnG9OcZd9zIxbMHdN
 GsEF5GnBodQtvNNJlYyd2tHQ8YEvzTr2v6HMOGy8HLUZztTUgHb9FvyO/
 +mt718RZfg/429iWyg2V7UNHaaZLMlTMAjYxQJ754Phe1KWThxNdeKcz2
 EN6sahiQo56ZfD95i2d1pVt2QLgPw0aaiTO+UkUjBiKjEjPOpofKLjiRi g==;
X-CSE-ConnectionGUID: oxb2JqFNSX+fXYSU41GkHw==
X-CSE-MsgGUID: xJ0KOdiSSv2Cf5jB7N9KUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5381248"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5381248"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:08:03 -0800
X-CSE-ConnectionGUID: cLwN1rKQR0yGIgnW6v90/g==
X-CSE-MsgGUID: +LnUspNCQXmjTGhED1G2Xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14478469"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa009.jf.intel.com with ESMTP; 04 Dec 2026 06:08:00 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v3 2/3] drm/xe/ras: Downgrade repeated page removal message to
 debug
Date: Fri,  4 Dec 2026 19:37:51 +0530
Message-ID: <20261204140748.2397546-7-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204140748.2397546-5-mallesh.koujalagi@intel.com>
References: <20261204140748.2397546-5-mallesh.koujalagi@intel.com>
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

Repeated errors on pages already hard-offlined by firmware only trigger
removal from the offline queue. Log these events at debug level to
avoid unnecessary dmesg noise.

Keep info-level logging for other page removals.

Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 9a591b0ca41d..df1e3901b4e0 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -308,6 +308,9 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 		if (ret)
 			xe_err(xe, "[RAS]: Failed to store offlined page 0x%llx: %d\n",
 			       page_address, ret);
+	} else if (page_is_hard_offlined(xe, page_address)) {
+		xe_dbg(xe, "[RAS]: Page address 0x%llx already offlined, removed from queue\n",
+		       page_address);
 	} else {
 		xe_info(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
 	}
-- 
2.48.1

