Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65F3606A332
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/AUpLMd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A575112002;
	Fri, 18 Dec 2026 08:20:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1938112002;
 Fri, 18 Dec 2026 08:20:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F21D8611FB;
 Fri, 18 Dec 2026 08:19:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907A21F000D9;
 Fri, 18 Dec 2026 08:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797581999;
 bh=b0M/mPU0fgE7mEsMHw6T/IH68hJRo1MeCXtneJwT9ps=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=H/AUpLMdPT//UZ7z8o88CWpqjSHiCG7ZGjngur4B0ttguioQJKZKTPNlVvWMq8D47
 MeSXJEf40JlTEx0xcl6r2aN2BJ820d4vRQTB9OGyRxHVfzx1MRjyG78bBAZokta8HB
 T32zX1L8usgrR6MNZORxL8otUuN+uSZVb7kaAunKwnVcmt6CqJWJL2dMWe8FojvJBb
 lV6b62sTZms20RhX/B/mtKktS393alhd4NZ6GdyKRqsDG9kMayHyZpr3MW3dOVqgnu
 fy40zcHryFQxftNTNZLHeDKK1U+ZdAX95NDl7E/JfuZsMpgK2+lLyOowRpVWcxPxKJ
 ArfCUoWRyd5CQ==
Message-ID: <sashiko-outbox-276979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/i915/dp: Don't fail the handover commit over
 eDP joiner pipes
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218080618.3325585-3-suraj.kandpal@intel.com>
References: <20261218080618.3325585-1-suraj.kandpal@intel.com>
 <20261218080618.3325585-3-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:19:59 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] drm/i915/dp: handover clamp breaks DRM_MODE_ATOMIC_TEST_ONLY
  validation
- [Medium] drm/i915/dp: one-shot eDP handover workaround leaves
  drm_client broken
- [Medium] drm/i915/dp: handover check mismatches VRR fixed-mode
  selection
- [Medium] drm/i915/dp: post-handover modesets fail joiner check after
  inherited clears
- [Medium] drm/i915/dp: PM resume triggers unintended eDP refresh
  downgrade
- [Medium] drm/i915/dp: handover clock check misses DSC and uncompressed
  joiner limits
- [Low] drm/i915/dp: handover mode copy bypasses refresh-rate validation
- [Low] drm/i915/dp: handover fails to validate fw_mode dotclock and
  distinctness
--

commit 7d26576f94d6a5610b65a35c132ab77f42c62914
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Don't fail the handover commit over eDP joiner pipes

This commit adds intel_edp_handover_fixed_mode() to intel_dp_compute_config=
()
so that while an eDP panel is still running an active firmware-inherited
configuration, requests for a fixed mode exceeding the firmware's pipe
dotclock capacity keep the firmware's fixed mode instead.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 0c7c57d9f3abf..d0e914f7f826a 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -3754,6 +3754,56 @@ int intel_dp_compute_min_hblank(struct intel_crtc_=
state *crtc_state,
>  	return 0;
>  }
> =20

[ ... ]

> +	old_crtc_state =3D intel_atomic_get_old_crtc_state(state,
> +							 to_intel_crtc(old_conn_state->crtc));
> +	if (!old_crtc_state || !old_crtc_state->inherited ||
> +	    !old_crtc_state->hw.active)
> +		return;

[Severity: Medium]
Can this break DRM_MODE_ATOMIC_TEST_ONLY validation when userspace issues
the first atomic check while old_crtc_state->inherited is still true (for
example with fbdev disabled or deferred)?

drm_mode_atomic_ioctl() runs drm_atomic_check_only() and discards the state,
so inherited stays true.  If a compositor probes an impossible layout such
as 240 Hz eDP on pipe A alongside an external 4K monitor on pipe B,
intel_edp_handover_fixed_mode() substitutes fw_mode and TEST_ONLY returns 0
instead of failing so the compositor can pick another CRTC.  The real commit
then silently downgrades eDP to the firmware refresh rate, contrary to the
1 Hz tolerance in intel_panel_compute_config_fixed_rr().  Commit
"drm/i915/dp: Recompute after the handover kept the firmware eDP mode"
fixes the permanent refresh-rate pin on later commits, but does not avoid
this TEST_ONLY and userspace-first-commit mismatch.

[Severity: Medium]
Is gating this one-shot workaround on old_crtc_state->inherited in the eDP
path enough to keep fbdev working past the initial handover?

drm_client_firmware_config() keeps the firmware CRTCs while replacing the
firmware mode with the connector's preferred mode, leaving client->modesets
configured with the conflicting 240 Hz pipe A and 4K60 pipe B layout.  Once
intel_atomic_check() clears inherited on the first commit, any subsequent
fbdev commit (such as VT restore via
__drm_fb_helper_restore_fbdev_mode_unlocked() or hotplug) hits the same
joiner conflict and fails.  External DP monitors whose preferred mode needs
a joiner also remain unhandled.  Fixing mode or CRTC selection in
drm_client_modeset (for example keeping the active firmware mode or checking
candidate configs with drm_atomic_check_only()) would handle both uniformly.

[Severity: Medium]
What happens on subsequent kernel- or fbdev-initiated modesets on pipe A
once the handover commit clears inherited while leaving uapi.mode at the
joiner mode?

Any later recompute that triggers intel_crtc_copy_uapi_to_hw_state_modeset()
(such as console DPMS blank/unblank, s2idle resume, GPU reset recovery, or
internal DP link retraining) restores hw.adjusted_mode from the unclamped
uapi.adjusted_mode.  Because old_crtc_state->inherited is now false (and
hw.active is false on unblank, resume, or reset),
intel_edp_handover_fixed_mode() returns early, pipe A claims pipe B for the
joiner, and intel_atomic_check_joiner() rejects the commit with -EINVAL,
leaving the console blank.

[Severity: Medium]
Can PM resume also hit this guard and silently downgrade a valid
pre-suspend eDP configuration?

On S4 hibernate resume (or S3 resume where firmware re-enables eDP in
single-pipe mode), __intel_display_driver_resume() calls
intel_modeset_setup_hw_state(), which reads out the GOP state and sets
crtc_state->inherited =3D true in intel_modeset_readout_hw_state().  When
drm_atomic_helper_commit_duplicated_state() then restores the saved
joined-pipe eDP state with mode_changed =3D true, old_crtc_state->inherited
and old_crtc_state->hw.active are both true, so
intel_edp_handover_fixed_mode() downgrades adjusted_mode to fw_mode even
when the secondary pipe is free.

> +
> +	fixed_mode =3D intel_panel_fixed_mode(connector, adjusted_mode);
> +	fw_mode =3D intel_panel_fixed_mode(connector, &old_crtc_state->hw.adjus=
ted_mode);
> +	fw_pipes =3D intel_crtc_num_joined_pipes(old_crtc_state);
> +
> +	if (!fixed_mode || !fw_mode ||
> +	    fixed_mode->clock <=3D display->cdclk.max_dotclk_freq * fw_pipes)
> +		return;

[Severity: Medium]
Does intel_panel_fixed_mode() match the fixed mode that the VRR path
actually selects?

intel_panel_fixed_mode() picks the closest refresh rate in either direction,
whereas intel_panel_compute_config_vrr() -> intel_panel_fixed_mode_vrr()
skips any fixed mode with fixed_mode_vrefresh < vrefresh.  For an
intermediate VRR refresh rate closer to the lower fixed mode (for example
180 Hz on a panel with 155 Hz and 240 Hz fixed modes), fixed_mode resolves
to 155 Hz and this function returns early, then
intel_panel_fixed_mode_vrr() picks 240 Hz and the handover commit still
fails with a joiner conflict.  This also contradicts the commit message's
claim that both paths pick the fixed mode closest to the requested refresh
rate.

[Severity: Low]
Should this also verify that fw_mode differs from fixed_mode and actually
fits within display->cdclk.max_dotclk_freq * fw_pipes?

connector->panel.fixed_modes is populated from EDID (or VBT fallback) in
intel_edp_init_connector() and does not include the GOP readout mode.  If
GOP drives a custom refresh rate whose closest EDID fixed mode is still the
multi-pipe mode (for example 160 Hz with 60 Hz and 240 Hz EDID modes),
fw_mode resolves to fixed_mode, misses an available single-pipe mode, logs a
contradictory debug message while doing a no-op copy, and in commit
"drm/i915/dp: Recompute after the handover kept the firmware eDP mode"
spuriously sets fw_fixed_mode =3D true.

[Severity: Medium]
Is checking raw fixed_mode->clock against max_dotclk_freq * fw_pipes
sufficient to detect when fixed_mode requires more than fw_pipes?

intel_dp_compute_link_config() can still escalate past fw_pipes even when
raw fixed_mode->clock is within that bound: intel_dp_dotclk_valid() inflates
target_clock via intel_dsc_get_pixel_rate_with_dsc_bubbles() when DSC is
used and enforces the lower intel_max_uncompressed_dotclock() cap on
Display >=3D 30 when uncompressed.  In addition, intel_dp_dsc_min_slice_cou=
nt()
requires the eDP sink's maximum slice count, which forces pipe joining when
it exceeds the 4-slices-per-pipe limit in intel_dp_dsc_get_slice_config().
In those cases this check returns early and the handover commit still fails
with a joiner conflict.

[ ... ]

> @@ -3767,6 +3817,8 @@ intel_dp_compute_config(struct intel_atomic_state *=
state,
>  	int ret =3D 0, link_bpp_x16;
> =20
>  	if (intel_dp_is_edp(intel_dp)) {
> +		intel_edp_handover_fixed_mode(state, pipe_config, connector);
> +
>  		ret =3D intel_panel_compute_config(state, pipe_config, connector);
>  		if (ret)
>  			return ret;

[Severity: Low]
Does calling intel_edp_handover_fixed_mode() before
intel_panel_compute_config() bypass refresh-rate validation for unsupported
modes?

intel_panel_fixed_mode() always returns the nearest fixed mode regardless of
distance.  If a handover commit or TEST_ONLY probe requests an invalid
refresh rate (such as 210 Hz on a non-VRR panel with 155 Hz and 240 Hz fixed
modes), fixed_mode matches 240 Hz and adjusted_mode is overwritten with
fw_mode (155 Hz) before intel_panel_compute_config_fixed_rr() can reject it
for exceeding the 1 Hz tolerance.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218080618.3325=
585-1-suraj.kandpal@intel.com?part=3D2
