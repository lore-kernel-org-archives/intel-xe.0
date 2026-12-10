Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE10606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 04:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRjeBX7e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0056210FC6D;
	Thu, 10 Dec 2026 04:35:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC15410FC69;
 Thu, 10 Dec 2026 04:35:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 91F7D4135E;
 Thu, 10 Dec 2026 04:35:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571111F0092B;
 Thu, 10 Dec 2026 04:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796877336;
 bh=MgvgafKRQsTu2A+TAvYbN3+JTG4bOI2WpyPm1yMfc5U=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FRjeBX7eZE43ssh4ge768hulHTPM9kD2YHvm9pCDzVJY2qF3ilq4q0Y7KznIX9Bad
 L6COAbOrPu9Us7d0KBqMhB6TpQ/GNZFia5NN4unKzp4SuljrOYYecCRZHlbzZP6uW+
 XjUKVylWUHJGwuxg+jLLMBtTVnphQHJ1+QvFYaIBP64S1zglK0otMgDJR7QNDwCW5L
 jS3KCowA/6U8GPn+/GfU2AdhJNgjf4+C08zVlZ8ycIFMvjOY67N2wJh7C+zmNbgvkc
 lFxTEqryAElveTUcfchPc8lGdGyXL/19xHtsc784lh/BUjbSD62OZU//Y5p4ERIjQU
 c/+gO/Sfs3B9g==
Message-ID: <sashiko-outbox-260186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210040711.3662842-18-suraj.kandpal@intel.com>
References: <20261210040711.3662842-1-suraj.kandpal@intel.com>
 <20261210040711.3662842-18-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:35:35 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/i915/display: intel_pipelock_compatible() skips C10/C20
  check after TBT
- [Medium] drm/i915/display: unpinned TC mode in
  intel_tc_port_link_in_tbt_alt_mode()
- [Medium] drm/i915/display: bdw_transcoder_master_readout() ignores
  port sync on PTL
- [Medium] drm/i915/display: intel_cx0pll_compare_hw_state() breaks
  C10/C20 tile sync
--

commit 2233984221087a92d5f460c509ef96dff2f4917a
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/display: Use pipelock & disable Port Sync PTL

This commit enables pipelock and disables legacy port sync on DISPLAY_VER
30 platforms by updating HAS_PIPELOCK() and HAS_PORT_SYNC(), and disables
SSC in intel_cx0pll_update_ssc() for non-MST DP connectors that can use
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
Can intel_pipelock_compatible() skip the C10/C20 PLL compatibility check
when a Type-C port previously used TBT?

On PTL and WCL, C10 PHYs (PORT_A on PTL/WCL, PORT_B on WCL) can be exposed
as external DP connectors alongside C20 Type-C ports.  When a Type-C CRTC
whose old_crtc_state used DPLL_ID_ICL_TBTPLL transitions to DP-alt or
legacy mode, mtl_compute_tc_phy_dplls() provisionally copies
ICL_PORT_DPLL_DEFAULT (tbt_mode =3D true) into crtc_state->dpll_hw_state.

intel_modeset_pipe_config_late() then runs intel_pipelock_compatible()
before icl_update_active_dpll() switches to ICL_PORT_DPLL_MG_PHY.
intel_cx0pll_compare_hw_state() returns true early on a->tbt_mode ||
b->tbt_mode, bypassing the a->use_c10 !=3D b->use_c10 check.

A C10 transcoder and a DP-alt C20 transcoder are then grouped into the
same pipelock group despite being programmed with incompatible PLLs.
Comparing the computed PHY PLL slot (ICL_PORT_DPLL_MG_PHY for TC ports and
ICL_PORT_DPLL_DEFAULT for non-TC ports) instead of the provisional
crtc_state->dpll_hw_state would avoid this.

[Severity: Medium]
Can Type-C mode changes after intel_tc_port_link_in_tbt_alt_mode() cause
pipelock to be programmed across mismatched TBT and C20 PLLs?

Enabling HAS_PIPELOCK() on PTL and WCL causes intel_ddi_compute_config()
to sample pipe_config->pipelock.tbt_alt_mode via
intel_tc_port_link_in_tbt_alt_mode(), which locks the TC port with
required_lanes =3D 1 and immediately unlocks without taking link_refcount:

atomic check / commit             kworker / HPD
intel_ddi_compute_config()
  intel_tc_port_link_in_tbt_alt_mode()
    intel_tc_port_lock()
    /* reads TC_PORT_DP_ALT */
    intel_tc_port_unlock()
                                  disconnect_phy_work / unplug
                                    /* TC_PORT_DP_ALT -> TC_PORT_TBT_ALT */
intel_ddi_pre_pll_enable()
  intel_tc_port_get_link(...)
  intel_ddi_update_active_dpll()  <-- switches to TBT PLL
intel_ddi_enable_transcoder_func()
  /* programs pipelock with stale tbt_alt_mode */

The same mismatch happens deterministically during
intel_tc_port_link_reset_work() when one tile of an active DP-alt pair is
unplugged, because tc->link_refcount is still non-zero during atomic check
so __intel_tc_port_lock() skips intel_tc_port_update_mode().

In both cases, intel_ddi_enable_transcoder_func() still enables pipelock
in TRANS_DDI_FUNC_CTL2 using the stale tbt_alt_mode while the two tiles
run on different PLLs, risking timing generator desynchronization or
flip-done timeouts.

[Severity: Medium]
Will bdw_transcoder_master_readout() miss active legacy port sync on PTL
after a handoff without shutdown?

Commit 7b308d9d496d ("drm/i915/display: Allow port sync on PTL") enabled
PORT_SYNC_MODE_ENABLE on PTL and was marked for stable.  With
HAS_PIPELOCK() enabled on DISPLAY_VER 30, bdw_transcoder_master_readout()
now only checks GENLOCK_ENABLE and returns INVALID_TRANSCODER instead of
checking PORT_SYNC_MODE_ENABLE.

If a PTL system hands over an active port-sync tiled display without
running pci_driver.shutdown (such as crash kexec/kdump), readout misses
the sync group.  intel_commit_modeset_disables() or
intel_crtc_disable_noatomic() can then disable the primary pipe before its
secondary, risking intel_wait_for_pipe_off() timeouts, or a non-pipelock
commit can fastset and leave PORT_SYNC_MODE_ENABLE stuck set in
TRANS_DDI_FUNC_CTL2.

>  #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >=3D 35)
>  #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >=3D 14)
> -#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 30))
> +#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 20))

[Severity: Medium]
Does replacing HAS_PORT_SYNC() with HAS_PIPELOCK() on DISPLAY_VER 30
regress dual-SST tiled displays spanning a C10 and a C20 PHY port?

On PTL (PORT_A) and WCL (PORT_A and PORT_B), C10 PHY ports initialize as
external DP connectors whenever VBT does not mark them internal.
Previously, crtcs_port_sync_compatible() allowed syncing a C10 external DP
port with a C20 Type-C port when timings and link parameters matched.

Now intel_ddi_port_sync_transcoder_mask() requires
intel_pipelock_compatible() -> intel_cx0pll_compare_hw_state(), which
unconditionally returns false when a->use_c10 !=3D b->use_c10.  Mixed
C10/C20 tiles therefore run unsynchronized, re-exposing the per-tile
vertical shift and wrapping corruption fixed by 7b308d9d496d
("drm/i915/display: Allow port sync on PTL").

If hardware supports pipelocking C10 and C20 PHYs at identical non-SSC
clocks, the use_c10 equality check is too strict; otherwise, dropping
HAS_PORT_SYNC() on DISPLAY_VER 30 regresses mixed C10/C20 tiled setups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210040711.3662=
842-1-suraj.kandpal@intel.com?part=3D17
