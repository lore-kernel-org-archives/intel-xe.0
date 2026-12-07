Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A455606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 09:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NcuTpMqR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4043310F0DA;
	Mon,  7 Dec 2026 09:16:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC58010F0D6
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 09:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796634994; x=1828170994;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=D2mVbVV2z6Ij1giALltp4UNp5hJF7bTw35tqWqcXtqI=;
 b=NcuTpMqRQIya5m76nIJmRmYaCtzqLthKx8m1RfRkwuC618QuZSYydOYD
 OH0Ij4YdDro7OGyScQfwnQcaunRsZllWSw+bMh7rdJbco15ZfumfY+Fyr
 dXMi8BzwXhvl7yRI1ZkIHfy1jTk6eiurRfPZO1AO+JTQfDKHYfD2goU9e
 85d0jBrOunYVwVnMPZG7qWMWAMnNKapsQ0et2nbwETo7J51qSUJhzSK+l
 wZ2CdM28shxB4NChzMDXw+m/5ziRGc6L0MJuLAI0K6+FKHju9yAxWNqra
 iPX3QtjlldifeUJSZ7V3BpA7E8EiSF+t7rBA2ccIhYbxPI17UhyJwSfeD A==;
X-CSE-ConnectionGUID: ZRhE7afhTfqHzDHq0gpNPQ==
X-CSE-MsgGUID: dgZ3SvTBSXGvSZslSogrlg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5522059"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5522059"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 01:16:34 -0800
X-CSE-ConnectionGUID: 9lPL9lztTcK9VkHbTr+MGA==
X-CSE-MsgGUID: k4viHJGBToGuycfok5SO9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14911190"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 01:16:32 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v4 2/4] drm/xe/ras: Downgrade repeated page removal message to
 debug
Date: Mon,  7 Dec 2026 14:46:23 +0530
Message-ID: <20261207091620.2425242-8-mallesh.koujalagi@intel.com>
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
index 9c52d67eb8e0..117cec3d0f2e 100644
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

