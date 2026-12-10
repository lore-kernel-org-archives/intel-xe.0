Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD63606A338
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 07:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKvqHwZL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6E2E10E15C;
	Thu, 10 Dec 2026 07:35:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B08A10E15C
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 07:35:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D128640F11;
 Thu, 10 Dec 2026 07:35:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29801F00A07;
 Thu, 10 Dec 2026 07:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796888137;
 bh=kHmb16NmaNKEb/d0ZFWHUdSEFcjWbV3DlgEqoyqdFvg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NKvqHwZLlwGRCYsy0nIgKyL1hjFQ6sUP6xS5Pesi3yR2q0X8pZUdYBiIuC98b5+yB
 JRuQQjiUp/BocOkN3QGTNRLNweMjAgVjdkSadnYJitGrfGAVIF/nNzEa/RXCM5tz0C
 QhwaCOs5lWke6GejZ3boq0ZGMDR3t5B9w1FIgVY0P2gtvWdssCeVI5ZabRm4LGVyu9
 WrwojV5tumJr5sK/Vr9PjjesK0Lo/5JwgGlVHN3C9VI1WXKJUa52KTN4BVfkARH58F
 Dh5aJTSGtw5Y3qSSutdWFjYQywk0c/cZ6T4+OSpK1OW9AMhioyUbhu7DV0c5G+JbqF
 zIq0DsoktAzSw==
Message-ID: <sashiko-outbox-260412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/hwmon: Enable fan support for CRI
To: "Karthik Poosa" <karthik.poosa@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210071917.1714588-1-karthik.poosa@intel.com>
References: <20261210071917.1714588-1-karthik.poosa@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:35:37 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe/hwmon: hwmon_lock held across 20s wait_for_fw() on CRI
  pwm read
- [Medium] drm/xe/hwmon: commit message contradicts diff on SKU and fan
  count checks
- [Medium] drm/xe/hwmon: fan-control paths ungated on fanless CRI SKUs
--

commit 85208785b66816e1b171028dcf14461f8c8c267e
Author: Karthik Poosa <karthik.poosa@intel.com>

drm/xe/hwmon: Enable fan support for CRI

This commit enables fan and fan control support for Crescent Island (CRI)
by setting has_fan and has_fan_control on cri_desc, adding the CRI fan 3
speed register, and routing CRI PWM reads through PMT.

> Replace the explicit workstation SKU device ID check with a fan count
> check, as only workstation SKUs are expected to report a fan count.

[Severity: Medium]
Does this sentence match the diff?  No workstation SKU device ID check is
removed and no fan count check is added or changed by this patch
(xe_hwmon_get_fan_enable_mask() already queried FSC_READ_NUM_FANS before
this commit, and cri_desc sets has_fan and has_fan_control
unconditionally).

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 5416eba404a6a..e1e150a66c34b 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c

[ ... ]

> @@ -2631,7 +2632,8 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmo=
n *hwmon, int channel, long *
> =20
>  	lockdep_assert_held(&hwmon->hwmon_lock);
> =20
> -	if (hwmon->xe->info.platform !=3D XE_BATTLEMAGE)
> +	if (!(hwmon->xe->info.platform =3D=3D XE_BATTLEMAGE ||
> +	      hwmon->xe->info.platform =3D=3D XE_CRESCENTISLAND))
>  		return -EOPNOTSUPP;
> =20
>  	ret =3D xe_vsec_get_guid(hwmon->xe, &guid);

[ ... ]

> @@ -2682,6 +2684,7 @@ xe_hwmon_pwm_read(struct xe_hwmon *hwmon, u32 attr,=
 int channel, long *val)
>  	case hwmon_pwm_input:
>  		switch (hwmon->xe->info.platform) {
>  		case XE_BATTLEMAGE:
> +		case XE_CRESCENTISLAND:
>  			if (fi->pwm_enable_mode =3D=3D XE_FAN_PWM_UNINITIALIZED)
>  				ret =3D -ENODATA;
>  			else

[Severity: High]
Can reading pwm[1-3] on CRI hold hwmon->hwmon_lock for up to 20 seconds?

Unlike Battlemage, xe_pmt_telem_read() -> wait_for_fw() on
XE_CRESCENTISLAND sleeps in msleep() for up to 20 seconds waiting for
xe_sysctrl_is_oobmsm_fw_ready(), which happens while XE_LB_FW_OCODE is
loading after resume or whenever that firmware failed to load.  Because
pwm[1-3] is world-readable, an unprivileged user can stall all other hwmon
accesses and block xe_hwmon_suspend() during system suspend or D3cold
transitions.

In addition, when wait_for_fw() times out or is interrupted,
xe_pmt_telem_read() returns -ENODATA, which xe_hwmon_pwm_read() misreports
as fan control mode not established.  Since xe_hwmon_get_pwm_from_pmt()
touches no hwmon_lock-protected fields, hwmon->hwmon_lock can be dropped
after checking fi->pwm_enable_mode and before calling into PMT.

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 9622d7e5ff1c5..d6b575861ec3d 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -492,6 +492,8 @@ static const struct xe_device_desc cri_desc =3D {
>  	.has_device_uid =3D true,
>  	.has_driver_cper =3D true,
>  	.has_drm_ras =3D true,
> +	.has_fan =3D true,
> +	.has_fan_control =3D true,
>  	.has_flat_ccs =3D false,
>  	.has_gsc_nvm =3D 1,
>  	.has_i2c =3D true,

[Severity: Medium]
Should fan-control paths check hwmon->fan_enable_mask instead of relying
only on has_fan_control for fanless CRI SKUs?

Unconditionally enabling has_fan_control on cri_desc causes
xe_device_sysfs_init() to expose tjmax_fan_control_enable on fanless
non-workstation CRI SKUs where FSC_READ_NUM_FANS reports zero fans.  It
also makes xe_hwmon_get_preregistration_info() call
xe_hwmon_read_fan_control_info() and log a spurious "Fan control tables
are not available" warning on every boot.

xe_hwmon_register() and xe_hwmon_suspend()/xe_hwmon_resume() likewise
check only has_fan_control, so fanless SKUs run 1 Hz fan_post_lb_work
polling even though __xe_late_bind_fw_init() skips loading fan-control
firmware when num_fans is 0, and issue FSC_READ_TJMAX_FAN_CONTROL_MODE
mailbox commands on every suspend, D3cold, and FLR transition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210071917.1714=
588-1-karthik.poosa@intel.com?part=3D1
