Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2081A606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MK1Sy+HV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE03610E81A;
	Tue, 15 Dec 2026 03:45:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE30910E8E3
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:45:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 41C0760E3F;
 Tue, 15 Dec 2026 03:45:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBB331F00936;
 Tue, 15 Dec 2026 03:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797306348;
 bh=TaRJinjJjGaCIfI8bFP+q7vw3DVaZbtpbqIJz+O+SI0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MK1Sy+HVENuD4VRZYfErWOWUtQ9+hMDhzwbnXy6muG1Db7BSKP4G7BlGvY75dhQW1
 JkTtVDujg5iYcA2jtRFqO1iGZeDHGqsoSFaLrwyBgKYstJqGKfMFmwqgqrrzvk1a4a
 Bswd32rtJtvE9IP69sUDfLMJDNwoFqg3+10ULjS8OiDXpuI/v212m/30kfseWZ2A/y
 T+ponUfcqyZgWjbgNPm8lOTJRU/LZNcdVZQjEZ/GoQM01GZ1itKzPHNbgw+2jUhtBZ
 d2KI7Hf1LOQro95dGJcKN8JjhAk/UIhU7FfXc2OD77MBuUaC25GZA7SeBWb1sn+hfX
 lJTe5bOX1KQAQ==
Message-ID: <sashiko-outbox-269947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 06/14] drm/xe/debugfs: Use xe_pmt_read() for the
 residencies
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261215033532.2970763-22-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
 <20261215033532.2970763-22-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:45:47 +0000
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
- [Low] drm/xe/debugfs: read_residency_counter() amplifies 20s
  wait_for_fw() stall 6x
--

commit e889c5abfe4e5ce65dbaf39bc61542bece811633
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/debugfs: Use xe_pmt_read() for the residencies

This commit switches read_residency_counter() from xe_vsec_get_guid()
and xe_pmt_telem_read() to xe_pmt_read(), selecting the PUNIT telemetry
record for the platform.

> diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debu=
gfs.c
> index 52c50496fa352..25c3f6dcb6665 100644
> --- a/drivers/gpu/drm/xe/xe_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_debugfs.c
> @@ -153,16 +153,15 @@ static void read_residency_counter(struct xe_device=
 *xe, u32 offset, const char
>  				   struct drm_printer *p)
>  {
>  	u64 residency =3D 0;
> -	u32 guid;
> +	u32 record;
>  	int ret;
> =20
> -	ret =3D xe_vsec_get_guid(xe, &guid);
> -	if (ret) {
> -		drm_warn(&xe->drm, "PMT device is not available: %d\n", ret);
> -		return;
> -	}
> +	if (xe->info.platform =3D=3D XE_CRESCENTISLAND)
> +		record =3D XE_PMT_CRI_PUNIT;
> +	else
> +		record =3D XE_PMT_BMG_PUNIT;
> =20
> -	ret =3D xe_pmt_telem_read(xe->drm.dev, guid, &residency, offset, sizeof=
(residency));
> +	ret =3D xe_pmt_read(xe, record, offset, &residency, sizeof(residency));
>  	if (ret !=3D sizeof(residency)) {
>  		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
>  		return;

[Severity: Low]
Can calling xe_pmt_read() here multiply a 20-second wait_for_fw() stall
across every residency counter on XE_CRESCENTISLAND?

When OOBMSM late-bind firmware is not ready, xe_pmt_read() ->
xe_pmt_get_telem_guid() calls wait_for_fw(), sleeping 20 seconds before
returning -ENODATA.  Previously, xe_vsec_get_guid() failed immediately
without waiting.

Because read_residency_counter() returns void and discards the error,
dgfx_pkg_residencies_show() repeats this wait for all 6 counters,
stalling the reader for 120 seconds while holding runtime PM.

Returning the error from read_residency_counter() and breaking out of
the caller loops on -ENODATA would avoid multiplying the timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215033532.2970=
763-16-rodrigo.vivi@intel.com?part=3D6
