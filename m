Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D892E606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 02:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YvsXJ6pr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F98310E4DA;
	Wed,  9 Dec 2026 02:48:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9C7E10E112;
 Wed,  9 Dec 2026 02:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796784520; x=1828320520;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=hjWl1xMsYMGWhkIwOGMT09wA3eAHZRT0mTgVxOh1K0I=;
 b=YvsXJ6prOv6pjQszlzr3YcgxIzZSJU6uj7vuaMy3NNE3/XpajsaNIPH4
 ReqZIf1z98hZ+CWYmYj1N+QDFmUZqg0NP73UeZXlUWl1uxHaXkZVeEwRL
 mnYdxKyAH4UgsjjTqlwT/8jU1cBbg+JYjpBfGJE5hs7h8UM9ntQeOYwa6
 9BDaIps1OCeVySeO2i2O1EXHsJwG240sCvckVKibAqEu3VMyTaLxbkxIn
 2su/XbdLi9OG/OvteXPS5HLYXjGxDk5Ih0FpFyF6vZAOq2v+vcDRXVpWk
 7Hp1LO5477Ne+uqSOec4TWdqTPPGZxrDWlUHo2X/e0zeKv/7EaS+96c9o g==;
X-CSE-ConnectionGUID: VVGa8UwZTuOudMOuLv+rvQ==
X-CSE-MsgGUID: PmeDW+ItRAOrkiKPtUWC8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5753450"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5753450"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 18:48:40 -0800
X-CSE-ConnectionGUID: 9Bqxkhj5TTi8wXznGjuCog==
X-CSE-MsgGUID: B6C2nL//RdGz0YtYQQMY2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15649692"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by orviesa009.jf.intel.com with ESMTP; 08 Dec 2026 18:48:37 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH 1/2] drm/i915/hdcp: Clear hdcp2_encrypted when disabling an
 MST stream
Date: Wed,  9 Dec 2026 08:17:51 +0530
Message-Id: <20261209024751.2995308-2-suraj.kandpal@intel.com>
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

When HDCP 2.2 is disabled on one MST stream while other streams on the
same port are still encrypted, _intel_hdcp2_disable() only turns off
stream encryption and returns early, keeping the port authenticated.
That early return also skips clearing connector->hdcp.hdcp2_encrypted,
so the connector still looks encrypted after its stream encryption is
gone.
If that connector later performs a fresh port authentication,
hdcp2_authentication_key_exchange() resets seq_num_v to 0 and the
repeater sends its first RepeaterAuth_Send_ReceiverID_List with
seq_num_v = 0. With the stale flag set,
hdcp2_authenticate_repeater_topology() treats this as a seq_num_v
repeat and every attempt fails. Type 0 content then falls back to
HDCP 1.4, but Type 1 content has no fallback and HDCP cannot be
enabled.
Clear hdcp2_encrypted on the early-return path as well.

Fixes: 899c8762f981 ("drm/i915/hdcp: Configure HDCP2.2 MST steram encryption status")
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_hdcp.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
index 1eb740243bba..7aa4f424d542 100644
--- a/drivers/gpu/drm/i915/display/intel_hdcp.c
+++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
@@ -2136,8 +2136,16 @@ _intel_hdcp2_disable(struct intel_connector *connector, bool hdcp2_link_recovery
 		drm_dbg_kms(display->drm, "HDCP 2.2 transcoder: %s stream encryption disabled\n",
 			    transcoder_name(hdcp->stream_transcoder));
 
-		if (dig_port->hdcp.num_streams > 0 && !hdcp2_link_recovery)
+		/*
+		 * Other streams still keep the port authenticated, but this
+		 * connector's stream is no longer encrypted. Clear the flag so
+		 * a later port authentication from this connector doesn't treat
+		 * the repeater's fresh seq_num_v = 0 as a repeat.
+		 */
+		if (dig_port->hdcp.num_streams > 0 && !hdcp2_link_recovery) {
+			connector->hdcp.hdcp2_encrypted = false;
 			return 0;
+		}
 	}
 
 	ret = hdcp2_disable_encryption(connector);
-- 
2.34.1

