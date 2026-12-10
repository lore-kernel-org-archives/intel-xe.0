Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73414606A32D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 06:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iQTQSepQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D92C112815;
	Thu, 10 Dec 2026 06:42:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D9F1112808;
 Thu, 10 Dec 2026 06:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796884951; x=1828420951;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=rt1omoBhVHqlFuAFIQKs6rtXjA6b4wskFcO1IWE0aWw=;
 b=iQTQSepQkkP6nSknNvavhMd755P6jBKmiEG2Gq/5wgLKpqTMlQITlsrA
 6gZdbhIZRR0/FfB7Oz1YbC+goxd/uIybIIUxIrvyzJj6iaknW1c+CuKi1
 WeXRjzWEGjcHHf/4ZRjcDUaG7k9gNlhlIx7X64hpccdo9wdMzsg9uU5Q8
 Z7VYQsn29FrHcLaEf0HZIEsTSRTOB5va3PMemJUSjCq9jGHApCwaojUXO
 1dGEsLmHfKCFVA6S+5YEru/TfDe6nzUNW4i2e5ZChEFMMun02Lbm4hCao
 91bhq+/IZu9id0sypkQLaJu4tYIlUM8vwBGVAEyx/yutyo/BBvdAHwXqv w==;
X-CSE-ConnectionGUID: PSFnX7lzSG6vEuMKK7Iu5g==
X-CSE-MsgGUID: 9WNCxiEcTWq1jHEPzqI3zQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5950003"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5950003"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 22:42:25 -0800
X-CSE-ConnectionGUID: OSrt8Dp2Tu+0yfm4Ntyi1Q==
X-CSE-MsgGUID: pp2Uu9MfQn6bHb/Y+Blacw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15619845"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa007.fm.intel.com with ESMTP; 09 Dec 2026 22:42:24 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v8 15/17] drm/i915/dp: Apply link training fallback to the
 whole tile group
Date: Thu, 10 Dec 2026 12:11:56 +0530
Message-Id: <20261210064158.3725998-16-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210064158.3725998-1-suraj.kandpal@intel.com>
References: <20261210064158.3725998-1-suraj.kandpal@intel.com>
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

When a tile in a sync group falls back, apply the same max link limits
to the other tiles of its sync group. The tiles are matched through
the sync state of their CRTCs in the commit, and only tiles that are
part of the commit are updated, as their link caps are serialized
against detect by waiting for this commit. A tile driven on its own
keeps the fallback to itself.

Once both enable passes are done, queue a modeset retry for each tile
whose link config is now above its limits, the failing tile included,
so that userspace gets the retries of all the tiles together and they
all retrain with the same link config. Doing it from the fallback
itself doesn't work, as the tiles are enabled in two passes and the
retry flag of a tile that isn't enabled yet still belongs to an
earlier commit.

Only DP SST tiles are handled. Sync groups are only computed for them,
but a sync state read out from the hardware isn't limited to DP.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
v7 -> v8:
- Queue the failing tile's modeset retry with the other tiles once both enable passes are done (Sashiko)
- Only handle DP SST tiles in the sync group helpers (Sashiko)

v5 -> v6:
- Copy the failing tile's limits as they are again, as all tiles belong to one monitor and advertise the same link caps
- Add a TODO for sync groups across links with different caps (Sashiko)
- Queue the peers' modeset retry once both enable passes are done, so it neither hits a stale flag nor gets queued twice (Sashiko)

v4 -> v5:
- Apply the lowest max link limits of the group to all of its tiles (Sashiko)
- Queue the modeset retry for peers directly, so a stale retry flag doesn't drop it (Sashiko)

v3 -> v4:
- Match the tiles via their sync group and queue a modeset retry for them (Sashiko)

v2 -> v3:
- Spread the fallback in any sync group, port sync or pipelock (Ankit)

v1 -> v2:
- Only update the tiles in the atomic state (Sashiko)

 drivers/gpu/drm/i915/display/intel_display.c  |   2 +
 .../drm/i915/display/intel_dp_link_training.c | 113 +++++++++++++++++-
 .../drm/i915/display/intel_dp_link_training.h |   1 +
 3 files changed, 114 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 30ead7ac459c..acab3d62508f 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -7367,6 +7367,8 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
 		intel_enable_crtc(state, crtc);
 	}
 
+	intel_dp_queue_sync_group_retries(state);
+
 	/*
 	 * Finally we do the plane updates/etc. for all pipes that got enabled.
 	 */
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index 1efc78b329a6..79ab4c054672 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -1984,6 +1984,109 @@ int intel_dp_get_link_train_fallback_values(struct intel_dp *intel_dp,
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
+static bool sync_group_tile(const struct intel_crtc_state *crtc_state)
+{
+	return intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP) &&
+		intel_crtc_in_sync_group(crtc_state);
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
+	if (!sync_group_tile(crtc_state))
+		return;
+
+	primary = sync_group_primary(crtc_state);
+
+	/*
+	 * TODO: The failing tile's limits are copied as they are, since all
+	 * the tiles of a monitor advertise the same link caps. Once sync groups
+	 * span links with different caps, take each tile's own caps into
+	 * account: pick the lowest limits in fallback order, cap the rate to
+	 * what each tile supports, and handle more than one tile failing in
+	 * the same commit.
+	 */
+	intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits);
+
+	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {
+		struct intel_crtc *iter_crtc = to_intel_crtc(conn_state->base.crtc);
+		const struct intel_crtc_state *iter_crtc_state;
+		struct intel_dp *iter_dp;
+
+		if (iter == connector || !iter_crtc)
+			continue;
+
+		iter_crtc_state = intel_atomic_get_new_crtc_state(state, iter_crtc);
+		if (!iter_crtc_state || !sync_group_tile(iter_crtc_state) ||
+		    sync_group_primary(iter_crtc_state) != primary)
+			continue;
+
+		iter_dp = intel_attached_dp(iter);
+
+		if (!intel_dp_link_caps_set_max_limits(iter_dp->link.caps, &max_link_limits))
+			drm_dbg_kms(display->drm,
+				    "[CONNECTOR:%d:%s] Can't limit link to match sync group\n",
+				    iter->base.base.id, iter->base.name);
+	}
+}
+
+/**
+ * intel_dp_queue_sync_group_retries - queue a modeset retry for capped tiles
+ * @state: atomic state
+ *
+ * Queue a modeset retry for each tile of a sync group whose link config got
+ * above its max link limits, because another tile of the group fell back in
+ * this commit. This is called once all the pipes are enabled, so that the
+ * needs_modeset_retry flag of every tile belongs to this commit.
+ */
+void intel_dp_queue_sync_group_retries(struct intel_atomic_state *state)
+{
+	struct intel_digital_connector_state *conn_state;
+	struct intel_connector *connector;
+	int i;
+
+	for_each_new_intel_connector_in_state(state, connector, conn_state, i) {
+		struct intel_crtc *crtc = to_intel_crtc(conn_state->base.crtc);
+		const struct intel_crtc_state *crtc_state;
+		struct intel_dp_link_config max_link_limits;
+		struct intel_dp *intel_dp;
+
+		if (!crtc)
+			continue;
+
+		crtc_state = intel_atomic_get_new_crtc_state(state, crtc);
+		if (!intel_crtc_needs_modeset(crtc_state) ||
+		    !sync_group_tile(crtc_state))
+			continue;
+
+		intel_dp = intel_attached_dp(connector);
+		intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits);
+
+		if (crtc_state->port_clock > max_link_limits.rate ||
+		    crtc_state->lane_count > max_link_limits.lane_count)
+			intel_dp_queue_modeset_retry_for_link(state,
+							      &dp_to_dig_port(intel_dp)->base,
+							      crtc_state);
+	}
+}
+
 static bool intel_dp_schedule_fallback_link_training(struct intel_atomic_state *state,
 						     struct intel_dp *intel_dp,
 						     const struct intel_crtc_state *crtc_state)
@@ -2003,8 +2106,14 @@ static bool intel_dp_schedule_fallback_link_training(struct intel_atomic_state *
 		return false;
 	}
 
-	/* Schedule a Hotplug Uevent to userspace to start modeset */
-	intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);
+	intel_dp_tile_group_fallback(state, intel_dp, crtc_state);
+
+	/*
+	 * Schedule a Hotplug Uevent to userspace to start modeset. A tile in a
+	 * sync group gets it with the other tiles, once all of them are enabled.
+	 */
+	if (!sync_group_tile(crtc_state))
+		intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);
 
 	return true;
 }
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.h b/drivers/gpu/drm/i915/display/intel_dp_link_training.h
index 581f2361fdfd..559ff1533393 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.h
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.h
@@ -44,6 +44,7 @@ void intel_dp_start_link_train(struct intel_atomic_state *state,
 			       const struct intel_crtc_state *crtc_state);
 void intel_dp_stop_link_train(struct intel_dp *intel_dp,
 			      const struct intel_crtc_state *crtc_state);
+void intel_dp_queue_sync_group_retries(struct intel_atomic_state *state);
 
 void
 intel_dp_dump_link_status(struct intel_dp *intel_dp, enum drm_dp_phy dp_phy,
-- 
2.34.1

