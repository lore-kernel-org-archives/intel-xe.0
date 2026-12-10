Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD3D606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 00:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mELfs0sz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73D1D10ECFA;
	Thu, 10 Dec 2026 00:05:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 977BD10ED01
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 00:04:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8125B42A0C;
 Thu, 10 Dec 2026 00:04:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5308D1F0092B;
 Thu, 10 Dec 2026 00:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796861095;
 bh=ZK89/lPh6tZdEhl7e+yRZaeHaARvhXSs0Z8VUZUw3hA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mELfs0szWmd0G5QvjGeGIkODBUHli3XLnREpvm83Hn2/OnCdJfNMFBdz2mtoiSQSZ
 qbVzzAIUq1KZQzoBOQYvi37Ynr3wx8wv1sd0we9RSrQzoHscHsxquwNsQfPGOxkmIv
 INdiMVC6HF3CsPgv+J9bVeaVKD4XUPpVnzgqeQ+5aYRE63NfVABZA1o5zNRQB7h+go
 Zu8j63n/qWglyGJQd85nhLaqCWAipwm11duStGbcO8n0qaXYsnjMdZ+BwWgYu8Ea1O
 TaWwwsXXPONtnsMvxc4x+I2d/XWTLjOPRWFA8bBny5wctU2IBnjm8ybmYZg6Ot1Xhu
 hyOKP6YjEt4Wg==
Message-ID: <sashiko-outbox-259892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] drm/xe/gt_idle: Don't hardcode SCMI engines
To: "Matt Roper" <matthew.d.roper@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209-engines_per_scmi-v1-3-727f612b7bc0@intel.com>
References: <20261209-engines_per_scmi-v1-0-727f612b7bc0@intel.com>
 <20261209-engines_per_scmi-v1-3-727f612b7bc0@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:04:54 +0000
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
- [High] drm/xe: media_xe3 omits BIT(XE_HW_ENGINE_GSCCS0), breaking
  Xe3_LPM GSC
--

commit c554c80a80a0f586aa79375e5f8349a1a8264b79
Author: Matt Roper <matthew.d.roper@intel.com>

drm/xe/gt_idle: Don't hardcode SCMI engines

This commit replaces the hardcoded media slice engine tables in
xe_gt_idle_pg_print() with a programmatic calculation based on
gt->info.physical_vd_per_scmi and gt->info.physical_ve_per_scmi.

> diff --git a/drivers/gpu/drm/xe/xe_gt_idle.c b/drivers/gpu/drm/xe/xe_gt_i=
dle.c
> index 2eefd62f8d592..2af9dfb0031e8 100644
> --- a/drivers/gpu/drm/xe/xe_gt_idle.c
> +++ b/drivers/gpu/drm/xe/xe_gt_idle.c

[ ... ]

> @@ -272,24 +247,17 @@ int xe_gt_idle_pg_print(struct xe_gt *gt, struct dr=
m_printer *p)
> =20
>  	/* Print media CPG status only if media is present */
>  	if (vcs_mask || vecs_mask) {
> -		const struct media_slice *media_slices;
> -		int num_media_slices;
> -
> -		if (MEDIA_VERx100(gt_to_xe(gt)) < 3500) {
> -			media_slices =3D media_slices_pre_35;
> -			num_media_slices =3D ARRAY_SIZE(media_slices_pre_35);
> -		} else {
> -			media_slices =3D media_slices_post_35;
> -			num_media_slices =3D ARRAY_SIZE(media_slices_post_35);
> -		}
> -
>  		drm_printf(p, "Media Power Gating Enabled: %s\n",
>  			   str_yes_no(pg_enabled & MEDIA_POWERGATE_ENABLE));
> =20
> -		for (n =3D 0; n < num_media_slices; n++)
> -			if (gt->info.engine_mask & media_slices[n].engines)
> -				drm_printf(p, "Media Slice%d Power Gate Status: %s\n", n,
> -					   str_up_down(pg_status & media_slices[n].status_bit));
> +		for_each_set_bit(n, &vcs_mask, XE_NUM_HW_ENGINES)
> +			set_bit(n / gt->info.physical_vd_per_scmi, &scmi_mask);
> +		for_each_set_bit(n, &vecs_mask, XE_NUM_HW_ENGINES)
> +			set_bit(n / gt->info.physical_ve_per_scmi, &scmi_mask);
> +
> +		for_each_set_bit(n, &scmi_mask, ARRAY_SIZE(scmi_to_status_bit))
> +			drm_printf(p, "Media Slice%d Power Gate Status: %s\n", n,
> +				   str_up_down(pg_status & scmi_to_status_bit[n]));
>  	}

[Severity: High]
Does media_xe3 in drivers/gpu/drm/xe/xe_pci.c omit BIT(XE_HW_ENGINE_GSCCS0)?

Earlier in this series, commit "drm/xe: Track # of media engines per SCMI in
IP descriptor" moved media IP versions 3000 and 3002 (Xe3_LPM on Panther La=
ke
and Wildcat Lake) from media_xelpmp to a new media_xe3 descriptor without
BIT(XE_HW_ENGINE_GSCCS0) in hw_engine_mask.

Without that bit in gt->info.engine_mask, xe_gsc_init_post_hwconfig() gets
NULL from xe_gt_hw_engine() and fails probe with -ENODEV whenever Panther
Lake GSC firmware is present.  Even without firmware, it suppresses GSC Pow=
er
Gate Status here in xe_gt_idle_pg_print() and breaks GSC forcewake and PXP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-engines_pe=
r_scmi-v1-0-727f612b7bc0@intel.com?part=3D3
