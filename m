Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8659606A32D
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 19:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9P/aull
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70ABD112FF8;
	Fri,  4 Dec 2026 19:53:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D320411300B
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 19:53:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1D61560CDC;
 Fri,  4 Dec 2026 19:53:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60AD1F0093B;
 Fri,  4 Dec 2026 19:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796413988;
 bh=IN7wV82WBAGwPFd00gtbnNKAi1LPS24r78h1GSaUUH0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=h9P/aulldblr8nHu10RMsvCrM/wvOKbQf1259QjXyxu4jycYxxHzeQSb+hyW4/P+2
 UIV1JGd6q76gMe59Gl00ImjI19CiVoFynCtVEpGkdOEMHC8mGogHs3pWE7jVgfRJdO
 2g8eFDM8/clkWVNJlau63Ehu046EwZgMx1N3WSmdgdIMAA8dyqWfhaTaR0R0KyBitZ
 VI3rx4ACBeImH/nyF5RCZwICoKg9PSonQ1Q5g/UWy8mWSs0QxHDGhRqMleVu3ITwsV
 g46Efsrogv2ZosU9Cu6Lik38pSd6j0Q9uN55+2b89jnOlH2cdiXcXUx0vRwxoP2W58
 A9Rd22/tp4ezQ==
Message-ID: <sashiko-outbox-250570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/6] drm/xe: Define WCL as a PTL subplatform
To: "Daniele Ceraolo Spurio" <daniele.ceraolospurio@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261204193456.1035581-10-daniele.ceraolospurio@intel.com>
References: <20261204193456.1035581-8-daniele.ceraolospurio@intel.com>
 <20261204193456.1035581-10-daniele.ceraolospurio@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 19:53:08 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: XE_SUBPLATFORM_WILDCATLAKE breaks subplatform macro
  naming contract
--

commit 084398a188a8d1fd88718700f5c290d9d568c8e8
Author: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

drm/xe: Define WCL as a PTL subplatform

This commit adds XE_SUBPLATFORM_WILDCATLAKE to enum xe_subplatform and
registers the WCL PCI IDs as a subplatform of PTL in ptl_desc.

> diff --git a/drivers/gpu/drm/xe/xe_platform_types.h b/drivers/gpu/drm/xe/=
xe_platform_types.h
> index 3447848b74e3b..9399198278a03 100644
> --- a/drivers/gpu/drm/xe/xe_platform_types.h
> +++ b/drivers/gpu/drm/xe/xe_platform_types.h
> @@ -38,6 +38,7 @@ enum xe_subplatform {
>  	XE_SUBPLATFORM_DG2_G11,
>  	XE_SUBPLATFORM_DG2_G12,
>  	XE_SUBPLATFORM_BATTLEMAGE_G21,
> +	XE_SUBPLATFORM_WILDCATLAKE,
>  };

[Severity: Low]
Should XE_SUBPLATFORM_WILDCATLAKE include the PANTHERLAKE_ parent platform
prefix?

XE_RTP_RULE_SUBPLATFORM(plat_, sub_) in drivers/gpu/drm/xe/xe_rtp.h and
SUBPLATFORM_CASE() in drivers/gpu/drm/xe/tests/xe_pci.c both token-paste
XE_SUBPLATFORM_<platform>_<subplatform>.  Without the PANTHERLAKE_ prefix,
any future WCL workaround or RTP rule using these macros will not compile.

Renaming this to XE_SUBPLATFORM_PANTHERLAKE_WCL (or
XE_SUBPLATFORM_PANTHERLAKE_WILDCATLAKE) would keep it compatible with
those macros.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204193456.1035=
581-8-daniele.ceraolospurio@intel.com?part=3D2
