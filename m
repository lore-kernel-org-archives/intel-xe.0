Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C669606A332
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 07:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4PKIunW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C3D010E950;
	Mon,  7 Dec 2026 07:01:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D981D10E950;
 Mon,  7 Dec 2026 07:01:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D7B3A61D23;
 Mon,  7 Dec 2026 07:01:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74D901F0093B;
 Mon,  7 Dec 2026 07:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796626867;
 bh=2xYD6tcrMuFdoDvww08boDYjdDawUqBbvY6apwINTHE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Y4PKIunWfM4Zait0SSur3LPhxRgTgQCW7tq2LHYKbJQaHtGhS96JlXhC+K6CvBpSt
 6U3GRZKHbHaSK49VdvQzLQAtO8UGRLjy3Ps1IC2LkFFIY7uNcDkhzVdnstcZFLDgdO
 OAAR9maOb4A3bWhhUYRedbuHCHLCVOgQVz2unMy2TTqMe3AAsPBcaUoETZocnqs/kK
 5gl/++STCX7ImaZeH1ek613otUk3qvvolertmYn05GSAaV61nDg3AAUtskRmp5AqqD
 ZswTtxP8KAudTQifRjqYF/B4UN8WAaKBQpv6au5yv3BwC0BgFC9lCsCixPEeyJ65/K
 SbRX/aSj6XwpA==
Message-ID: <sashiko-outbox-253436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/backlight: Convert GOP PWM level to nits for
 VESA luminance
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207064102.1508207-1-suraj.kandpal@intel.com>
References: <20261207064102.1508207-1-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:01:07 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915: pwm_funcs->setup() skipped so PWM-to-nits always
  falls back to max
- [Medium] drm/i915: luminance setup ignores
  DP_EDP_PANEL_LUMINANCE_CONTROL_ENABLE bit
- [Low] drm/i915: luminance setup reads PWM level in PRESET and PRODUCT
  modes
--

commit de94dd29f8a5be3caee2fa8a0853ebc593edbf05
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance

This commit changes VESA luminance backlight setup to read the target
luminance from DPCD only when the panel is in DPCD control mode, and
otherwise convert the current GOP PWM level to nits.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c b/driv=
ers/gpu/drm/i915/display/intel_dp_aux_backlight.c
> index dc2f0f3088a94..2dc30cc96e58b 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
> @@ -534,6 +534,20 @@ static void intel_dp_aux_vesa_disable_backlight(cons=
t struct drm_connector_state
>  						    intel_backlight_invert_pwm_level(connector, 0));
>  }
> =20
> +static u32 intel_dp_aux_vesa_level_from_pwm(struct intel_connector *conn=
ector, enum pipe pipe)
> +{
> +	struct intel_panel *panel =3D &connector->panel;
> +	u32 level;
> +
> +	if (!panel->backlight.pwm_enabled)
> +		return panel->backlight.max;
> +
> +	level =3D intel_backlight_level_from_pwm(connector,
> +					       panel->backlight.pwm_funcs->get(connector, pipe));
> +
> +	return level > panel->backlight.min ? level : panel->backlight.max;
> +}

[Severity: Medium]
Will panel->backlight.pwm_enabled always be false here on standard eDP 1.5
luminance panels?

drm_edp_backlight_init() sets aux_set and aux_enable from static DPCD
capabilities, so both are true on typical eDP 1.5 luminance panels even in
PWM mode.  intel_dp_aux_vesa_setup_backlight() skips pwm_funcs->setup()
when both are set, leaving pwm_enabled false and PWM ranges uninitialized.

As a result, intel_dp_aux_vesa_level_from_pwm() always returns
panel->backlight.max, jumping the screen to max brightness at boot.
Calling pwm_funcs->setup() for GOP PWM readout (falling back to
panel->backlight.max if setup fails) would let the conversion run.

[ ... ]

> @@ -584,8 +598,13 @@ static int intel_dp_aux_vesa_setup_backlight(struct =
intel_connector *connector,
>  			panel->backlight.max =3D 512;
>  			panel->backlight.min =3D 0;
>  		}
> -		panel->backlight.level =3D intel_dp_aux_vesa_get_backlight(connector, =
0);
> -		panel->backlight.enabled =3D panel->backlight.level !=3D 0;
> +		if (current_mode =3D=3D DP_EDP_BACKLIGHT_CONTROL_MODE_DPCD) {
> +			panel->backlight.level =3D intel_dp_aux_vesa_get_backlight(connector,=
 0);
> +			panel->backlight.enabled =3D panel->backlight.level !=3D 0;

[Severity: Medium]
Is checking current_mode =3D=3D DP_EDP_BACKLIGHT_CONTROL_MODE_DPCD enough to
tell whether target luminance control is active?

drm_edp_backlight_probe_state() masks DP_EDP_BACKLIGHT_MODE_SET_REGISTER
with DP_EDP_BACKLIGHT_CONTROL_MODE_MASK, discarding bit 7
(DP_EDP_PANEL_LUMINANCE_CONTROL_ENABLE).

If GOP leaves the panel in standard DPCD brightness mode with bit 7 clear,
this still reads DP_EDP_PANEL_TARGET_LUMINANCE_VALUE: a 0 value leaves the
screen black, and a non-zero default sets panel->backlight.enabled so
fastboot skips enabling luminance mode and later brightness changes fail.

Separately, on panels with luminance_set && !aux_set,
drm_edp_backlight_enable() programs DP_EDP_BACKLIGHT_CONTROL_MODE_PWM |
DP_EDP_PANEL_LUMINANCE_CONTROL_ENABLE, so this check misclassifies an
already-active luminance backlight as PWM mode.

> +		} else {
> +			panel->backlight.level =3D intel_dp_aux_vesa_level_from_pwm(connector=
, pipe);
> +			panel->backlight.enabled =3D false;
> +		}

[Severity: Low]
Should this else branch restrict PWM readout to
DP_EDP_BACKLIGHT_CONTROL_MODE_PWM?

In DP_EDP_BACKLIGHT_CONTROL_MODE_PRESET or
DP_EDP_BACKLIGHT_CONTROL_MODE_PRODUCT, if the host PWM controller happens to
be enabled, this converts an unrelated PWM duty cycle into nits instead of
falling back to panel->backlight.max as the PWM-only branch below does.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207064102.1508=
207-1-suraj.kandpal@intel.com?part=3D1
