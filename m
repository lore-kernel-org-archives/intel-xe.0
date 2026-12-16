Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DCF606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 06:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3SblnIO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C028910E34D;
	Wed, 16 Dec 2026 06:48:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A204010E34D
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 06:48:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 426AA4189A;
 Wed, 16 Dec 2026 06:48:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117B61F00936;
 Wed, 16 Dec 2026 06:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797403713;
 bh=vFEGtYAoenebpu+GFAq2Y04hOXIaFV+b41v2xlGl1ts=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=R3SblnIO70do3D7cGpKPc/CYLZary82/zN30FB//t9AvnQ9nAdjSPpHpXBui2qNaN
 Z9/u3G/Lc9i6H7wRqLmQAK8pmvy7h6V2EDa0Rtno0tHdiksIJcq+6oWEf22W8ieoag
 GHLP7oOTFjHl91Pv/9apl5Yzej7ktKc+X8HrOX6XhncsYNTXA+LgJnSRYO/iJsh6Gz
 OdHLcnkjaMxOEssdoXrMdy4E+oAlK6MP/0Va/oppZgXnxD6qhkfCEOpqQK+bNVj4nq
 SF4Q8L3dAljBjoWOUalf2DU84HjxSTS6O2vBKiQ2k8BuaaX0gr5Q28GwjOpQRwcnr8
 qv3RZGW3sZkOQ==
Message-ID: <sashiko-outbox-272334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 3/3] drm/xe/ras: Fail probe if page offline list is
 full
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216063732.922450-8-soham.purkait@intel.com>
References: <20261216063732.922450-5-soham.purkait@intel.com>
 <20261216063732.922450-8-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:48:32 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/ras: get_offline_queue() misses full offline list on
  final slot
--

commit f2976f146ed1a367a61080f91b04e546d21eb457
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Fail probe if page offline list is full

This commit propagates -ENOSPC from process_offline_pages() through
get_offline_list() and get_offline_queue() so that xe_ras_init() fails
probe when firmware's page offline list is full.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 7760a0d778041..e4630b1b690b8 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c

[ ... ]

> @@ -456,8 +456,17 @@ static void process_offline_pages(struct xe_device *=
xe, u32 cmd, void *req, size
>  			state->max_pages =3D
>  				((struct xe_ras_offline_list_response *)resp)->max_entries;
> =20
> +		if (!total_pages)
> +			total_pages =3D common->total_pages;
> +
> +		if (list_req && state->max_pages && total_pages >=3D state->max_pages)
> +			goto list_full;
> +
>  		for (i =3D 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++)=
 {
> -			handle_page_offline(xe, common->page_addresses[i], notify_fw, NULL);
> +			ret =3D handle_page_offline(xe, common->page_addresses[i], notify_fw,=
 NULL);
> +			if (ret =3D=3D -ENOSPC)
> +				goto list_full;

[Severity: Medium]
Can get_offline_queue() still let probe succeed when firmware's page
offline list becomes completely full?

The total_pages >=3D state->max_pages check only runs for
get_offline_list() (list_req !=3D NULL), while get_offline_queue() only
checks for -ENOSPC from handle_page_offline().

If flash holds state->max_pages - 1 entries and get_offline_queue()
promotes a repeated unlisted bad page into the last slot via
XE_RAS_PAGE_ACTION_OFFLINE, firmware and send_page_offline_cmd() both
return 0 without checking state->max_pages.  Probe then succeeds with
zero free offline slots left, even though an immediate reload fails in
get_offline_list().

Separately, xe_ras_init() ignores the return value of
xe_ras_process_errors(), so probe also succeeds on a wedged device if a
pending double-bit ECC error hits -ENOSPC there.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216063732.9224=
50-5-soham.purkait@intel.com?part=3D3
