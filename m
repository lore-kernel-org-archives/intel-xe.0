Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C7D606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjAtqqO1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD63610ED95;
	Wed, 16 Dec 2026 15:25:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0EDF10ED95
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:25:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8004E4127C;
 Wed, 16 Dec 2026 15:25:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FEFB1F00936;
 Wed, 16 Dec 2026 15:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797434736;
 bh=mKEjFEUOeBTxmAi0gfyX8BPL4dE5H1AMzCs92j5mYLA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OjAtqqO19IcUsIuB5IOESRH+QKbRUQYGAjV3fk44Nb3YopTfSe1d62FCS7xr4spWn
 oYW0W7fJCzFTU7P0liS9n4qnXSBrDDCBjDWPDL1LJH/GbpR7i8ovVF6r6KeutgA7WG
 bEUVeq5pE2dG2UBrhYiEJg8dGbeYGp0zz5UsTJlGL5qCvNoab4Q1jJWv+i9Cb4cKQ+
 8RISNG2GSYb5bjCPU3WuCcXab0xoiAOwHXC2rPfRTG8eE4HiHfoMaUgzAQhixDYHbN
 v3qulwWgowNbQq8NVHEMJnwfYM81WxPjPZPMHz10tz05FZN1VGJJ24InqI9bcRVsJc
 QtHCQB5Pz7Zpw==
Message-ID: <sashiko-outbox-273316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 08/14] drm/xe/vsec: Add the PMT telemetry samples per
 GUID
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216151220.843098-24-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
 <20261216151220.843098-24-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:25:35 +0000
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
- [Medium] drm/xe/vsec: -Wtype-limits build failure in
  xe_pmt_read_sample()
--

commit 2c940550ff2e107a138087231933112bd6cdd3ea
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/vsec: Add the PMT telemetry samples per GUID

This commit adds per-GUID PMT telemetry sample tables (initially empty) and
xe_pmt_read_sample() to look up and extract a sample according to the
device's PUNIT telemetry GUID.

> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 04a86c5c4bfef..72d39a9604e1e 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -785,6 +785,162 @@ int xe_pmt_read(struct xe_device *xe, u32 record, u=
32 offset, u64 *data, u32 cou

[ ... ]

> +int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, =
u64 *val)
> +{
> +	const struct xe_pmt_sample_def *def;
> +	u32 record;
> +	u64 data;
> +	u32 guid;
> +	int ret;
> +
> +	xe_assert(xe, !IS_SRIOV_VF(xe));
> +
> +	if (sample >=3D XE_PMT_SAMPLE_COUNT)
> +		return -EINVAL;

[Severity: Medium]
Does this comparison break GCC builds with -Werror enabled?

In this commit enum xe_pmt_sample contains only XE_PMT_SAMPLE_COUNT (0), so
GCC gives it an unsigned type and warns under -Wtype-limits (re-enabled by
-Wextra in drivers/gpu/drm/Makefile).  With CONFIG_WERROR or
CONFIG_DRM_XE_WERROR enabled, this fails the build and breaks git bisect.

The next patch, commit "drm/xe/hwmon: Read the BMG energy and fan PWM as PMT
samples", adds enumerators before XE_PMT_SAMPLE_COUNT so later commits build
cleanly, but this commit does not compile on its own.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216151220.8430=
98-16-rodrigo.vivi@intel.com?part=3D8
