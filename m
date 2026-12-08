Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052E2606A686
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 06:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Br/dB7Gn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2CAE10F449;
	Tue,  8 Dec 2026 06:41:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96FA510F31F;
 Tue,  8 Dec 2026 06:41:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D67FF60138;
 Tue,  8 Dec 2026 06:41:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 715771F0092B;
 Tue,  8 Dec 2026 06:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796712110;
 bh=0DF3Env6YcukSsub7dDWNvb2uo+EQpKUVZsDUbncWIE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Br/dB7Gnhpa1LTYUUAPM/+aUqBMpMySMl+WkRxxO90xugPd6hRcB5BpWZDQLodux7
 tZCNZQFPMxfNROjlv8Rk5jSSbpWjTjIk5W4YuK0I9HeyoOPaZrur+iwLd18qVyqKmi
 vB4ITiwEEb72Z9CUQehBtrFjD7KzYQWGQ22ZIZMFb7gjX47dmOBtsdEebIPdoa7Dvl
 TRs7ivQV0tAvkHpJrxOSCZXEEhLMkzbzyPZNQqvDsmBvpny8m+Fw1pJVMP/r1qARzs
 H5XHs6//mPMIPYeVLUFZqwr/A/LrpNHe1tRHvK2DXCSMQHKWGFmzHAVIBcFwAFOZvD
 341YSl7ydEP2w==
Message-ID: <sashiko-outbox-255879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/i915/tc: Ignore a legacy port whose PHY never
 becomes ready
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208-b4-tc_legacy_phy-v1-1-fc9c413a28ed@intel.com>
References: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
 <20261208-b4-tc_legacy_phy-v1-1-fc9c413a28ed@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:41:50 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/i915/tc: tc_port_fixup_legacy_flag() leaves phy_unavailable
  stale
- [Medium] drm/i915/tc: missing phy_unavailable handling on ICL, TGL,
  and XELPDP+
- [Medium] drm/i915/tc: intel_tc_port_connected() ignores
  phy_unavailable
- [Medium] drm/i915/tc: modeset allowed in disconnected mode when PHY
  unavailable
--

commit 8d2b4234b20b9e2bc59c96dc41ba9f4050d2b4d9
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/tc: Ignore a legacy port whose PHY never becomes ready

This commit adds a phy_unavailable flag to struct intel_tc_port so that
legacy TC ports whose PHY the IOM never brings up are left disconnected
instead of repeatedly timing out and warning on connect attempts.

> diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i9=
15/display/intel_tc.c
> index f878494bcb388..1c0695efa80dc 100644
> --- a/drivers/gpu/drm/i915/display/intel_tc.c
> +++ b/drivers/gpu/drm/i915/display/intel_tc.c

[ ... ]

> @@ -920,6 +922,12 @@ static bool adlp_tc_phy_connect(struct intel_tc_port=
 *tc, int required_lanes)
>  		return true;
>  	}
> =20
> +	if (tc->phy_unavailable) {
> +		drm_dbg_kms(display->drm, "Port %s: PHY unavailable, not connecting\n",
> +			    tc->port_name);
> +		return false;
> +	}
> +
>  	port_wakeref =3D intel_display_power_get(display, port_power_domain);
> =20
>  	if (!adlp_tc_phy_take_ownership(tc, true) &&
> @@ -929,8 +937,15 @@ static bool adlp_tc_phy_connect(struct intel_tc_port=
 *tc, int required_lanes)
>  		goto out_put_port_power;
>  	}
> =20
> -	if (!tc_phy_is_ready(tc) &&
> -	    !drm_WARN_ON(display->drm, tc->mode =3D=3D TC_PORT_LEGACY)) {
> +	if (!tc_phy_is_ready(tc)) {
> +		if (tc->legacy_port) {
> +			/* Display is the only possible owner, the IOM never readied the PHY =
*/
> +			drm_dbg_kms(display->drm, "Port %s: legacy PHY not ready, ignoring po=
rt\n",
> +				    tc->port_name);
> +			tc->phy_unavailable =3D true;
> +			goto out_release_phy;
> +		}
> +
>  		drm_dbg_kms(display->drm, "Port %s: PHY not ready\n",
>  			    tc->port_name);
>  		goto out_release_phy;

[Severity: Medium]
Only adlp_tc_phy_connect() was updated for tc->phy_unavailable; what happens
on XELPDP+ (MTL/LNL/PTL) and ICL/TGL when tc_phy_connect() calls
tc->phy_ops->connect()?

On XELPDP+, xelpdp_tc_phy_connect() calls xelpdp_tc_phy_enable_tcss_power(),
which asserts XELPDP_TCSS_POWER_REQUEST (and runs the PTL mailbox workaround
on DISPLAY_VER =3D=3D 30) before tc_phy_wait_for_ready() fails.  The out_di=
sable
path then hits drm_WARN_ON(tc->mode =3D=3D TC_PORT_LEGACY) and returns with=
out
clearing XELPDP_TCSS_POWER_REQUEST, and tc_phy_connect() resets tc->mode to
TC_PORT_DISCONNECTED so disconnect never clears it.

On ICL and TGL, icl_tc_phy_connect() neither checks nor sets
tc->phy_unavailable: it still calls tc_cold_block() (enabling the legacy AUX
power well on ICL), triggers drm_WARN_ON(tc->mode =3D=3D TC_PORT_LEGACY), a=
nd
falls through returning true on an unready PHY.

In addition, tc_phy_connect() still calls tc->phy_ops->connect() even when
hpd_mask_to_target_mode() already returned TC_PORT_DISCONNECTED or
tc->phy_unavailable is set.

[ ... ]

> @@ -1342,6 +1360,13 @@ static bool tc_phy_wait_for_ready(struct intel_tc_=
port *tc)
>  		drm_err(display->drm, "Port %s: timeout waiting for PHY ready\n",
>  			tc->port_name);
> =20
> +		/*
> +		 * The IOM brings up the PHY of a legacy port during boot and
> +		 * resume, whether or not a sink is connected. If that didn't
> +		 * happen, the port isn't usable, so stop trying to connect it.
> +		 */
> +		tc->phy_unavailable =3D tc->legacy_port;
> +
>  		return false;
>  	}

[Severity: High]
Can tc_port_fixup_legacy_flag() leave tc->phy_unavailable stale on a real
Type-C port that VBT mistakenly declares as legacy?

If such a board boots with no sink attached, intel_tc_port_init_mode() ->
tc_phy_get_hw_state() sees tc->legacy_port set, times out in
tc_phy_wait_for_ready(), and sets tc->phy_unavailable to true.

When a DP-alt sink is later plugged in, tc_phy_connect() calls
tc_port_fixup_legacy_flag(), which clears tc->legacy_port but leaves
tc->phy_unavailable set.  adlp_tc_phy_connect() (or tc_phy_wait_for_ready()
on XELPDP+) then rejects the connection and leaves tc->mode at
TC_PORT_DISCONNECTED, breaking the port until a suspend/resume cycle resets
tc->phy_unavailable.

Clearing tc->phy_unavailable when tc_port_fixup_legacy_flag() flips
tc->legacy_port would avoid this.

[ ... ]

> @@ -1460,6 +1485,9 @@ hpd_mask_to_target_mode(struct intel_tc_port *tc, u=
32 live_status_mask)
>  	if (mode !=3D TC_PORT_DISCONNECTED)
>  		return mode;
> =20
> +	if (tc->phy_unavailable)
> +		return TC_PORT_DISCONNECTED;
> +
>  	return default_tc_mode(tc);
>  }

[Severity: Medium]
Should hpd_mask_to_target_mode() and intel_tc_port_connected() check
tc->phy_unavailable before acting on live HPD status?

In hpd_mask_to_target_mode(), checking mode !=3D TC_PORT_DISCONNECTED first
returns TC_PORT_LEGACY whenever legacy HPD is high (for example on a
floating or pulled-high pin), causing intel_tc_port_needs_reset() to re-run
intel_tc_port_reset_mode() on every port lock.

In intel_tc_port_connected(), mask remains ~0 when tc->mode is
TC_PORT_DISCONNECTED, so any high HPD bit reports the port as connected.
That lets intel_dp_aux_xfer() enable the AUX power well and time out on an
unowned PHY, and lets HDMI detection proceed over GMBUS.

Even with HPD low on ICL legacy ports, intel_digital_port_connected_locked()
polls dig_port->connected() for 4 ms on each probe; with tc->lock_wakeref
now NULL, icl_tc_phy_hpd_live_status() toggles the legacy AUX power well on
every iteration.

[ ... ]

> @@ -1482,11 +1510,16 @@ static void tc_phy_connect(struct intel_tc_port *=
tc, int required_lanes)
>  	tc->mode =3D hpd_mask_to_target_mode(tc, live_status_mask);
> =20
>  	connected =3D tc->phy_ops->connect(tc, required_lanes);
> -	if (!connected && tc->mode !=3D default_tc_mode(tc)) {
> +	if (!connected && tc->mode !=3D default_tc_mode(tc) && !tc->phy_unavail=
able) {
>  		tc->mode =3D default_tc_mode(tc);
>  		connected =3D tc->phy_ops->connect(tc, required_lanes);
>  	}
> =20
> +	if (!connected && tc->phy_unavailable) {
> +		tc->mode =3D TC_PORT_DISCONNECTED;
> +		return;
> +	}
> +
>  	drm_WARN_ON(display->drm, !connected);
>  }

[Severity: Medium]
Can a forced or userspace modeset still reach modeset enable with tc->mode
set to TC_PORT_DISCONNECTED?

The connector is still registered, and nothing in intel_ddi_compute_config()
rejects a modeset when tc->phy_unavailable is true.  A forced modeset (such
as video=3D<conn>:e or an atomic/setcrtc ioctl) then enters
intel_ddi_pre_pll_enable() with tc->mode =3D=3D TC_PORT_DISCONNECTED and
tc->pin_assignment =3D=3D INTEL_TC_PIN_ASSIGNMENT_NONE.

Because both intel_tc_port_in_legacy_mode() and
intel_tc_port_in_tbt_alt_mode() are false, icl_update_active_dpll() falls
back to the TBT PLL while non-TBT PHY programming still runs.  That hits
drm_WARN_ON(!intel_tc_port_in_legacy_mode(dig_port)) in
icl_program_mg_dp_mode() and intel_ddi_enable_hdmi(), triggers
MISSING_CASE(clock) in icl_pll_to_ddi_clk_sel() for HDMI, and leaves
DDI_BUF_CTL_TC_PHY_OWNERSHIP set on ADL-P because tc_phy_disconnect() skips
ports in TC_PORT_DISCONNECTED mode.

Rejecting modesets in intel_ddi_compute_config() when tc->phy_unavailable is
set would prevent entering modeset enable in TC_PORT_DISCONNECTED mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-tc_lega=
cy_phy-v1-0-fc9c413a28ed@intel.com?part=3D1
