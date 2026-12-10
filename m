Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EC5606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 05:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXirkKkO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBB77112613;
	Thu, 10 Dec 2026 05:45:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37AC41125C1;
 Thu, 10 Dec 2026 05:45:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DDD2F407F8;
 Thu, 10 Dec 2026 05:45:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58711F0092B;
 Thu, 10 Dec 2026 05:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796881548;
 bh=f5nJC/viwSRazV4oN9+5gCDEV3ppYyd1foSAhMN20Xs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PXirkKkOsPGca6UmgyytVMEZHbWJOdD66Og9v1EMm9MERmCvUQWaowxc/fmAOcRwF
 usOFOjPAj7oOFPJVSc2UjHf2ObjQlCSCujCIk5PLlFYhVe9dlNQMKGptebH4DclZyA
 JbVdFG/6VdLQZfm2HVug1zmZa8ytDUqxLOHgmJPCJ+Y2w2EpB/iKOfexRGgnaPDakq
 LZpGq7xU9yKMwvyyBQ/CnmNB0OZIDpVGDW+6hVD22Ex76LwNfNF0u9R1ngDzXZosU6
 uuzryzthdKi/nPhB90CWFCKtDjYYx5ICvp9DD2wnaFgPznqBmWRteIXgccWJxM5Xw9
 7RyrSmp6WehHA==
Message-ID: <sashiko-outbox-260273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 17/17] drm/i915/display: Use pipelock & disable Port
 Sync PTL
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210051705.3694851-18-suraj.kandpal@intel.com>
References: <20261210051705.3694851-1-suraj.kandpal@intel.com>
 <20261210051705.3694851-18-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 05:45:48 +0000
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

commit 3196e0dd8c61cb2a94c98425da2150ffcb5eaebb
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/display: Use pipelock & disable Port Sync PTL

This commit enables transcoder pipelock and disables legacy port sync on
DISPLAY_VER 30 platforms (PTL/WCL), and keeps SSC disabled for
pipelock-capable DP connectors in the CX0 PLL code.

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
Can Type-C mode changes between atomic check and commit leave pipelock
enabled across mismatched PLLs on PTL/WCL?

With HAS_PIPELOCK() enabled for DISPLAY_VER 30, intel_ddi_compute_config()
snapshots pipe_config->pipelock.tbt_alt_mode via
intel_tc_port_link_in_tbt_alt_mode().  That helper drops tc->lock without
taking a link_refcount, leaving tc->mode unpinned until commit.

modeset task                      kworker / HPD
intel_ddi_compute_config()
  intel_tc_port_link_in_tbt_alt_mode()
    __intel_tc_port_lock()
    mode =3D tc->mode
    intel_tc_port_unlock()
                                  disconnect_phy_work
                                    tc_phy_disconnect()
                                  (Type-C mode changes)
intel_ddi_pre_pll_enable()
  intel_tc_port_get_link()
  intel_ddi_update_active_dpll()  <-- picks new DPLL for live tc->mode
intel_ddi_enable_transcoder_func()
  pipelock_ctl2_val_get()         <-- enables pipelock with stale check

At commit time, intel_ddi_update_active_dpll() switches between the TBT
and C20 PHY PLLs using live tc->mode without re-checking
pipelock.tbt_alt_mode.  intel_ddi_enable_transcoder_func() still programs
pipelock in TRANS_DDI_FUNC_CTL2 from the stale check state.

Enabling pipelock across mismatched PLLs can desynchronize the timing
generators, corrupt display output, or trigger vblank timeouts on the
secondary transcoder.

[Severity: Medium]
Does enabling HAS_PIPELOCK() on DISPLAY_VER 30 break hardware state readout
when legacy port sync is active across a handover?

Prior stable kernels carrying 7b308d9d496d ("drm/i915/display: Allow port
sync on PTL") enable PORT_SYNC_MODE_ENABLE on PTL.  After a kdump handover
(which skips pci_driver.shutdown()), bdw_transcoder_master_readout() only
checks GENLOCK_ENABLE under HAS_PIPELOCK() and misses the port-sync group.

During boot sanitization (intel_crtc_disable_noatomic()) or the first
modeset (intel_commit_modeset_disables()), the primary pipe is then
disabled before its secondary while PORT_SYNC_MODE_ENABLE is still set,
causing intel_disable_transcoder() to time out waiting for pipe off.

On a fastset such as intel_initial_commit() (before EDID probing sets
has_tile), PORT_SYNC_MODE_ENABLE stays stuck in hardware and
intel_modeset_synced_crtcs() will not include the secondary CRTC when only
the primary is modeset or disabled.

>  #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >=3D 35)
>  #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >=3D 14)
> -#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 30))
> +#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 20))

[Severity: Medium]
Will replacing HAS_PORT_SYNC() with HAS_PIPELOCK() on DISPLAY_VER 30 break
tile synchronization when a dual-SST DP monitor spans a C10 and a C20 port?

DISPLAY_VER 30 covers both PTL (PORT_A on C10) and WCL (PORT_A and PORT_B
on C10, plus two C20 Type-C ports), and _intel_dp_is_port_edp() allows VBT
to configure those C10 ports as external DP.

Under HAS_PIPELOCK(), intel_ddi_port_sync_transcoder_mask() calls
intel_pipelock_compatible() -> intel_cx0pll_compare_hw_state(), which
unconditionally returns false whenever a->use_c10 !=3D b->use_c10.

Mixed C10/C20 tiles that previously synced under HAS_PORT_SYNC() can no
longer form a sync group and will run unsynchronized, re-introducing the
per-tile vertical shift and wrapping corruption fixed by 7b308d9d496d
("drm/i915/display: Allow port sync on PTL").

Either intel_cx0pll_compare_hw_state() should accept matching non-SSC
clocks across C10 and C20 if hardware supports pipelocking them, or port
sync should remain available for mixed C10/C20 configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210051705.3694=
851-1-suraj.kandpal@intel.com?part=3D17
