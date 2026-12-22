Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF2A606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9EV2kp8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E33B10EE31;
	Tue, 22 Dec 2026 18:17:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D07610EE31
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 18:17:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 45F99440F5;
 Tue, 22 Dec 2026 18:17:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A3E1F000D9;
 Tue, 22 Dec 2026 18:17:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797963459;
 bh=xMZUOC6PtrGy8zvYz7Anh0so0t8ieXP/JfixBs7hBsI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=D9EV2kp8vKy2QFAeOXHOEOw6VTexEjtn1Bgu4SX/IzIT62U+LCDproV9okxDuu9SF
 nYQg9XuLfAAilIVKhwqUy0Ugbb/cWEa71AIGcry7WHSn27TxTShClNT5dCjEZ+mfpL
 aoVc+Bwc9qxgBwLmOkS/j/v5YBdMmOmap1QEjl7OogSBJpFweaEDr06nHuORNzZLco
 E6Wy2iTEYw3mekWLYUZWtl+ZmZx4gfyIaimUsNKu4Bt2zQ50gIaqiBCIBAP+HO/3EF
 NvkMG8yO0VqdWwWM6Ep0QloI/IGnESedgyX8yS/n7VRCtsM+uTOgMCF0drt1ZnRLtD
 k5bqRq2LuERBg==
Message-ID: <sashiko-outbox-284795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 13/13] drm/xe/vf: Report page retirement status to
 the PF
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261222175933.888879-14-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
 <20261222175933.888879-14-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:17:38 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: vf_report_page_offline_done() swallows GuC CT errors in
  batch loop
--

commit 65f380e93a9585e55a63d54c3d8865fbacb0fd4f
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Report page retirement status to the PF

This commit adds a helper to send VF2PF_PAGE_OFFLINE_DONE events to the PF
and calls it during VF init to report each bad page that failed to be
reserved.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> index d7bd2b2a41450..0dff151b3dc26 100644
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

> @@ -130,8 +163,12 @@ static int vf_query_and_reserve_bad_pages(struct xe_=
gt *gt)
>  	if (unlikely(next + remaining > max_pages))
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
Should vf_report_page_offline_done() return the transport error so this loop
can stop sending PF notifications after a GuC CT failure?

Even though VF2PF_PAGE_OFFLINE_DONE is an HXG event, xe_guc_relay_send_to_p=
f()
wraps it in a synchronous XE_GUC_ACTION_VF2GUC_RELAY_TO_PF request via
xe_guc_ct_send_block() -> guc_ct_send_recv().

When guc_ct_send_recv() times out (-ETIME, 1s), it does not mark CT broken.
If multiple pages in a 32-entry chunk fail to reserve while CT is
unresponsive, each iteration blocks serially (up to 32s) while
gt_init_with_gt_forcewake() holds XE_FW_GT forcewake during probe.

Returning the error from vf_report_page_offline_done() and skipping further
PF reports on transport failure, while still reserving the remaining bad
pages locally, would avoid those repeated stalls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222175933.8888=
79-1-lukasz.laguna@intel.com?part=3D13
