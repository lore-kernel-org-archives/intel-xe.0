Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433F8606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 11:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckPsPV7C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0919310E216;
	Wed,  9 Dec 2026 11:52:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBE1810E216;
 Wed,  9 Dec 2026 11:52:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A525C443E7;
 Wed,  9 Dec 2026 11:52:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682EF1F0092B;
 Wed,  9 Dec 2026 11:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796817146;
 bh=hr3Xv4wUkfW/trQ5s6TYFc7LksrnuQDyARdZ9rgd03Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ckPsPV7CHgU1ovmMBOAJTH2U/1iuum0Vi2L4nM/zXbPI4E2qQmKBt4jhJAF+Cineh
 vaqO/uWJIZEBY69YudmDsFKnK20HhETBuqRvdR6kSXeVGeywRzMqqrj8S1ImB1J0iA
 KyPQZr0nh+2GJRRYHau7MXG/LdYpZPHd5Q22w2QdRkFfk0cz2c4qmxhsn6J8Q4yqcw
 eFBQ24gtqh0cHI9i94PDd0nKsCrwdgb1HkeHaUx0n3L9FEbNWQQfvtm5DQs3SHnCQw
 Jdie/ezaisfIrWlrFs7rUJyGtQDPLSjCb1huYNAL0BjrjI+5SCrvKKKI6EXhS5pq/o
 Tk82gU0KpnWYQ==
Message-ID: <sashiko-outbox-258638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209090645.3316236-18-suraj.kandpal@intel.com>
References: <20261209090645.3316236-1-suraj.kandpal@intel.com>
 <20261209090645.3316236-18-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:52:25 +0000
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
- [Medium] drm/i915/display: bdw_transcoder_master_readout() ignores
  port sync on PTL
- [Medium] drm/i915/display: intel_pipelock_compatible() skips C10/C20
  check after TBT
- [Medium] drm/i915/display: intel_cx0pll_compare_hw_state() breaks
  C10/C20 tile sync
--

commit 8f3157b1b549b0e41f956dea63d61d9a0a06219b
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/display: Use pipelock & disable Port Sync PTL

This commit enables pipelock and disables legacy port sync on DISPLAY_VER
30 platforms, and keeps SSC disabled for pipelock-capable DP connectors in
the CX0 PLL code.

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
Does enabling HAS_PIPELOCK() on PTL break initial hardware readout when
firmware or an earlier kernel leaves legacy port sync active?

In bdw_transcoder_master_readout(), the HAS_PIPELOCK() branch runs
exclusively before the DISPLAY_VER >=3D 11 port sync branch:

drivers/gpu/drm/i915/display/intel_ddi.c:bdw_transcoder_master_readout() {
	if (HAS_PIPELOCK(display)) {
		u32 ctl2 =3D intel_de_read(display,
					 TRANS_DDI_FUNC_CTL2(display, cpu_transcoder));

		if ((ctl2 & GENLOCK_ENABLE) =3D=3D 0 ||
		    (ctl2 & GENLOCK_MODE_MASK) !=3D GENLOCK_MODE_LOCAL_SECONDARY)
			return INVALID_TRANSCODER;

		master_select =3D REG_FIELD_GET(PORT_SYNC_MODE_MASTER_SELECT_MASK, ctl2);
	} else if (DISPLAY_VER(display) >=3D 11) {

If PTL boots or kexecs from a prior kernel with 7b308d9d496d
("drm/i915/display: Allow port sync on PTL") and PORT_SYNC_MODE_ENABLE set
in TRANS_DDI_FUNC_CTL2, readout returns INVALID_TRANSCODER.

On the first disable, intel_commit_modeset_disables() can then turn off the
primary pipe before its port-sync secondary while PORT_SYNC_MODE_ENABLE is
still active, and a non-pipelock commit can fastset and leave
PORT_SYNC_MODE_ENABLE stuck set in hardware.

[Severity: Medium]
Can stale TBT state in old_crtc_state cause intel_pipelock_compatible() to
bypass the C10/C20 mismatch check on PTL and WCL?

On DISPLAY_VER 30, mtl_compute_tc_phy_dplls() provisionally copies
ICL_PORT_DPLL_DEFAULT (tbt_mode =3D true) into crtc_state->dpll_hw_state
whenever old_crtc_state->intel_dpll was DPLL_ID_ICL_TBTPLL, even when the
Type-C port is in DP-alt or legacy mode.

intel_pipelock_compatible() runs in intel_modeset_pipe_config_late(),
before icl_update_active_dpll() selects ICL_PORT_DPLL_MG_PHY.  There,
intel_cx0pll_compare_hw_state() returns true early on a->tbt_mode ||
b->tbt_mode and skips the a->use_c10 !=3D b->use_c10 check.

When a tiled DP monitor spans a C10 external DP port and a DP-alt/legacy
Type-C C20 port whose CRTC previously drove a TBT-alt display, both
transcoders enter one pipelock group and are then programmed with
mismatched C10 and C20 PHYs until the next modeset.

Comparing the computed PHY PLL slot (ICL_PORT_DPLL_MG_PHY for TC encoders,
ICL_PORT_DPLL_DEFAULT for non-TC encoders) instead of the provisional
crtc_state->dpll_hw_state would avoid this bypass.

>  #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >=3D 35)
>  #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >=3D 14)
> -#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 30))
> +#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 20))

[Severity: Medium]
Will replacing HAS_PORT_SYNC() with HAS_PIPELOCK() on DISPLAY_VER 30 break
tile synchronization when a dual-SST DP monitor spans a C10 port and a C20
port?

On PTL (PORT_A) and WCL (PORT_A and PORT_B), C10 ports initialize as
external DP connectors when VBT marks them external, while Type-C ports use
C20 PHYs.  Previously crtcs_port_sync_compatible() synced mixed C10/C20
tiles, whereas intel_cx0pll_compare_hw_state() now rejects
a->use_c10 !=3D b->use_c10.

Those tiles then run unsynchronized, regressing the per-tile vertical shift
and wrapping fixed by 7b308d9d496d ("drm/i915/display: Allow port sync on
PTL").

Because mtl_c10_dp_tables and xe3lpd_c20_dp_edp_tables derive identical
non-SSC clocks for all C10-supported DP 1.4 link rates, comparing effective
non-SSC clock compatibility instead of raw use_c10 equality would keep
mixed C10/C20 tiles synchronized.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209090645.3316=
236-1-suraj.kandpal@intel.com?part=3D17
