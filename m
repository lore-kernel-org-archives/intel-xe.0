Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B40606A334
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsLyiIzG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78C4110E352;
	Mon, 21 Dec 2026 09:53:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 121C810E352
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 09:53:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C464644209;
 Mon, 21 Dec 2026 09:53:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94FA71F000D9;
 Mon, 21 Dec 2026 09:53:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797846793;
 bh=OhsUq7GeRtOTqL3dNeL4uBpuxZJ0WZAZLYkOx4HWCD4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VsLyiIzGu53xrL+USTzutwUZi4k+JZZq3xE1iWCgkqQ26nGTBvK1HNL1Zk3NkWr0M
 5cw1Sv528TaMnB9JBI9sXoJNxyYBMW/P2RH90PnhBLJJj+ZrFVI0jqGUTeImQKI5Jv
 OqTOjVzIzfsX+v9iFSix7p2Ki6RGWeV0ln5bNk3rlDg3FSrk0HPywmj7tNyz9nX5pu
 WJDMr7HFEn+wX1CHINEb3vJhVeuTvCi0EMUOszwpOrlRZoHWVurChUhC+2Dj6b8K8r
 5Sj28miO2FsyBon7/RsNWHd7/i3qwvxJupPsuPxnx+TeOZTrMMzli2OgsAPqa2zdeo
 ML+hRldckAL3w==
Message-ID: <sashiko-outbox-281381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/xe/cper: Add fw_id to Intel CPER header
To: "Riana Tauro" <riana.tauro@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221094440.3418509-10-riana.tauro@intel.com>
References: <20261221094440.3418509-6-riana.tauro@intel.com>
 <20261221094440.3418509-10-riana.tauro@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:53:13 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/cper: cper_init_intel_hdr() marks unread fw_id valid
  on early probe
--

commit 9484d2e46de5104346d548d5deebad433fb624e1
Author: Riana Tauro <riana.tauro@intel.com>

drm/xe/cper: Add fw_id to Intel CPER header

This commit adds a fw_id field to struct xe_cper_intel_hdr and populates
it with the IFWI code and data versions in cper_init_intel_hdr() when
xe->info.has_fw_ver is set.

> diff --git a/drivers/gpu/drm/xe/xe_cper.c b/drivers/gpu/drm/xe/xe_cper.c
> index 3dcbceb04c469..4ed3ce8441d51 100644
> --- a/drivers/gpu/drm/xe/xe_cper.c
> +++ b/drivers/gpu/drm/xe/xe_cper.c
> @@ -133,6 +133,12 @@ static void cper_init_intel_hdr(struct xe_device *xe=
, const union xe_cper_error_
>  		ihdr->validation_bits |=3D XE_CPER_VALID_DRV_VERSION;
>  	}
>  #endif
> +
> +	if (xe->info.has_fw_ver) {
> +		snprintf(ihdr->fw_id, sizeof(ihdr->fw_id), "%016llx-%08x",
> +			 xe->fw_code_ver, xe->fw_data_ver);
> +		ihdr->validation_bits |=3D XE_CPER_VALID_FW_ID;
> +	}
>  }

[Severity: Medium]
Can this mark ihdr->fw_id as valid before the firmware versions have been
read from hardware?

xe_info_init_early() sets xe->info.has_fw_ver from the platform descriptor,
while probe_uid_fw_info() only calls get_ifwi_ver() to populate
xe->fw_code_ver and xe->fw_data_ver later in xe_device_probe_early().

If an early probe step fails first, such as in xe_mmio_probe_early(),
xe_log_err_fatal() emits a CPER record with XE_CPER_VALID_FW_ID set and an
all-zero fw_id (0000000000000000-00000000).  On an SR-IOV VF failing before
vf_update_device_info(), this also marks fw_id valid on a VF.

Tracking whether get_ifwi_ver() has populated the versions before setting
XE_CPER_VALID_FW_ID would avoid emitting an unread fw_id.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221094440.3418=
509-6-riana.tauro@intel.com?part=3D4
