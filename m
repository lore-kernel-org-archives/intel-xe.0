Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61322606A322
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDllaIiK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28D86112906;
	Wed, 16 Dec 2026 13:45:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DC19112909
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:45:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 05A0345190;
 Wed, 16 Dec 2026 13:45:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C882A1F01562;
 Wed, 16 Dec 2026 13:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428736;
 bh=UmmmggKWa+sI4QJFat3vmGRxcuWek2Kxg7qAp2UmRXw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DDllaIiKTSL5F7B2GG17Ynn4+bMSa2TfKB5HGPdZ12e6uoiIeC9MYbxO1eMUxI3+i
 7hi+/gQifevmy/J4cu/839uVmyNme8aCcFYSuXapI8YtWBZKxcRrc066kJ2CqGbsZV
 svQbFVI5KEPOzmi35YCDAak7NKHOHSZRfF5es+C6GNDCTYreNmUzDphiQEbzIc8Na1
 Wys9hOxWSinHzoQuqdDMrcl/ic9XRkmgm56Hm62br6gjNfA//R/ryjqhv0+O5sAyWb
 aAErKq4oGTpxUphwK/M3wFWrRTqYuLDMzAo+UvQx0cpKXHJwY2VG8/ikun2wXJn/7F
 LOowPk3vMDoDw==
Message-ID: <sashiko-outbox-273093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 02/15] drm/xe/vf: Enable VF debug logging only on
 supported GUC versions
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-19-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-19-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:45:36 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: spurious xe_gt_warn() on VF probe when GuC ABI < 1.48.0
--

commit f4d2ea959f4bd8f916652a714cfdc4e548bd7f4f
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/vf: Enable VF debug logging only on supported GUC versions

This commit adds xe_gt_sriov_vf_debug_log_supported() to check whether the
VF's GuC compatibility version is at least 1.48.0, and logs a warning in
xe_guc_init() when it is not.

> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 2201038774138..43076e9c5f89c 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -835,6 +835,10 @@ int xe_guc_init(struct xe_guc *guc)
>  		ret =3D xe_guc_ct_init(&guc->ct);
>  		if (ret)
>  			goto out;
> +
> +		if (!xe_gt_sriov_vf_debug_log_supported(gt))
> +			xe_gt_warn(gt, "VF debug logging is only supported >=3D 1.48.0 compat=
ibility version\n");
> +
>  		return 0;
>  	}

[Severity: Low]
As reported by Ceraolo Spurio, Daniele on RFC [1], should this message be
lowered to debug level or dropped instead of calling xe_gt_warn()?

A VF has no control over the GuC version on the PF, and
vf_minimum_guc_version() supports ABI 1.1/1.2 onward.  All firmwares in
XE_GUC_FIRMWARE_DEFS are 70.83.0 or older (below ABI 1.48.0), so normal VF
probe emits a spurious warning on every GT for an optional debug feature.

Using xe_gt_sriov_dbg() or xe_gt_dbg() avoids polluting dmesg and tripping
CI warning checks on supported hosts.

[1] https://lore.kernel.org/r/afde92be-5599-4461-b3a6-f8a9dd22e545@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D2
