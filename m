Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85848606A32F
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 11:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6QHiQjW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E0011121F4;
	Wed,  9 Dec 2026 11:28:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F04B210E4B2;
 Wed,  9 Dec 2026 11:28:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AA0744140C;
 Wed,  9 Dec 2026 11:28:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 700E71F0092B;
 Wed,  9 Dec 2026 11:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796815693;
 bh=nbcsyIq6EFWMaApiS5AU1C9+zBVbQ9+5tEOHn/kWKt4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Z6QHiQjWAb4H7zD3tz+t8UyqM0NsSVat6iVwgCt4rucyt4rp9iYlutbZAno+0wuk9
 Wa2rUR5zmFmoqAW3mN5KtmarE4rxPb4TNtZaX0pFWYM51sdMXR9FUZcg5SYZvVKuv+
 ioCXYSsR/czRS2EDac9H8rzKk+UehyvGoqjSQ98xPX8YtLbe0cMEEshxKPp11BFh6s
 OK7yBV4OmYAKdsAkUedix9NeUJqjgE2agD/KDPqW3mIYvfjY79aLZ6vtdK0cOKpn7g
 fA5OP8tCoIXSV69jj1Lcd5sEet//DojDEITLSlNssWP0GtLToBw15V3j0Z++RrdqLw
 sfsrLnF0VoN+w==
Message-ID: <sashiko-outbox-258584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 15/17] drm/i915/dp: Apply link training fallback to
 the whole tile group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209090645.3316236-16-suraj.kandpal@intel.com>
References: <20261209090645.3316236-1-suraj.kandpal@intel.com>
 <20261209090645.3316236-16-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:28:13 +0000
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/dp: intel_dp_tile_group_fallback() clobbers rate on
  lane fallback
- [Medium] drm/i915/dp: duplicate modeset_retry_work in
  intel_dp_tile_group_fallback()
--

commit ed63fe6711f36b5a5c56e7d80123b1d5c97cd252
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Apply link training fallback to the whole tile group

This commit propagates DP link training fallback limits across all tiles
in a sync group (port sync or pipelock) within the atomic state and queues
a modeset retry for the peer tiles.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/driv=
ers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a69..42e4622d4d950 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c

[ ... ]

> +static void intel_dp_tile_group_fallback(struct intel_atomic_state *stat=
e,
> +					 struct intel_dp *intel_dp,
> +					 const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display =3D to_intel_display(intel_dp);
> +	struct intel_connector *connector =3D intel_dp->attached_connector;
> +	struct intel_digital_connector_state *conn_state;
> +	struct intel_dp_link_config max_link_limits;
> +	struct intel_connector *iter;
> +	enum transcoder primary;
> +	int i;
> +
> +	if (!intel_crtc_in_sync_group(crtc_state))
> +		return;
> +
> +	primary =3D sync_group_primary(crtc_state);
> +
> +	intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits=
);
> +
> +	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {
> +		struct intel_dp_link_config iter_limits;
> +
> +		if (!in_sync_group(state, conn_state, primary))
> +			continue;
> +
> +		intel_dp_link_caps_get_max_limits(intel_attached_dp(iter)->link.caps,
> +						  &iter_limits);
> +		max_link_limits.rate =3D min(max_link_limits.rate, iter_limits.rate);
> +		max_link_limits.lane_count =3D min(max_link_limits.lane_count,
> +						 iter_limits.lane_count);
> +	}

[Severity: Medium]
Does taking the component-wise minimum of max_link_limits.rate and
max_link_limits.lane_count clobber the link rate when fallback steps down
the lane count?

DP SST fallback orders link configs lexicographically by (lane_count, rate)
via link_config_cmp_by_lane_rate().  When a failing tile exhausts all 4-lane
rates down to 4x162000 and steps down to 2 lanes,
intel_dp_get_link_train_fallback_values() resets max_limits and raises
max_limits.rate back to the highest common rate (for example 2x810000).

Peer tiles in the sync group still hold their previous 4-lane minimum rate
{162000, 4}, so the min() loop collapses max_link_limits to {162000, 2} and
the next loop writes it to every tile, including the failing connector
itself.  This skips all intermediate 2-lane rates straight to RBR (and
repeats on the 2-lane to 1-lane step), causing modes that would have trained
at higher rates to be rejected.

If a tile also has a forced link rate above 162000,
intel_dp_link_caps_set_max_limits() fails for that tile while succeeding on
its peers, leaving the sync group's limits desynchronized.  Comparing limits
in (lane_count, rate) order while capping rate against each tile's supported
common rates would avoid clamping to a peer's stale rate from a wider lane
count.

> +	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {
> +		struct intel_dp *iter_dp;
> +
> +		if (!in_sync_group(state, conn_state, primary))
> +			continue;
> +
> +		iter_dp =3D intel_attached_dp(iter);
> +
> +		if (!intel_dp_link_caps_set_max_limits(iter_dp->link.caps, &max_link_l=
imits)) {
> +			drm_dbg_kms(display->drm,
> +				    "[CONNECTOR:%d:%s] Can't limit link to match sync group\n",
> +				    iter->base.base.id, iter->base.name);
> +			continue;
> +		}
> +
> +		if (iter =3D=3D connector)
> +			continue;
> +
> +		iter_dp->needs_modeset_retry =3D true;
> +		intel_connector_queue_modeset_retry_work(iter);
> +	}
> +}

[Severity: Medium]
Can unconditionally queueing modeset_retry_work here schedule duplicate
work items and overwrite a later commit's DRM_MODE_LINK_STATUS_GOOD back to
DRM_MODE_LINK_STATUS_BAD?

skl_commit_modeset_enables() enables sync-group tiles in two passes.  When a
pass-1 tile fails link training, this loop sets needs_modeset_retry and
queues modeset_retry_work for the pass-2 peer, and
intel_dp_queue_modeset_retry_for_link() does the same for the pass-1 tile.

In pass 2, intel_dp_set_link_params() clears needs_modeset_retry on the
pass-2 tile.  If that tile also fails link training, this loop re-queues
modeset_retry_work for the pass-1 tile without checking needs_modeset_retry,
and intel_dp_queue_modeset_retry_for_link() re-queues the pass-2 tile.

Because nothing flushes modeset_retry_work across atomic commits, userspace
can reprobe on the first uevent (holding mode_config.mutex while waiting for
Commit N) and submit Commit N+1 via drm_mode_atomic_ioctl(), which does not
take mode_config.mutex:

Commit thread                     kworker (unordered)
skl_commit_modeset_enables()
  pass 1: Tile 1 LT fails
    tile_group_fallback()
      dp2->needs_modeset_retry=3D1
      queue retry_work(conn2)
    queue_modeset_retry(conn1)
                                  modeset_retry_work_fn(conn1, conn2)
                                    set link_status =3D bad, uevent
  pass 2: Tile 2 pre_enable
    intel_dp_set_link_params(dp2)
      dp2->needs_modeset_retry=3D0
  pass 2: Tile 2 LT fails
    tile_group_fallback()
      queue retry_work(conn1)
    queue_modeset_retry(conn2)
                                  modeset_retry_work_fn() (2nd run)
                                    blocks on mode_config.mutex
  Commit N finishes
  Commit N+1 swaps state
    link_status =3D good
                                    acquires mode_config.mutex
                                    drm_connector_set_link_status_property()
                                      link_status =3D bad  <-- clobbers N+1

The delayed second work item then overwrites Commit N+1's link_status back
to DRM_MODE_LINK_STATUS_BAD and emits a spurious hotplug uevent, forcing an
extra modeset even though Commit N+1 succeeded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209090645.3316=
236-1-suraj.kandpal@intel.com?part=3D15
