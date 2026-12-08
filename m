Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32796606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 05:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y9aXufbH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E45A010EB05;
	Tue,  8 Dec 2026 05:37:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D72DE10E612;
 Tue,  8 Dec 2026 05:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796708248; x=1828244248;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=GB5BLheiGFpsQj061v5W0qO+LKdD85uAzPUhdunkOUY=;
 b=Y9aXufbH1/rM9XotuVfyH3iAn2P1yh9vwKNWo5u/TGUKu0nNaGxjuhrZ
 2T73Lwo3p7vHR+R586Xwrrjvmy9/9pR+ekos23z1VKPZngE2XVhCwE44o
 MVB/1hxsZyufThUysqy0n/YkQDLj7g4s1ackc7/zu3uzqzUeSbwvT9VMe
 WHY5W6etGI88tGMblHbgQCrtx4vpDQxxUGk0DRDSrAxNvMHjLT3ywlsWm
 geASffE1WbuA0SQuQpHGi/Lbn0JRk5rcfTE84Auw4GkO05kq9gwWSckoZ
 jzaoS05fjvmarwTDU/mSh7VXCyAjBVYZfL6lYWt7DiKuQysrGitg5Xp89 w==;
X-CSE-ConnectionGUID: MKRkuKksQIuQOQtnbL3/+Q==
X-CSE-MsgGUID: Wt9YEuwDSfifNVcHcfcM/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="58997"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="58997"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 21:37:27 -0800
X-CSE-ConnectionGUID: 8hJfLI96QA6Ojl81gDxDuw==
X-CSE-MsgGUID: iiaMrS7NRJyx/yEB/QWN/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15101436"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by orviesa001.jf.intel.com with ESMTP; 07 Dec 2026 21:37:26 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>,
 Manasi Navare <navaremanasi@google.com>
Subject: [PATCH 3/4] drm/i915/hdcp: Reject Type 1 on MST with an HDCP1.x sink
 in the topology
Date: Tue,  8 Dec 2026 11:07:14 +0530
Message-Id: <20261208053714.2232045-4-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208053714.2232045-1-suraj.kandpal@intel.com>
References: <20261208053714.2232045-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On MST HDCP2.2 is authenticated once per port through the branch
device and the same stream type is applied to every stream on it.
An HDCP1.x sink anywhere in the topology makes the branch report
HDCP1_DEVICE_DOWNSTREAM, so Type 1 fails for all streams, including
the ones going to HDCP2.2 sinks.
The atomic check only looks at the connector being committed, so a
Type 1 request on the HDCP2.2 sink still passes and userspace has to
wait for the authentication retries to fail before it can fall back
to Type 0.
Also reject Type 1 when any connector on the same MST port is cached
as an HDCP1.x only sink.

Suggested-by: Manasi Navare <navaremanasi@google.com>
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_hdcp.c | 34 +++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
index a9ff8660aa73..63d53ed9af07 100644
--- a/drivers/gpu/drm/i915/display/intel_hdcp.c
+++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
@@ -2745,6 +2745,37 @@ void intel_hdcp_cleanup(struct intel_connector *connector)
 	mutex_unlock(&hdcp->mutex);
 }
 
+/*
+ * On MST the whole topology is authenticated through the branch device, and
+ * an HDCP1.x sink anywhere in it rules out Type 1 for every stream on the port.
+ */
+static bool intel_hdcp_mst_type1_possible(struct intel_connector *connector)
+{
+	struct intel_display *display = to_intel_display(connector);
+	struct drm_connector_list_iter conn_iter;
+	struct intel_connector *iter;
+	bool possible = true;
+
+	drm_connector_list_iter_begin(display->drm, &conn_iter);
+	for_each_intel_connector_iter(iter, &conn_iter) {
+		if (iter->mst.dp != connector->mst.dp ||
+		    drm_connector_is_unregistered(&iter->base))
+			continue;
+
+		if (iter->hdcp.sink_capability == INTEL_HDCP_SINK_HDCP1) {
+			drm_dbg_kms(display->drm,
+				    "[CONNECTOR:%d:%s] HDCP1.x sink [CONNECTOR:%d:%s] on the same MST topology\n",
+				    connector->base.base.id, connector->base.name,
+				    iter->base.base.id, iter->base.name);
+			possible = false;
+			break;
+		}
+	}
+	drm_connector_list_iter_end(&conn_iter);
+
+	return possible;
+}
+
 static bool intel_hdcp_type1_possible(struct intel_connector *connector)
 {
 	struct intel_hdcp *hdcp = &connector->hdcp;
@@ -2755,6 +2786,9 @@ static bool intel_hdcp_type1_possible(struct intel_connector *connector)
 	if (hdcp->sink_capability == INTEL_HDCP_SINK_HDCP1)
 		return false;
 
+	if (connector->mst.dp && !intel_hdcp_mst_type1_possible(connector))
+		return false;
+
 	return true;
 }
 
-- 
2.34.1

