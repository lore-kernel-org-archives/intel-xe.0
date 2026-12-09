Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18A6606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 23:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bgRPC9DS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93A4510ED06;
	Wed,  9 Dec 2026 23:25:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5939F10ECFC
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 23:25:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796858743; x=1828394743;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=j9A9XDtpRMRINhASZd4foKzj3VBOPloiwT+e95P9K4Y=;
 b=bgRPC9DSBbqqydP+xDF8II3Amb681EGMCECOoTatbuiMowZ1lL9gcjKa
 L9LVy2iw+OPDV+thNrj11a4nnOelDYqhMOAOosSB9RLvd29WKlZRkpjyr
 XfhI+f+v8LFTq1g8I23MGAakzymexmlaXAZfzrDNBGREzquBnQoz9CDeK
 +Edah+X0Ru3JjOz2lCo8xkLNTKoaOBV1qq44dtCIpVdbn71tk9bwaSNkY
 mBNThrLywsXEBtCn1UGSjVx8FFe685nIqX/jmjtM+37txn/00t/SGN+ul
 aVpAEmiosees+rI2Dgd0JMFzjNCoe5iutclvvqwAApM0J4fBIOIF0UscA g==;
X-CSE-ConnectionGUID: SSePBnAsR+OHKK6EoPNgsg==
X-CSE-MsgGUID: 0xK+5xBwQvOtqf8ywbAfOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5756723"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5756723"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:25:37 -0800
X-CSE-ConnectionGUID: 20Jitje4TkicomrpszWA1g==
X-CSE-MsgGUID: N2h9Q4KATsC7YortH/7iZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15212318"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:25:36 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: balasubramani.vivekanandan@intel.com, gustavo.sousa@intel.com,
 matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH v4 3/3] drm/xe/eu_stall: Don't clear the buffer address when
 disabling EU stall
Date: Wed,  9 Dec 2026 15:25:31 -0800
Message-ID: <6eefd8a3a264203fd6e1da4d3557bb3e01adbc63.1796858140.git.harish.chegondi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f21b047f78b40ee8a44be3a3d43103e69bbc5809.1796858140.git.harish.chegondi@intel.com>
References: <f21b047f78b40ee8a44be3a3d43103e69bbc5809.1796858140.git.harish.chegondi@intel.com>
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
index c728f8f4f25e..0628f98df394 100644
--- a/drivers/gpu/drm/xe/xe_eu_stall.c
+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
@@ -889,7 +889,7 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 
 	stream->enabled = false;
 
-	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
+	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENABLE_SAMPLING, 0);
 
 	cancel_delayed_work_sync(&stream->buf_poll_work);
 
-- 
2.43.0

