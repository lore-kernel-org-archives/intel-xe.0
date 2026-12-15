Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECF5606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 08:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGfSRID8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B860510E8D2;
	Tue, 15 Dec 2026 08:46:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A852510E8D2
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 08:46:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6926A45412;
 Tue, 15 Dec 2026 08:46:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3DB1F01572;
 Tue, 15 Dec 2026 08:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797324365;
 bh=y6UVMeFgqlJiAFL0n5rgqFgioEDHy3sGNowPRPYW6xw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NGfSRID8fHkykUcl3WN7HbHpXG6rp5CVu8C0VuGzCuZLtXhNe/3JIeTG5VGPKfE/e
 hgaFiNABhoH/1OcxB/7f5W0wiWY6eUF6e63mS/JuXppJlvk5DP5l62q8SZcULT0wHF
 swLfVTw9u+yzNVpMBgU/9Alg3AFPK5FZha1mMRE7h967ImNZ1Ey43P9nG3+72Ww3sw
 ruflfsgrBVUoXznU8GgZ6E+Ts+S1BsJrSfNU+u4pqLg7QWXUFUkGswwak4zCtZ03N6
 XEclj6C+b6sSwBPXuoBtGJ+E5YNLhF/WsOtHVU3uRxphexvMEVdOpVMZt1r/PGnk6o
 xyLduN9YguRvA==
Message-ID: <sashiko-outbox-270233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/1] drm/xe/cper: Add KUnit tests for CPER GUID mappings
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261215083235.2577669-4-mallesh.koujalagi@intel.com>
References: <20261215083235.2577669-3-mallesh.koujalagi@intel.com>
 <20261215083235.2577669-4-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 08:46:04 +0000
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
- [Medium] drm/xe: xe_cper KUnit test unreachable due to UEFI_CPER and
  IS_BUILTIN gating
--

commit 19f618c94f9762081abf278bbc37e976b49fbd47
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

drm/xe/cper: Add KUnit tests for CPER GUID mappings

This commit adds a KUnit test suite to verify that CRI PCI IDs and
xe_device_guids[] entries stay in sync, and includes it from xe_cper.c
when CONFIG_DRM_XE_KUNIT_TEST is built in.

> diff --git a/drivers/gpu/drm/xe/xe_cper.c b/drivers/gpu/drm/xe/xe_cper.c
> index 10a4085d47f0a..3dcbceb04c469 100644
> --- a/drivers/gpu/drm/xe/xe_cper.c
> +++ b/drivers/gpu/drm/xe/xe_cper.c
> @@ -620,3 +620,7 @@ int xe_cper_sysfs_init(struct xe_device *xe)
>  {
>  	return devm_device_add_group(xe->drm.dev, &cper_group);
>  }
> +
> +#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
> +#include "tests/xe_cper_kunit.c"
> +#endif

[Severity: Medium]
Will the xe_cper KUnit suite ever be built in standard Xe KUnit runs?

drivers/gpu/drm/xe/Makefile builds xe_cper.o only under CONFIG_UEFI_CPER, a
promptless bool selected by ACPI_APEI, ACPI_EXTLOG, or EDAC_GHES.  None of
these exist on UML, and they stay off under drivers/gpu/drm/xe/.kunitconfig
on x86_64 as well.

On x86_64 or arm64 kernels where ACPI_APEI=3Dy enables CONFIG_UEFI_CPER, a
modular CONFIG_DRM_XE=3Dm build prevents CONFIG_DRM_XE_KUNIT_TEST=3Dy, maki=
ng
IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST) false there too.

As a result, xe_cper is silently omitted while KUnit reports a passing run,
leaving PCI ID and CPER GUID drift untested.  Since xe_cper_kunit.c only
checks xe_device_guids[] against INTEL_CRI_IDS, could it be built without
depending on CONFIG_UEFI_CPER?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215083235.2577=
669-3-mallesh.koujalagi@intel.com?part=3D1
