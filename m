Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B046606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 03:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d91ShM/y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0035710E32F;
	Wed,  9 Dec 2026 03:25:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A76B610E109;
 Wed,  9 Dec 2026 03:25:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B9D5361197;
 Wed,  9 Dec 2026 03:25:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540E71F0092B;
 Wed,  9 Dec 2026 03:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796786718;
 bh=BqNaiWCKsVKjJVnjY27NGHf4cpO8dpLZ2oUJKPnBDaI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=d91ShM/yj4llzzU/tVWIVS97rZ8tUPtUxrS4K9CcHtubpPA485coPcUDhqDiFnZ8F
 sQzsfcazk5zNwpFamXrmiFwD2fB1EK9MK8M8puzB7rZvhXGPkscBHHu32zhmyrM9zZ
 g8GZJULjr5QLd/YSp70BS+8wkRH5TiHl1DiOOKNwglLHYFykxqEtEWSrrsKydLeInO
 dpWVcIjtdqtXfYTCVFJVtR3YuWVN8o48a3DpUhc82SjIRFw28LxChYhtQEdqr4/tgd
 7AMvN7UFMps0z9sfXWNUjImI5cH0eEu1aJC8ZxCoxRtbTxZgEZ6Eo1EdcmzNEkRSTP
 D+BmETi2aUMZA==
Message-ID: <sashiko-outbox-257972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209025429.2998691-18-suraj.kandpal@intel.com>
References: <20261209025429.2998691-1-suraj.kandpal@intel.com>
 <20261209025429.2998691-18-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:25:17 +0000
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
- [Medium] drm/i915/display: pipelock can group mismatched TBT and PHY
  PLLs on PTL/WCL
- [Medium] drm/i915: intel_cx0pll_update_ssc() checks root SST connector
  for DP MST
- [Medium] drm/i915/display: intel_cx0pll_compare_hw_state() breaks
  C10/C20 tile sync
--

commit da822bc57d128183625f44c605f14fa8998906f4
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/display: Use pipelock & disable Port Sync PTL

This commit enables pipelock and disables port sync on DISPLAY_VER =3D=3D 30
platforms, and skips enabling SSC on CX0 PHYs when pipelock is possible for
the attached connector.

> diff --git a/drivers/gpu/drm/i915/display/intel_cx0_phy.c b/drivers/gpu/d=
rm/i915/display/intel_cx0_phy.c
> index d13bb3b2750a8..1d8906b5bcdfd 100644
> --- a/drivers/gpu/drm/i915/display/intel_cx0_phy.c
> +++ b/drivers/gpu/drm/i915/display/intel_cx0_phy.c

[ ... ]

> @@ -1992,6 +1993,11 @@ static void intel_cx0pll_update_ssc(struct intel_e=
ncoder *encoder,
>  	if (is_dp) {
>  		if (intel_panel_use_ssc(display)) {
>  			struct intel_dp *intel_dp =3D enc_to_intel_dp(encoder);
> +
> +			if (intel_dp->attached_connector &&
> +			    intel_pipelock_connector_possible(intel_dp->attached_connector))
> +				return;
> +
>  			pll_state->ssc_enabled =3D
>  				(intel_dp->dpcd[DP_MAX_DOWNSPREAD] & DP_MAX_DOWNSPREAD_0_5);
>  		}

[Severity: Medium]
Can this falsely disable SSC on DP MST streams after a tiled SST monitor was
unplugged from the same port?

For an MST stream encoder, enc_to_intel_dp(encoder) returns the primary
digital port's intel_dp, whose attached_connector is always the root SST
connector (so !connector->mst.dp inside intel_pipelock_connector_possible()
never filters out MST).  On unplug or SST-to-MST switch, intel_dp_detect()
does not clear attached_connector->base.has_tile until a full fill_modes()
probe runs on the disconnected root connector.

On a C20 Type-C MST port, if stream 1 is enabled while has_tile is still
stale (recording ssc_enabled =3D false) and a later probe clears has_tile
before stream 2 is enabled, stream 1 passes fastset because
mtl_compare_hw_state_c20() ignores ssc_enabled.  Stream 2 then computes
ssc_enabled =3D true, intel_find_dpll() rejects DPLL sharing via memcmp(),
and the second stream's modeset fails with -EINVAL.

Checking !intel_encoder_is_mst(encoder) before calling
intel_pipelock_connector_possible() would avoid inspecting the root SST
connector for MST streams.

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
Could enabling pipelock here group a Thunderbolt TBT PLL tile with a C10 or
C20 PHY PLL tile into the same sync group?

intel_pipelock_compatible() checks PLL compatibility through
intel_dpll_compare_hw_state() -> intel_cx0pll_compare_hw_state(), which
returns true whenever either state has tbt_mode set:

drivers/gpu/drm/i915/display/intel_cx0_phy.c:intel_cx0pll_compare_hw_state(=
) {
	if (a->tbt_mode || b->tbt_mode)
		return true;

	if (a->use_c10 !=3D b->use_c10)
		return false;
	...
}

If one tile is on an active Type-C TBT-alt port and the other is on a C10
or DP-alt C20 port, this shortcut accepts the pair despite independent
clock sources.

The same mismatch happens on a cold modeset from off:
mtl_compute_tc_phy_dplls() provisionally stores ICL_PORT_DPLL_MG_PHY
(tbt_mode =3D false) even for a TBT-alt port, so
intel_modeset_pipe_config_late() approves pipelock before
intel_crtc_atomic_check() -> intel_dpll_crtc_get_dpll() switches that port
to DPLL_ID_ICL_TBTPLL.  Programming GENLOCK_ENABLE in TRANS_DDI_FUNC_CTL2
across independent PLLs violates the frequency-lock requirement and can
cause tiled display sync loss or visual corruption.

>  #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >=3D 35)
>  #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >=3D 14)
> -#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 30))
> +#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 20))

[Severity: Medium]
Does dropping port sync across all DISPLAY_VER =3D=3D 30 platforms break ti=
le
sync when a dual-SST tiled display spans a C10 PHY port and a C20 PHY port?

Both PTL (PORT_A on C10, Type-C on C20) and WCL (PORT_A/PORT_B on C10,
TC1/TC2 on C20) mix C10 and C20 PHYs across external DP ports.  With
HAS_PIPELOCK() replacing HAS_PORT_SYNC(), intel_pipelock_compatible() calls
intel_cx0pll_compare_hw_state(), which rejects the pair whenever
a->use_c10 !=3D b->use_c10.

Previously HAS_PORT_SYNC() matched mixed C10/C20 ports, so this regression
leaves those tiled displays unsynchronized and re-exposes the per-tile
vertical shift/wrapping fixed by 7b308d9d496d ("drm/i915/display: Allow
port sync on PTL").  For matching DP 1.4 rates with SSC off, C10 and C20
derive identical clocks from the 38.4 MHz refclk, so either the comparison
is too strict for pipelock or mixed C10/C20 layouts still need handling
before port sync is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209025429.2998=
691-1-suraj.kandpal@intel.com?part=3D17
