Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660CB606A336
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 06:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMA9hGmy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B41D10F36E;
	Tue,  8 Dec 2026 06:42:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C42410F36E;
 Tue,  8 Dec 2026 06:42:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7461C418FB;
 Tue,  8 Dec 2026 06:42:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0381F0092B;
 Tue,  8 Dec 2026 06:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796712132;
 bh=hZxHQHsxfQUUqDxUKbSxysjMLbuhWj8GyU1gUuXFwZ4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FMA9hGmyn75viFidEMAyb0Qt7UU5LKybngtRavSKzu44yhgbGtk2rGuCIBbMX6BEj
 ldm0+w1P5LdXEgxy6VduTT+zSgpMOunVGK7d7JnjQqNffv/Z88Lc2c5lCXPBlSVGPp
 FzTlzIHrwqQsAGX9tca5IX5FQ55ZtAXS8CLmAX78iT2+3S3kUOEWZ40g2NN2K8Nr+s
 PKae31bsxTo/eJRupfgaTODTbJl7BjvRE+4Ryo0K0jP720GqKWjWH8GFXxRs3nXRd+
 bxffPpGJ7VH9WWwCtBjzh2UHql+fKHkpJ896MlMwmgACdJgUcS699Sq78chAF68D19
 UP5sgGQyunFPA==
Message-ID: <sashiko-outbox-255880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/i915/tc: Handle a TC port with unavailable PHY
 when locking
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208-b4-tc_legacy_phy-v1-2-fc9c413a28ed@intel.com>
References: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
 <20261208-b4-tc_legacy_phy-v1-2-fc9c413a28ed@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:42:11 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/i915/tc: intel_tc_port_connected() ignores
  tc->phy_unavailable
- [Medium] drm/i915/tc: tc_port_fixup_legacy_flag() leaves
  tc->phy_unavailable set
- [Medium] drm/i915/tc: missing tc->phy_unavailable handling on ICL/TGL
  and XeLPD+
- [Medium] drm/i915/tc: locking unavailable TC PHY in disconnected mode
  breaks DDI
- [Medium] drm/i915/tc: unlocked read in intel_tc_port_max_lane_count()
--

commit cd19d9c1d8159002eeba48931a5088e510db40b5
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/tc: Handle a TC port with unavailable PHY when locking

This commit returns a max lane count of 4 from intel_tc_port_max_lane_count=
()
and skips the disconnected and PHY-ownership warnings in
__intel_tc_port_lock() when tc->phy_unavailable is set.

> diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i9=
15/display/intel_tc.c
> index 1c0695efa80dc..2a0a08ac31a65 100644
> --- a/drivers/gpu/drm/i915/display/intel_tc.c
> +++ b/drivers/gpu/drm/i915/display/intel_tc.c
> @@ -406,6 +406,10 @@ int intel_tc_port_max_lane_count(struct intel_digita=
l_port *dig_port)
>  	if (!intel_encoder_is_tc(&dig_port->base))
>  		return 4;
> =20
> +	/* No lane limit is known, but the port is always reported disconnected=
 */
> +	if (tc->phy_unavailable)
> +		return 4;
> +
>  	return tc->max_lane_count;
>  }

[Severity: Medium]
Does intel_tc_port_connected() actually keep a port with tc->phy_unavailable
reported as disconnected?

In intel_tc_port_connected(), mask stays ~0 when tc->mode =3D=3D
TC_PORT_DISCONNECTED and there is no check for tc->phy_unavailable, so it
returns tc_phy_hpd_live_status(tc) & ~0.  If any HPD live-status bit is
asserted (such as a pulled-up PCH HPD pin in SDEISR),
intel_tc_port_connected() returns true while the PHY is unowned and
disconnected, letting intel_dp_aux_xfer() and intel_dp_detect() enable AUX
power wells and issue AUX transfers on an unavailable PHY.

Even when HPD is low, on ICL icl_tc_phy_hpd_live_status() still enables the
legacy AUX power domain on every probe unless intel_tc_port_connected()
returns false early on tc->phy_unavailable.

[Severity: Medium]
Can tc_port_fixup_legacy_flag() leave a stale tc->phy_unavailable set after
correcting a misconfigured VBT legacy flag?

If a non-legacy Type-C port marked as legacy in VBT boots unplugged,
tc_phy_wait_for_ready() times out and sets tc->phy_unavailable =3D true.  W=
hen
a DP-alt sink is later plugged in, tc_port_fixup_legacy_flag() flips
tc->legacy_port to false without clearing tc->phy_unavailable.

On ADL-P and XeLPD+, adlp_tc_phy_connect() and xelpdp_tc_phy_connect() then
reject DP-alt connections until suspend/resume.  On ICL/TGL, DP-alt connects
with stale tc->phy_unavailable set, so intel_tc_port_max_lane_count() retur=
ns
4 instead of tc->max_lane_count (breaking 2-lane DP-alt limits) and
__intel_tc_port_lock() suppresses its mode and PHY-ownership warnings.

[Severity: Medium]
Is this read of tc->phy_unavailable in intel_tc_port_max_lane_count() racing
with updates under tc->lock?

In struct intel_tc_port, legacy_port and phy_unavailable share one bitfield
byte.  On an inactive connector (tc->link_refcount =3D=3D 0), intel_dp_dete=
ct()
calls intel_tc_port_max_lane_count() without tc->lock while a concurrent
intel_dp_aux_xfer() (from intel_dp_hpd_pulse()) runs tc_phy_connect():

CPU0 (intel_dp_detect)            CPU1 (intel_dp_aux_xfer)
intel_digital_port_connected()
  /* acquires & drops tc->lock */
                                  intel_digital_port_lock()
                                    mutex_lock(&tc->lock)
                                    intel_tc_port_update_mode()
                                      tc_phy_connect()
intel_dp_detect_dpcd()
  ...
  intel_tc_port_max_lane_count()
    if (tc->phy_unavailable)        tc_phy_wait_for_ready()
      <-- data race                   tc->phy_unavailable =3D ...
    return tc->max_lane_count;      read_pin_configuration()
                                      tc->max_lane_count =3D 0;

Writers under tc->lock modify that bitfield byte in
tc_port_fixup_legacy_flag(), adlp_tc_phy_connect(), and
tc_phy_wait_for_ready(), causing a data race (and commit "drm/i915/tc: Repo=
rt
an unready legacy PHY once and at a lower level" shares the same byte).

The unlocked read of tc->max_lane_count can also observe a transient 0 duri=
ng
xelpdp_tc_phy_connect() before fallback to TC_PORT_TBT_ALT, hitting
drm_WARN_ON(!is_power_of_2(max_lane_count)) in intel_dp_link_caps_update().

> @@ -1915,6 +1919,10 @@ static void __intel_tc_port_lock(struct intel_tc_p=
ort *tc,
>  		intel_tc_port_update_mode(tc, required_lanes,
>  					  false);
> =20
> +	/* A port with an unavailable PHY is expected to stay disconnected */
> +	if (tc->phy_unavailable)
> +		return;
> +
>  	drm_WARN_ON(display->drm, tc->mode =3D=3D TC_PORT_DISCONNECTED);
>  	drm_WARN_ON(display->drm, tc->mode !=3D TC_PORT_TBT_ALT && !tc_phy_is_o=
wned(tc));
>  }

[Severity: Medium]
Does returning early here mask missing tc->phy_unavailable handling in
hpd_mask_to_target_mode(), xelpdp_tc_phy_connect(), and icl_tc_phy_connect(=
)?

In hpd_mask_to_target_mode(), the check for mode !=3D TC_PORT_DISCONNECTED =
runs
before tc->phy_unavailable.  When BIT(TC_PORT_LEGACY) is asserted in
live_status_mask on an unavailable legacy PHY, every lock triggers
intel_tc_port_reset_mode() and tc_phy_connect() instead of staying idle.

On XeLPD+, xelpdp_tc_phy_connect() then calls
xelpdp_tc_phy_enable_tcss_power(tc, true), which asserts
XELPDP_TCSS_POWER_REQUEST (and the DISPLAY_VER =3D=3D 30 mailbox WA), fails
tc_phy_wait_for_ready(), warns, and exits without clearing the power reques=
t.

On ICL/TGL, icl_tc_phy_connect() warns on !tc_phy_is_ready(tc), skips unwin=
d,
and returns true (with intel_tc_port_max_lane_count() now returning 4).  Th=
at
leaves tc->mode =3D=3D TC_PORT_LEGACY and tc->lock_wakeref held on an unown=
ed
PHY, which this early return then hides.

[Severity: Medium]
Should modesets on a connector with tc->phy_unavailable be rejected in
compute_config/atomic_check instead of letting __intel_tc_port_lock() succe=
ed
in TC_PORT_DISCONNECTED?

A forced or explicit modeset (such as DRM_FORCE_ON) on a TC connector with
tc->phy_unavailable can pass atomic check and reach
intel_ddi_pre_pll_enable().  There, intel_tc_port_get_link() returns in
TC_PORT_DISCONNECTED with no TC-cold wakeref or PHY ownership.

icl_update_active_dpll() then picks ICL_PORT_DPLL_DEFAULT (the TBT PLL), wh=
ile
!intel_tc_port_in_tbt_alt_mode() remains true, calling
intel_tc_port_set_fia_lane_count() (hitting assert_tc_cold_blocked()) and
non-TBT DDI enable (hitting drm_WARN_ON(!intel_tc_port_in_legacy_mode())).

Likewise, if an eDP connector is on a TC port with tc->phy_unavailable,
intel_dp_aux_xfer() bypasses the connected check and accesses AUX power and
registers on a disconnected, unowned PHY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-tc_lega=
cy_phy-v1-0-fc9c413a28ed@intel.com?part=3D2
