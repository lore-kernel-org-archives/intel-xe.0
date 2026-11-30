Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0365E606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 23:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lL09nAsZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B924D10E34D;
	Mon, 30 Nov 2026 23:08:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C7EC10E34D
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 23:08:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9157C60F4E;
 Mon, 30 Nov 2026 23:08:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 343F81F000C1;
 Mon, 30 Nov 2026 23:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796080107;
 bh=/Li5024bKZTWPfNVRAvt+OtzGlJ47KuqjdPzC5yvf88=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lL09nAsZYlyq1VTROo/EZq06wtFeEhlvZxK6ptOM9wZ+s2C88e2KfP5ZWlyZYG2z1
 b3qsFWX7H5p9CLVAlMdUzNK2ZcEIfkl2SEjuLN9g2vByPu1I6qTp28VYGim9ZM8PMV
 YZQ1uBHhgmtsMzVmw0ioatstw+xQsw1gvE2D/wSx0kGE/m4TZAUi/9ssl0RKJrG1ub
 YIHhhmijVt/bmZ4k1Ulh5NYusBIy6oIq00xnF8Y91CS4A/L6roFlCnLGYWknO+ThjG
 uCmTZeZJubTecQktbksMF9/XfJGPyo2M919SpGL/JhL78ParsOslrKQq3iLuIR9P+Q
 fV+Dq3/PuCegA==
Message-ID: <sashiko-outbox-242199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/8] drm/xe: Add a new debug focused configfs group
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261130225655.402159-18-stuart.summers@intel.com>
References: <20261130225655.402159-10-stuart.summers@intel.com>
 <20261130225655.402159-18-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 23:08:26 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: undefined xe_configfs_debug_type when
  CONFIG_CONFIGFS_FS=3Dm
--

commit 075dfcadaae9996f454153556f2e010e4382676a
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe: Add a new debug focused configfs group

This commit adds a skeleton debug configfs default group under each Xe
device configfs directory when CONFIG_DRM_XE_DEBUG is enabled.

> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index 31955c9277b2b..41a91f48fe2f5 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -167,6 +167,9 @@ xe-$(CONFIG_HWMON) +=3D xe_hwmon.o
> =20
>  xe-$(CONFIG_PERF_EVENTS) +=3D xe_pmu.o
>  xe-$(CONFIG_CONFIGFS_FS) +=3D xe_configfs.o
> +ifeq ($(CONFIG_CONFIGFS_FS),y)
> +xe-$(CONFIG_DRM_XE_DEBUG) +=3D xe_configfs_debug.o
> +endif
> =20
>  xe-$(CONFIG_UEFI_CPER) +=3D xe_cper.o \
>  			  xe_trace_cper.o

[Severity: Medium]
Does this fail to link with an undefined reference to
xe_configfs_debug_type when CONFIG_DRM_XE=3Dm, CONFIG_CONFIGFS_FS=3Dm, and
CONFIG_DRM_XE_DEBUG=3Dy?

When CONFIG_CONFIGFS_FS=3Dm, xe_configfs.o is built into xe.o and
xe_config_make_device_group() references xe_configfs_debug_type, but the
ifeq ($(CONFIG_CONFIGFS_FS),y) check skips building xe_configfs_debug.o.
Checking ifdef CONFIG_CONFIGFS_FS instead would include xe_configfs_debug.o
for both y and m.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130225655.4021=
59-10-stuart.summers@intel.com?part=3D8
