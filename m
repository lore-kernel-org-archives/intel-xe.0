Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97A1606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 05:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXCbTykZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D6F910E929;
	Tue,  8 Dec 2026 05:10:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BCEF10E9B0
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 05:10:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 56C5D41A0E;
 Tue,  8 Dec 2026 05:10:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2922C1F00936;
 Tue,  8 Dec 2026 05:10:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796706638;
 bh=C6F/7TnL7pD2rbyNY4JGZvUF37UeT37b1ddLcMdb76I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UXCbTykZIEFS73b85NvzAyvtTTi3uCqIdWm7IqxzOj9pP8QgaRLEqFL9KLQngDDdn
 Ke8CLgl35OTZKQQNPedRzyIoUtur1sczY8ImBu9jdbcZKen/JlxcNI64xCijL93C/Y
 Iw5jLdA2dUBc2Fmp1Rn4j9b9qxxCo1gzzmQiwDuwUWXwe+mHpql+HnaYfv1+whQIWP
 zwe/YNohDet0XfbOHchETKOUa9Ckh3QTIWveSGTpzUSLT58DpUaH/SNXCaJngS053K
 i/Op/wMPd3MP2BlzaXfkfnp8KGhmU3uc5jchGDLnmqIbK4PYP8xsj+/fYcX9uBD4KW
 3e+KzwVLznpmQ==
Message-ID: <sashiko-outbox-255783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] [CI] drm/i915/dmc: Test Xe3LPD DMC v2.38
To: "Dibin Moolakadan Subrahmanian" <dibin.moolakadan.subrahmanian@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208050112.1279964-1-dibin.moolakadan.subrahmanian@intel.com>
References: <20261208050112.1279964-1-dibin.moolakadan.subrahmanian@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:10:37 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/i915/dmc: hardcoded CI firmware path breaks Xe3LPD DMC
  loading and PM
--

commit d53878508d097d246c1f6ac75e0ddbf819438c1c
Author: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.=
com>

drm/i915/dmc: Test Xe3LPD DMC v2.38

This commit replaces the unversioned Xe3LPD DMC firmware path with a
hardcoded versioned filename for CI testing.

> diff --git a/drivers/gpu/drm/i915/display/intel_dmc.c b/drivers/gpu/drm/i=
915/display/intel_dmc.c
> index 4f07201fc334c..829bdafa85782 100644
> --- a/drivers/gpu/drm/i915/display/intel_dmc.c
> +++ b/drivers/gpu/drm/i915/display/intel_dmc.c
> @@ -132,7 +132,7 @@ MODULE_FIRMWARE(XE3P_LPD_DMC_PATH);
>  #define XE3LPD_3002_DMC_PATH		DMC_PATH(xe3lpd_3002)
>  MODULE_FIRMWARE(XE3LPD_3002_DMC_PATH);
> =20
> -#define XE3LPD_DMC_PATH			DMC_PATH(xe3lpd)
> +#define XE3LPD_DMC_PATH			"i915/xe3lpd_dmc_ver2_38.bin"
>  MODULE_FIRMWARE(XE3LPD_DMC_PATH);
> =20
>  #define XE2LPD_DMC_PATH			DMC_PATH(xe2lpd)

[Severity: High]
Does hardcoding XE3LPD_DMC_PATH to a versioned CI filename break default DMC
loading and runtime PM on Xe3LPD systems?

Systems shipping the standard unversioned i915/xe3lpd_dmc.bin fail
request_firmware() in dmc_load_work_fn() with -ENOENT.  Because
dmc_fallback_path() returns NULL for Xe3LPD, it returns early without
dropping the POWER_DOMAIN_INIT wakeref, disabling display runtime PM.

This also changes MODULE_FIRMWARE() metadata for both i915 and xe, breaking
initramfs firmware packaging.  The commit is marked as not to be merged;
for CI testing, the dmc_firmware_path module parameter already allows
overriding the firmware path without modifying driver source.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208050112.1279=
964-1-dibin.moolakadan.subrahmanian@intel.com?part=3D1
