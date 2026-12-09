Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363CB606A334
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 09:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlqtCWea
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0253E1120B8;
	Wed,  9 Dec 2026 09:59:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 401B51120B8
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 09:59:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 68653613AA;
 Wed,  9 Dec 2026 09:59:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2001F0092B;
 Wed,  9 Dec 2026 09:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796810380;
 bh=Spx4d2vUKTZ+iEphtffWgc57eo3rM7P4gFmhDrcRjzY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=AlqtCWeaAHhWv/mQgFVU2C1KrJVly4qfpOVRkBKKEGLnuwBHNBb74QjEL0NSP5TxZ
 xSo8OCVzbnkiAoSSeN5zuGmKSX3RMICYQrPm1oXBkjbHMrTZt5eVx6C/zvxzLM9A6+
 JIEpX4wjGhxeo8tsZYHptNJGASJWsfHn0pNenRzeraHYzAgId4evt0wTYr6pCOe8mF
 bkkioEjHRYfxXxHD28lwUof6WGc9Y9Y5MhANNIjDsNHA5OTmsKfwQeCMlg7XOt6ksM
 Q6tfR8ePyRDRaKI72cvTjCTHWUYyKbjjcmiDEkH1jB4NoLlvsGl5G3qgLZS/qHKp8d
 UKf/H6ePtknOQ==
Message-ID: <sashiko-outbox-258450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] [CI] drm/i915/dmc: Test Xe3LPD_3002 DMC v2.33
To: "Dibin Moolakadan Subrahmanian" <dibin.moolakadan.subrahmanian@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209095308.1361504-1-dibin.moolakadan.subrahmanian@intel.com>
References: <20261209095308.1361504-1-dibin.moolakadan.subrahmanian@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:59:39 +0000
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
- [High] drm/i915/dmc: hardcoded Xe3LPD 30.02 DMC path breaks firmware
  loading
--

commit 3a84182b3295b4e33fb03240ac102157828b1ca1
Author: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.=
com>

drm/i915/dmc: Test Xe3LPD_3002 DMC v2.33

This commit changes XE3LPD_3002_DMC_PATH from the unversioned
DMC_PATH(xe3lpd_3002) macro to the hardcoded path
"i915/xe3lpd_3002_dmc_ver2_33.bin" for CI testing.

> diff --git a/drivers/gpu/drm/i915/display/intel_dmc.c b/drivers/gpu/drm/i=
915/display/intel_dmc.c
> index 4f07201fc334c..a36b8b1ce7db8 100644
> --- a/drivers/gpu/drm/i915/display/intel_dmc.c
> +++ b/drivers/gpu/drm/i915/display/intel_dmc.c
> @@ -129,7 +129,7 @@ static bool dmc_firmware_param_disabled(struct intel_=
display *display)
>  #define XE3P_LPD_DMC_PATH		DMC_PATH(xe3p_lpd)
>  MODULE_FIRMWARE(XE3P_LPD_DMC_PATH);
> =20
> -#define XE3LPD_3002_DMC_PATH		DMC_PATH(xe3lpd_3002)
> +#define XE3LPD_3002_DMC_PATH		"i915/xe3lpd_3002_dmc_ver2_33.bin"
>  MODULE_FIRMWARE(XE3LPD_3002_DMC_PATH);

[Severity: High]
Does hardcoding a versioned filename in XE3LPD_3002_DMC_PATH break DMC
firmware loading on standard Xe3_LPD 30.02 systems?

On systems with the unversioned i915/xe3lpd_3002_dmc.bin blob,
request_firmware() in dmc_load_work_fn() fails with -ENOENT and
dmc_fallback_path() returns NULL.  dmc_load_work_fn() then returns early
without releasing the runtime PM wakeref, disabling DC states.

This change also updates MODULE_FIRMWARE() metadata to the versioned
filename, breaking initramfs packaging for the standard unversioned blob.

For testing a specific firmware binary in CI, the existing
dmc_firmware_path module parameter overrides dmc->fw_path in
intel_dmc_init() without modifying the default path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209095308.1361=
504-1-dibin.moolakadan.subrahmanian@intel.com?part=3D1
