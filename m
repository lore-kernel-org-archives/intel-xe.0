Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6C7606A32C
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 16:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfH8LPoo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0433C10F7A5;
	Mon, 14 Dec 2026 16:05:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 510EA10F76A
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 16:05:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 464706202B;
 Mon, 14 Dec 2026 16:05:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02EA1F01564;
 Mon, 14 Dec 2026 16:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797264305;
 bh=HBYf999ngkCwjgs10hKneL4JPu964WAAV88d610t69s=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WfH8LPooR/Jwl+flZ6W73WxMiid6MQIWQCbzRWmJt7oIfMSE5VNCsVgOKOTqu/Kt4
 mpnuGkE5pCIvQWO9WF2aExcDI5zwlFUvVWIyrPfTlJdn6YlTTb2I3gaYgzPZj1oWwk
 nYTqCZiGzaFmYR7oNCMu/VDSpGEwbjWFZU6MZdoJT2AyxOsyRjuF+0C7KhY5WV1qRt
 f9xRo9XA1afkgWF1m9fyo30STDlYcdOY2eju9+Nm+XjHjjDKAN6SUDxSrbJjMd2KuH
 w6kAO3savVw/ib/9dDyZg3SFW2yKN0UYgTHPiA/H9euRNxdDGfDF/sWQjacaD3Owvc
 zbWTvLxInfGEQ==
Message-ID: <sashiko-outbox-268959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214155338.284741-5-soham.purkait@intel.com>
References: <20261214155338.284741-4-soham.purkait@intel.com>
 <20261214155338.284741-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:05:04 +0000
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
- [Medium] drm/xe/ras: eager xe_wedge_declare() masks higher wedge
  method in batch
--

commit ec69b181fab276372e79d82dd737cb996da0890d
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Wedge device if page offline list is full during offlining

This commit logs an error, declares the device wedged with recovery method 0
(unknown), and returns XE_RAS_RECOVERY_ACTION_DISCONNECT when
handle_page_offline() returns -ENOSPC in handle_device_memory_errors().

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index a5c9879ad9c49..bc81346663d1e 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -692,6 +692,14 @@ static u8 handle_device_memory_errors(struct xe_devi=
ce *xe, struct xe_ras_error_
>  			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>  			    "Double-bit ECC error detected at sw address 0x%llx\n",
>  			    info->sw_address);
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
Can calling xe_wedge_declare() here latch the wrong recovery method when
multiple errors arrive in the same xe_ras_process_errors() batch?

xe_wedge_declare() is one-shot (atomic_xchg() on xe->wedged.perm), whereas
xe_ras_process_errors() iterates through the whole batch to pick the highest
final_action.

If an earlier double-bit ECC error fails with -EIO and latches
DRM_WEDGE_RECOVERY_BUS_RESET, a later -ENOSPC entry raises final_action to
XE_RAS_RECOVERY_ACTION_DISCONNECT, yet its xe_wedge_declare(xe, 0) call is
ignored.  Userspace then gets WEDGED=3Dbus-reset instead of WEDGED=3Dunknow=
n.

Similarly, an -ENOSPC entry before a PUNIT or CSC error in the same batch
suppresses DRM_WEDGE_RECOVERY_COLD_RESET or DRM_WEDGE_RECOVERY_VENDOR from
handle_soc_internal_errors().  Declaring the wedge once after the batch loop
based on the highest-priority error would keep the uevent consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214155338.2847=
41-4-soham.purkait@intel.com?part=3D1
