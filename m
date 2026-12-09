Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05C6606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 12:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PnJoEeQP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 093151121F9;
	Wed,  9 Dec 2026 12:04:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60F4911220B;
 Wed,  9 Dec 2026 12:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796817835; x=1828353835;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=NUjBbeQykF/dVnRqckiwO8LyOBjPS2Zj6MLJ5d1rUOU=;
 b=PnJoEeQPX86gKB0G6QM2+s5TF/mwj5QmLxck5cKGh+zolFN3n6nKjq07
 MvAiIBld6g58Lta/zAK5Qi9YPbJSXpBEOr49UVR/j/owlj5j7bKBHhlV6
 yyAvhtoZbSPeJ/1hKRjq//ETSoG342sCCr/9/GBDvytYDEePNcvWYY0qv
 qASgfHHx4oHrhQO172n8I2/jbeY1+f/fLbS/oKYECxJxqOHaXkMPofqtN
 twl+KEd8m1BY+vmWmXPAq3wcIthqOyDr1jF74q+brhKYQpY/DrSkw8wUC
 EUeAXIYWqA588bDtyGEl7CU0eWjlL9AthoSlxKdWjbFZ7jmdq5kaSczI4 g==;
X-CSE-ConnectionGUID: HUlsSgkhSjiaSinhanPT1A==
X-CSE-MsgGUID: AFTYt6vHRV6fOHXBXgrltg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5691025"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5691025"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 04:03:54 -0800
X-CSE-ConnectionGUID: o1zQWcDNSoiY44juOODMWw==
X-CSE-MsgGUID: DJcOH92qSnKhDwN5DMBSDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15777293"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by orviesa009.jf.intel.com with ESMTP; 09 Dec 2026 04:03:53 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH] drm/i915/dsi: Allow 5 ms for link readiness
Date: Wed,  9 Dec 2026 12:03:41 +0000
Message-ID: <20261209120341.2026634-1-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some DSI panels take longer than 2.5 ms to assert LINK_READY.
Increase the wait timeout to 5 ms to accommodate them.

Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 drivers/gpu/drm/i915/display/icl_dsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/icl_dsi.c b/drivers/gpu/drm/i915/display/icl_dsi.c
index ea0cdb7822f39..921939ffa7ea8 100644
--- a/drivers/gpu/drm/i915/display/icl_dsi.c
+++ b/drivers/gpu/drm/i915/display/icl_dsi.c
@@ -864,7 +864,7 @@ gen11_dsi_configure_transcoder(struct intel_encoder *encoder,
 
 		ret = intel_de_wait_for_set_us(display,
 					       DSI_TRANS_FUNC_CONF(dsi_trans),
-					       LINK_READY, 2500);
+					       LINK_READY, 5000);
 		if (ret)
 			drm_err(display->drm, "DSI link not ready\n");
 	}
-- 
2.43.0

