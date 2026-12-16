Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC92606A326
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 06:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j7TY4eSA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2F6310E361;
	Wed, 16 Dec 2026 06:37:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5DC910E399
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 06:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797403068; x=1828939068;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5kCrtjzFMi31yk3zGbzs9nmhHoNS9tv6L7nUMDhIlt0=;
 b=j7TY4eSAw1XlrHIsGRZ7RBCXDsNJJxosYJC+djzz5BNY1MUO6/K4iEqM
 qtt9p8TBO20U+IWyhZzdrmrspP1U+0+vzBvRwpxhZct3xUoxUoYDUnB3Y
 ELMMGif6Y7VuQTZ03+o9aiEi8IzUyB8OTaF1DZAgCgFZYa7r3pnPyoCJM
 XwfWWeLVUvegzMqSLzb1F2Ws39I4qieT89xNao/HWShErJW02x2Ee7pYO
 PL44jfVGnWvyAZkOkmdA6QBwNEI1qP4iXJc4zZAs6IwSUtAoR2/FnsalN
 5zr1a7U+IetwGpriIkFPlOsUtP0k4J4DFCrlsco5DEISxjAMDG7kFpQXf Q==;
X-CSE-ConnectionGUID: nj0OwskPTgazuHeaAsvA4A==
X-CSE-MsgGUID: vVyRG9ZGROWvxUSCOeyQZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6355469"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6355469"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:37:47 -0800
X-CSE-ConnectionGUID: j1nx5EgBT0KB8cy2Pcym0g==
X-CSE-MsgGUID: /b0D+0LHRqmqqPZfmENbUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17735573"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:37:45 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com,
 mallesh.koujalagi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v11 2/3] drm/xe/ras: Skip page offline processing if page
 offline policy is disabled
Date: Wed, 16 Dec 2026 12:07:35 +0530
Message-ID: <20261216063732.922450-7-soham.purkait@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216063732.922450-5-soham.purkait@intel.com>
References: <20261216063732.922450-5-soham.purkait@intel.com>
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

Fetching and handling the offline list and queue serves no purpose when
the vram page offline policy is disabled.

Fixes: 6d8ad0217f9d ("drm/xe/xe_ras: Add support to query page offline queue and list")

Signed-off-by: Soham Purkait <soham.purkait@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 9568c41b0a69..7760a0d77804 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -423,6 +423,9 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 	size_t rlen;
 	int ret, i;
 
+	if (!xe_ras_get_enable_vram_page_offline(xe))
+		return;
+
 	list_req = req;
 
 	xe_sysctrl_create_command(&command, XE_SYSCTRL_GROUP_GFSP, cmd, req, req_size, resp,
-- 
2.43.0

