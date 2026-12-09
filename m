Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F78C606A335
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 09:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e4Puwg9e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFEC61120B2;
	Wed,  9 Dec 2026 09:07:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F5931120A6;
 Wed,  9 Dec 2026 09:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796807239; x=1828343239;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ca70Sj5zjyqUgfP+FG/dyY9bMJ3FfI3TUk817ve+4Ro=;
 b=e4Puwg9edGNQGikvsz6VM13SeMkX8gdjwwiWcJi2isrttWZHIcDcWAc9
 Zg16vgngi8imXcTeP6NMeBhLHvyHaYpb1sf0hUBRw55YG6x0FqrgfSLq7
 WkQnTRshWkPH2lKzyzPBTjSah6BTzM4HOq6WShvFG3LP6OYqaOaBVbBC6
 b3GWKwLhGNPuBNRHO+SlWLVdwhlrru6snvarZq+uWWGEWh5rDZAzYsl4i
 7TWUFWxqYgZLDuaZ0gvTUPb4trB2Zk8RZqRA+FEqkkNtDt1Ro2Q9uPYFH
 odWTQYBAHmcZcczgszWRuy6UlmZejqqvgZm1RdKabKaCxbtesQIg180ar w==;
X-CSE-ConnectionGUID: n7AmW/LQSsuLGeSFHCa7ag==
X-CSE-MsgGUID: bA93MU9zRkSd8TBmSxcq2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5793516"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5793516"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:07:19 -0800
X-CSE-ConnectionGUID: xxTL2yiBSNWvN/1obC7sPA==
X-CSE-MsgGUID: onuqRy23SN20fYp+9vpHcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15627057"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa006.fm.intel.com with ESMTP; 09 Dec 2026 01:07:17 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v5 15/17] drm/i915/dp: Apply link training fallback to the
 whole tile group
Date: Wed,  9 Dec 2026 14:36:43 +0530
Message-Id: <20261209090645.3316236-16-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209090645.3316236-1-suraj.kandpal@intel.com>
References: <20261209090645.3316236-1-suraj.kandpal@intel.com>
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

Link training fallback only limits the link of the connector that
failed. The next modeset then trains that tile at a lower rate than
the others, and the tiles can no longer be synced together, with port
sync or with pipelock.

When a tile in a sync group falls back, apply the lowest max link rate
and lane count of all the tiles in the group to each of them, so the
limits don't depend on the order in which tiles fail and never go above
what a tile supports. Queue a modeset retry for the other tiles too, so
that userspace revalidates their modes as well and they all retrain
with the same link config. Queue it directly, as a retry flag left over
from an earlier failure of a tile that isn't enabled yet would
otherwise drop it.

The tiles are matched through the sync state of their CRTCs in the
commit, and only tiles that are part of the commit are updated, as
their link caps are serialized against detect by waiting for this
commit. A tile driven on its own keeps the fallback to itself.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
v4 -> v5:
- Apply the lowest max link limits of the group to all of its tiles (Sashiko)
- Queue the modeset retry for peers directly, so a stale retry flag doesn't drop it (Sashiko)

v3 -> v4:
- Match the tiles via their sync group and queue a modeset retry for them (Sashiko)

v2 -> v3:
- Spread the fallback in any sync group, port sync or pipelock (Ankit)

v1 -> v2:
- Only update the tiles in the atomic state (Sashiko)

 .../drm/i915/display/intel_dp_link_training.c | 82 +++++++++++++++++++
 1 file changed, 82 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index 1efc78b329a6..42e4622d4d95 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -29,6 +29,7 @@
 #include <drm/display/drm_dp_helper.h>
 #include <drm/drm_print.h>
 
+#include "intel_connector.h"
 #include "intel_display.h"
 #include "intel_display_core.h"
 #include "intel_display_jiffies.h"
@@ -1984,6 +1985,85 @@ int intel_dp_get_link_train_fallback_values(struct intel_dp *intel_dp,
 	return err;
 }
 
+static enum transcoder sync_group_primary(const struct intel_crtc_state *crtc_state)
+{
+	if (crtc_state->sync_primary_transcoder != INVALID_TRANSCODER)
+		return crtc_state->sync_primary_transcoder;
+
+	return crtc_state->cpu_transcoder;
+}
+
+static bool in_sync_group(struct intel_atomic_state *state,
+			  const struct intel_digital_connector_state *conn_state,
+			  enum transcoder primary)
+{
+	struct intel_crtc *crtc = to_intel_crtc(conn_state->base.crtc);
+	const struct intel_crtc_state *crtc_state;
+
+	if (!crtc)
+		return false;
+
+	crtc_state = intel_atomic_get_new_crtc_state(state, crtc);
+
+	return crtc_state && intel_crtc_in_sync_group(crtc_state) &&
+		sync_group_primary(crtc_state) == primary;
+}
+
+static void intel_dp_tile_group_fallback(struct intel_atomic_state *state,
+					 struct intel_dp *intel_dp,
+					 const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+	struct intel_connector *connector = intel_dp->attached_connector;
+	struct intel_digital_connector_state *conn_state;
+	struct intel_dp_link_config max_link_limits;
+	struct intel_connector *iter;
+	enum transcoder primary;
+	int i;
+
+	if (!intel_crtc_in_sync_group(crtc_state))
+		return;
+
+	primary = sync_group_primary(crtc_state);
+
+	intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits);
+
+	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {
+		struct intel_dp_link_config iter_limits;
+
+		if (!in_sync_group(state, conn_state, primary))
+			continue;
+
+		intel_dp_link_caps_get_max_limits(intel_attached_dp(iter)->link.caps,
+						  &iter_limits);
+		max_link_limits.rate = min(max_link_limits.rate, iter_limits.rate);
+		max_link_limits.lane_count = min(max_link_limits.lane_count,
+						 iter_limits.lane_count);
+	}
+
+	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {
+		struct intel_dp *iter_dp;
+
+		if (!in_sync_group(state, conn_state, primary))
+			continue;
+
+		iter_dp = intel_attached_dp(iter);
+
+		if (!intel_dp_link_caps_set_max_limits(iter_dp->link.caps, &max_link_limits)) {
+			drm_dbg_kms(display->drm,
+				    "[CONNECTOR:%d:%s] Can't limit link to match sync group\n",
+				    iter->base.base.id, iter->base.name);
+			continue;
+		}
+
+		if (iter == connector)
+			continue;
+
+		iter_dp->needs_modeset_retry = true;
+		intel_connector_queue_modeset_retry_work(iter);
+	}
+}
+
 static bool intel_dp_schedule_fallback_link_training(struct intel_atomic_state *state,
 						     struct intel_dp *intel_dp,
 						     const struct intel_crtc_state *crtc_state)
@@ -2003,6 +2083,8 @@ static bool intel_dp_schedule_fallback_link_training(struct intel_atomic_state *
 		return false;
 	}
 
+	intel_dp_tile_group_fallback(state, intel_dp, crtc_state);
+
 	/* Schedule a Hotplug Uevent to userspace to start modeset */
 	intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);
 
-- 
2.34.1

