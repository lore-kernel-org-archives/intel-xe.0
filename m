Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8D4606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JI7iJhGI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 394CF10E323;
	Tue, 15 Dec 2026 03:47:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A01010E323
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:47:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8343561895;
 Tue, 15 Dec 2026 03:47:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 277EA1F01567;
 Tue, 15 Dec 2026 03:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797306429;
 bh=AY4lHFMZ2ee69Zsso47dNk0BNVaj4DDqoDvNyZIm+S8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JI7iJhGIaKmHbW3TXvZ0Mr3vcPy6Oo0DxL2AXmtQjCxgMUFrewwiABzqddVe8ouhR
 pNjUKKGU7Tin+7tdUxCXO5zlodAyqHj5Ed+djhC6ZgASxA9uYBryekYtpVz2FFU6xS
 90LGBm7bHwl8eInxg1K7sBVRT0pYp/H3b6hWSS5Z6IwUmD36hRNj/ZpnHl4tk949VE
 LiXw4IzVSM1JJQ4cO4lVhQbQMSWj5wevSei0ThaBbBCW6NWxCxq8Z6kzKKSdbrsl4+
 yh27PGMrOPx7vnpE9kaxWolENOEalqx4aj1OFtn6aX8RMGTO1r1VOjqVyiwCsjYzOt
 JU0TBPUGROG+g==
Message-ID: <sashiko-outbox-269950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/14] drm/xe/vsec: Remove xe_pmt_read()
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261215033532.2970763-28-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
 <20261215033532.2970763-28-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:47:08 +0000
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
- [Low] drm/xe/vsec: orphan PMT record enums in xe_vsec.h and dead
  record handling
--

commit a453c8ff5b77a59b9b31706393f234356c753ebd
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/vsec: Remove xe_pmt_read()

This commit removes the unused xe_pmt_read() function and its declaration
from xe_vsec.c and xe_vsec.h now that xe_pmt_read_sample() reads samples
directly using the GUID it found.

> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index a99e62d7c5a14..ed280d22fd500 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -82,7 +82,6 @@ enum xe_pmt_cri_record {
> =20
>  void xe_vsec_init(struct xe_device *xe);
>  void xe_vsec_remove(struct xe_device *xe);
> -int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data,=
 u32 count);
>  int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, =
u64 *val);
> =20
>  #endif

[Severity: Low]
Should enum xe_pmt_bmg_record and enum xe_pmt_cri_record also be moved
back into xe_vsec.c?  With xe_pmt_read() removed, none of the remaining
declarations in xe_vsec.h take a platform record enum, and all remaining
references to XE_PMT_BMG_* and XE_PMT_CRI_* are internal to xe_vsec.c.

In xe_vsec.c, xe_pmt_read_sample() is now the only caller of
xe_pmt_get_telem_guid() and only passes XE_PMT_BMG_PUNIT or
XE_PMT_CRI_PUNIT, leaving the XE_PMT_CRI_OOBMSM and XE_PMT_CRI_GFSP cases
(and XE_PMT_CRI_GFSP itself) as unreachable dead code that can be trimmed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215033532.2970=
763-16-rodrigo.vivi@intel.com?part=3D12
