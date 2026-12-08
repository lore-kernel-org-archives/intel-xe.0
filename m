Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC295606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 06:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GzfHBrFK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D68110F36E;
	Tue,  8 Dec 2026 06:41:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA68410F31F;
 Tue,  8 Dec 2026 06:41:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 19EC542E5E;
 Tue,  8 Dec 2026 06:41:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D62021F00A04;
 Tue,  8 Dec 2026 06:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796712105;
 bh=YGqw9rrJs/8m3gpGmtbDmLk8IhtAJcqXbOqGdibLg8s=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GzfHBrFKNMCriw6wTznN0UV8rDv2p7HBThsr2E/OLfEWZP+IXxBbIbFIT981eF/Vn
 ir29JfeaxPTqWm0VoBrPNAMegXlZ7FSV2wy5h3Z8zS+rYZkfJtx2PW28zw06OFzWmg
 3YmAQHBFcQ9Fog2oIqMjbCQJ0SIh4bdpkagmlptzZ52o+L46FqDoq3+tcB8X2Co/vh
 LkPML8jbGUoewCY/V9KFh/xor+bVa5h1IzVOBF7rk+dRVFVQsDZlL6eLyAEsPJT53A
 7mebTY1n/RC3KYxjef0d/ILVLzDZCYig6hr2bOEZHAtljxlW326w9tVmSle20EImCM
 PDE/YIaTVjs/g==
Message-ID: <sashiko-outbox-255878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/i915/tc: Report an unready legacy PHY once and
 at a lower level
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208-b4-tc_legacy_phy-v1-3-fc9c413a28ed@intel.com>
References: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
 <20261208-b4-tc_legacy_phy-v1-3-fc9c413a28ed@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:41:44 +0000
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
- [High] drm/i915/tc: stale phy_unavailable after
  tc_port_fixup_legacy_flag()
- [Medium] drm/i915/tc: TCSS power leak and WARN on unready legacy PHY
  on XeLPD+
- [Medium] drm/i915/tc: icl_tc_phy_connect() connects unready legacy PHY
  on ICL/TGL
- [Medium] drm/i915/tc: intel_tc_port_connected() ignores
  tc->phy_unavailable
- [Low] drm/i915: tc_phy_wait_for_ready() masks faults on working legacy
  TC ports
--

commit 793e79aa6a488870e29b3d48fbd2ef5b340cfddd
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/tc: Report an unready legacy PHY once and at a lower level

This commit downgrades legacy PHY readiness timeouts in
tc_phy_wait_for_ready() from drm_err() to a one-time drm_info() per boot
followed by drm_dbg_kms() on later timeouts, while keeping drm_err() for
non-legacy ports.

> diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i9=
15/display/intel_tc.c
> index 2a0a08ac31a65..9437e6c8a9c53 100644
> --- a/drivers/gpu/drm/i915/display/intel_tc.c
> +++ b/drivers/gpu/drm/i915/display/intel_tc.c

[ ... ]

> @@ -1361,15 +1363,31 @@ static bool tc_phy_wait_for_ready(struct intel_tc=
_port *tc)
>  			      is_ready,
>  			      1000, 500 * 1000, false);
>  	if (ret) {
> -		drm_err(display->drm, "Port %s: timeout waiting for PHY ready\n",
> -			tc->port_name);
> +		if (!tc->legacy_port) {
> +			drm_err(display->drm, "Port %s: timeout waiting for PHY ready\n",
> +				tc->port_name);
> +			return false;
> +		}
> =20
>  		/*
>  		 * The IOM brings up the PHY of a legacy port during boot and
>  		 * resume, whether or not a sink is connected. If that didn't
>  		 * happen, the port isn't usable, so stop trying to connect it.
> +		 * This is most likely a wrong VBT, nothing the user can act on,
> +		 * so report it only once, at a low level. The PHY is retried
> +		 * after resume, as the IOM may be slow, but silently.
>  		 */
> -		tc->phy_unavailable =3D tc->legacy_port;
> +		if (!tc->phy_unavailable_reported) {
> +			drm_info(display->drm,
> +				 "Port %s: legacy PHY never became ready, ignoring the port (wrong V=
BT?)\n",
> +				 tc->port_name);
> +			tc->phy_unavailable_reported =3D true;
> +		} else {
> +			drm_dbg_kms(display->drm,
> +				    "Port %s: timeout waiting for legacy PHY ready\n",
> +				    tc->port_name);
> +		}

[Severity: Low]
Should tc_phy_wait_for_ready() keep drm_err() when a legacy PHY was
previously observed ready?

On a wired legacy port that came up at boot, an IOM or TCSS timeout on
resume via intel_tc_port_init_mode() (or on Xe_LPD+ runtime power-up via
xelpdp_tc_phy_enable_tcss_power()) logs a wrong-VBT drm_info() once and
hides later failures at debug level, masking real regressions on working
ports.  Tracking whether the legacy PHY was ever ready would preserve
drm_err() for those faults.

> +		tc->phy_unavailable =3D true;

[Severity: High]
Can tc->phy_unavailable stay stale after tc_port_fixup_legacy_flag() flips
tc->legacy_port from true to false?

If a real Type-C port mistakenly marked legacy in VBT boots unplugged,
tc_phy_wait_for_ready() times out and sets tc->phy_unavailable =3D true.
When a DP-alt sink is later plugged in, tc_port_fixup_legacy_flag() clears
tc->legacy_port but leaves tc->phy_unavailable set.

On ADL-P (adlp_tc_phy_connect()) and Xe_LPD+ (tc_phy_wait_for_ready()),
the stale flag then rejects the DP-alt connect and tc_phy_connect() resets
tc->mode to TC_PORT_DISCONNECTED, breaking DP-alt hotplug until
suspend/resume.

On ICL/TGL, intel_tc_port_max_lane_count() also returns 4 instead of
tc->max_lane_count on 2-lane DP-alt links.  Clearing tc->phy_unavailable
when tc_port_fixup_legacy_flag() flips tc->legacy_port to false would
prevent this.

[Severity: Medium]
Does an unavailable legacy port on Xe_LPD+ leak XELPDP_TCSS_POWER_REQUEST
and trigger repeated drm_WARN_ON() traces when HPD is asserted?

hpd_mask_to_target_mode() returns TC_PORT_LEGACY when live HPD is set
before checking tc->phy_unavailable, and xelpdp_tc_phy_connect() lacks the
tc->phy_unavailable guard that adlp_tc_phy_connect() has.

xelpdp_tc_phy_enable_tcss_power() asserts XELPDP_TCSS_POWER_REQUEST before
calling tc_phy_wait_for_ready().  When that fails in TC_PORT_LEGACY mode,
out_disable hits drm_WARN_ON(display->drm, tc->mode =3D=3D TC_PORT_LEGACY) =
and
returns without clearing the power request (or pairing
xelpdp_tc_power_request_wa() on DISPLAY_VER =3D=3D 30).

Because tc_phy_connect() then resets tc->mode to TC_PORT_DISCONNECTED,
xelpdp_tc_phy_disconnect() never clears the request and every later
intel_tc_port_lock() repeats the warning.

[Severity: Medium]
Will icl_tc_phy_connect() falsely report an unavailable legacy PHY as
connected on ICL/TGL?

When PCH HPD is asserted on an unavailable legacy port,
hpd_mask_to_target_mode() returns TC_PORT_LEGACY and icl_tc_phy_connect()
runs without a tc->phy_unavailable check.

There, !tc_phy_is_ready(tc) skips icl_tc_phy_take_ownership(tc, true) and
!drm_WARN_ON(display->drm, tc->mode =3D=3D TC_PORT_LEGACY) fires a warning
while bypassing goto out_unblock_tc_cold.

Because intel_tc_port_max_lane_count() returns 4 when tc->phy_unavailable
is set, tc_phy_verify_legacy_or_dp_alt_mode() succeeds and leaves the
unready, unowned PHY in TC_PORT_LEGACY mode holding tc->lock_wakeref.

[Severity: Medium]
Does intel_tc_port_connected() still report an unavailable port as
connected when HPD is high?

When tc->phy_unavailable is set, __intel_tc_port_lock() returns with
tc->mode =3D=3D TC_PORT_DISCONNECTED, so intel_tc_port_connected() keeps
mask =3D ~0 and returns true on any asserted live HPD bit (such as a
floating HPD pin).

intel_dp_detect() and intel_dp_aux_xfer() then treat the port as
connected, enabling the legacy AUX power well and attempting AUX transfers
on an unready, disconnected PHY.  Returning false when tc->phy_unavailable
is true would preserve the disconnected invariant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-tc_lega=
cy_phy-v1-0-fc9c413a28ed@intel.com?part=3D3
