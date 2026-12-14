Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777A9606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2U48Zq/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F60910FA66;
	Mon, 14 Dec 2026 20:39:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 202EB10FA68
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:39:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CFF3D442AE;
 Mon, 14 Dec 2026 20:39:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A072E1F01569;
 Mon, 14 Dec 2026 20:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797280764;
 bh=9t46VGplrRB7i6PnrwGLLxP3g52RZP/17B6T3j8tnaU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=a2U48Zq/oVdKkAhBHlN7A+h2H4We3y/QWvXz/OO5ljTTNucImrzToF6ptT1B0yy0x
 GWAvEM27cTXoXuW1pCZRg8s24/vTjq+if7q1VmepoGLw6e1MXfnPwGfSpYSgcoGU0m
 FDQYZC/m8du3aGGU5osFHSgia4ZYEpv6qS/0O2CzzpaecDX6fS9KStBLDvEbsoZ5EK
 nGWAUhsHD+G6oL75ytzFjzphuwJ560gYab3RTitVre2qEnqPNJ5kosh21wl9J5Vwi7
 hQaJ/37f0cKhUz6CcSjnX+qChW2YM5C49IHpjq1tSznMLqCO6gWjdK/H1iiNZJzOOx
 gbaZkZ87fTh5w==
Message-ID: <sashiko-outbox-269447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/13] drm/xe/debugfs: Use xe_pmt_read() for the
 residencies
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214202805.1739731-20-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-20-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:39:24 +0000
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
- [Medium] drm/xe: read_residency_counter() drops GUID cache and doubles
  wait_for_fw()
--

commit 0dfd91dd9856d613b7228cb0f8a465a2b3c6a24a
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/debugfs: Use xe_pmt_read() for the residencies

This commit switches read_residency_counter() from calling
xe_vsec_get_guid() and xe_pmt_telem_read() to calling xe_pmt_read() with
the platform's PUNIT telemetry record.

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

[Severity: Medium]
Does switching read_residency_counter() to xe_pmt_read() drop the GUID
cache and double the wait_for_fw() calls on every counter read?

Previously xe_vsec_get_guid() cached the PUNIT GUID, so only
xe_pmt_telem_read() called wait_for_fw().  Now xe_pmt_read() runs uncached
xe_pmt_get_telem_guid() before xe_pmt_telem_read(), calling wait_for_fw()
twice and re-scanning discovery MMIO on every counter.

dgfx_pkg_residencies_show() calls read_residency_counter() 6 times for the
same PUNIT record without stopping on error, doubling the sysctrl mailbox
round-trips on XE_CRESCENTISLAND from 6 to 12.

When oCode late-bind firmware is unavailable on XE_CRESCENTISLAND,
wait_for_fw() retries for up to 20 seconds per call.  A single debugfs read
can then stall for up to 120 seconds while holding runtime PM active,
whereas xe_vsec_get_guid() previously returned -EINVAL immediately.

Resolving the GUID once per debugfs show call (or caching it in
xe_pmt_get_telem_guid()) and bailing out on error would avoid the repeated
lookups and stalls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214202805.1739=
731-15-rodrigo.vivi@intel.com?part=3D5
