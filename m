Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E66606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 06:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGT+68WX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 934AB10E22A;
	Tue, 15 Dec 2026 06:10:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 80C6910E22A
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 06:10:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 785CD6204C;
 Tue, 15 Dec 2026 06:10:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7031F00936;
 Tue, 15 Dec 2026 06:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797315013;
 bh=LfLmS8O/gzIoZI2cHloAqndhtPxiMvkPOEFbWWsIdp0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bGT+68WX1CowrFd3CXlPuFU7822H6SfvDV8uLgxVuDMalE5iygjcrET+QOb78A8np
 IJGKX1QcOa1X+GAvYFiGKcjdQp7SRjRaeAcXP9HyR+/xwDTGfq5EmCE0rSj+slUIpX
 37lNwi9PUOHlazqEHOjjMoOEvTpp9ll06Zjak2+V61gjClCYLfZEff2M4w1w2UpSdV
 t1OHVPRtfqwdbfFSpganREMaGwNW0pq2DR/hnAl0c+/n8dMw0RkZ+obxSBGeR07l1H
 0O6aGoNq4Q13V44TndytLsnIYig1l/TFfnh1rMPYE6xPKSHc+rmb93KuCuLYvBJ6Df
 XNcwaMD7ipdYg==
Message-ID: <sashiko-outbox-270035@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/2] drm/xe/ras: Wedge device if page offline list
 is full during offlining
To: "Soham Purkait" <soham.purkait@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261215060014.534352-5-soham.purkait@intel.com>
References: <20261215060014.534352-4-soham.purkait@intel.com>
 <20261215060014.534352-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 06:10:12 +0000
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
- [Medium] drm/xe/ras: eager xe_wedge_declare() masks higher wedge
  method in batch
--

commit 312824e14a270a732d28f12c0728b55c150c102b
Author: Soham Purkait <soham.purkait@intel.com>

drm/xe/ras: Wedge device if page offline list is full during offlining

This commit wedges the device with an unknown recovery method and returns
XE_RAS_RECOVERY_ACTION_DISCONNECT when handle_page_offline() returns -ENOSPC
in handle_device_memory_errors().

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
latch the wrong wedged recovery method when a batch contains multiple error=
s?

xe_ras_process_errors() loops over every error in the response and escalates
final_action to the highest recovery action, but xe_wedge_declare() is a
one-shot latch on xe->wedged.perm that drops all later calls.

If an earlier double-bit ECC error fails with -EIO and latches
DRM_WEDGE_RECOVERY_BUS_RESET, a later -ENOSPC error's xe_wedge_declare(xe, =
0)
is dropped. Since hw_error_work() ignores final_action, userspace receives a
bus-reset wedge event instead of unknown when manual intervention is needed.

The reverse also happens when -ENOSPC precedes a CSC or PUNIT error in
handle_soc_internal_errors(), where xe_wedge_declare(xe, 0) latches first a=
nd
suppresses DRM_WEDGE_RECOVERY_VENDOR or DRM_WEDGE_RECOVERY_COLD_RESET.

Per-tile hw_error_work() workers can also call xe_ras_process_errors()
concurrently without device-wide serialization and race on xe->wedged.perm.
Deferring xe_wedge_declare() until xe_ras_process_errors() finishes the bat=
ch
and selects the highest-priority recovery method would avoid this inversion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215060014.5343=
52-4-soham.purkait@intel.com?part=3D1
