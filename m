Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8AE606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 07:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E8dJgeFy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CCE910FF99;
	Wed,  9 Dec 2026 07:14:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4043310FF99
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 07:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796800492; x=1828336492;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=c1kqNr/BF499115dQ0JLJUwNNFK0vdSbIrNBYHO49E0=;
 b=E8dJgeFyVHJq4FkSaVLBBNT6q86Oh66gNPlHOT6E1/e7r+yuev+6Oxd8
 0k4pQJctTGs+k5he2BUlK1utB2440MgEUx5Dr8n54FdfRcVcg0DV3tfJw
 UJ8dZ3tVK29s8XNlPcsEga73wWHgWX30sPBIF5egMxXmPseV7Lwfl+8ps
 fqdqVnsTtX+Dz3RR6tAIjvqgjjOFJH73P/80TcB3wF/H9nvoZlW9uEYyF
 +InbHIfJvjWFSdBcQDdTGpZyYuZBQIdiA2fdEmhTs5XOO2eNKhssXv8Ma
 auOK8it+0NAsHjwW4hort7+wUazs2aVPDzr3FC7lofCZo4rvzz7LnnQJP Q==;
X-CSE-ConnectionGUID: UsXW8SUQQPC8C1HJKQnHXw==
X-CSE-MsgGUID: EorQ7cIBS4G7O744Vvgk4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5805347"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5805347"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:14:47 -0800
X-CSE-ConnectionGUID: 1W4HgCDCT6Sg4B6BwaxDlA==
X-CSE-MsgGUID: dd+5TAWBQ16ftikMeNOpCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="14987138"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:14:46 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: balasubramani.vivekanandan@intel.com, gustavo.sousa@intel.com,
 matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH v3 3/3] drm/xe/eu_stall: Don't clear the buffer address when
 disabling EU stall
Date: Tue,  8 Dec 2026 23:14:35 -0800
Message-ID: <59c1207793a02c23650008efa10375aab37695de.1796799920.git.harish.chegondi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <4e8b63b35b64c226ca7057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com>
References: <4e8b63b35b64c226ca7057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com>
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

Do not clear the EU stall data buffer base address when disabling
EU stall sampling. There can be memory writes to the EU stall buffer
in progress when EU stall is disabled. Clearing the buffer address in
the register can cause any in progress memory writes to error.
Use xe_gt_mcr_multicast_rmw() to clear just the enable bit.

Bspec: 60997
Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
Fixes: 9a0b11d4cf3b ("drm/xe/eustall: Add support to init, enable and disable EU stall sampling")
---
 drivers/gpu/drm/xe/xe_eu_stall.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
index 4ebfc0b27025..fa4fd9949acd 100644
--- a/drivers/gpu/drm/xe/xe_eu_stall.c
+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
@@ -886,7 +886,7 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 
 	stream->enabled = false;
 
-	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
+	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENABLE_SAMPLING, 0);
 
 	cancel_delayed_work_sync(&stream->buf_poll_work);
 
-- 
2.43.0

