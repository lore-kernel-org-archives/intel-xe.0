Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8291E606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 05:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbFGaBgE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 472DA10E778;
	Thu, 10 Dec 2026 05:47:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38D5E10E22A;
 Thu, 10 Dec 2026 05:47:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 55CE460E04;
 Thu, 10 Dec 2026 05:47:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73D21F0092B;
 Thu, 10 Dec 2026 05:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796881656;
 bh=uEHlZgPyhu+xvB1jkdERcBHY58FtBpphH4K+HyPbL8M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fbFGaBgEsVgAOhcsoO3ck0tC+kdXYQaEoqbPsD6TzBYlKphn/kYnw49+FzME2Pi1Y
 lGBrlfIcNJa//XNVDhiWtLaKcVWVQA4Zo1mBpmbBFPk+jPEz8cqLQjcetbcHuvOyAI
 jQqhINwYT0v10IuRYhGtaNttR1Jb5ue5rdRexUeJx1N5G8fd/qPRlWfdIrkKMupcdq
 EtjQLmiFfn1dt/lSqYDVpExjSAsuQiK9+ZtKwCshIayyn9hpx3wTdXKvzeFYEm8XdC
 BLAChtsqsi1PlzI0pvtYhNyEaJOybj1vfKlrHBdf2nDg/e7PDHw+Rmx6NEgLdS28vq
 hS5+gp9ykV6hw==
Message-ID: <sashiko-outbox-260275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 15/17] drm/i915/dp: Apply link training fallback to
 the whole tile group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210051705.3694851-16-suraj.kandpal@intel.com>
References: <20261210051705.3694851-1-suraj.kandpal@intel.com>
 <20261210051705.3694851-16-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 05:47:35 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/dp: pass-1 retry uevent races with pass-2 sync-group
  retries
- [Medium] drm/i915/dp: Missing DP type check in
  intel_dp_queue_sync_group_retries()
- [Low] drm/i915/dp: intel_dp_tile_group_fallback() copies max_limits
  verbatim
--

commit 9a100ef4336151ce166467a2fab926e745d9fb56
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Apply link training fallback to the whole tile group

This commit propagates a failing tile's link training fallback limits to
the other tiles in its sync group during an atomic commit, and queues
modeset retries for peers whose active link configuration exceeds the new
limits after both enable passes complete.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/driv=
ers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a69..cb14998800a27 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -1984,6 +1984,103 @@ int intel_dp_get_link_train_fallback_values(struc=
t intel_dp *intel_dp,

[ ... ]

> +	/*
> +	 * TODO: The failing tile's limits are copied as they are, since all
> +	 * the tiles of a monitor advertise the same link caps. Once sync groups
> +	 * span links with different caps, take each tile's own caps into
> +	 * account: pick the lowest limits in fallback order, cap the rate to
> +	 * what each tile supports, and handle more than one tile failing in
> +	 * the same commit.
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
> +		if (!iter_crtc_state || !intel_crtc_in_sync_group(iter_crtc_state) ||
> +		    sync_group_primary(iter_crtc_state) !=3D primary)
> +			continue;
> +
> +		iter_dp =3D intel_attached_dp(iter);
> +
> +		if (!intel_dp_link_caps_set_max_limits(iter_dp->link.caps, &max_link_l=
imits))

[Severity: Low]
Can copying max_link_limits verbatim here store an unsupported rate or
overwrite a stricter limit?

intel_dp->link.caps tracks common link caps rather than just sink DPCD
caps, and crtcs_port_sync_compatible() already allows port sync across
ports with different source caps (such as a C10 PHY capped at 810000 kHz
paired with a C20 PHY up to 2000000 kHz on MTL/LNL) whenever the active
crtc_state parameters match.

Because max_link_limits_valid() does not validate max_link_limits->rate
against the target port's supported rates, a higher-cap tile falling back
across a lane-count step (for example 4x162000 to 2x2000000) stores an
unsupported rate in the peer's max_limits, which is then exposed via
i915_dp_max_link_rate debugfs and accepted by intel_dp_link_params_valid()
during DP link-training autotest.

If both tiles fail link training in the same commit, Pass 2 also calls
intel_dp_link_caps_reset_max_limits() in
intel_dp_get_link_train_fallback_values(), selects the higher-cap tile's
fallback rate, and overwrites Pass 1's stricter limit upwards on both
tiles.

[ ... ]

> +void intel_dp_queue_sync_group_retries(struct intel_atomic_state *state)
> +{
> +	struct intel_digital_connector_state *conn_state;
> +	struct intel_connector *connector;
> +	int i;
> +
> +	for_each_new_intel_connector_in_state(state, connector, conn_state, i) {
> +		struct intel_crtc *crtc =3D to_intel_crtc(conn_state->base.crtc);
> +		const struct intel_crtc_state *crtc_state;
> +		struct intel_dp_link_config max_link_limits;
> +		struct intel_dp *intel_dp;
> +
> +		if (!crtc)
> +			continue;
> +
> +		crtc_state =3D intel_atomic_get_new_crtc_state(state, crtc);
> +		if (!intel_crtc_needs_modeset(crtc_state) ||
> +		    !intel_crtc_in_sync_group(crtc_state))
> +			continue;
> +
> +		intel_dp =3D intel_attached_dp(connector);
> +		intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limit=
s);

[Severity: Medium]
Can intel_attached_dp(connector) dereference a NULL intel_dp->link.caps
here if a synced CRTC drives an HDMI output?

intel_ddi_get_config() calls bdw_get_trans_port_sync_config() for all DDI
outputs including HDMI, so if firmware boots with port sync or pipelock
enabled on an HDMI DDI port and a commit triggers
intel_modeset_all_pipes_late() (for example due to a CDCLK change), the
HDMI connector enters skl_commit_modeset_enables() with both
intel_crtc_needs_modeset() and intel_crtc_in_sync_group() true.

On an HDMI-only DDI port, intel_ddi_init() never initializes
dig_port->dp.link.caps, so intel_dp_link_caps_get_max_limits() causes a
NULL pointer dereference; on a dual-mode DDI port it reads unrelated DP
link caps and can queue a spurious retry.  intel_dp_tile_group_fallback()
has the same missing DP check on iter.

Skipping non-DP CRTCs (for example via !intel_crtc_has_dp_encoder()) in
both helpers would prevent touching non-DP connectors.

[ ... ]

> @@ -2003,6 +2100,8 @@ static bool intel_dp_schedule_fallback_link_trainin=
g(struct intel_atomic_state *
>  		return false;
>  	}
> =20
> +	intel_dp_tile_group_fallback(state, intel_dp, crtc_state);
> +
>  	/* Schedule a Hotplug Uevent to userspace to start modeset */
>  	intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);

[Severity: Medium]
Does queuing the failing tile's retry here race with Pass 2 and
intel_dp_queue_sync_group_retries()?

On a non-blocking atomic modeset, mode_config.mutex is already released
when skl_commit_modeset_enables() runs, and
intel_connector_modeset_retry_work_fn() does not wait for hw_done before
setting DRM_MODE_LINK_STATUS_BAD and sending the hotplug uevent:

wq.modeset (commit_tail)            wq.unordered / userspace
skl_commit_modeset_enables()
  Pass 1: intel_enable_crtc(tile1)
    ...
    intel_dp_tile_group_fallback()
    intel_dp_queue_modeset_retry_for_link(tile1)
  intel_crtc_wait_for_next_vblank()
                                    intel_connector_modeset_retry_work_fn()
                                      set tile1 link_status =3D BAD
                                      send hotplug uevent
                                    userspace probes connectors:
                                      sees tile2 link_status =3D GOOD
                                      <-- skips revalidating tile2
  Pass 2: intel_enable_crtc(tile2)
  intel_dp_queue_sync_group_retries()
    queue tile2 modeset_retry_work

Userspace woken by tile1's uevent can see tile2 still marked
DRM_MODE_LINK_STATUS_GOOD and skip revalidating tile2's mode, causing the
recovery modeset to fail with -EINVAL if tile2's mode no longer fits the
lowered max_link_limits.

Because intel_dp_queue_sync_group_retries() does not flush the queued
peer work before drm_atomic_helper_commit_hw_done() and
intel_connector_modeset_retry_work_fn() does not check
intel_dp->needs_modeset_retry, delayed peer work can also run after a
recovery commit succeeds and overwrite tile2's link status back to
DRM_MODE_LINK_STATUS_BAD.

Deferring intel_dp_queue_modeset_retry_for_link() to
intel_dp_queue_sync_group_retries() when intel_crtc_in_sync_group() is
true would eliminate the Pass-1 vs Pass-2 split uevent window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210051705.3694=
851-1-suraj.kandpal@intel.com?part=3D15
