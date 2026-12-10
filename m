Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C0B606A33E
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALrz1sl0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 383EE10ECFA;
	Thu, 10 Dec 2026 00:04:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AC1410ECFA
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 00:04:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2797143BD1;
 Thu, 10 Dec 2026 00:04:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED7081F00A07;
 Thu, 10 Dec 2026 00:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796861074;
 bh=HwmTp10e1ikiECXSHHOTP7X5LfYGMNo4QCZHJERmDAk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ALrz1sl0/nQkxLqC89eZhO4FHjXXkYM2/ufchEiisC3l7zrvVg3lZ3q3qZRv5uYVP
 meXMj0P3vgLno9mOtgfSFhQlrsHa6vBI4lmsBKD/BSIIpWD+j4AhdZzXX2OdJTpIMy
 VwDcBv3VbOZ8CxBebd2BVi4/Dewxsc5QrYPgyWcvFVnjWaGGRzk/MBa+cWaloeEovi
 M36xsUgyS76Kji5NvQ7e/xCGQiUbvYJs0D/Jhi0Ckp5CCjagXdi4q8gbg5R0ilUuq6
 O/KWjMuEUSags/atAaNqV0cmnKGfHVT7OGNkQsBRfYGUsx5vFzDcVA1Tq8HWMQlT1y
 3vnBufeQ/kPtA==
Message-ID: <sashiko-outbox-259889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] drm/xe/mcr: Determine OADDRM steering from first
 engine's SCMI
To: "Matt Roper" <matthew.d.roper@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209-engines_per_scmi-v1-4-727f612b7bc0@intel.com>
References: <20261209-engines_per_scmi-v1-0-727f612b7bc0@intel.com>
 <20261209-engines_per_scmi-v1-4-727f612b7bc0@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:04:33 +0000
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

commit 9ce3a0f126d6f3ef4da2242218eada50ed56907c
Author: Matt Roper <matthew.d.roper@intel.com>

drm/xe/mcr: Determine OADDRM steering from first engine's SCMI

This commit updates init_steering_oaddrm() to compute the OADDRM steering
group target from the first present media engine's SCMI using the per-SCMI
VD/VE counts, and to return early if all media engines are fused off.

> diff --git a/drivers/gpu/drm/xe/xe_gt_mcr.c b/drivers/gpu/drm/xe/xe_gt_mc=
r.c
> index 1949bf7d370ac..3119b11270acd 100644
> --- a/drivers/gpu/drm/xe/xe_gt_mcr.c
> +++ b/drivers/gpu/drm/xe/xe_gt_mcr.c
> @@ -443,19 +443,23 @@ static void init_steering_dss(struct xe_gt *gt)
> =20
>  static void init_steering_oaddrm(struct xe_gt *gt)
>  {
> -	u64 hwe_mask =3D XE_HW_ENGINE_VCS0 | XE_HW_ENGINE_VECS0;
> +	u32 vcs_mask =3D gt->info.engine_mask & XE_HW_ENGINE_VCS_MASK;
> +	u32 vecs_mask =3D gt->info.engine_mask & XE_HW_ENGINE_VECS_MASK;
> =20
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
Can init_steering_oaddrm() ever observe fused-off media engines when
xe_gt_mcr_init() runs before xe_hw_engines_init_early()?

drivers/gpu/drm/xe/xe_gt.c:gt_init_with_gt_forcewake() {
    ...
	/* Rerun MCR init as we now have hw engine list */
	xe_gt_mcr_init(gt);

	err =3D xe_hw_engines_init_early(gt);
    ...
}

read_media_fuses() only clears fused-off VCS and VECS bits inside
xe_hw_engines_init_early().  Before that, alloc_media_gt() leaves
gt->info.engine_mask with XE_HW_ENGINE_VCS0 set, so group_target always
evaluates to 0 and the early return and vecs_mask branch are unreachable.

On SKUs where SCMI 0 is fused off, OADDRM steering points at a terminated
target, so unicast MCR reads return 0 and unicast writes are dropped (a
regression when SCMI 1 is active and was previously selected).

Moving the second xe_gt_mcr_init() call after xe_hw_engines_init_early()
would let init_steering_oaddrm() see the fused engine mask.

[Severity: Low]
Could this reuse VCS_INSTANCES(gt) and VECS_INSTANCES(gt) from xe_gt.h
instead of open-coding the mask and shift?  Storing the unshifted 64-bit
masked engine_mask in u32 before shifting works today, but would silently
truncate if future engine IDs move past bit 31.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-engines_pe=
r_scmi-v1-0-727f612b7bc0@intel.com?part=3D4
