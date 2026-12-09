Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08CD606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 11:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQLaLnlk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A11D810E60B;
	Wed,  9 Dec 2026 11:13:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73A0B10E743;
 Wed,  9 Dec 2026 11:13:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 78AE6611A8;
 Wed,  9 Dec 2026 11:13:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 133391F0092B;
 Wed,  9 Dec 2026 11:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796814806;
 bh=xIAYPh5mNv2xCZ6jR+nkABxPbXIpt39OhgItsKB63J0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mQLaLnlkmbRADwQ4qYu2pjaFb9Y5r2UIEk7G1JIIcCbHxUqGTp3qZjPVIOWH4ZFeh
 ZOMxRhTrcCqh8YEXVJ0SxGKCfumy260pXMCCqFYpAHNBW5oltmTMwPc9IMsqWeVDXe
 3om2ofA2MJOqsISVbP4x3WwNFJMyJH01TcUWQwjddtI7LQt1QRcxoFkDW5UP5foZs1
 qR0/Sp4tA6IAe47c86UZzy/okK7Q5NjshZgpBZFtjE1Og1v6rG4sM/tWpNLEvXbY8s
 DyV1iRMKOgwIMEBWKL9cU3StHYK0rl3QeKtoYblCt52PKiKckwhjYs7DcKTdnRtjzk
 ES5xNeVE1OPPA==
Message-ID: <sashiko-outbox-258568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/xe: remove final compat i915 header
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209110805.1606184-1-jani.nikula@intel.com>
References: <20261209105209.1546943-2-jani.nikula@intel.com>
 <20261209110805.1606184-1-jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:13:25 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: removing compat i915_reg_defs.h breaks
  CONFIG_DRM_XE_DISPLAY build
--

commit 0af19a12baf215f85f8126a5b2dc386ce7fa450d
Author: Jani Nikula <jani.nikula@intel.com>

drm/xe: remove final compat i915 header

This commit deletes the last header under
drivers/gpu/drm/xe/compat-i915-headers/ and removes all references to
that directory from the xe Makefile and MAINTAINERS.

> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index acd32476356cc..3bfffdf5cbf62 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -216,7 +216,6 @@ endif
> =20
>  # i915 Display compat #defines and #includes
>  subdir-ccflags-$(CONFIG_DRM_XE_DISPLAY) +=3D \
> -	-I$(src)/compat-i915-headers \
>  	-I$(srctree)/drivers/gpu/drm/i915/display/
> =20
>  # Rule to build display code shared with i915

[ ... ]

> diff --git a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h b/dri=
vers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
> deleted file mode 100644
> index 723279c975b11..0000000000000
> --- a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
> +++ /dev/null
> @@ -1,6 +0,0 @@
> -/* SPDX-License-Identifier: MIT */
> -/*
> - * Copyright =C2=A9 2023 Intel Corporation
> - */
> -
> -#include "../../i915/i915_reg_defs.h"

[Severity: High]
Does removing compat-i915-headers/i915_reg_defs.h break building xe when
CONFIG_DRM_XE_DISPLAY is enabled?

drivers/gpu/drm/i915/display/intel_display_reg_defs.h still includes
i915_reg_defs.h and depends on i915_reg_t and _MMIO().

With -I$(src)/compat-i915-headers removed, no include path in the xe
build points to drivers/gpu/drm/i915/.  Compiling xe_display.c (via
intel_display.h -> intel_display_reg_defs.h) then fails with a missing
i915_reg_defs.h error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209110805.1606=
184-1-jani.nikula@intel.com?part=3D1
