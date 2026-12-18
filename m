Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA65606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 12:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mJ5aiakm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5739110E54B;
	Fri, 18 Dec 2026 12:19:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B915A10E54B;
 Fri, 18 Dec 2026 12:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797596388; x=1829132388;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=XIrDVQiJd88LtsffVK9yIEr2399Z/4Ieo86JTSitg8o=;
 b=mJ5aiakmHe0d1KMp3/4L8BGx5VTnYjd0CS65kJzPS210hai7F4PxpY1p
 /nLo9MuSDwGvRUTod0LGY8E1qRGmNzLMMYU/N7hRsPnCY3hZ1Y38+zOV+
 igr4ETNaJmuK10kGMm7qAIDMOxT686aWNrtxTlpeGKdmobTcDw87OkmRB
 gMUXG9x+bHTNSvx9N3bFM/iqEGTyyPHcWlZtu11oHPcGhLcq4w4gAUUIC
 d+/e9Z8WJnEkGRIY+txWS1u7SPJ7PmUHYXIawOloLbwXgUVMpSW/auLSB
 r6F2Ywrs1JvvsA+dMYOp/lHDEWzd4f3ZMfMoBuEl5C6FMP8zFnE08KnGF A==;
X-CSE-ConnectionGUID: rzczSdE7SDKp77TdlxxzqA==
X-CSE-MsgGUID: Ob80GHsrR+q4c/NgWk9Qog==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1512550"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1512550"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:19:47 -0800
X-CSE-ConnectionGUID: izjbyxQqRl+2Fi0HHy85PA==
X-CSE-MsgGUID: Y8vLkmjXTYiW/gqroX3vxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19961189"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa013.fm.intel.com with ESMTP; 18 Dec 2026 04:19:45 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Mika Kahola <mika.kahola@intel.com>, stable@vger.kernel.org,
 Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH v2] drm/i915/dsi: Allow 5 ms for link readiness
Date: Fri, 18 Dec 2026 12:19:43 +0000
Message-ID: <20261218121943.3767135-1-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some DSI panels take longer than 2.5 ms to assert LINK_READY.
Increase the wait timeout to 5 ms to accommodate them.

v2: Add stable@vger.kernel.org (Jani)

Cc: stable@vger.kernel.org
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
Acked-by: Jani Nikula <jani.nikula@intel.com>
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

