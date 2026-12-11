Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9C9606A329
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 10:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MsFDwend
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0769D1132FA;
	Fri, 11 Dec 2026 10:16:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE0F51132FC
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 10:16:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 92ACC417E6;
 Fri, 11 Dec 2026 10:16:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61D2B1F00A07;
 Fri, 11 Dec 2026 10:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796984196;
 bh=uREkrHaN4TZiWnlzOqHSv9W+5UMvJthQLb9sHegg5VI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MsFDwendHg+KDpWnSxXO++W2cGKW7RrFuayCWGKevEDaxxjaQjP6Nfz1POwQrIDXF
 QfYXvSgtHgimY+ibPAEPB/CCo2xyQOHaquVyUF32bmKxQiXb4GGLiMg41donZ69FI/
 NHso5O4vJY8GTtTKAbZY2ryBKxbFibDzI9n5eEUM6HHPF7nQLkwqm0eWPnoMFj2fhJ
 Pr3OhBU5pr71FQHrKI1n3w5CQYXzvv6H+7biV3cKzbSQFLAm8Bxs64R8S1EVJAMO4H
 gW59hb5JhO3F7uhZC7Ed/p4z0XlLn0iDJf97yUliZSoHvG77nNi47xd4p9DjDeG21f
 12Iwei91AEHmQ==
Message-ID: <sashiko-outbox-263066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/1] drm/xe/cper: Add KUnit tests for CPER GUID mappings
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261211092339.2558368-4-mallesh.koujalagi@intel.com>
References: <20261211092339.2558368-3-mallesh.koujalagi@intel.com>
 <20261211092339.2558368-4-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:16:36 +0000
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
- [Low] drm/xe: DRM_XE_KUNIT_TEST selects UEFI_CPER even in modular
  builds
--

commit 2534ca9ca7aaca343dceb7a0a653ef1bd98b05c2
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

drm/xe/cper: Add KUnit tests for CPER GUID mappings

This commit adds a KUnit test suite to verify that CRI PCI IDs and CPER
GUID table entries in xe_cper.c stay in sync, and selects UEFI_CPER from
DRM_XE_KUNIT_TEST.

> diff --git a/drivers/gpu/drm/xe/Kconfig.debug b/drivers/gpu/drm/xe/Kconfi=
g.debug
> index c7a877cf63253..c3ee6f43561b2 100644
> --- a/drivers/gpu/drm/xe/Kconfig.debug
> +++ b/drivers/gpu/drm/xe/Kconfig.debug
> @@ -77,6 +77,7 @@ config DRM_XE_KUNIT_TEST
>          tristate "KUnit tests for the drm xe driver" if !KUNIT_ALL_TESTS
>  	depends on DRM_XE && KUNIT
>  	default KUNIT_ALL_TESTS
> +	select UEFI_CPER if !X86 || ACPI

[Severity: Low]
Should this select be gated on DRM_XE_KUNIT_TEST=3Dy?

UEFI_CPER is a bool symbol, so selecting it from tristate
DRM_XE_KUNIT_TEST forces CONFIG_UEFI_CPER=3Dy even when
DRM_XE_KUNIT_TEST=3Dm (as in drivers/gpu/drm/xe/.kunitconfig-display).

That builds UEFI CPER into vmlinux and compiles xe_cper.o and
xe_trace_cper.o into xe.ko, even though xe_cper.c only includes
tests/xe_cper_kunit.c under IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST).

Using "select UEFI_CPER if DRM_XE_KUNIT_TEST=3Dy && (!X86 || ACPI)" would
avoid forcing UEFI_CPER on in modular KUnit builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092339.2558=
368-3-mallesh.koujalagi@intel.com?part=3D1
