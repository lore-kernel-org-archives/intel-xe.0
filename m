Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC13606A332
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l78pJXeP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB65610E05F;
	Mon, 21 Dec 2026 09:57:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A5D410E05F
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 09:57:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 403A944864;
 Mon, 21 Dec 2026 09:57:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10B9F1F000D9;
 Mon, 21 Dec 2026 09:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797847046;
 bh=e8h93twuxW+xNVhR+EtCHF+p8Ki76DvWuRREVpfSA+o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=l78pJXePnGQi5lqbzX+zNQjYNhePw7mKowrK26THXEgJ7TSuyhA0tOQbH9RlJJHxK
 f09m8ZwlwF2U5kLkgjbwGCQwWKM0Oz1am8PV4YJSRuLXbn8BvL1x7GUZTV6+ia2dPI
 bykHGKofcOpvKnz7aMc4C8mq+zCT8wO/NCjyE3eY7sGjZZ+bJkRHYICuc/xMXjMhWA
 uOcbsTOvEEe41xVi/tdF+iReSiamHVKWzLxLh1yrTNi6XPruRvVRDLh8yf0DeZ9Uy0
 V1N+2HibrrA5xkOfrKkxmLxY5iZvgUXVehhsPjLWgTE9iKMW9W4KlTSjysSTWnrv3M
 yu+0A+Ydjx3Zw==
Message-ID: <sashiko-outbox-281388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/xe: Print device UID and IFWI version at probe
To: "Riana Tauro" <riana.tauro@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221094440.3418509-9-riana.tauro@intel.com>
References: <20261221094440.3418509-6-riana.tauro@intel.com>
 <20261221094440.3418509-9-riana.tauro@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:57:25 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/xe: premature MMIO reads in probe_uid_fw_info() before
  pcode ready
- [Medium] drm/xe: get_ifwi_ver() reads OOBMSM GFSP telemetry before FW
  ready
- [Low] drm/xe: get_ifwi_ver() bypasses xe_vsec PMT GUID discovery
- [Low] drm/xe: probe_uid_fw_info() logs admin-only device_uid to dmesg
--

commit 65b0a911e80a328f1380be2018e9362a71e198de
Author: Riana Tauro <riana.tauro@intel.com>

drm/xe: Print device UID and IFWI version at probe

This commit reads the IFWI firmware code and data versions from the OOBMSM
GFSP telemetry window during early probe, moves the device UID read to early
probe, and logs the device UID, firmware version, and module source version
via xe_info().

> diff --git a/drivers/gpu/drm/xe/regs/xe_regs.h b/drivers/gpu/drm/xe/regs/=
xe_regs.h
> index 437485b5a0af9..652e1c1239a80 100644
> --- a/drivers/gpu/drm/xe/regs/xe_regs.h
> +++ b/drivers/gpu/drm/xe/regs/xe_regs.h
> @@ -66,4 +66,7 @@
> =20
>  #define PVC_RP_STATE_CAP			XE_REG(0x281014)
> =20
> +#define IFWI_FW_CODE_VER			XE_REG(0x361614)
> +#define IFWI_FW_DATA_VER			XE_REG(0x36161c)
> +
>  #endif

[Severity: Low]
Should these IFWI version reads go through xe_pmt_read_sample() in xe_vsec.c
instead of hardcoding raw PMT telemetry window offsets here?

Commit c95118647619 ("drm/xe/vsec: Remove xe_pmt_read()") consolidated
internal PMT reads behind GUID-based lookup and kept XE_PMT_CRI_GFSP for
GFSP samples such as IFWI versions.

Hardcoding 0x361614 and 0x36161c and duplicating the remapper switch in
get_ifwi_ver() bypasses GUID verification, so a future PMT revision would
silently read wrong data.  It also couples has_fw_ver to Crescent Island
offsets and splits the CRI index macros across regs/xe_pmt.h and xe_vsec.c.

> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index d693ff447d523..e3a0cfd7ce74e 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c

[ ... ]

> @@ -714,6 +716,45 @@ static int xe_device_vram_alloc(struct xe_device *xe)
>  	return 0;
>  }
> =20
> +static void get_ifwi_ver(struct xe_device *xe)
> +{
> +	struct xe_mmio *mmio =3D xe_root_tile_mmio(xe);
> +
> +	xe_assert(xe, xe->info.has_soc_remapper_telem);
> +
> +	xe->soc_remapper.set_telem_region(xe, CRI_IDX_TELEM_OOBMSM);
> +	xe->fw_code_ver =3D xe_mmio_read64_2x32(mmio, IFWI_FW_CODE_VER);
> +	xe->fw_data_ver =3D xe_mmio_read32(mmio, IFWI_FW_DATA_VER);
> +	xe->soc_remapper.set_telem_region(xe, CRI_IDX_TELEM_DISCOVERY);
> +}

[Severity: Medium]
Can get_ifwi_ver() read invalid or zero IFWI versions because OOBMSM
firmware is not ready yet during early probe?

On Crescent Island, OOBMSM firmware (oCode) is loaded via late binding
after xe_sysctrl_init() in xe_device_probe().  As added in 3b4cc31db440
("drm/xe/vsec: Support late bind fw information"), xe_vsec_init() and
wait_for_fw() wait for xe_sysctrl_is_oobmsm_fw_ready() first.

In boot survivability mode, Crescent Island only exposes PUNIT crashlog
and not OOBMSM telemetry, per 9d92bbc2a3fe ("drm/xe/vsec: Support
survivability mode for CRI").  Reading this window in early probe can
permanently cache invalid values in xe->fw_code_ver and xe->fw_data_ver.

> +static void probe_uid_fw_info(struct xe_device *xe)
> +{
> +	char buf[128];
> +	int len =3D 0;
> +
> +	if (xe->info.has_device_uid) {
> +		xe->device_uid =3D xe_mmio_read64_2x32(xe_root_tile_mmio(xe), CRI_DEVI=
CE_UID);
> +		len +=3D scnprintf(buf + len, sizeof(buf) - len, "device_uid=3D%016llx=
 ",
> +				 xe->device_uid);
> +	}
> +
> +	if (xe->info.has_fw_ver) {
> +		get_ifwi_ver(xe);
> +		len +=3D scnprintf(buf + len, sizeof(buf) - len, "fw_ver=3D%016llx-%08=
x ",
> +				 xe->fw_code_ver, xe->fw_data_ver);
> +	}
> +
> +#ifdef MODULE
> +	if (THIS_MODULE->srcversion)
> +		len +=3D scnprintf(buf + len, sizeof(buf) - len, "driver_ver=3D%s ",
> +				 THIS_MODULE->srcversion);
> +#endif
> +
> +	if (len)
> +		xe_info(xe, "%s\n", buf);
> +}

[Severity: Low]
Does logging device_uid via xe_info() bypass the admin-only access
restriction on this identifier?

In drivers/gpu/drm/xe/xe_device_sysfs.c, device_uid uses
DEVICE_ATTR_ADMIN_RO(device_uid) (mode 0400), and
Documentation/ABI/testing/sysfs-driver-intel-xe-gpu documents it as
accessible only to users with administrative privileges.

Printing it at info level exposes the unique hardware ID to unprivileged
local users on systems with default kernel.dmesg_restrict=3D0.  Consider
omitting device_uid from the info log or logging it with xe_dbg().

[ ... ]

> @@ -746,6 +787,8 @@ int xe_device_probe_early(struct xe_device *xe)
>  	if (err)
>  		return err;
> =20
> +	probe_uid_fw_info(xe);
> +
>  	/*
>  	 * Check for pcode uncore_init status to confirm if the SoC
>  	 * initialization is complete. Until done, any MMIO or lmem access from

[Severity: Medium]
Can probe_uid_fw_info() perform MMIO accesses before SoC initialization
unblocks MMIO?

As the comment immediately below notes, xe_pcode_probe_early() polls for
pcode uncore_init completion (for up to 3 minutes in xe_pcode_ready()),
and MMIO accesses are blocked until that completes.  Previously
xe_uid_probe() ran in xe_device_probe() after xe_pcode_probe_early().

Calling probe_uid_fw_info() beforehand performs a read-modify-write on
SG_REMAP_INDEX1 and reads CRI_DEVICE_UID and the IFWI registers while
MMIO may still be blocked, permanently caching invalid values in
xe->device_uid (served by device_uid_show() and CPER) and fw_*_ver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221094440.3418=
509-6-riana.tauro@intel.com?part=3D3
