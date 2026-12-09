Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629AE606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 02:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ffm1BAJR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21C2610E533;
	Wed,  9 Dec 2026 02:48:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B8AF10E165;
 Wed,  9 Dec 2026 02:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796784523; x=1828320523;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=F4BpQ3AOPGM8zFaDvzjVpSkd8Qz/X/VEtFznv0cmBM0=;
 b=ffm1BAJREMy08wkYwMOLUhqUDxPOfrpuWp9C8uBhRQNBTcf7+RTdyi2D
 Emdq7lTYMHE1Ez+96Dc0oFkyvIczeVhahylwQT2+fYnwwzjouDlxkuj6b
 i9HaitEpQF9VhxrcTf10VYglGu/fUv0W29eS0n4akM1baDrgChprQkd+S
 JxFqHe9o2yHfE2Fpw32LYSahJSfHRcqTiX1dkMxGLhk/ffQt0fJZJj5sU
 ckgBkFPuDS6PYtqUFsFdHafuYeWha50CmcxmjHU8QwoJ8F4BK2XPFum1X
 RATpchY8mFCLs3zD19U/ZavKD63YGZmBoDvYkj18/9H1qhtfa4NjsQsAh g==;
X-CSE-ConnectionGUID: UAGipbGGST+Y8nLnnkn3tg==
X-CSE-MsgGUID: Vw9OORWCRGemmZVHe+cauw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5753452"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5753452"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 18:48:43 -0800
X-CSE-ConnectionGUID: RAR6EgY+TuGePLHxg5+KgQ==
X-CSE-MsgGUID: ncOtwKC8TmSVt8QAmPVqxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15649704"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by orviesa009.jf.intel.com with ESMTP; 08 Dec 2026 18:48:39 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH 2/2] drm/i915/hdcp: Clear hdcp_encrypted when disabling an MST
 stream
Date: Wed,  9 Dec 2026 08:17:52 +0530
Message-Id: <20261209024751.2995308-3-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209024751.2995308-1-suraj.kandpal@intel.com>
References: <20261209024751.2995308-1-suraj.kandpal@intel.com>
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

When HDCP 1.4 is disabled on one MST stream while other streams on the
same port are still encrypted, _intel_hdcp_disable() only turns off
stream encryption and returns early, keeping the port encryption
enabled for the other streams. That early return also skips clearing
connector->hdcp.hdcp_encrypted, so the connector still looks HDCP 1.4
encrypted after its stream encryption is gone. intel_hdcp_disable()
can then run the HDCP 1.4 teardown again for a connector that is no
longer encrypted.
This is the HDCP 1.4 counterpart of the same issue in the HDCP 2.2
disable path.
Clear hdcp_encrypted on the early-return path, but only when the
connector is no longer counted in num_streams, i.e. when it is not
ENABLED. During link recovery, intel_hdcp_check_link() calls
_intel_hdcp_disable() while the connector is still ENABLED and counted
in num_streams, so the early return can be taken even when it is the
only stream. Keep the flag in that case so the port is still torn down
later if re-authentication fails.

Fixes: 36e5e7042b20 ("drm/i915: Don't fully disable HDCP on a port if multiple pipes are using it")
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_hdcp.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
index 7aa4f424d542..ac8321995f7b 100644
--- a/drivers/gpu/drm/i915/display/intel_hdcp.c
+++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
@@ -1014,8 +1014,18 @@ static int _intel_hdcp_disable(struct intel_connector *connector)
 		 * don't disable it until it disabled HDCP encryption for
 		 * all connectors in MST topology.
 		 */
-		if (dig_port->hdcp.num_streams > 0)
+		if (dig_port->hdcp.num_streams > 0) {
+			/*
+			 * If this connector is no longer counted in num_streams,
+			 * the remaining streams belong to other connectors and
+			 * this connector's stream is no longer encrypted. During
+			 * link recovery the connector is still ENABLED and keeps
+			 * the flag so the port is torn down later if needed.
+			 */
+			if (hdcp->value != DRM_MODE_CONTENT_PROTECTION_ENABLED)
+				hdcp->hdcp_encrypted = false;
 			return 0;
+		}
 	}
 
 	hdcp->hdcp_encrypted = false;
-- 
2.34.1

