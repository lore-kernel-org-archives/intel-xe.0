Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE9D606A323
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 11:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fbx4EsfA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4209A1129B1;
	Thu, 10 Dec 2026 11:02:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CF441129B1
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 11:02:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC011449AE;
 Thu, 10 Dec 2026 11:02:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D2B51F0092B;
 Thu, 10 Dec 2026 11:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796900565;
 bh=FnF25Wi8wONFpk85lX7okTaRBt5gHFnfNkH1elKtWuY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Fbx4EsfASVrrl1X2bd0CVKyHYsevQBMwGnp0QeOyE+o05XEFgQxnjcSn3EtmNHbAc
 /Kyaxa/ytCmyPBLBGcm/pIZJRjTIYAdlZPjKrF88i0JtplNRPBgsB+cKZy9M9XsvKE
 ppMDLiHTL3PpDjISE5/bkLB/diuh8t8klx0mGOejngxJNAcNMdh8G1W2ZKHYokshzQ
 Vb8a1jgcHQ8onqt88Uz4I2S0cdtprgZHF72zvSHAdbZ9wZBFVvaxRcgXQRkpIUQlHB
 Jf03RBFkaaWOos0MhYAQqlezgFe6HlyOqipMPn6KoMiAw/URzsXThAC8CorgxI25HD
 ADGOiC7OX8Seg==
Message-ID: <sashiko-outbox-260867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] drm/xe/ras: Fail probe if page offline list is full
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210104933.2728172-6-soham.purkait@intel.com>
References: <20261210104933.2728172-4-soham.purkait@intel.com>
 <20261210104933.2728172-6-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 11:02:45 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: xe_log_err() with DEVICE_MEMORY silently drops CPER
  emission
- [Medium] drm/xe: get_offline_queue() misses list full when last slot
  is filled
--

commit f82ab1c1178620cae138293c8f72f09051d6bb39
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Fail probe if page offline list is full

This commit changes process_offline_pages(), get_offline_list(), and
get_offline_queue() to return -ENOSPC when firmware's VRAM page offline
list is full, and fails probe in xe_ras_init() on -ENOSPC.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 6c93b757a3c25..acdd53297d6e0 100644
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
Can get_offline_queue() miss the list-full condition when it fills the
last remaining slot?

When flash holds state->max_pages - 1 entries, get_offline_list()
succeeds.  If the warm-retained SRAM queue then has two occurrences of a
new bad page, handle_page_offline() -> send_page_offline_cmd() permanently
offlines it into the final slot and firmware returns success rather than
-ENOSPC.

Because the total_pages >=3D state->max_pages check is skipped when list_req
is NULL and send_page_offline_cmd() does not check the updated count
against state->max_pages, probe succeeds even though the offline list is
now full and no further pages can be offlined.

[ ... ]

>  	} while (common->additional_data);
> +
> +	return 0;
> +
> +list_full:
> +	xe_log_err(xe, DEVICE_MEMORY, -ENOSPC, "page offline list is full\n");
> +	return -ENOSPC;
>  }

[Severity: Medium]
Does xe_log_err() with DEVICE_MEMORY silently drop the CPER record here?

xe_log_err() passes ERR_PTR(-ENOSPC) as data, while DEVICE_MEMORY maps to
hardware SIGID XE_SIGID_DEVICE_MEMORY.  In xe_cper_emit(), the hardware
CPER path requires is_hw_sigid(sigid) && !IS_ERR_OR_NULL(data) and the
software path requires is_sw_sigid(sigid), so both are skipped and no CPER
record is emitted.

This also adds a spurious HW_ERR prefix to dmesg, and the same call in
handle_device_memory_errors() from commit "drm/xe/ras: Wedge device if
page offline list is full during offlining" has the same mismatch.  Using
a software component tag such as RAS or VRAM would let xe_cper_emit() emit
the driver CPER record.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210104933.2728=
172-4-soham.purkait@intel.com?part=3D2
