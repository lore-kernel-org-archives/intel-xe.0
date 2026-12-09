Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EA1606A330
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 02:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ct5rLJQ4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 31F6810F6E2;
	Wed,  9 Dec 2026 02:55:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7860510E59D;
 Wed,  9 Dec 2026 02:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796784904; x=1828320904;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=XB9PiHhluAAS/OSliSbqZnvE03HV0PUiwoRUbJpV4dk=;
 b=Ct5rLJQ4zrCguC+6Lc6ixNmMn/Ua7nzChhvJObQxwRSzhrEFmfveLReF
 LCmNqOs9sxQMsjlN7W2IaZSw/S9SwsnYib1hKXczOxCJ4g46+yMNy2Equ
 y+LSCXpN5FdDJNHVarxIPMIs1sB4ZAHxGMKJRrjFuUT90Eaj4hK9nIjdm
 ZdXzDmAMQ26lBoHnUMTf9Tu8EWKRqYG3lYgclC7mZeiUhoA5bvt6HFA1Q
 IqRt8lq++w3LvclXYWTTUQVEdIiYCiqk+PMQtgF3nbkdSAPTJdwIUTbk8
 Ho9W8IdMzyKeADWi8F6HA9UrO5NYB7iXymQzURlA1xf6LSfo6oAjdyy26 w==;
X-CSE-ConnectionGUID: RpIrpSFWQzqmUEMsxMeJSQ==
X-CSE-MsgGUID: tF+IoMuqQSaiif3WJC8c6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5790880"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5790880"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 18:55:04 -0800
X-CSE-ConnectionGUID: c9UhI2iHQjiomRciDfLLXg==
X-CSE-MsgGUID: UEgJPzduQ6OgoYwEZPDEOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15753675"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa010.fm.intel.com with ESMTP; 08 Dec 2026 18:55:01 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v3 15/17] drm/i915/dp: Apply link training fallback to the
 whole tile group
Date: Wed,  9 Dec 2026 08:24:27 +0530
Message-Id: <20261209025429.2998691-16-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209025429.2998691-1-suraj.kandpal@intel.com>
References: <20261209025429.2998691-1-suraj.kandpal@intel.com>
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

Link training fallback only limits the link of the connector that
failed. The next modeset then trains that tile at a lower rate than
the others, and the tiles can no longer be synced together, with port
sync or with pipelock.

When a tile in a sync group falls back, apply the same max link limits
to the other tiles of the group, so they all retrain with the same link
config and stay synced. Only update the tiles that are part of the
commit, as their link caps are serialized against detect by waiting for
this commit. A tile driven on its own keeps the fallback to itself.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
v2 -> v3:
- Spread the fallback in any sync group, port sync or pipelock (Ankit)

v1 -> v2:
- Only update the tiles in the atomic state (Sashiko)

 .../drm/i915/display/intel_dp_link_training.c | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index 1efc78b329a6..53b49febf902 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -1984,6 +1984,44 @@ int intel_dp_get_link_train_fallback_values(struct intel_dp *intel_dp,
 	return err;
 }
 
+static void intel_dp_tile_group_fallback(struct intel_atomic_state *state,
+					 struct intel_dp *intel_dp,
+					 const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+	struct intel_connector *connector = intel_dp->attached_connector;
+	struct intel_digital_connector_state *conn_state;
+	struct intel_dp_link_config max_link_limits;
+	struct intel_connector *iter;
+	int i;
+
+	if (!intel_crtc_in_sync_group(crtc_state))
+		return;
+
+	intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits);
+
+	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {
+		struct intel_crtc *iter_crtc = to_intel_crtc(conn_state->base.crtc);
+		const struct intel_crtc_state *iter_crtc_state;
+		struct intel_dp *iter_dp;
+
+		if (iter == connector || !iter_crtc ||
+		    iter->base.tile_group != connector->base.tile_group)
+			continue;
+
+		iter_crtc_state = intel_atomic_get_new_crtc_state(state, iter_crtc);
+		if (!iter_crtc_state || !intel_crtc_in_sync_group(iter_crtc_state))
+			continue;
+
+		iter_dp = intel_attached_dp(iter);
+
+		if (!intel_dp_link_caps_set_max_limits(iter_dp->link.caps, &max_link_limits))
+			drm_dbg_kms(display->drm,
+				    "[CONNECTOR:%d:%s] Can't limit link to match tile group\n",
+				    iter->base.base.id, iter->base.name);
+	}
+}
+
 static bool intel_dp_schedule_fallback_link_training(struct intel_atomic_state *state,
 						     struct intel_dp *intel_dp,
 						     const struct intel_crtc_state *crtc_state)
@@ -2003,6 +2041,8 @@ static bool intel_dp_schedule_fallback_link_training(struct intel_atomic_state *
 		return false;
 	}
 
+	intel_dp_tile_group_fallback(state, intel_dp, crtc_state);
+
 	/* Schedule a Hotplug Uevent to userspace to start modeset */
 	intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);
 
-- 
2.34.1

