Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2953606A6B8
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 16:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzvARGLh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABB9510F796;
	Mon, 14 Dec 2026 16:08:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B319010F783
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 16:08:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B99541F18;
 Mon, 14 Dec 2026 16:08:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC371F01564;
 Mon, 14 Dec 2026 16:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797264487;
 bh=5c7Y4w4ZtE1WnxvxB4ERjKG4kZ2Pr7RN29ZDm7wM5Eo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JzvARGLhu9FpAdQBxNCDCgVW0IIK9clZyX3fhGjAEvTsPyyo6hcd4Z6r17uUOYid7
 GkAT1SatXvO9rCbHLUOKfZP48wAUaKOYvNunVVvLBINlg5UDB/FeNZNSlaIUKaYtZL
 Nv27259pAjbdJEI+YMD9EEkLgB1oZmQTeKiT2zCYfGjy3ajBFBaCjkErjBC7kHSanO
 EWJEdQjt+uL4E7RXsFxge1UzBDnKmm0QYHigwUgVOGDBxLz5x67VGFPl14uNydcVA1
 itMGBYPABpRIGW5tmZV2PHaIynQvC+aKb3EixoDNl/EytuZJ305SEQ1HKgy4N3t9mR
 xVKbJ14EWSeEA==
Message-ID: <sashiko-outbox-268965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/2] drm/xe/ras: Fail probe if page offline list is full
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214155338.284741-6-soham.purkait@intel.com>
References: <20261214155338.284741-4-soham.purkait@intel.com>
 <20261214155338.284741-6-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:08:06 +0000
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
- [Medium] drm/xe/ras: get_offline_queue() misses full list on final
  slot
--

commit 06c114c8c4753d4d5f677820bd123f832f707b12
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Fail probe if page offline list is full

This commit makes process_offline_pages(), get_offline_list(), and
get_offline_queue() return an error when the firmware page offline list is
full, and fails xe_ras_init() if either call returns an error.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index bc81346663d1e..3ef0c775441ae 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -401,19 +401,21 @@ static bool ras_counter_is_valid(struct xe_device *=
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

> @@ -443,8 +445,17 @@ static void process_offline_pages(struct xe_device *=
xe, u32 cmd, void *req, size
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
> -			handle_page_offline(xe, common->page_addresses[i], notify_fw);
> +			ret =3D handle_page_offline(xe, common->page_addresses[i], notify_fw);
> +			if (ret =3D=3D -ENOSPC)
> +				goto list_full;

[Severity: Medium]
Can get_offline_queue() fill the last remaining slot in the firmware
offline list without failing probe?

get_offline_list() fails once total_pages reaches state->max_pages, but
get_offline_queue() passes req =3D=3D NULL so check_list_full is false and =
it
only fails when handle_page_offline() returns -ENOSPC.

If the list has state->max_pages - 1 entries and the queue promotes a
repeated unlisted page via send_page_offline_cmd(), firmware accepts it
into the final slot and returns 0, so probe succeeds with zero free slots
even though the next reload will fail in get_offline_list().

Tracking the count of permanently offlined pages and checking it against
state->max_pages would catch this.  Separately, xe_ras_init() ignores the
return value of xe_ras_process_errors(), so a pending double-bit ECC error
that hits -ENOSPC and wedges the device still lets probe succeed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214155338.2847=
41-4-soham.purkait@intel.com?part=3D2
