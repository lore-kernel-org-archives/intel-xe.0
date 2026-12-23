Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7EB2606A33A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjaxMfyJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EC9410EFE9;
	Wed, 23 Dec 2026 11:36:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82DB910EFE9
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:36:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5370260239;
 Wed, 23 Dec 2026 11:36:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E95E41F000D9;
 Wed, 23 Dec 2026 11:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798025784;
 bh=FkRlHmMWq+E7XvvB1epdg2lNPIUWX3G3YAKcdX61EFg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TjaxMfyJ5GJX1ZPSsJIjYas7ShNZa++Wz3jHr4sEZ+MCX/7Z5DpN3m6p6IlAasCn9
 Q9VfZJXdq0XclkMcypEaYFIT/Yw4Qqb5vEGHJzyNQDowhBf3Gp7uKuCbaIfGGQrqxH
 WsL27EKzSFRrml3jNO+00+frRGHei0us4IdP7KtZGRvUqU9QlnNX/Wxf+A3HdB4TDl
 0PeLYbP0cSSICqhdHIRc0/reWHRxIh1c2PktKgl7sBuGYLXbVLZp9PvLYfRNKBqAiM
 OZPX61bDgLvRz+GpaBlqjdA7MqwQe6LP/HSsQ/m6D7TiD8wIHAx+iapzrf8r/iZIvy
 cz+DYJCqFghQg==
Message-ID: <sashiko-outbox-286001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/19] [DO_NOT_MERGE] drm/xe/vf: Report page
 retirement status to the PF
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223111900.1055181-34-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
 <20261223111900.1055181-34-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:36:23 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: u64-to-u32 truncation of next in
  vf_query_and_reserve_bad_pages()
--

commit 1c36b9c5ba65e07805cb2c463f34032110b22696
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Report page retirement status to the PF

This commit adds vf_send_page_offline_done() and
vf_report_page_offline_done() to send VF2PF_PAGE_OFFLINE_DONE events to
the PF, and calls them from vf_query_and_reserve_bad_pages() whenever
reserving a bad page fails.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> index d7bd2b2a41450..0dff151b3dc26 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c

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
> =20
>  	if (remaining) {
>  		/* PF must make progress, otherwise we would loop forever */

[Severity: Low]
Can assigning u64 next to u32 start in vf_query_and_reserve_bad_pages()
truncate next and loop forever?

drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c:vf_query_and_reserve_bad_page=
s() {
    ...
	if (remaining) {
		/* PF must make progress, otherwise we would loop forever */
		if (unlikely(!num))
			return -EPROTO;
		start =3D next;
		goto repeat;
	}
}

vf_get_lmem_info() copies the 64-bit GUC_KLV_VF_CFG_LMEM_SIZE_KEY value
into tile->mem.vram->usable_size without an upper bound, so max_pages
can exceed (u64)U32_MAX + 1 if a misconfigured or hostile PF reports
more than 16 TiB of VRAM.

If the PF then replies with pfns[i] =3D=3D U32_MAX and remaining >=3D 1, ne=
xt
becomes 0x100000000ULL, passes the next + remaining > max_pages check,
and truncates to 0 in start =3D next.  That defeats the forward-progress
guard and hangs VF probe.

Rejecting next > U32_MAX before jumping to repeat (or capping max_pages
at (u64)U32_MAX + 1) would prevent the wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223111900.1055=
181-21-tejas.upadhyay@intel.com?part=3D13
