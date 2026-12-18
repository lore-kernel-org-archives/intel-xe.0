Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41134606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bondNGJV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95A30112967;
	Fri, 18 Dec 2026 08:25:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41F79112950;
 Fri, 18 Dec 2026 08:25:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5EEBF6221A;
 Fri, 18 Dec 2026 08:25:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF80F1F000DA;
 Fri, 18 Dec 2026 08:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797582305;
 bh=AOPNBrUPk6gWJpAuOYpUDRGPYE7zsmMw/1K6GT+oTG4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bondNGJVf0wkjoBFd8OyWQP9hU5M7RjbX7sIC+rQQs4CW0vdiN50RfKYfmhEBfygJ
 YakLtULm0t/SocORiSDFzVye8ufuzpY/xZJYapBLARVUhRhDoojT68bgBjjTnwDML6
 FBp0o5zS8K6+3Hscq7bIYwnPsAtr2TWF+Ofo+8KI/msu+ffPsqRUY2e4xIY7nXyykU
 OclPd5XY1uQbgsMM0sPupTOQuB1lm6utZ981faioY4ayY1kipC0LgVOiVYfE2stfhO
 dLwJAbyPquB9/UIjLm0c/ke7IH9aR7kTEJYJnc5toGpRolWl3vCWBpVOe4faTJ8E2Z
 8weKROyLsbp+g==
Message-ID: <sashiko-outbox-276987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/i915/dp: Recompute after the handover kept the
 firmware eDP mode
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218080618.3325585-4-suraj.kandpal@intel.com>
References: <20261218080618.3325585-1-suraj.kandpal@intel.com>
 <20261218080618.3325585-4-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:25:03 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/i915: unconditional mode_changed in intel_atomic_check()
  breaks commits
- [Medium] drm/i915: fw_fixed_mode runs unsynced modeset with
  legacy_cursor_update
- [Medium] drm/i915: copy_joiner_crtc_state_modeset() leaks
  fw_fixed_mode to secondary
- [Low] drm/i915/dp: intel_edp_handover_fixed_mode() ignores fw_mode =3D=3D
  fixed_mode
--

commit 85b052786201fa0e7726260264941b37a6fcc068
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Recompute after the handover kept the firmware eDP mode

This commit records a fw_fixed_mode flag in intel_crtc_state when eDP
handover keeps the firmware fixed mode instead of the requested mode, and
forces uapi.mode_changed on the next atomic commit touching that CRTC so
the requested mode is recomputed.

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 19caae633d29f..5bc6691f8da71 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -6631,6 +6631,10 @@ int intel_atomic_check(struct drm_device *dev,
>  		if (new_crtc_state->inherited !=3D old_crtc_state->inherited)
>  			new_crtc_state->uapi.mode_changed =3D true;
> =20
> +		/* hw isn't running the requested mode, recompute for real */
> +		if (old_crtc_state->fw_fixed_mode)
> +			new_crtc_state->uapi.mode_changed =3D true;

[Severity: High]
Can setting uapi.mode_changed unconditionally here permanently break
non-modeset commits and DPMS-off?

After handover, old_crtc_state->inherited is false, so recomputing the
requested mode requires more joined pipes and cannot downgrade to a
fastset.  Page flips and plane updates with allow_modeset =3D=3D false then
fail with -EINVAL in drm_atomic_check_only(), leaving fw_fixed_mode stuck.

DPMS-off commits (such as drm_client_modeset_dpms(DRM_MODE_DPMS_OFF)) also
keep uapi.enable true while clearing active, so intel_atomic_check_config()
still recomputes the joined mode and fails with -EINVAL in
intel_atomic_check_joiner() while the secondary pipe is enabled, blocking
screen blanking.

Legacy and fbdev updates with allow_modeset =3D=3D true (such as
drm_fb_helper_pan_display()) similarly fail with -EINVAL when the secondary
pipe is occupied or trigger an unexpected full modeset when it is free.

Finally, because this check lacks the !state->internal guard used right
above, internal commits like intel_crtc_crc_setup_workarounds() fail with
-EINVAL and hit drm_WARN() while intel_crtc_set_crc_source() still writes
PIPE_CRC_CTL, leaving crc_enabled out of sync with hardware.

[Severity: Medium]
What happens if a legacy cursor slow-path update hits this path while the
secondary joiner pipe is free?

drm_atomic_helper_update_plane() and drm_atomic_helper_disable_plane()
leave state->allow_modeset true while setting state->legacy_cursor_update,
so setting uapi.mode_changed promotes the cursor update into a full joiner
modeset.  intel_atomic_commit() only clears legacy_cursor_update on
DISPLAY_VER(display) < 9, so on joiner-capable platforms it stays true.

drm_atomic_helper_setup_commit() then completes commit->flip_done before
hardware programming, making drm_atomic_helper_wait_for_flip_done() a
no-op so post-vblank watermark, DBUF, and CDCLK updates run prematurely,
while intel_pipe_update_end() skips intel_vrr_send_push().

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers=
/gpu/drm/i915/display/intel_display_types.h
> index 514ca067e1399..9210229a27a0d 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_types.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_types.h
> @@ -1078,6 +1078,7 @@ struct intel_crtc_state {
>  	bool fifo_changed; /* FIFO split is changed */
>  	bool preload_luts;
>  	bool inherited; /* state inherited from BIOS? */
> +	bool fw_fixed_mode; /* hw runs the firmware fixed mode, not the request=
ed mode */

[Severity: Medium]
Should copy_joiner_crtc_state_modeset() clear fw_fixed_mode on joiner
secondary CRTCs?

When the firmware-kept mode itself uses pipe joining,
copy_joiner_crtc_state_modeset() copies primary_crtc_state via kmemdup()
and leaves fw_fixed_mode set on the secondary CRTC.  A later commit
touching only that secondary CRTC then flags mode_changed on it.

intel_joiner_add_affected_crtcs() propagates modeset_pipes from the
secondary CRTC back to the untouched primary CRTC, forcing an unexpected
recompute and full modeset of the primary CRTC or failing the commit with
-EINVAL if additional joiner pipes are busy.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index d0e914f7f826a..68c3bbbf4c047 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -3802,6 +3802,7 @@ static void intel_edp_handover_fixed_mode(struct in=
tel_atomic_state *state,
>  		    drm_mode_vrefresh(fixed_mode), fw_pipes, DRM_MODE_ARG(fw_mode));
> =20
>  	drm_mode_copy(adjusted_mode, fw_mode);
> +	crtc_state->fw_fixed_mode =3D true;
>  }

[Severity: Low]
Can fw_fixed_mode be set here even when fw_mode is the same as fixed_mode?

intel_panel_fixed_mode() always returns a mode when panel.fixed_modes is
non-empty (is_best_fixed_mode() returns true when !best_mode), so a panel
with only one high-clock fixed mode maps the firmware timing back to
fixed_mode itself.

Without checking fw_mode =3D=3D fixed_mode, handover sets fw_fixed_mode even
when hardware ends up running the requested mode, causing an unnecessary
full pipe config recomputation and fastset on the next commit touching the
CRTC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218080618.3325=
585-1-suraj.kandpal@intel.com?part=3D3
