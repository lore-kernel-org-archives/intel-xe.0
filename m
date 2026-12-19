Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60862606A332
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 15:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngVDRJNq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25CC510F336;
	Sat, 19 Dec 2026 15:54:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92B6710F335
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 15:53:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7C53B4198B;
 Sat, 19 Dec 2026 15:53:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D9401F000D9;
 Sat, 19 Dec 2026 15:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797695635;
 bh=JxbdVsdx1UqUM6hB2kNdLydC+JxfkGR+UxEieOqIuJU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ngVDRJNql+tSvz217hPlX1O9pCuHI0NNWWMcAiKyjl6OTE4NmkeKyD7Y9FZwYwkNn
 jDI58ew4U5Ayn9QT1ackjwuxLAt5TRBF+ZKWuBLsO3QHidpyV37NYUqQLnwtnBnhv5
 RUDYbNNuIWS10v8sImP3O5CiryWUowJgO8c91uMvHncSS1ZI3NDvH46HZ2NBX2wLes
 UW6T6Cow22rGTtGN2wwdUjorF/k/Ou2tpITmzQZ5TMMiKTaCXURUR9VHA6xL6WvsOb
 S/d3v92V3gRYMLykmH3jvaffBzr1DLq1rTZxOnNwH15e27wH7uwpW8p7BFJwbmumo7
 Noh8kupExionQ==
Message-ID: <sashiko-outbox-279626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/13] drm/xe/vf: Report page retirement status to
 the PF
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261219153903.359273-14-lukasz.laguna@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-14-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:53:54 +0000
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
- [Low] drm/xe: repeated GuC CT timeouts when
  vf_report_page_offline_done() fails
--

commit 82577ebc4e337cd0bcd3d5084c2b3d99096f9104
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Report page retirement status to the PF

This commit adds vf_report_page_offline_done() to send
VF2PF_PAGE_OFFLINE_DONE events to the PF and calls it during VF init for
each queried bad page that fails local reservation.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> index f5ea5b4e42d4a..2f65905ba17bc 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -68,6 +68,39 @@ static int vf_restore_bad_page(struct xe_tile *tile, u=
32 pfn)
>  	return err;
>  }
> =20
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
> +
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
Can this loop hit repeated GuC CT timeouts if GuC stops responding while
multiple bad pages fail to reserve?

vf_report_page_offline_done() logs and discards the error from
vf_send_page_offline_done(). On timeout, guc_ct_send_recv() waits HZ and
returns -ETIME without disabling CT, so each subsequent failed PFN in the
batch (up to 32 per query) will stall VF probe for another second.

Returning the error from vf_report_page_offline_done() would let
vf_query_and_reserve_bad_pages() stop sending relay notifications after
the first transport failure while still continuing local bad-page
reservations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219153903.3592=
73-1-lukasz.laguna@intel.com?part=3D13
