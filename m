Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0E56073608
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 17:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emZRkPsK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85A0110EEBE;
	Thu, 17 Dec 2026 17:00:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E85B10EEAC
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 16:59:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D00A361212;
 Thu, 17 Dec 2026 16:59:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76F861F000D9;
 Thu, 17 Dec 2026 16:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797526771;
 bh=cycfuWnH2QCpM8GrifWL/2AmRlxmuBQ3pe9Yz63OYu0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=emZRkPsKmqUC0OG2soJeUwIh0HiTeWbBMzJqvyZcuVUBp7yhmqU91aGNWmO7Nnku4
 v7+AHKLHlAAOnjmW20ELKH1hWEgoWF55kx3Zqw9+L5XLtlgr5a8RieLjkeYKycrelJ
 qvPIt1E8Vluy+NZ9oN/22lyWAZEjO7JA3DGGD8XwlfWwcf43u8snZaAyDS43yhpanx
 rcUP20bmbIg/sBrtDTnSRFcAfCiCLhLYUr5jvQs8Z+q2EqCpkOIgSDIvdC11QzMv78
 UdzH7XoU3kE2iFiS5yQRg3nqXqSJGs/RRnT8X7+SAXFnauJtM0WSzrXCWH7FhaEcTO
 rNIZVrpjS9wOQ==
Message-ID: <sashiko-outbox-275719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] drm/xe/vf: Report page retirement status to the PF
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261217164428.4126895-10-lukasz.laguna@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-10-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:59:31 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit abd49d816990e9f330a9c0cbb107b8a7adc0d2a0
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Report page retirement status to the PF

This commit adds a helper to send VF2PF_PAGE_OFFLINE_DONE to the PF and
calls it from vf_query_and_reserve_bad_pages() whenever reserving a bad
page fails during VF init.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> index cf8817e8ca2dd..975ae7f246c40 100644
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

> @@ -99,8 +132,12 @@ static int vf_query_and_reserve_bad_pages(struct xe_g=
t *gt)
>  	if (unlikely((u64)start + num + remaining > max_pages))
>  		return -EPROTO;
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
Can swallowing errors in vf_report_page_offline_done() cause repeated GuC
CT timeouts in this loop?

If GuC stops responding while multiple bad pages in a batch fail
vf_reserve_bad_page(), each call goes through xe_guc_relay_send_to_pf() to
guc_ct_send_recv(), which waits a full HZ and returns -ETIME without
disabling CT.  With up to 32 PFNs per query response, VF probe can stall
for up to 32 seconds per batch.

Returning the error from vf_report_page_offline_done() would let the loop
skip further PF notifications after the first transport failure while
still reserving the remaining bad pages locally.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217164428.4126=
895-1-lukasz.laguna@intel.com?part=3D9
