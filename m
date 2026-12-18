Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4320E606A331
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbA+pEtF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07AC011348A;
	Fri, 18 Dec 2026 08:49:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9EA910E05B;
 Fri, 18 Dec 2026 08:49:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E929E62276;
 Fri, 18 Dec 2026 08:49:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808561F000E4;
 Fri, 18 Dec 2026 08:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797583783;
 bh=qq3ZmbKmEB7P2RoMt8kCbZ1hjyyiD/5YPiP8+r8tU8A=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hbA+pEtFhwcFx0Yr/YDWpSVuO+6nicysD7G6jOSADx7Smc52lQEGTjdlm8ATcu6i1
 zoGJ+DI5l+WIvIUQAs0fRr8Bzi5t+yj3DOdPIs5iUHj5+w47iP7tju5Vqj0DQFwoT9
 pl7//oBdvvbbQifpUlNiBoVNqyHiO37BDgyViGMnp4HdA9yYPmYtnpFMkfM38nmQoE
 gurD9eX5pbRDfW4aEaFuvRtvCqKVAwHiR9fifi/pym4uGyL2DSe2EF1VsMXEhR5xVH
 PqdEq9y3C7IyhdsGzMpcIyzonvwsqIGieBbY8nNheBMwRqyFxwAFk1sYu0xMsG/s7V
 R6MHVQz24VjyQ==
Message-ID: <sashiko-outbox-277038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 17/18] drm/i915/dp: Apply link training fallback to
 the whole tile group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218082039.3337621-18-suraj.kandpal@intel.com>
References: <20261218082039.3337621-1-suraj.kandpal@intel.com>
 <20261218082039.3337621-18-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:49:43 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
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

commit 7e5557b9eb217781a8c0024bd3fee6cb3df3b12f
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Apply link training fallback to the whole tile group

This commit propagates link training fallback max link limits to all DP
SST tiles in the same sync group and defers queuing their modeset retries
until both enable passes in skl_commit_modeset_enables() complete.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/driv=
ers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a69..094aeec4328f0 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -1984,6 +1984,108 @@ int intel_dp_get_link_train_fallback_values(struc=
t intel_dp *intel_dp,

[ ... ]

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
> +}

[Severity: Medium]
Can updating peer connectors' max_limits here race with a concurrent
atomic check?

For a non-blocking modeset commit, intel_atomic_commit() queues the commit
tail onto display->wq.modeset and drops connection_mutex before link
training runs.  intel_dp_tile_group_fallback() then writes each peer's
link_caps->max_limits with a plain struct assignment in
set_max_link_limits() before drm_atomic_helper_commit_hw_done().

kworker (modeset wq)              CPU1 (DRM_IOCTL_MODE_ATOMIC)
intel_atomic_commit_tail()
  ...
  intel_dp_tile_group_fallback()
    set_max_link_limits()
      link_caps->max_limits =3D ...
                                  drm_atomic_check_only()
                                    intel_atomic_check()
                                      intel_dp_compute_config()
                                        ...
                                        calc_allowed_config_filter()
                                          reads max_limits  <-- data race
  drm_atomic_helper_commit_hw_done()

drm_atomic_check_only() runs before intel_atomic_swap_state() waits on
hw_done or flushes display->wq.modeset.  A concurrent atomic check can
read a torn (rate, lane_count) pair or see asymmetric limits across tiles
and compute mismatched link configs that break sync-group compatibility.

[Severity: Low]
Can copying max_link_limits verbatim here overwrite a stricter limit from
an earlier pass back upwards?

Even on identical source ports, synced DP SST tiles can have different
enabled_configs masks, for instance when
intel_dp_tunnel_uhbr_lanes_wa_apply() disables 1-lane and 2-lane UHBR
configs on one tunnel.

If the first-pass tile fails and propagates a stricter max_limits, and the
second-pass tile then also fails, intel_dp_get_link_train_fallback_values()
resets max_limits, picks a higher fallback config, and overwrites the
first tile's limit upwards so the retry modeset can fail to sync.

Separately, if a higher-rate port in a mixed-PHY sync group steps down
lane count, max_link_limits_valid() allows storing an unsupported rate in
the peer's max_limits, where debugfs exposes it and
intel_dp_autotest_link_training() accepts it with DP_TEST_ACK.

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
> =20
>  	return true;
>  }

[Severity: Medium]
Can skipping intel_dp_queue_modeset_retry_for_link() here permanently drop
the modeset retry on Broadwell?

On DISPLAY_VER =3D=3D 8, intel_ddi_get_config() reads out BIOS port-sync st=
ate
via bdw_get_trans_port_sync_config().  If intel_modeset_all_pipes_late()
flags a modeset (for example on a CDCLK change) while that inherited
state is still intact, sync_group_tile() returns true and skips the retry.

Broadwell uses intel_commit_modeset_enables() instead of
skl_commit_modeset_enables(), so intel_dp_queue_sync_group_retries() never
runs and the link stays untrained with no uevent.  Calling it there or
gating sync_group_tile() on DISPLAY_VER(display) >=3D 9 would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218082039.3337=
621-1-suraj.kandpal@intel.com?part=3D17
