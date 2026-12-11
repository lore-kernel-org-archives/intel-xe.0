Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B900606A325
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 19:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAYk+ycl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3699410E6F0;
	Fri, 11 Dec 2026 19:19:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDAD810E6F0
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 19:19:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7312643D0D;
 Fri, 11 Dec 2026 19:19:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43AE21F01562;
 Fri, 11 Dec 2026 19:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797016765;
 bh=KzU6Z+ZIrqMlF4FQ5QFNwGBtyL3u5SSl2JjSsLUcvjM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bAYk+yclBuwQPa4bjU63bFnAL1Y6l4Zcs7gk/9PofxGj934ttmbawT2VUO6VB9ayN
 C4pJhsIw8rTN1nA/1MpzO0c1w0eQ+RWUFT3nCB7fjxte7jUdHqusiidul48+VKkprF
 C67nxfMhSFff+mm2S0DeyzKSbV29B/unrVPmyG4o89JDR4xXsiGDKVUecH4AY0MX3f
 qLSI6QtL0TB4kNhGPYlRX8D9R41HcMIHHHOUG7cxt2aB/TS1nW5qFe5B87MKvERAWe
 9Md+rNbpDGdwTg3Fly7fnzfQUqsBSsuiyNA6k+L3L4T0FeOezrd1H2BUItfvoEuyhK
 Ge/kDrJzghSCQ==
Message-ID: <sashiko-outbox-264394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] drm/xe/mcr: Determine OADDRM steering from first
 engine's SCMI
To: "Matt Roper" <matthew.d.roper@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261211-engines_per_scmi-v2-4-ded0c1b7b363@intel.com>
References: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
 <20261211-engines_per_scmi-v2-4-ded0c1b7b363@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:19:24 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/mcr: init_steering_oaddrm() runs before
  read_media_fuses()
- [Low] drm/xe/mcr: init_steering_oaddrm() duplicates VCS_INSTANCES()
  helpers
--

commit ab2eab2da4b811d66e2e2c87b35bfdc61ab0c20d
Author: Matt Roper <matthew.d.roper@intel.com>

drm/xe/mcr: Determine OADDRM steering from first engine's SCMI

This commit updates init_steering_oaddrm() to pick the OADDRM steering
group target from the SCMI index of the first non-fused-off VCS or VECS
engine, returning early if all media engines are fused off.

> diff --git a/drivers/gpu/drm/xe/xe_gt_mcr.c b/drivers/gpu/drm/xe/xe_gt_mc=
r.c
> index 1949bf7d370ac..3119b11270acd 100644
> --- a/drivers/gpu/drm/xe/xe_gt_mcr.c
> +++ b/drivers/gpu/drm/xe/xe_gt_mcr.c
> @@ -443,19 +443,23 @@ static void init_steering_dss(struct xe_gt *gt)
>
>  static void init_steering_oaddrm(struct xe_gt *gt)
>  {
> -	u64 hwe_mask =3D XE_HW_ENGINE_VCS0 | XE_HW_ENGINE_VECS0;
> +	u32 vcs_mask =3D gt->info.engine_mask & XE_HW_ENGINE_VCS_MASK;
> +	u32 vecs_mask =3D gt->info.engine_mask & XE_HW_ENGINE_VECS_MASK;
>
> -	/* TODO: Add 'VD per SCMI' and 'VE per SCMI' values into 'struct xe_med=
ia_desc' */
> -	if (MEDIA_VERx100(gt_to_xe(gt)) >=3D 3500)
> -		hwe_mask |=3D XE_HW_ENGINE_VCS1 | XE_HW_ENGINE_VECS1;
>  	/*
> -	 * First instance is only terminated if the entire first media slice
> -	 * is absent (i.e., no engines in hwe_mask).
> +	 * If all media engines are fused off, OADDRM steering doesn't matter
> +	 * since all register instances will be terminated.
>  	 */
> -	if (gt->info.engine_mask & hwe_mask)
> -		gt->steering[OADDRM].group_target =3D 0;
> -	else
> -		gt->steering[OADDRM].group_target =3D 1;
> +	if (!vcs_mask && !vecs_mask)
> +		return;
> +
> +	/*
> +	 * OADDRM steering group targets the SCMI number.  Just use the
> +	 * SCMI associated with the first non-fused-off media engine.
> +	 */
> +	gt->steering[OADDRM].group_target =3D vcs_mask ?
> +		__ffs(vcs_mask >> XE_HW_ENGINE_VCS0) / gt->info.physical_vd_per_scmi :
> +		__ffs(vecs_mask >> XE_HW_ENGINE_VECS0) / gt->info.physical_ve_per_scmi;

[Severity: Medium]
Has gt->info.engine_mask had media fuses applied yet when
init_steering_oaddrm() runs?

alloc_media_gt() initializes gt->info.engine_mask from
media_desc->hw_engine_mask with VCS0..VCS7 and VECS0..VECS3 all set.  In
gt_init_with_gt_forcewake(), the final xe_gt_mcr_init() call runs before
xe_hw_engines_init_early() calls read_media_fuses():

drivers/gpu/drm/xe/xe_gt.c:gt_init_with_gt_forcewake() {
    ...
	/* Rerun MCR init as we now have hw engine list */
	xe_gt_mcr_init(gt);

	err =3D xe_hw_engines_init_early(gt);
    ...
}

Because VCS0 is still set at that point, group_target always evaluates to
0, leaving the all-fused-off return and vecs_mask branch unreachable.

On SKUs where SCMI 0 is fused off, unicast OADDRM reads target terminated
group 0 (returning 0) and writes are dropped.  When SCMI 1 is active, this
regresses group_target from 1 to 0.

Running the second xe_gt_mcr_init() after read_media_fuses() updates
gt->info.engine_mask would let init_steering_oaddrm() see the fused
engines (keeping in mind check_sw_disable() in xe_hw_engines_init_early()
can also clear configfs-disabled engines).

[Severity: Low]
Can this reuse VCS_INSTANCES(gt) and VECS_INSTANCES(gt) from xe_gt.h
instead of open-coding the mask and shift?

Those helpers also keep the right shift in 64-bit arithmetic, whereas
assigning the unshifted masked u64 engine_mask to u32 locals would
silently truncate if future engine IDs extend past bit 31.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-engines_pe=
r_scmi-v2-0-ded0c1b7b363@intel.com?part=3D4
