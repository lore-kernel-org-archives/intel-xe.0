Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68245606A31F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 12:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7tnvzpk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2AC7C10F34D;
	Mon,  7 Dec 2026 12:50:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8BB410F34D
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 12:50:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A3CE3449A5;
 Mon,  7 Dec 2026 12:50:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 739B81F00A07;
 Mon,  7 Dec 2026 12:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796647822;
 bh=iL1sjIXj05o4lKcuetwrxRUGjdvw/Mng40T/ipnC6XM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=b7tnvzpky/oSRDc+sN0rnEgpMvLrjQcmUCtFuTL8m2k0LTzCu+4LzoZ4shlSdQw/I
 Ko9lG4P68N9snzQI4wnggesR5OXLY7Ye57fZwN23dnkHlBGLnrkP1Y8k7FMbWt0c8U
 Is/naRXRktMm8OsNhr2OAQl10BedwHlR5pY9iXS6JRg3Knlxc+DMOPhst3JtkNWPNF
 X5tXgU81DZqxSlpwLuUGXGERqJoTBLnw358PeGU71+G/6878I4ZkbI7nh9y0b3LRHM
 pnrWqT+75yHzMEU5vS8iUU4T9+czxw2VS/kmz9CjLgnBFQ2lPrbWN3jgEz/dfkqu8s
 HGh/pqtEF1XTw==
Message-ID: <sashiko-outbox-254053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261207121550.2274185-5-soham.purkait@intel.com>
References: <20261207121550.2274185-4-soham.purkait@intel.com>
 <20261207121550.2274185-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:50:22 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: inline xe_wedge_declare() lets earlier error mask
  -ENOSPC wedge
- [Medium] drm/xe/ras: process_offline_pages() drops -ENOSPC from
  handle_page_offline()
- [Low] drm/xe: redundant -ENOSPC return and unguarded log in
  send_page_offline_cmd()
--

commit c259b9704d2aa27189a2739f202106658ded6409
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Wedge device if page offline list is full during offlining

This commit logs an error and returns -ENOSPC when firmware responds with
XE_RAS_STATUS_INSUFFICIENT_RESOURCES to a page offline command, and wedges
the device with an unknown recovery method in
handle_device_memory_errors().

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 9415e4f45b804..629c2be23928b 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -292,6 +292,10 @@ static int send_page_offline_cmd(struct xe_device *x=
e, u64 page_address,
>  	if (ret) {
>  		xe_err(xe, "sysctrl: page offline command failed with status %#x\n",
>  		       response.status);
> +		if (response.status =3D=3D XE_RAS_STATUS_INSUFFICIENT_RESOURCES) {
> +			xe_err(xe, "[RAS]: page offline list is full\n");
> +			return -ENOSPC;
> +		}
>  		return ret;
>  	}

[Severity: Low]
Is the explicit return -ENOSPC redundant here?  ras_status_to_errno()
already maps XE_RAS_STATUS_INSUFFICIENT_RESOURCES to -ENOSPC, so ret is
already -ENOSPC on the return ret line below.

Also, unlike the success path below, this log does not check that action
is XE_RAS_PAGE_ACTION_OFFLINE, so it would log that the offline list is
full even if firmware returned insufficient resources for
XE_RAS_PAGE_ACTION_REMOVE.

> @@ -692,6 +696,13 @@ static u8 handle_device_memory_errors(struct xe_devi=
ce *xe, struct xe_ras_error_
>  			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>  			    "Double-bit ECC error detected at sw address 0x%llx\n",
>  			    info->sw_address);
> +		/*
> +		 * Wedge the device with UNKNOWN method in case of page offline list f=
ull.
> +		 */
> +		if (ret =3D=3D -ENOSPC) {
> +			xe_wedge_declare(xe, 0);
> +			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
> +		}
>  		/*
>  		 * Wedge the device with a bus reset for errors that require SBR to re=
cover.
>  		 * TODO: Trigger SBR using pci_reset_bus

[Severity: Medium]
Can an earlier error in the same xe_ras_process_errors() batch suppress
this xe_wedge_declare(xe, 0) call?

xe_wedge_declare() returns early once atomic_xchg(&xe->wedged.perm, 1)
succeeds, so the first caller wins.  If an earlier double-bit ECC error
in the batch fails with -EIO, it latches DRM_WEDGE_RECOVERY_BUS_RESET and
silently drops a later -ENOSPC wedge.

Userspace then receives a bus-reset wedge event instead of an unknown
recovery method, even though xe_ras_process_errors() escalates
final_action to XE_RAS_RECOVERY_ACTION_DISCONNECT and a bus reset cannot
recover a full offline list.

Deferring xe_wedge_declare() until xe_ras_process_errors() finishes the
batch would let the highest recovery action determine the wedge method.

[Severity: Medium]
Should process_offline_pages() also wedge the device when
handle_page_offline() returns -ENOSPC?

get_offline_queue() calls process_offline_pages() with notify_fw=3Dtrue
during xe_ras_init(), and process_offline_pages() discards the return
value of handle_page_offline().

If a replayed page triggers XE_RAS_PAGE_ACTION_OFFLINE when the flash
offline list is full, -ENOSPC is dropped and the device is left unwedged
even though the bad page could not be persisted to flash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207121550.2274=
185-4-soham.purkait@intel.com?part=3D1
