Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD25606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 21:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzIo+sDz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6462C10E649;
	Wed,  9 Dec 2026 21:03:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFAB210E649
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 21:03:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A5B2860E6A;
 Wed,  9 Dec 2026 21:03:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3C61F0092B;
 Wed,  9 Dec 2026 21:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796850190;
 bh=QQDbHpWzWugUO/Dwtr2rPwIPaZvjy8L8EgQiIbOA+Pw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dzIo+sDzXoCdYO0+FN/YiSEuuEbpwF87qUc+bMKr6rRwhAa+DXvFcgUSrJvVLrcaw
 dEMNK8NxNAbMW9rCI8c/arosU0/1LhSyR0EpAmuPva1EhG5i8NAFuPVJENUryOc8o+
 aE1SXbEMxhiQUV6nLvnie3ywaEQAK8byyxePQVf4ZKzxVKJdR5wR45bpuJirvLynWM
 V8vFwvS+GPeTbW97CEevN2TZxQ92XbvHOKwszsNDu2mCqs7Hwo6oAxQk3pXTxXaf/Y
 s7nfYxgQljCUiBPu08hWnIRk/BCFidiHOM+9YuDB0+hvZL6WXwLdgjSX8r3VzOPGyE
 zdA3WJlVU5NGg==
Message-ID: <sashiko-outbox-259684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] drm/xe/ras: Fail probe if page offline list is full
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209205008.2664910-6-soham.purkait@intel.com>
References: <20261209205008.2664910-4-soham.purkait@intel.com>
 <20261209205008.2664910-6-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:03:09 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: xe_log_err() with DEVICE_MEMORY silently drops CPER
  emission
- [Medium] drm/xe: process_offline_pages() fails probe when page
  offlining is disabled
- [Medium] drm/xe: get_offline_queue() ignores -ENOSPC from
  handle_page_offline()
--

commit 5223c0ea01bf83094c65768217ac937f6f2c9d2d
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Fail probe if page offline list is full

This commit changes process_offline_pages() and get_offline_list() to
return -ENOSPC and log an error when the firmware's permanent page
offline list has reached max_pages, causing xe_ras_init() to fail probe.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 6c93b757a3c25..b3531085deff8 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c

[ ... ]

> @@ -428,14 +430,14 @@ static void process_offline_pages(struct xe_device =
*xe, u32 cmd, void *req, size

[ ... ]

>  		/* Populate the maximum number of pages from offline list */
>  		if (list_req && !state->max_pages)
>  			state->max_pages =3D
>  				((struct xe_ras_offline_list_response *)resp)->max_entries;
> =20
> +		if (!total_pages)
> +			total_pages =3D common->total_pages;
> +
> +		if (list_req && state->max_pages && total_pages >=3D state->max_pages)=
 {
> +			xe_log_err(xe, DEVICE_MEMORY, -ENOSPC, "page offline list is full\n");

[Severity: Medium]
Does xe_log_err() with DEVICE_MEMORY silently drop the CPER record here?

xe_log_err() passes ERR_PTR(-ENOSPC) as data, while DEVICE_MEMORY maps to
hardware SIGID XE_SIGID_DEVICE_MEMORY.  In xe_cper_emit(), the hardware
path needs !IS_ERR_OR_NULL(data) and the software path needs
is_sw_sigid(sigid), so neither runs and only dmesg is logged.

Passing a software component tag such as RAS or VRAM lets
cper_emit_sw_err() emit the record.  handle_device_memory_errors() from
commit "drm/xe/ras: Wedge device if page offline list is full during
offlining" has the same mismatch.

> +			return -ENOSPC;
> +		}

[Severity: Medium]
Should this check xe_ras_get_enable_vram_page_offline(xe) before failing
probe with -ENOSPC?

When enable_vram_page_offline is set to 0 via configfs for logging-only
mode, handle_page_offline() skips offlining.  Returning -ENOSPC
unconditionally here prevents binding the device for inspection or
logging-only operation once the firmware list is full.

[ ... ]

> @@ -1565,7 +1576,10 @@ int xe_ras_init(struct xe_device *xe)
>  		return ret;
> =20
>  	/* Fetch the offline list before queue to avoid duplication */
> -	get_offline_list(xe);
> +	ret =3D get_offline_list(xe);
> +	if (ret =3D=3D -ENOSPC)
> +		return ret;
> +
>  	get_offline_queue(xe);

[Severity: Medium]
Can get_offline_queue() overflow the offline list during probe and drop
the resulting -ENOSPC?

If the permanent list has room during get_offline_list(), draining
repeated faults in get_offline_queue() can still cause
handle_page_offline() -> send_page_offline_cmd() to return -ENOSPC when
the firmware list fills up.

Because process_offline_pages() ignores handle_page_offline()'s return
value and get_offline_queue() returns void, that -ENOSPC is silently
dropped and probe succeeds despite the full offline list.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209205008.2664=
910-4-soham.purkait@intel.com?part=3D2
