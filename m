Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D63D606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gfn0lTLS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28E8310EEB3;
	Mon, 21 Dec 2026 20:54:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A5F110EEB3
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:54:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BC59F600DA;
 Mon, 21 Dec 2026 20:54:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F73F1F000D9;
 Mon, 21 Dec 2026 20:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797886487;
 bh=3WecN4+YhMoQAaIzZx3YCF2pvAAfpVGbWB5hIhyP9BA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Gfn0lTLS3ZZZ2J5N6G+Nxl8wVKgYhO3gMSfIxs3lxSClq/mjWfGFTdvjMSy8Kpovz
 4dAZeTTjIkDT+0fssl3NMTuuBjJOWGOYAE8Dplo90ehXk0EhBc1y9nEJn8ClAzWaDq
 Jxw8E0yjMUSlyn99PHtat1efC+Uhkkw/ysIbEpQQeW8KCWrrbjXMW2KjN0+qvfS2+Y
 GcnjBf8dBtnijFk0gEaX7yETxZjxVsxD+QoiGpuhqcf2SN7GDas7eCrBcaKAXLsp8I
 Or7URR/qdTy6cnvk6wVXXIihiSZsjPaR/6mc2NZ+indgb01tbjAFOCUcdki2ijRQQp
 BBYOUyNG6Lk3g==
Message-ID: <sashiko-outbox-283309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/13] drm/xe/vf: Report page retirement status to
 the PF
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221201453.691515-14-lukasz.laguna@intel.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-14-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:54:47 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: repeated GuC CT timeouts when
  vf_report_page_offline_done() fails
--

commit bc3622b12125e792f70125be78f85755582d780c
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Report page retirement status to the PF

This commit adds vf_send_page_offline_done() and vf_report_page_offline_don=
e()
to notify the PF when the VF fails to reserve a bad page queried at init.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> index 87e41977580d3..250a8be0e98ad 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c

[ ... ]

> +static void vf_report_page_offline_done(struct xe_gt *gt, u32 pfn, u32 s=
tatus)
> +{
> +	int err;
> +
> +	xe_gt_assert(gt, xe_gt_is_main_type(gt));
> +
> +	err =3D vf_send_page_offline_done(gt, pfn, status);
> +	if (unlikely(err))
> +		xe_gt_sriov_notice(gt, "Failed to report page %#x status %u (%pe)\n",
> +				   pfn, status, ERR_PTR(err));
> +}

[ ... ]

> @@ -122,8 +155,12 @@ static int vf_query_and_reserve_bad_pages(struct xe_=
gt *gt)
>  		if (unlikely(!vf_is_valid_pfn(tile, pfns[i])))
>  			return -ERANGE;
> =20
> -	for (i =3D 0; i < num; i++)
> -		vf_reserve_bad_page(tile, pfns[i]);
> +	for (i =3D 0; i < num; i++) {
> +		err =3D vf_reserve_bad_page(tile, pfns[i]);
> +		if (err)
> +			vf_report_page_offline_done(gt, pfns[i],
> +						    GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED);
> +	}

[Severity: Low]
Should vf_report_page_offline_done() return the error so this loop can stop
reporting after a GuC CT failure?

xe_guc_relay_send_to_pf() sends the event synchronously via
xe_guc_ct_send_block() -> guc_ct_send_recv(), which waits up to HZ and retu=
rns
-ETIME without marking the CT broken.  If multiple reservations fail when t=
he
CT stops responding, VF probe stalls serially up to 32 seconds per batch.

On platforms where resolve_enable_vram_page_offline() returns false, every
queried page fails with -EOPNOTSUPP and triggers a blocking CT round-trip.
Returning the error and skipping further reports after a send failure would
avoid repeated timeouts while still finishing local reservations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221201453.6915=
15-1-lukasz.laguna@intel.com?part=3D13
