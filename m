Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3A9606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWkAV384
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B73210ECD1;
	Thu, 10 Dec 2026 00:04:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B13E710ECD1
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 00:03:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF92761F99;
 Thu, 10 Dec 2026 00:03:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9189B1F00A04;
 Thu, 10 Dec 2026 00:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796861036;
 bh=nz/54rhgDRS2cakN0fYp8sEyU2iA2d69rXcn+PV4XGU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FWkAV384CuIF4HJVxrWbYDp1fttliouhSoPE+8loMO23gfimv/tsTUF74BLyR6UUv
 ocpc9sy//G/7vcZPmUjNjXCbmDWfAJwD+UD4itrq9NGOFMSNFqFRA9bzATmr3hOTrL
 O7lAMij2fhdrrKXiAd9MfzKQc7xPdUeQT2fVFNKRuSepd1PcikYZQsP2v2kd2gxlL0
 NzVyQNYQLJOBvMa6vy5uwso3Ir3y0jjOUxchOF0++pcvb2mLP6tsy/Qypd3Pko7o0W
 H9pBlQNBA3OIpHkQ+F72k7AtHkBsQ3klBY4rxIpdcBf6AD1HB3I3pGpWmMzBhNquwf
 ZCyLq4ypu1FNw==
Message-ID: <sashiko-outbox-259888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] drm/xe/oa: Assign OAM unit according to SCMI
To: "Matt Roper" <matthew.d.roper@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209-engines_per_scmi-v1-2-727f612b7bc0@intel.com>
References: <20261209-engines_per_scmi-v1-0-727f612b7bc0@intel.com>
 <20261209-engines_per_scmi-v1-2-727f612b7bc0@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:03:56 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: media_xe3 omits GSCCS0, breaking GSC init and PXP on
  Xe3_LPM
--

commit 24b598ef85e18f695d7bcc74955562165c09efae
Author: Matt Roper <matthew.d.roper@intel.com>

drm/xe/oa: Assign OAM unit according to SCMI

This commit calculates the number of OAM units per media GT and maps VD
and VE engines to their OAM unit by dividing each engine's physical
instance by physical_vd_per_scmi or physical_ve_per_scmi.

> diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
> index 2b88f3fa210d9..6d93a81abacd5 100644
> --- a/drivers/gpu/drm/xe/xe_oa.c
> +++ b/drivers/gpu/drm/xe/xe_oa.c

[ ... ]

> @@ -2816,10 +2822,37 @@ static u32 num_oa_units_per_gt(struct xe_gt *gt)
>  		 * accessing via xe_root_mmio_gt()->mmio.
>  		 */
>  		return xe_device_has_mert(gt_to_xe(gt)) ? 2 : 1;
> -	else if (!IS_DGFX(gt_to_xe(gt)))
> -		return XE_OAM_UNIT_SCMI_0 + 1; /* SAG + SCMI_0 */
> -	else
> -		return XE_OAM_UNIT_SCMI_1 + 1; /* SAG + SCMI_0 + SCMI_1 */
> +
> +	for_each_hw_engine(hwe, gt, id) {
> +		if (hwe->class =3D=3D XE_ENGINE_CLASS_VIDEO_DECODE)
> +			set_bit(hwe->instance / gt->info.physical_vd_per_scmi, &scmi_mask);
> +		else if (hwe->class =3D=3D XE_ENGINE_CLASS_VIDEO_ENHANCE)
> +			set_bit(hwe->instance / gt->info.physical_ve_per_scmi, &scmi_mask);
> +	}

[Severity: High]
Did commit "drm/xe: Track # of media engines per SCMI in IP descriptor"
earlier in this series unintentionally drop BIT(XE_HW_ENGINE_GSCCS0) when
splitting media_xe3 out of media_xelpmp?

drivers/gpu/drm/xe/xe_pci.c:
static const struct xe_media_desc media_xe3 =3D {
	.hw_engine_mask =3D
		GENMASK(XE_HW_ENGINE_VCS7, XE_HW_ENGINE_VCS0) |
		GENMASK(XE_HW_ENGINE_VECS3, XE_HW_ENGINE_VECS0),
	.physical_vd_per_scmi =3D 2,
	.physical_ve_per_scmi =3D 2,
};

Xe3_LPM (media IPs 3000 and 3002) previously used media_xelpmp, which
includes BIT(XE_HW_ENGINE_GSCCS0).  On Panther Lake with GSC firmware
present, xe_gsc_init_post_hwconfig() gets NULL for GSCCS0 and returns
-ENODEV, failing device probe.

Even without GSC firmware, the missing bit causes xe_pxp_init() to
return early and disable PXP on Xe3_LPM platforms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-engines_pe=
r_scmi-v1-0-727f612b7bc0@intel.com?part=3D2
