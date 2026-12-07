Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA6F0606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 12:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P4c4GQK/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A51C10F2F9;
	Mon,  7 Dec 2026 12:16:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A59D10F2D0
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 12:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796645766; x=1828181766;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=MKhQDPa+36asORoH5dWfEW+UGL3u9mQihCkI5D1AkUg=;
 b=P4c4GQK/vR/cnpCYbVhVhXyW/Lvbr5NdQrjCD9kh3TN5h32X6CJfvBlo
 hv1IkUS2IIhapZSzBgH68s77ZVywXba/4duP4gZgRiwEhh4QLFoVgQ/tA
 KsZwfjG5v8f0EFopHuX90ziKOeWh3aybzPfntxkaeZ86wnHtOH1llTMVh
 ReLE4HnVvV8og0vB2l28LvMMLwjf9R6Bw/oXTAtbCxgT9HyMsYAfnltFR
 KUJlSQqJgJJ21XA3/w1RhVR2fwPJmSLgTtRVbv4exWySYCG1iGQee8pFb
 /eJ39TOW7l94ht+HEnptxeTa1AaoSN1gih6eHpQ42azkCN3nw0dA3wauz Q==;
X-CSE-ConnectionGUID: OjPiIDNISCqgEZs/13ei3Q==
X-CSE-MsgGUID: LCe6oPrSStOlpr3py2A5Yg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5465505"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5465505"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:16:06 -0800
X-CSE-ConnectionGUID: BFlgOp8zRVi5+i3gTAG1nw==
X-CSE-MsgGUID: Dfi+iorfTq2kdDDAM4SQUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14802185"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:16:04 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v4 2/2] drm/xe/ras: Report page offline list is full at probe
Date: Mon,  7 Dec 2026 17:45:53 +0530
Message-ID: <20261207121550.2274185-6-soham.purkait@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207121550.2274185-4-soham.purkait@intel.com>
References: <20261207121550.2274185-4-soham.purkait@intel.com>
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

During probe, the driver reads the permanently offlined pages from the
firmware's offline list. If the list has reached its maximum number of
entries report that page offline list is full at probe path.

Wedge in runtime when an error actually comes while offlining if the
list is full.

Signed-off-by: Soham Purkait <soham.purkait@intel.com>
---
v1:
 - Add consistent dmesg. (Riana)
v2:
 - Only report if page offline list
   is full at probe. (Rodrigo)
---
 drivers/gpu/drm/xe/xe_ras.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 67a59604b845..3f4fa7f240af 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -473,6 +473,9 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 			return;
 		}
 	} while (common->additional_data);
+
+	if (list_req && state->max_pages && total_pages >= state->max_pages)
+		xe_err(xe, "[RAS]: page offline list is full\n");
 }
 
 /*
-- 
2.43.0

