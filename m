Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EF6606A32E
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 09:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d0vPd82a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE76610E5AE;
	Tue,  1 Dec 2026 09:46:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26EFF10E5AE
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 09:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796118366; x=1827654366;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=t6SbTITuQeRacP3Zmy9JKWnabYrChuwglKf3yPgA3hs=;
 b=d0vPd82ac/DvIBzhJpIjkDRCfXeCvJoOGdlPrQrE86pmSIdip09dTo4G
 QkXT6SVc23qnNz0hwsTSZmODQRSeURpibTyFgs5oU6BXJxwTFB7u9XTez
 dBB4Dk8ZHKVLQ7s06kXTSza2I4jvQGB4qmBwj6aAIbCaGke0mnrwBR2lp
 G2sgSyYQoyPQy85wPhYZD1Q9nxqHmNDHt0Ob3uiW38mPHgRM/7OiWfal9
 oDjz94UAUSB6FCZcujVNgnkVAv/xLetTbOjI70uRoh1Hdg0ZYkjQ0gXmD
 Lf50tCauFdln18GhupEP7jWwWnNm863Feww3oG8rk+XD1qMHqA14owvq6 w==;
X-CSE-ConnectionGUID: 1EQxSH1qTw2bY0d8Db3uAg==
X-CSE-MsgGUID: r1o86xtTTsSezZ+IdnEh0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4872287"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4872287"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:46:06 -0800
X-CSE-ConnectionGUID: ogr+ezhbQsCI1v841uQHzA==
X-CSE-MsgGUID: 8j4Fud4FSMud8a+Sf7QNKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13487301"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:46:03 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 badal.nilawar@intel.com, ravi.kishore.koppuravuri@intel.com,
 mallesh.koujalagi@intel.com, soham.purkait@intel.com,
 tejas.upadhyay@intel.com
Subject: [PATCH v5 1/4] drm/xe/ras: Fail probe if the device is wedged
Date: Tue,  1 Dec 2026 15:15:51 +0530
Message-ID: <20261201094549.3158286-7-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261201094549.3158286-6-riana.tauro@intel.com>
References: <20261201094549.3158286-6-riana.tauro@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RAS error processing during probe may wedge the device when errors like
Punit, CSC and Memory errors are reported.
Stop initialization and fail probe for such errors.

Fixes: 573f9e7ed1a9 ("drm/xe/xe_ras: Handle uncorrectable SoC Internal errors")
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index d14ee40d0440..b75294401af8 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -1526,6 +1526,10 @@ int xe_ras_init(struct xe_device *xe)
 	 */
 	xe_ras_process_errors(xe);
 
+	/* Fail probe if the device is already wedged due to errors */
+	if (xe_wedged(xe))
+		return -ENOTRECOVERABLE;
+
 	ret = devm_device_add_group(xe->drm.dev, &gpu_health_group);
 	if (ret)
 		return ret;
-- 
2.47.1

