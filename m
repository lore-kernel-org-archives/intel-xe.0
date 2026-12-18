Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D94606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 18:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PoEJ1xVh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B62210EE02;
	Fri, 18 Dec 2026 18:12:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B371D10EE02
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 18:12:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BA53E61B7D;
 Fri, 18 Dec 2026 18:12:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF721F000DB;
 Fri, 18 Dec 2026 18:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797617552;
 bh=M3OBofhz5VsJ/eHVUfVMXEHbd4bx/GY/l4lnpsTACkg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PoEJ1xVhEDw+Al69z1Qr7uOlYLKqzzSRSaVKfJrUvm7UqmdcwU/4nXBLiCdRFTg4K
 ognCGjeFwIKbPhIL1tVsPJFwPqWWRxkiUxw7FhBXLkYD056jo6p6CeCmZuhPjeMOzN
 IccMQsJuZyZkcvEKWGN+QfCnFd2ZlynKPQVv79NV/Pm4bKiWhlalLU9IlUPCXCHJDu
 f21sm9SlVLNKOaKR+kIFa0ZlLJWstL5P+YI7ruqWa0v34F2NdcGWSC4NzOmyows2cB
 LC1F0QeZyP6ALUVhXgh4aQPs9V5UvM81e5KGQpYRPQKg7iMeIgk//ebW0c82DOFyVH
 6RIM/vv0+UhHA==
Message-ID: <sashiko-outbox-278355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] drm/xe/hwmon: Enable fan support for CRI
To: "Karthik Poosa" <karthik.poosa@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261218180151.1933346-2-karthik.poosa@intel.com>
References: <20261218180151.1933346-1-karthik.poosa@intel.com>
 <20261218180151.1933346-2-karthik.poosa@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:12:31 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: PCODE MMIO read in xe_info_init() breaks KUnit fake
  device init
- [Medium] drm/xe/hwmon: unprivileged CRI pwm reads can hold hwmon_lock
  20s and flood logs
--

commit b34be84dcb9c25346c14b3b073f66f7fb5e4e304
Author: Karthik Poosa <karthik.poosa@intel.com>

drm/xe/hwmon: Enable fan support for CRI

This commit enables fan monitoring and conditional fan control support
for Crescent Island (CRI), adding the CRI fan 3 speed register offset
and PMT fan PWM sample definitions.

> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 30b2cbe9ec7a8..5d408bf7200bc 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c

[ ... ]

> @@ -2636,7 +2637,8 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmo=
n *hwmon, int channel, long *
> =20
>  	lockdep_assert_held(&hwmon->hwmon_lock);
> =20
> -	if (hwmon->xe->info.platform !=3D XE_BATTLEMAGE)
> +	if (hwmon->xe->info.platform !=3D XE_BATTLEMAGE &&
> +	    hwmon->xe->info.platform !=3D XE_CRESCENTISLAND)
>  		return -EOPNOTSUPP;
> =20
>  	switch (channel) {
> @@ -2681,6 +2683,7 @@ xe_hwmon_pwm_read(struct xe_hwmon *hwmon, u32 attr,=
 int channel, long *val)
>  	case hwmon_pwm_input:
>  		switch (hwmon->xe->info.platform) {
>  		case XE_BATTLEMAGE:
> +		case XE_CRESCENTISLAND:
>  			if (fi->pwm_enable_mode =3D=3D XE_FAN_PWM_UNINITIALIZED)
>  				ret =3D -ENODATA;
>  			else

[Severity: Medium]
Can unprivileged reads of pwm[1-3] on CRI hold hwmon->hwmon_lock and a
runtime PM reference for up to 20 seconds and flood dmesg?

pwm[1-3] is world-readable (0644), and xe_hwmon_pwm_read() holds
hwmon->hwmon_lock (with runtime PM active from xe_hwmon_read()) across
xe_hwmon_get_pwm_from_pmt() -> xe_pmt_read_sample() -> wait_for_fw().

When OOBMSM late-binding firmware is absent or not yet ready on CRI,
wait_for_fw() sleeps in 100ms msleep() iterations for up to 20 seconds.
Because xe_hwmon_suspend() also takes hwmon->hwmon_lock, repeated reads
can starve hwmon accesses and stall system suspend or FLR.

Each timed-out or signal-interrupted read also emits three unratelimited
log lines in wait_for_fw(), xe_hwmon_get_pwm_from_pmt(), and
xe_hwmon_pwm_read().

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 74295da1537de..195022eefb35a 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c

[ ... ]

> @@ -1047,6 +1051,25 @@ static int xe_probe_info(struct xe_device *xe,
>  	return 0;
>  }
> =20
> +static bool xe_has_fan_control(struct xe_device *xe)
> +{
> +	u32 num_fans =3D 0;
> +	int ret;
> +
> +	if (!xe->desc->has_fan_control)
> +		return false;
> +
> +	if (xe->info.platform !=3D XE_CRESCENTISLAND)
> +		return true;
> +
> +	ret =3D xe_pcode_read(xe_device_get_root_tile(xe),
> +			    PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0), &num_fans,
> +			    NULL);
> +	if (ret)
> +		return false;
> +	return hweight32(num_fans) ? true : false;
> +}
> +
>  /*
>   * Initialize device info content that does require knowledge about
>   * graphics / media IP version.
> @@ -1154,6 +1177,8 @@ static int xe_info_init(struct xe_device *xe,
>  	for_each_gt(gt, xe, id)
>  		xe->info.gt_count++;
> =20
> +	xe->info.has_fan_control =3D xe_has_fan_control(xe);
> +
>  	return 0;
>  }

[Severity: Medium]
Does calling xe_pcode_read() from xe_info_init() cause a NULL pointer
dereference during KUnit fake device initialization?

xe_pci_fake_device_init() calls xe_info_init() without running
xe_mmio_probe_early(), leaving root_tile->mmio.tile NULL.  On CRI,
xe_has_fan_control() calls xe_pcode_read() -> xe_mmio_read32() ->
mmio_available(), which unconditionally dereferences mmio->tile->xe.

Probing FSC_READ_NUM_FANS in xe_probe_info() (recording it in
struct xe_probed_info) or later in xe_device_probe() would preserve the
hardware-free contract of xe_info_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218180151.1933=
346-1-karthik.poosa@intel.com?part=3D1
