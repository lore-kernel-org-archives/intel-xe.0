Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD242606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 09:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YH0pflBF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83029113239;
	Fri, 11 Dec 2026 09:13:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21C26113239
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 09:13:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 544D9609E0;
 Fri, 11 Dec 2026 09:13:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBD811F0093B;
 Fri, 11 Dec 2026 09:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796980400;
 bh=cfyoODYlniWbJVBKHCWwuCu7iP1haTsoPxPR8mpDcS4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YH0pflBFr5hced0AyqOvvxT69NQ6OPnPZMuRYnJRPFyxw51iJsOTpycC15LkDbYsN
 nVGXHJBdi9yaf8XMN4aXWlSnZlISiE3G+7MZV9zNfjh9LdhVupJc9w9a3CnR6iM1tt
 GgscUREIN7fuS5Y8wNE0CgE77uyQ+4KGE80LK9XUvZVqBdiQsJBiuHVPe6QwAoNTfs
 wLM+oz66FVX2VJJc3565g5qbN0A4G/Z4cP3gZmbcNQIpDfmAsHccvSIaGU6IHKSyJe
 y3ktd4XqPr41V4zYd0aP0vbrz4WxMZ+nDEnLBYzKo5x8l+1jLD6k5LHdd4OX0ATcQy
 YWmFZ46GUfhSw==
Message-ID: <sashiko-outbox-262969@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/2] drm/xe/ras: Fail probe if page offline list is full
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261211085131.2869788-6-soham.purkait@intel.com>
References: <20261211085131.2869788-4-soham.purkait@intel.com>
 <20261211085131.2869788-6-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 09:13:19 +0000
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
- [Medium] drm/xe: get_offline_queue() misses list full when filling
  final slot
--

commit 7859174bd48cfcd1af3b742263f7acd810c7b851
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Fail probe if page offline list is full

This commit propagates -ENOSPC from process_offline_pages() to
xe_ras_init() so driver probe fails when firmware's permanent page
offline list is full.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 372bbc3ec08f2..2ce4fc10b545a 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c

[ ... ]

> @@ -443,8 +445,18 @@ static void process_offline_pages(struct xe_device *=
xe, u32 cmd, void *req, size
>  			state->max_pages =3D
>  				((struct xe_ras_offline_list_response *)resp)->max_entries;
> =20
> +		if (!total_pages)
> +			total_pages =3D common->total_pages;
> +
> +		if (list_req && xe_ras_get_enable_vram_page_offline(xe) && state->max_=
pages &&
> +		    total_pages >=3D state->max_pages)
> +			goto list_full;
> +
>  		for (i =3D 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++)=
 {
> -			handle_page_offline(xe, common->page_addresses[i], notify_fw);
> +			ret =3D handle_page_offline(xe, common->page_addresses[i], notify_fw);
> +			if (ret =3D=3D -ENOSPC)
> +				goto list_full;

[Severity: Medium]
Can get_offline_queue() succeed and allow probe to continue when draining
the queue fills the last slot in firmware's permanent offline list?

get_offline_list() fails when total_pages >=3D state->max_pages, so zero
free slots fails probe.  However, get_offline_queue() passes req =3D=3D NULL
(so list_req is NULL) and only checks for -ENOSPC from
handle_page_offline().

If the permanent list holds state->max_pages - 1 entries and the queue
triggers a permanent offline for a new page, send_page_offline_cmd()
stores that final entry and firmware returns success.  Probe then
completes with a full offline list that cannot contain further errors.

Tracking the offlined page count against state->max_pages after permanent
offlines would catch this boundary case.  Also, xe_ras_init() discards the
return value of xe_ras_process_errors(), which can hit -ENOSPC and wedge
the device during probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211085131.2869=
788-4-soham.purkait@intel.com?part=3D2
