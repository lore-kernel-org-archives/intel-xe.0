Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6682F606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcDkg5Tr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 283E810EBE7;
	Tue, 15 Dec 2026 03:55:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AA2010EBE7;
 Tue, 15 Dec 2026 03:55:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 223F960CB5;
 Tue, 15 Dec 2026 03:55:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1AB71F01564;
 Tue, 15 Dec 2026 03:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797306905;
 bh=heASPFiFZioj3SiBH9zp92M3/gpxWlTAAs0JUgmu33I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RcDkg5TrbgRvh9VYvW31BGr8zbRBeuuCRy04N4bknxKjaISzw6gqKCHbp9muH0vcL
 jbWM7/g7+IDhXrsaRfF/IPF6sF1aGgmCTn6tRiWDLqMfaOmzIfOnzRRKtYNlrL/Nuk
 ipBp8AxdFEjPSjSMA0Blao2sihu+M6iUpIskNIi+ZQAxly8goOtiZOO53eA6d2z3NL
 GNz0oieJbJQSKkITJQt/3joGY421zZn41XbvvxEx6QGFvMEnD2sZoDQRim/Bj20j6K
 lMIMBBWL7SV2cBWoQj0Yc7IbKBdNZf1QuLrKsWk2n1wbfdIPUjMXNVq2E3H76JTL8N
 HM7CWEnSmPwQQ==
Message-ID: <sashiko-outbox-269961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 17/18] drm/i915/dp: Apply link training fallback to
 the whole tile group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261215032321.1614255-18-suraj.kandpal@intel.com>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
 <20261215032321.1614255-18-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:55:05 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/dp: data race on peer link.caps in
  intel_dp_tile_group_fallback()
- [Medium] drm/i915/dp: intel_commit_modeset_enables() omits sync-group
  retry queuing
- [Low] drm/i915/dp: intel_dp_tile_group_fallback() copies
  max_link_limits unclamped
--

commit ce8d86a90eafc984a354abd68c3733bacbdeccc6
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Apply link training fallback to the whole tile group

This commit propagates a failing DP SST tile's fallback max link limits to
the other tiles in its sync group and queues modeset retries for all capped
tiles after both modeset enable passes complete.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/driv=
ers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a69..094aeec4328f0 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -1984,6 +1984,108 @@ int intel_dp_get_link_train_fallback_values(struc=
t intel_dp *intel_dp,

[ ... ]

> +	/*
> +	 * TODO: Copying the limits assumes the tiles have the same link caps,
> +	 * i.e. they are on ports with the same source capabilities. When sync
> +	 * groups span links with different caps, limit the link configs to the
> +	 * ones supported by all the tiles at the time of modeset, so that the
> +	 * fallback is consistent later.
> +	 */
> +	intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits=
);
> +
> +	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {
> +		struct intel_crtc *iter_crtc =3D to_intel_crtc(conn_state->base.crtc);
> +		const struct intel_crtc_state *iter_crtc_state;
> +		struct intel_dp *iter_dp;
> +
> +		if (iter =3D=3D connector || !iter_crtc)
> +			continue;
> +
> +		iter_crtc_state =3D intel_atomic_get_new_crtc_state(state, iter_crtc);
> +		if (!iter_crtc_state || !sync_group_tile(iter_crtc_state) ||
> +		    sync_group_primary(iter_crtc_state) !=3D primary)
> +			continue;
> +
> +		iter_dp =3D intel_attached_dp(iter);
> +
> +		if (!intel_dp_link_caps_set_max_limits(iter_dp->link.caps, &max_link_l=
imits))
> +			drm_dbg_kms(display->drm,
> +				    "[CONNECTOR:%d:%s] Can't limit link to match sync group\n",
> +				    iter->base.base.id, iter->base.name);
> +	}

[Severity: Medium]
Can this intel_dp_link_caps_set_max_limits() call on peer connectors race
with a concurrent atomic check?

Non-blocking modesets run intel_atomic_commit_tail() asynchronously on
display->wq.modeset after releasing connection_mutex.  A concurrent
DRM_MODE_ATOMIC_TEST_ONLY or modeset ioctl runs intel_atomic_check()
before drm_atomic_helper_swap_state() stalls on prior commits' hw_done:

kworker (nonblock commit)         CPU1 (atomic ioctl)
intel_atomic_commit_tail()        drm_atomic_check_only()
  ...                               intel_atomic_check()
  intel_dp_tile_group_fallback()      intel_dp_compute_config()
    set_max_link_limits()               ...
      link_caps->max_limits =3D ...       get_allowed_config_filter()
                                          reads link_caps->max_limits
                                          <-- data race
  drm_atomic_helper_commit_hw_done()

This violates the documented serialization contract of
intel_dp_link_caps_set_max_limits() and lets a concurrent atomic check
observe torn (rate, lane_count) values or asymmetric limits across tiles,
computing mismatched link configs that break sync-group compatibility.

[Severity: Low]
Can copying max_link_limits verbatim overwrite a stricter peer limit or
store an unsupported rate in iter_dp->link.caps->max_limits?

If both tiles fail link training across the two enable passes and have
differing enabled_configs (for instance, when
intel_dp_tunnel_uhbr_lanes_wa_apply() disables 1-lane and 2-lane UHBR
configs on one tunnel), pass 2 resets its max_limits in
intel_dp_get_link_train_fallback_values().

Pass 2 can then pick a higher fallback config and overwrite pass 1's
stricter limit back upwards, causing the retry modeset to select
incompatible configs and lose sync-group formation.

Across heterogeneous ports synced at a common config (e.g. a C20 PHY up to
2000000 kHz with a C10 PHY capped at 810000 kHz), stepping down lane count
can also copy an unsupported rate into max_limits.rate because
max_link_limits_valid() does not check peer supported rates.

That inflated rate is then reported by i915_dp_max_link_rate_show() and
accepted by intel_dp_link_params_valid() in
intel_dp_autotest_link_training(), returning DP_TEST_ACK instead of
DP_TEST_NAK.

[ ... ]

> @@ -2003,8 +2105,14 @@ static bool intel_dp_schedule_fallback_link_traini=
ng(struct intel_atomic_state *
>  		return false;
>  	}
> =20
> -	/* Schedule a Hotplug Uevent to userspace to start modeset */
> -	intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);
> +	intel_dp_tile_group_fallback(state, intel_dp, crtc_state);
> +
> +	/*
> +	 * Schedule a Hotplug Uevent to userspace to start modeset. A tile in a
> +	 * sync group gets it with the other tiles, once all of them are enable=
d.
> +	 */
> +	if (!sync_group_tile(crtc_state))
> +		intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);

[Severity: Medium]
Can this skip drop the modeset retry permanently on Broadwell?

On Broadwell (DISPLAY_VER =3D=3D 8), intel_ddi_get_config() calls
bdw_get_trans_port_sync_config() during hardware readout, populating
sync_primary_transcoder and sync_secondaries_mask.

If a later commit flags an active BIOS-inherited pipe for modeset via
intel_modeset_all_pipes_late() (for example on a CDCLK change),
intel_crtc_prepare_cleared_state() is not called and that readout sync
state survives into commit.

Broadwell uses intel_commit_modeset_enables(), which never calls
intel_dp_queue_sync_group_retries(state).  If DP link training falls back
on that pipe, sync_group_tile() skips the retry here and nothing queues it
later, leaving the display untrained after link limits were reduced.

Calling intel_dp_queue_sync_group_retries(state) from
intel_commit_modeset_enables() (or gating sync_group_tile() on
DISPLAY_VER(display) >=3D 9) would avoid dropping retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215032321.1614=
255-1-suraj.kandpal@intel.com?part=3D17
