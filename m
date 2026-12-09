Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E54C606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 06:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxYcR7Yo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7170C10EB9C;
	Wed,  9 Dec 2026 06:43:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A4CD10E565;
 Wed,  9 Dec 2026 06:43:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1FB4B61372;
 Wed,  9 Dec 2026 06:43:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADF1D1F00936;
 Wed,  9 Dec 2026 06:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796798605;
 bh=3tfKTZ6Nv/XN4P8rRXgH4kTOy/zQ/nXi98GBYyMlr+k=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=oxYcR7Yo5CHQa+rG8UPgt9f1nEUUr9XSR4sNyUmK36h0ZFBdXTmmlaOq6QSEXq/wK
 kC+Vgc4eFIpK8tUcIMGsp/JmI4Y1M7K/qFQ17frfUwEuD2hcieqo8kLhnHuAsp/d7l
 ejDOho0jcQgKwS1bdxSFxttDpCZGuBvWG3cO4Eu50/GtcJBbI+Ko0hkpF4+1633iG1
 70WjLEktQXyIRcVeefMN+DuQbqHBvon8BbR/A5gA2ZjCYLA3Kj1p4bbOY2sKXo4oFi
 ak5yWeq34dpWIgiYOgtfFZ+69mmGeuwcfyJs3zZD6/2MZENgv+KR97tcjVdf5g5FfZ
 i/u1eqyJkMHuA==
Message-ID: <sashiko-outbox-258152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209061353.3253273-18-suraj.kandpal@intel.com>
References: <20261209061353.3253273-1-suraj.kandpal@intel.com>
 <20261209061353.3253273-18-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:43:24 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/display: intel_pipelock_compatible() skips C10/C20
  check after TBT
- [Medium] drm/i915/display: unlocked and stale tc->mode read in
  pipelock_tbt()
- [Medium] drm/i915/display: intel_cx0pll_compare_hw_state() breaks
  C10/C20 tile sync
--

commit 7749a5d86ca6abe69c5abd18660f632291aee9bf
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/display: Use pipelock & disable Port Sync PTL

This commit enables pipelock and disables port sync on DISPLAY_VER 30
platforms (PTL and WCL), and keeps SSC disabled in the CX0 PLL code for
DP connectors that can use pipelock.

> diff --git a/drivers/gpu/drm/i915/display/intel_display_device.h b/driver=
s/gpu/drm/i915/display/intel_display_device.h
> index 769a634f5a7e4..34aee9a779100 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_device.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_device.h
> @@ -193,10 +193,10 @@ struct intel_display_platforms {
>  #define HAS_OVERLAY(__display)		(DISPLAY_INFO(__display)->has_overlay)
>  #define HAS_PEAK_BW_THRESHOLD(__display)	(DISPLAY_VER(__display) >=3D 30)
>  #define HAS_PIPEDMC(__display)		(DISPLAY_VER(__display) >=3D 12)
> -#define HAS_PIPELOCK(__display)		(DISPLAY_VER(__display) >=3D 35)
> +#define HAS_PIPELOCK(__display)		(DISPLAY_VER(__display) >=3D 30)

[Severity: Medium]
Can intel_pipelock_compatible() bypass the C10/C20 PHY check when a
Type-C port transitions out of TBT mode?

On PTL and WCL, non-TC ports use C10 PHYs and Type-C ports use C20
PHYs.  In mtl_compute_tc_phy_dplls(), crtc_state->dpll_hw_state is
provisionally set to ICL_PORT_DPLL_DEFAULT (tbt_mode =3D true) if
old_crtc_state used DPLL_ID_ICL_TBTPLL, even in DP-alt or legacy mode.

intel_modeset_pipe_config_late() -> intel_pipelock_compatible() runs
before intel_dpll_crtc_get_dpll() selects ICL_PORT_DPLL_MG_PHY.  Both
ports report pipelock_tbt() =3D=3D false, and intel_cx0pll_compare_hw_state=
()
returns true on tbt_mode, skipping the use_c10 check.

intel_dpll_crtc_get_dpll() later switches the Type-C CRTC to C20,
pipelocking mismatched C10 and C20 PHYs together until the next modeset
rejects them.  When !pipelock_tbt(), comparing the non-TBT port PLL
slot instead of the provisional dpll_hw_state would avoid this.

[Severity: Medium]
Is tc->mode safe to read in pipelock_tbt() during atomic check?

pipelock_tbt() calls intel_tc_port_in_tbt_alt_mode() without holding
tc->lock or a TC link reference, racing with
intel_tc_port_disconnect_phy_work():

CPU0                              kworker
intel_atomic_check()
  ...
  intel_pipelock_compatible()
    pipelock_tbt()
      read tc->mode               intel_tc_port_disconnect_phy_work()
      <-- data race                 mutex_lock(&tc->lock)
                                    intel_tc_port_update_mode(...)
                                      tc->mode =3D TC_PORT_DISCONNECTED
                                    mutex_unlock(&tc->lock)

Even without a concurrent race, tc->mode is TC_PORT_DISCONNECTED on a
cold or idle TBT-alt port (after disable via intel_tc_port_put_link()
or 1000 ms after detect/AUX).  pipelock_tbt() then returns false,
matching a DP-alt or native DP tile.

Because old_crtc_state->intel_dpll is NULL on the cold TBT-alt tile,
mtl_compute_tc_phy_dplls() provisionally picks ICL_PORT_DPLL_MG_PHY and
approves pipelock.  intel_ddi_pre_pll_enable() then switches that tile
to DPLL_ID_ICL_TBTPLL, programming GENLOCK_ENABLE across separate PLLs.

Conversely, if one TBT-alt tile is active while the other is idle,
pipelock_tbt() returns true !=3D false and spuriously blocks pipelock.

>  #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >=3D 35)
>  #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >=3D 14)
> -#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 30))
> +#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 20))

[Severity: Medium]
Does narrowing HAS_PORT_SYNC() to DISPLAY_VER 20 regress tiled displays
that span a C10 PHY port and a C20 Type-C port on PTL and WCL?

On WCL (PORT_A and PORT_B are C10) and PTL (PORT_A is C10), C10 ports
can be configured as external DP ports in VBT.  Under HAS_PORT_SYNC(),
crtcs_port_sync_compatible() allowed syncing a C10 tile with a C20
tile.

With HAS_PIPELOCK() replacing HAS_PORT_SYNC(),
intel_cx0pll_compare_hw_state() rejects a->use_c10 !=3D b->use_c10.

Mixed C10/C20 tiled displays then run unsynchronized, re-exposing the
per-tile shift and wrapping corruption fixed by
7b308d9d496d ("drm/i915/display: Allow port sync on PTL").

For all C10 DP 1.4 rates (162000 to 810000 kHz), mtl_c10_dp_tables and
xe3lpd_c20_dp_edp_tables yield identical clocks with SSC off.  If
hardware allows pipelocking C10 with C20, intel_cx0pll_compare_hw_state()
is too strict; otherwise disabling HAS_PORT_SYNC() here breaks them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209061353.3253=
273-1-suraj.kandpal@intel.com?part=3D17
