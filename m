Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C037606A33B
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 08:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKjDmdeU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C76F610E28D;
	Tue,  8 Dec 2026 08:41:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57DDA10E28D
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 08:41:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5190A62401;
 Tue,  8 Dec 2026 08:41:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 118251F00A14;
 Tue,  8 Dec 2026 08:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796719267;
 bh=xVjfRNchvSHIMv9aEcgWOgK2U0CsRFdjsOKA/lZbJ4g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WKjDmdeUW9K3CREnL7e76UPvQG7jdwhI9uXQgQ3n+PuiJpsq8Vv9h0TmUXW3PA2Ro
 vpNEMAy5pggmKR1RBztN/9DmOEkwv5xYUhIBMeINSnYjiOolLkcisOIazhD3tS5Z7h
 qkH3pIcaadfCzf+sydDRECcaeeVg0p1w6NjDIuK+PzrSpZcoUqHgDuoyJKFMtn+erG
 uIn4vtd2KiNIfbKXOTUgdmcxAuzHlhNfYUctiPlBBZiJ8XMFHYn2KN6zSmF8vyyrw4
 iKR0+Cm9BO1YkGaoGZz09qKIFmAVXh6SBfZU/cLzF3hkIa9JqwEPShI9ZR/cy8t/0X
 NTmGAyT0pC6+A==
Message-ID: <sashiko-outbox-255995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261208082208.2312206-2-soham.purkait@intel.com>
References: <20261208082208.2312206-2-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 08:41:06 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe/ras: DEVICE_MEMORY tag in xe_log_err() silently skips
  CPER emission
- [Medium] drm/xe/ras: stale ret passed instead of -ENOSPC in
  process_offline_pages()
- [Medium] drm/xe/ras: process_offline_pages() drops -ENOSPC from
  handle_page_offline()
--

commit c61c4d66902554a9b5034b61d437590d28d004a6
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Wedge device if page offline list is full during offlining

This commit logs an error at probe when the firmware page offline list is
full, and logs an error and wedges the device with an unknown recovery
method when runtime page offlining returns -ENOSPC.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 9415e4f45b804..b21e2c6a0c895 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -469,6 +469,9 @@ static void process_offline_pages(struct xe_device *x=
e, u32 cmd, void *req, size
>  			return;
>  		}
>  	} while (common->additional_data);
> +
> +	if (list_req && state->max_pages && total_pages >=3D state->max_pages)
> +		xe_log_err(xe, DEVICE_MEMORY, ret, "page offline list is full\n");
>  }

[Severity: Medium]
Should this pass -ENOSPC instead of ret?

When list_req is set, notify_fw is false, so the loop overwrites ret on
every page with the result of xa_store(&state->offlined_pages, ...).  By
the time the loop finishes, ret is either 0 (omitting the errno from the
log) or an unrelated xa_store() error such as -ENOMEM.

[Severity: Medium]
Can get_offline_queue() silently drop -ENOSPC when draining the firmware
offline queue at probe?

get_offline_queue() calls process_offline_pages() with req =3D NULL and
notify_fw =3D true, so this list_req check is skipped and the loop above
ignores the return value of handle_page_offline().

If firmware returns XE_RAS_STATUS_INSUFFICIENT_RESOURCES (-ENOSPC) while
offlining a queued page, the driver neither logs that the offline list is
full nor wedges the device via xe_wedge_declare(xe, 0), leaving the bad
page unpersisted in flash.

[ ... ]

> @@ -692,6 +695,14 @@ static u8 handle_device_memory_errors(struct xe_devi=
ce *xe, struct xe_ras_error_
>  			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>  			    "Double-bit ECC error detected at sw address 0x%llx\n",
>  			    info->sw_address);
> +		/*
> +		 * Wedge the device with UNKNOWN method in case of page offline list f=
ull.
> +		 */
> +		if (ret =3D=3D -ENOSPC) {
> +			xe_log_err(xe, DEVICE_MEMORY, ret, "page offline list is full\n");
> +			xe_wedge_declare(xe, 0);
> +			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
> +		}

[Severity: Medium]
Does passing DEVICE_MEMORY to xe_log_err() silently skip CPER emission
both here and in process_offline_pages() above?

xe_log_err() passes ERR_PTR(ret) as data, while DEVICE_MEMORY maps to the
hardware sigid XE_SIGID_DEVICE_MEMORY:

drivers/gpu/drm/xe/xe_cper.c:xe_cper_emit() {
	...
	if (is_hw_sigid(sigid) && !IS_ERR_OR_NULL(data)) {
		cper_emit_hw_err(xe, cper_sev, sigid, data);
		return;
	}

	if (xe->info.has_driver_cper) {
		if (is_sw_sigid(sigid) &&
		    (cper_sev =3D=3D CPER_SEV_RECOVERABLE || cper_sev =3D=3D CPER_SEV_FAT=
AL))
			cper_emit_sw_err(xe, cper_sev, sigid, component, location, data, vaf);
		return;
	}
}

Because IS_ERR_OR_NULL(data) is true and is_sw_sigid(sigid) is false,
neither CPER path runs, and dmesg gets an HW_ERR prefix for a
driver-detected error.  Should both calls use a software component tag
such as RAS or VRAM instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208082208.2312=
206-2-soham.purkait@intel.com?part=3D1
