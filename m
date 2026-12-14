Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81990606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oELK4p7O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A51610FA57;
	Mon, 14 Dec 2026 20:40:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A8AF10FA5F
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:40:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2E302439D6;
 Mon, 14 Dec 2026 20:40:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F12E91F01564;
 Mon, 14 Dec 2026 20:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797280822;
 bh=ph8bo5yWeWAgqNsi8twqIpC5TIT/N7WD9ftoR8u0joc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=oELK4p7O5XQ5Aw3x+7eQDviS+5+9LiUpxPCDVmiOXMQvEN1iXKleWRyZICoASRKDD
 2taZvTW7FIfJasOC/YGnBIDFhSaBr0zW8q9uhswq0N1M/AdSkeRaOaGsJxeGxeExN3
 rm5U/C0wItFT8uhKR8Zx15mHDwvtYiPF63liQW+zs9e/ifHYVJ2yrpvGbcu5AJcmae
 eQ0+dxazCRPRVlK6LEBDEUGaIEkBSXcQqgSv9FPjGRWytY9D9TNMHRps4R5212luCq
 3Xa7uMC6aQDFawgt2ck0jRbl2Epvt2qgU/h++y7YNENHBgVX5H/2lGrQGqMq/CyMVW
 YxRuGHmeYSwhA==
Message-ID: <sashiko-outbox-269448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/13] drm/xe/vsec: Remove xe_pmt_read()
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214202805.1739731-26-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-26-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:40:21 +0000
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
- [Low] drm/xe/vsec: orphan PMT record enums in xe_vsec.h and dead
  record handling
--

commit 27a34d98bcb121a69530918a43cd2f3e6e1866a6
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/vsec: Remove xe_pmt_read()

This commit removes the unused xe_pmt_read() helper and its declaration
from xe_vsec.c and xe_vsec.h.

[ ... ]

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
Can enum xe_pmt_bmg_record and enum xe_pmt_cri_record be moved back into
xe_vsec.c now that xe_pmt_read() is gone?  None of the remaining
declarations in xe_vsec.h take a platform record enum, and all remaining
users of XE_PMT_BMG_* and XE_PMT_CRI_* are inside xe_vsec.c.

In addition, xe_pmt_read_sample() is now the only caller of
xe_pmt_get_telem_guid() and only passes XE_PMT_BMG_PUNIT or
XE_PMT_CRI_PUNIT.  That leaves the XE_PMT_CRI_OOBMSM and XE_PMT_CRI_GFSP
cases, plus XE_PMT_CRI_GFSP itself, as unreachable dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214202805.1739=
731-15-rodrigo.vivi@intel.com?part=3D11
