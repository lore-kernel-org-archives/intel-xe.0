Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A480606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 08:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULoHIK0o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4018710E206;
	Wed, 30 Dec 2026 08:07:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFF4110E14E
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 08:07:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 562DC43212;
 Wed, 30 Dec 2026 08:07:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24EB31F000DB;
 Wed, 30 Dec 2026 08:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798618037;
 bh=k8TA+AsDyDRh+Jac4MRKX+WVbTqV1jk5Du3NC9FHLQE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ULoHIK0o9vFASu26WGEw732/NOUSZxZP5VrgkMdkO5rwdxdMzT0QWf3urXez14v9O
 6yDg+Tspbb5/eTZmFmHZmBBvboBOxXmGJx5PxNAU7Qq2UmSua/ei6ZvCZwTU0U2SD3
 niQtgiKPDQVWfKdLAng4N6QqJ0/el6Fvg+RRvwyClculeQIDTGB23XTlOKpRyDk3V3
 hVftDRptsty/TnBAp1Lf3gQmjOpOtfchvNwWH5xvcloOmqod+ELib3772bYiMS0QtU
 DW3GS8vGs8kh+BLTJcJvZLeGpAn8H8NngD6kkm/T+utOd8jZ1vKflitXLJXnkoY+3T
 JG24/OT/K7XOQ==
Message-ID: <sashiko-outbox-292456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] drm/xe/hwmon: Expose platform VR and composite
 temperature
To: "Karthik Poosa" <karthik.poosa@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261230080211.1670363-2-karthik.poosa@intel.com>
References: <20261230080211.1670363-1-karthik.poosa@intel.com>
 <20261230080211.1670363-2-karthik.poosa@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 08:07:16 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe/hwmon: xe_hwmon_temp_probe() exposes broken temp86-90 on
  non-CRI GPUs
--

commit 594abdc782461643c9c58db5853c86d33e0572df
Author: Karthik Poosa <karthik.poosa@intel.com>

drm/xe/hwmon: Expose platform VR and composite temperature

This commit adds hwmon temperature channels temp86 through temp90 to expose
platform voltage regulator (VR 0-3) and composite temperatures read from
PMT telemetry on CRI.

> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 30b2cbe9ec7a8..02e889d69bfcf 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c

[ ... ]

> @@ -2024,6 +2096,8 @@ static bool xe_hwmon_temp_probe(struct xe_hwmon *hw=
mon, int channel)
>  		return hwmon->temp.count && !get_mc_temp(hwmon, NULL);
>  	case CHANNEL_PCIE:
>  		return hwmon->temp.count && !get_pcie_temp(hwmon, NULL);
> +	case CHANNEL_VR_0...CHANNEL_COMPOSITE:
> +		return true;
>  	default:
>  		return false;
>  	}

[Severity: High]
Does returning true unconditionally here expose temp86 through temp90 on
non-CRI discrete GPUs such as DG2 and BMG?

xe_hwmon_init_temp_info() caches xe_hwmon_temp_probe() into
hwmon->temp.available[] and xe_hwmon_temp_is_visible() checks only that
flag, so those five channels will appear in sysfs on every discrete Xe
GPU.  Every read of temp86_input through temp90_input on non-CRI platforms
then fails with -EOPNOTSUPP in get_pmt_temp().

Returning hwmon->xe->info.platform =3D=3D XE_CRESCENTISLAND would restrict
visibility to CRI without probing PMT during PCI probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230080211.1670=
363-1-karthik.poosa@intel.com?part=3D1
