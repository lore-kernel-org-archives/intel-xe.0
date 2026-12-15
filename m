Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A12606A322
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 06:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJxFMoqf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE80510E7CE;
	Tue, 15 Dec 2026 06:13:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B11710E7CE
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 06:13:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7A3BD61517;
 Tue, 15 Dec 2026 06:13:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CB891F01569;
 Tue, 15 Dec 2026 06:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797315231;
 bh=ecfaqqC/s+dGTwJAvN+WxEJ5KoxprCU1tYcR7Y7JKjo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hJxFMoqfk5MayHg3UXiA5tlIWUsJjL88Q7Uw8fp3Gy7jRCjX2J3euhisTPLxejJJP
 jzq7GPP0cfp6z5O1U3onjHKmcQmWg3B8WlFZNMuXk5wcOuBILysMTuBIwFokRy23b6
 XdcPeNhc3r409/SCl1Ztcep+qYbBG+rXn/apBeAS3PoDoyCsX0kSbJhl04ToCU9Jo/
 VOav2Kth1UqZ5LO4bG6suHls/mguZ8NCMqEztV/EFUXE634EHo8d/7QzQSkGpIgfJl
 mGwHtJ+5fdagAiWF3FRJIUuX3X4Te3EPvGIOKzts+KmMao5MbnQU+dKia3pfSpl507
 TFVPdCq3iwH5Q==
Message-ID: <sashiko-outbox-270036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/2] drm/xe/ras: Fail probe if page offline list is
 full
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261215060014.534352-6-soham.purkait@intel.com>
References: <20261215060014.534352-4-soham.purkait@intel.com>
 <20261215060014.534352-6-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 06:13:50 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/ras: get_offline_queue() misses full list when filling
  final slot
--

commit 76a0e25c7757637c23b69e15a7770d5ca9b68c97
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Fail probe if page offline list is full

This commit changes process_offline_pages(), get_offline_list(), and
get_offline_queue() to return -ENOSPC when firmware's page offline list is
full, and propagates that error from xe_ras_init() to fail device probe.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 9568c41b0a698..4f95c2624bce4 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -411,19 +411,21 @@ static bool ras_counter_is_valid(struct xe_device *=
xe, struct xe_ras_error_class
>   * Fetch and process offline list and queue from firmware via mailbox. @=
notify_fw controls
>   * whether firmware is notified of the offline/remove action.
>   */
> -static void process_offline_pages(struct xe_device *xe, u32 cmd, void *r=
eq, size_t req_size,
> -				  void *resp, size_t resp_size,
> -				  struct xe_ras_offline_common *common, bool notify_fw)
> +static int process_offline_pages(struct xe_device *xe, u32 cmd, void *re=
q, size_t req_size,
> +				 void *resp, size_t resp_size,
> +				 struct xe_ras_offline_common *common, bool notify_fw)
>  {
>  	struct xe_sysctrl_mailbox_command command =3D {0};
>  	struct xe_ras_offline_list_request *list_req;
>  	struct xe_ras_state *state =3D &xe->ras.state;
>  	unsigned long index;
>  	u32 total_pages =3D 0, count =3D 0;
> +	bool check_list_full;
>  	size_t rlen;
>  	int ret, i;
> =20
>  	list_req =3D req;
> +	check_list_full =3D list_req && xe_ras_get_enable_vram_page_offline(xe);

[ ... ]

>  		/* Populate the maximum number of pages from offline list */
>  		if (list_req && !state->max_pages)
>  			state->max_pages =3D
>  				((struct xe_ras_offline_list_response *)resp)->max_entries;
> =20
> +		if (!total_pages)
> +			total_pages =3D common->total_pages;
> +
> +		if (check_list_full && state->max_pages && total_pages >=3D state->max=
_pages)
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
Can get_offline_queue() fill the last remaining slot in firmware's offline
list without failing probe?

Since get_offline_queue() passes req as NULL, check_list_full is false and
process_offline_pages() only fails on -ENOSPC.  If flash holds
state->max_pages - 1 entries and the queue promotes a repeated unlisted page
via XE_RAS_PAGE_ACTION_OFFLINE, firmware fills the last slot and returns 0.

Probe then succeeds with zero remaining offline capacity, while a subsequent
reload fails in get_offline_list().  Tracking the offlined page count again=
st
state->max_pages would enforce the same threshold in both paths.

Separately, xe_ras_init() ignores the return value of xe_ras_process_errors=
(),
so probe also succeeds if a pending double-bit ECC error hits -ENOSPC in
handle_device_memory_errors() and declares the device wedged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215060014.5343=
52-4-soham.purkait@intel.com?part=3D2
