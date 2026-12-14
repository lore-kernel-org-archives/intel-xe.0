Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFEA606A33C
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjakQxzm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C556D10FA74;
	Mon, 14 Dec 2026 20:46:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE25610FA84
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:46:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 764BC4064D;
 Mon, 14 Dec 2026 20:46:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47BF41F00936;
 Mon, 14 Dec 2026 20:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797281166;
 bh=Bt/mg5R4+DaFCmdcNSbkKfA+ZwzlcpmKr3zNFFGBq+I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IjakQxzmyYUoJd/8HgbReuA8r8UkZ3AWCkbVytWy43biUJTQOSOx8MDA6cNN1fFLd
 8LaC5XpEPfe57lu78FXkBSAD/0TzN1MU6XFUMSkA9bphWvYn/qFa9g+ssJrGFRvDwI
 rkq3Z8YfYXcQTpRK1tDnxTsIodhX7EoKoz3ON2QXnikjbhGdTWPIcJbauweegHh5U6
 elDh6ChUNszi3SLDSSrM5HpvEzjhr5iDYBxtBm8Eua3U1/BPp2QSIlemDOVr5d95Uh
 h2v0cGtJlnvfSagfl6cqkQsj6otnkl/HMiUg3nZG2hkZGKwNlxPb3Pq4m4z0+PMdvz
 JQrwAWu8QL/WQ==
Message-ID: <sashiko-outbox-269455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/13] drm/xe/vsec: Add xe_pmt_read() to read a PMT
 telemetry region
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214202805.1739731-17-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-17-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:46:05 +0000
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
- [Low] drm/xe/vsec: xe_pmt_read() drops GUID caching and duplicates
  FW/lock work
--

commit 03c8d4dc8e90c591e5c67a80ecba1c45a602fbe7
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/vsec: Add xe_pmt_read() to read a PMT telemetry region

This commit adds xe_pmt_read(), which looks up the PMT GUID for a given
platform telemetry record from the discovery table and reads samples from
that region via xe_pmt_telem_read().

> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index aa408434c3f2b..48b76b7cf053a 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c

[ ... ]

> @@ -722,6 +725,114 @@ int xe_vsec_get_guid(struct xe_device *xe, u32 *gui=
d)

[ ... ]

> +	if (!xe_pm_runtime_get_if_active(xe))
> +		return -ENODATA;
> +
> +	if (!wait_for_fw(xe)) {
> +		xe_pm_runtime_put(xe);
> +		return -ENODATA;
> +	}
> +
> +	scoped_guard(mutex, &xe->pmt.lock) {
> +		if (xe->info.platform =3D=3D XE_CRESCENTISLAND)
> +			xe->soc_remapper.set_telem_region(xe, CRI_IDX_TELEM_DISCOVERY);
> +
> +		for (i =3D 0; i < disc->num_entries; i++) {
> +			u32 offset =3D disc->offset +
> +				     (i * disc->entry_size + PMT_DISC_GUID_DW) * sizeof(u32);
> +			u32 val =3D xe_mmio_read32(mmio, XE_REG(offset));

[ ... ]

> +int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data,=
 u32 count)
> +{
> +	u32 guid;
> +	int ret;
> +
> +	ret =3D xe_pmt_get_telem_guid(xe, record, &guid);
> +	if (ret)
> +		return ret;
> +
> +	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
> +}

[Severity: Low]
Should xe_pmt_read() cache discovered GUIDs instead of running an uncached
lookup on every read?

xe_pmt_get_telem_guid() and xe_pmt_telem_read() each acquire runtime PM,
call wait_for_fw(), take xe->pmt.lock, and program the SoC remapper.
Unlike xe_vsec_get_guid() with xe->pmt.punit_guid_cache, every read
repeats the discovery MMIO scan and runs wait_for_fw() twice.

On Crescent Island outside survivability mode, wait_for_fw() calls
xe_sysctrl_is_oobmsm_fw_ready() -> xe_sysctrl_send_command(), which takes
sc->cmd_lock and sends a synchronous firmware mailbox command, doubling
mailbox round-trips for every telemetry sample.

Caching discovered GUIDs per record (or doing the lookup and read under
one runtime PM, wait_for_fw(), and xe->pmt.lock section) would avoid the
redundant discovery reads and extra mailbox round-trips.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214202805.1739=
731-15-rodrigo.vivi@intel.com?part=3D2
