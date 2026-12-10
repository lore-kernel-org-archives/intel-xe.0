Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EBA606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 07:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCaTYCnt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29F4210E05E;
	Thu, 10 Dec 2026 07:12:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4194C10E05E;
 Thu, 10 Dec 2026 07:12:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 56FCD60E18;
 Thu, 10 Dec 2026 07:12:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5D3C1F0092B;
 Thu, 10 Dec 2026 07:12:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796886721;
 bh=B09FmH5Su01XCpowv4+cAGvnFL1os1C+Jkjojti/KR4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fCaTYCnt3riHYBwerE3wnm/kKss5d9UM+Cjb4ana06wRIf7kD9QO3UfYVr232iKdH
 Qf9ZaKI1eCSkZqPitNqAdQplYgXrzGVJ2ucTepejR0FbmxYYv0OZudfO56Kq0bd34k
 PRzJE5b/WL5kflw0MwrwoNsfatLiMDMdyPI0tOu8bz75nMq5bFxtnkePCwiTQ3VwNF
 h3fOEzx/98gtiAcQLt57wCQpnRktXxUFBGGSpKkgRpxkoQgWLdvGhp3URjczwakeki
 8qqPAJSLpkxNjimTM3qZ/GbZNRm2h3Pe+fYCfo3BIbcxf2YpqYVQWJ3d96VtNW83yB
 lXZfLbuXQxq/Q==
Message-ID: <sashiko-outbox-260382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210064158.3725998-18-suraj.kandpal@intel.com>
References: <20261210064158.3725998-1-suraj.kandpal@intel.com>
 <20261210064158.3725998-18-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:12:00 +0000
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
- [Medium] drm/i915/display: unpinned TC mode in
  intel_tc_port_link_in_tbt_alt_mode()
- [Medium] drm/i915/display: bdw_transcoder_master_readout() ignores
  port sync on PTL
- [Medium] drm/i915/display: intel_cx0pll_compare_hw_state() breaks
  C10/C20 tile sync
--

commit 4b485153b15be3a5194dd6e82f514140aa6f7501
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/display: Use pipelock & disable Port Sync PTL

This commit enables pipelock and disables legacy port sync on DISPLAY_VER 3=
0,
and keeps SSC disabled in the CX0 PLL code for connectors that can use
pipelock.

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
Can enabling pipelock on PTL/WCL Type-C ports program TRANS_DDI_FUNC_CTL2
pipelock across mismatched PLLs when tc->mode changes between atomic check
and commit?

intel_ddi_compute_config() snapshots pipelock.tbt_alt_mode via
intel_tc_port_link_in_tbt_alt_mode(), which drops the TC lock without taking
tc->link_refcount.  At commit time, intel_ddi_pre_pll_enable() re-acquires
the link and icl_update_active_dpll() picks the DPLL from live tc->mode:

modeset commit                       Type-C event
intel_ddi_compute_config()
  intel_tc_port_link_in_tbt_alt_mode()
    mode =3D DP-alt (unpinned)
  pipelock.tbt_alt_mode =3D false
intel_ddi_compute_config_late()
  intel_pipelock_compatible() -> true
                                     cable unplug / mode change
intel_ddi_pre_pll_enable()
  intel_tc_port_get_link()
    tc_phy_connect() -> TBT-alt
  icl_update_active_dpll()           <-- selects TBT PLL on one tile
intel_ddi_enable_transcoder_func()   <-- enables pipelock on mixed PLLs

One tile then runs on the TBT PLL and the other on the C20 PHY PLL while
GENLOCK_ENABLE is programmed in TRANS_DDI_FUNC_CTL2.  This violates the
pipelock identical-PLL requirement (Bspec 73521) and risks timing desync or
vblank/flip-done timeouts on the secondary transcoder.

[Severity: Medium]
Does lowering HAS_PIPELOCK() to DISPLAY_VER 30 break hardware state readout
on PTL when legacy PORT_SYNC_MODE_ENABLE is active in TRANS_DDI_FUNC_CTL2?

Under HAS_PIPELOCK(display), bdw_transcoder_master_readout() returns
INVALID_TRANSCODER when GENLOCK_ENABLE is 0 and skips PORT_SYNC_MODE_ENABLE.
On a kdump handover from 7b308d9d496d ("drm/i915/display: Allow port sync on
PTL"), initial readout misses the active port sync group.

Boot sanitization or the first full modeset then disables the primary pipe
before its secondary while PORT_SYNC_MODE_ENABLE is still set.  Because
intel_ddi_post_disable_hdmi_or_sst() waits for pipe off before clearing
TRANS_DDI_FUNC_CTL2, disabling the secondary can hit a pipe-off timeout.

Fastsets such as intel_initial_commit() can also leave PORT_SYNC_MODE_ENABLE
stuck in hardware.  Should bdw_transcoder_master_readout() still read
PORT_SYNC_MODE_ENABLE on DISPLAY_VER 30 when GENLOCK_ENABLE is clear?

>  #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >=3D 35)
>  #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >=3D 14)
> -#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 30))
> +#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 20))

[Severity: Medium]
Does replacing HAS_PORT_SYNC() with HAS_PIPELOCK() on DISPLAY_VER 30 break
synchronization for dual-SST tiled DP monitors spanning a C10 and a C20 PHY?

DISPLAY_VER 30 covers both PTL (PORT_A is C10) and WCL (PORT_A/B are C10
with two C20 Type-C ports), where VBT can configure C10 ports as external
DP.  Under HAS_PIPELOCK(), intel_pipelock_compatible() calls
intel_cx0pll_compare_hw_state(), which fails when a->use_c10 !=3D b->use_c1=
0.

Under HAS_PORT_SYNC(), crtcs_port_sync_compatible() synchronized mixed
C10/C20 tiles with matching timings and link parameters.  Rejecting them
leaves the tiles unsynchronized, regressing the per-tile vertical shift and
wrapping fixed by 7b308d9d496d ("drm/i915/display: Allow port sync on PTL").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210064158.3725=
998-1-suraj.kandpal@intel.com?part=3D17
