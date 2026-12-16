Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4864606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHdZFwHr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CED710E968;
	Wed, 16 Dec 2026 13:46:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 078FA112900
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:45:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5DA1A625D9;
 Wed, 16 Dec 2026 13:45:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007131F01562;
 Wed, 16 Dec 2026 13:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428753;
 bh=kx8QCFLyngmOvXw5jsZMUBU2vdS5FRhde09OFNBJZSE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fHdZFwHrYJ8USMLfMGVW5mjFOUcW4KLHWA475aptLjls6jE8TCC33gcgkmNoBFAKL
 AtQo4uBQ4Mw7fSbEs85TJjXJbX7o4KjJNFxhycZZF+gqt4NEFSLoiOL/9HyIMKy+ZA
 iMOiKwBgGfiWf1y6P3Xc1pm8HrzU0r7z2h4Th4jtmG2oZP72gSbqV6MMlJZQsf+91y
 nU4sU+rV3ilxcjQyebqWD7Q/ceClef4q7w4NiPeRaFSEy8LGc4V2Il0+3zkHLhkEVe
 kqOmvCgUaEw7TGN73Df/FUisl1DqnPKUU6l/8HL1yFQ9oWypSIZDiNuXZRdNHbTyoz
 7BtM0kEqJwt1Q==
Message-ID: <sashiko-outbox-273103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 01/15] drm/xe/pf: Allow VF access to GuC timestamp registers
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-18-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-18-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:45:52 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/xe: PF runtime cache returns frozen GuC timestamp to VFs
- [Low] drm/xe: torn 64-bit GuC timestamp read in read_many()
- [Low] drm/xe: lockless race on runtime.values in do_gt_restart()
- [Low] drm/xe: only ver_35_runtime_regs updated for GuC timestamp
--

commit e160b263e92e672b91e0542834893e95a2337410
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/pf: Allow VF access to GuC timestamp registers

This commit adds GUC_PMTIMESTAMP_LO and GUC_PMTIMESTAMP_HI to
ver_35_runtime_regs[] in xe_gt_sriov_pf_service.c so the PF exposes them
through the SR-IOV runtime register service.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/dr=
m/xe/xe_gt_sriov_pf_service.c
> index fba2d5e1e94c8..29249e6f7d41d 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> @@ -115,6 +115,8 @@ static const struct xe_reg ver_35_runtime_regs[] =3D {
>  	XE3P_XPC_GT_COMPUTE_DSS_3,	/* _MMIO(0x9160) */
>  	SERVICE_COPY_ENABLE,		/* _MMIO(0x9170) */
>  	RESOURCE_COPY_ENABLE,		/* _MMIO(0x9174) */
> +	GUC_PMTIMESTAMP_LO,             /* _MMIO(0xc3e8) */
> +	GUC_PMTIMESTAMP_HI,             /* _MMIO(0xc3ec) */
>  };
> =20
>  static const struct xe_reg *pick_runtime_regs(struct xe_device *xe, unsi=
gned int *count)

[Severity: Medium]
Will this return a frozen GuC timestamp to VFs instead of the live value?

The PF runtime register service is a static cache for immutable registers,
not a live MMIO pass-through.  pf_prepare_runtime_info() snapshots the table
during PF GT init or reset, and pf_service_runtime_query() serves those
cached values to VFs, which query them once during probe in
vf_guc_min_load_for_hwconfig().

Because neither GUC_PMTIMESTAMP_LO nor GUC_PMTIMESTAMP_HI sets
XE_REG_OPTION_VF, every xe_mmio_read64_2x32(&gt->mmio, GUC_PMTIMESTAMP_LO)
in xe_guc_log_snapshot_capture() diverts through xe_gt_sriov_vf_read32() to
that static cache.  Every VF GuC log snapshot will then record a stale
boot/reset-time timestamp, breaking correlation with snapshot->ktime and
GuC log entries.

Providing a live timestamp requires direct VF access (XE_REG_OPTION_VF if
hardware permits) or an on-demand live query instead of caching free-running
counters in ver_35_runtime_regs[].

[Severity: Low]
Can read_many() cache a torn 64-bit timestamp here?

pf_prepare_runtime_info() calls read_many(), which reads GUC_PMTIMESTAMP_LO
and GUC_PMTIMESTAMP_HI with two plain xe_mmio_read32() calls and no
HI-LO-HI rollover check.  If the lower 32 bits wrap between those two reads,
the PF caches a value off by 2^32 ticks.

When a VF later calls xe_mmio_read64_2x32(), both HI reads come from the
static cache, so its retry loop sees matching values and silently accepts
the torn timestamp.

[Severity: Low]
Does adding a live 64-bit counter to runtime.values[] introduce a data race
during PF GT reset or resume?

In do_gt_restart(), xe_uc_load_hw() re-enables GuC CT communication before
xe_gt_sriov_pf_init_hw() calls read_many() to overwrite runtime.values[]
element by element without synchronization:

CPU0 (gt_reset_worker)            CPU1 (sriov.wq)
do_gt_restart()
  xe_uc_load_hw()
    xe_guc_enable_communication()
                                  relays_worker_fn()
                                    pf_service_runtime_query()
                                      reads runtime->values[LO] (old)
  xe_gt_sriov_pf_init_hw()
    read_many()
      writes runtime->values[LO]
      writes runtime->values[HI]
                                      reads runtime->values[HI] (new)
                                        <-- torn 64-bit timestamp

A concurrent VF runtime query (or a PF debugfs read in
xe_gt_sriov_pf_service_print_runtime()) can observe a torn 64-bit timestamp
mixing pre-reset and post-reset halves.

[Severity: Low]
Should this also cover platforms with GRAPHICS_VER < 35?

Only ver_35_runtime_regs[] is updated while the other six platform tables
in pick_runtime_regs() are left unchanged, and the commit message does not
mention restricting this to graphics version 35+.  On earlier SR-IOV
platforms, VF reads of GUC_PMTIMESTAMP_LO in xe_guc_log_snapshot_capture()
miss in vf_lookup_reg(), return 0, and trigger xe_gt_WARN when
CONFIG_DRM_XE_DEBUG is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D1
