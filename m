Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B73606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 06:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2UDrjnh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABE7610E0D3;
	Wed, 16 Dec 2026 06:55:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 068FA11217E
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 06:54:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B4E8540195;
 Wed, 16 Dec 2026 06:54:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 829771F01565;
 Wed, 16 Dec 2026 06:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797404098;
 bh=5UGajuehA7aaQTgr/bzRPHPy702UAu4wFjPS0UA7EDw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=J2UDrjnh+sAXng21Gvn0UYbKYylDWSuXNcN/dsYThWURzaM0uaSaD+7NL4S0Goywc
 4Gtzvup5aXD4ZJ/Co/AeWaygPInWCA2GCjCR3RK3hrh+og4DhBIoveDvbMn8aDhCqU
 G2/Oa7S9KZk5aoiInQl6HldSNuyFlvyxfUwSwQTcDwc4DKBGsrv4lfeiZe+o9ukUTL
 x61fnDRx48o9ge4M65o9ynUgTIe0rxbcnxriSxTBZI3jpL6xLMKglL0QjO5aMAnaqN
 KUKTkznvEfF/Bx8cczqchUOo431Famk9Lidaljco9b4neH36y58re/Mki9fxdcXvWF
 HmFQqH0HCWIpg==
Message-ID: <sashiko-outbox-272342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/3] drm/xe/ras: Wedge device if page offline list
 is full during offlining
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216063732.922450-6-soham.purkait@intel.com>
References: <20261216063732.922450-5-soham.purkait@intel.com>
 <20261216063732.922450-6-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:54:58 +0000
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
- [Medium] drm/xe/ras: eager xe_wedge_declare() masks higher wedge
  method in batch
--

commit a779c641749bd425107de49f6a9664afc7097c27
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Wedge device if page offline list is full during offlining

This commit handles -ENOSPC from handle_page_offline() in
handle_device_memory_errors() by logging an error, declaring the device
wedged with recovery method 0, and returning
XE_RAS_RECOVERY_ACTION_DISCONNECT.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 4c0ac21a114a9..9568c41b0a698 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -709,6 +709,14 @@ static u8 handle_device_memory_errors(struct xe_devi=
ce *xe, struct xe_ras_error_
>  		}
> =20
>  		ret =3D handle_page_offline(xe, info->sw_address, true, &arr->counter);
> +		/*
> +		 * Wedge the device with UNKNOWN method in case of page offline list f=
ull.
> +		 */
> +		if (ret =3D=3D -ENOSPC) {
> +			xe_log_err(xe, SYSCTRL, ret, "page offline list is full\n");
> +			xe_wedge_declare(xe, 0);
> +			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
> +		}
>  		/*
>  		 * Wedge the device with a bus reset for errors that require SBR to re=
cover.
>  		 * TODO: Trigger SBR using pci_reset_bus

[Severity: Medium]
Can calling xe_wedge_declare() directly inside handle_device_memory_errors()
latch the wrong wedge recovery method when a batch contains multiple wedging
errors?

xe_ras_process_errors() iterates through all errors in a batch to pick the
highest final_action, but xe_wedge_declare() is a one-shot latch using
atomic_xchg(&xe->wedged.perm, 1) that silently ignores any later call.

If an earlier double-bit ECC error in the batch fails with -EIO and latches
DRM_WEDGE_RECOVERY_BUS_RESET, a later -ENOSPC error has its
xe_wedge_declare(xe, 0) call dropped.  Since hw_error_work() discards
final_action, userspace gets WEDGED=3Dbus-reset instead of WEDGED=3Dunknown.

Conversely, if an -ENOSPC error precedes a CSC firmware error or PUNIT error
in the same batch, this eager xe_wedge_declare(xe, 0) latches first and
suppresses DRM_WEDGE_RECOVERY_VENDOR or DRM_WEDGE_RECOVERY_COLD_RESET from
handle_soc_internal_errors().

Deferring xe_wedge_declare() until xe_ras_process_errors() finishes the bat=
ch
and selects the highest-priority recovery method would avoid first-error-wi=
ns
inversion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216063732.9224=
50-5-soham.purkait@intel.com?part=3D1
