Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13609606A336
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXMg574v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C33FF10E084;
	Mon, 21 Dec 2026 10:02:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88A8510E084
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 10:01:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A380F601F0;
 Mon, 21 Dec 2026 10:01:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 459E61F000DD;
 Mon, 21 Dec 2026 10:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797847318;
 bh=knv6gnGXnv8cnrkUlMCBmL0N7fxknlcz86aplbtPyTE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iXMg574vD5X/ak43hZ0JpOGaCv6TW6mGVHEKHNehcs/QoBtv/2nxJjAGY6KIGakqI
 cMBR/TbPUbVQiB7qkWnwx9kE6uf4+SW29Aqm6hrFjX9+VUobs71dfiNPITrLP/H8Ve
 QvY6L10lDUZCEAE+/eDLz2vb2JMgPWm7U8pOmZtYUJH4ARkT5Jwh7nwY5S1oI8r0NF
 AkXvlFUyiaxCDBvC6vOGjY1kyRj1U3LFQtGpIqXJNilQMiwC5/GgiXOvtFHLkCcHEU
 GmfOwSJNJevpuRgs8QsuO+/uZyptIiGlrl4+8s4OZnGEFA2HlUX4/e0EQEjZ6UvAMU
 ESspYJI9YZOlw==
Message-ID: <sashiko-outbox-281400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] drm/xe/hwmon: Expose memory voltage
To: "Karthik Poosa" <karthik.poosa@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221095252.2775507-3-karthik.poosa@intel.com>
References: <20261221095252.2775507-1-karthik.poosa@intel.com>
 <20261221095252.2775507-3-karthik.poosa@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 10:01:57 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe/hwmon: uncached PMT reads in xe_hwmon_in_is_visible()
  race input/label
- [Medium] drm/xe/hwmon: xe_hwmon_in_is_visible() stalls PCI probe up to
  80s via PMT
- [Low] drm/xe/hwmon: VCCDRQ/VCCDRQX sysfs ABI typo mismatches PMT
  VCCDDRQ/VCCDDRQX
--

commit ac9e4fb7a1d3699265b5ce908495ddb11f7c7fa6
Author: Karthik Poosa <karthik.poosa@intel.com>

drm/xe/hwmon: Expose memory voltage

This commit exposes Crescent Island memory voltages read from PMT telemetry
as hwmon in2_input and in3_input attributes along with their labels.

> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index cba1e4e22b3ab..0b54a23c39cc4 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c

[ ... ]

> @@ -2049,6 +2056,28 @@ static void xe_hwmon_get_voltage(struct xe_hwmon *=
hwmon, int channel, long *valu
>  	*value =3D DIV_ROUND_CLOSEST(REG_FIELD_GET(VOLTAGE_MASK, reg_val) * 250=
0, SF_VOLTAGE);
>  }
> =20
> +/* Memory voltages from PMT VRAM state in U1.8 format. */
> +static int xe_hwmon_get_mem_voltage(struct xe_hwmon *hwmon, int channel,=
 long *value)
> +{
> +	u64 pmt_val;
> +	int ret;
> +
> +	if (IS_SRIOV_VF(hwmon->xe) || hwmon->xe->info.platform !=3D XE_CRESCENT=
ISLAND)
> +		return -EOPNOTSUPP;
> +
> +	ret =3D xe_pmt_read_sample(hwmon->xe, channel =3D=3D IN_MEM_VCCDRQX ? X=
E_PMT_VOLTAGE_VCCDDRQX :
> +				 XE_PMT_VOLTAGE_VCCDDRQ, &pmt_val);
> +	if (ret) {
> +		xe_dbg(hwmon->xe, "mem voltage read from PMT failed: %d\n", ret);
> +		return ret;
> +	}
> +
> +	if (value)
> +		*value =3D DIV_ROUND_CLOSEST(pmt_val * SF_VOLTAGE, 1 << 8);
> +
> +	return 0;
> +}
> +

[Severity: Low]
Should IN_MEM_VCCDRQX and IN_MEM_VCCDRQ have a double D to match
XE_PMT_VOLTAGE_VCCDDRQX and XE_PMT_VOLTAGE_VCCDDRQ?

The single-D spelling also propagates to the in2_label and in3_label sysfs
strings ("mem_vccdrqx", "mem_vccdrq") and the ABI documentation, which will
be hard to change after merge without breaking userspace parsers.

[ ... ]

> @@ -2478,6 +2507,8 @@ xe_hwmon_in_is_visible(struct xe_hwmon *hwmon, u32 =
attr, int channel)
>  	switch (attr) {
>  	case hwmon_in_input:
>  	case hwmon_in_label:
> +		if (channel >=3D IN_MEM_VCCDRQX && channel <=3D IN_MEM_VCCDRQ)
> +			return !xe_hwmon_get_mem_voltage(hwmon, channel, NULL) ? 0444 : 0;
>  		return xe_reg_is_valid(xe_hwmon_get_reg(hwmon, REG_GT_PERF_STATUS,
>  				       channel)) ? 0444 : 0;
>  	default:

[Severity: Medium]
Can uncached PMT reads in xe_hwmon_in_is_visible() create in2_label or
in3_label without its paired in2_input or in3_input attribute?

hwmon_device_register_with_info() checks hwmon_in_input and hwmon_in_label
separately.  Each check calls xe_pmt_read_sample() -> wait_for_fw(), which
polls asynchronous OOBMSM late-bind firmware readiness:

xe_hwmon_register()               xe_late_bind_work()
  xe_hwmon_in_is_visible(input)
    wait_for_fw() -> timeout
    returns 0 (no in2_input)
                                  OOBMSM fw becomes ready
  xe_hwmon_in_is_visible(label)
    wait_for_fw() -> ready
    returns 0444                  <-- orphaned in2_label without in2_input

A signal interrupting wait_for_fw() during the second check produces the
reverse mismatch.  Caching per-channel availability once before
registration, as xe_hwmon_init_temp_info() does in hwmon->temp.available[],
would keep the paired attributes consistent.

[Severity: Medium]
Does probing PMT directly in xe_hwmon_in_is_visible() stall PCI probe for
up to 80 seconds per GPU when OOBMSM late-bind firmware is unavailable?

xe_device_probe() calls xe_hwmon_register() right after xe_vsec_init(),
which deliberately defers CRI PMT setup to cri_late_bind_probe_work when
OOBMSM firmware is not yet ready.  Because hwmon_info[] exposes both input
and label for IN_MEM_VCCDRQX and IN_MEM_VCCDRQ, hwmon registration calls
xe_hwmon_in_is_visible() four times.

Each call enters xe_pmt_get_telem_guid() -> wait_for_fw(), which sleeps up
to 20 seconds (200 x 100 ms) without caching the timeout.  On systems where
late-bind firmware is missing or disabled, this adds up to 80 seconds of
synchronous blocking per GPU during module probe, risking udev or systemd
timeouts on multi-GPU servers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221095252.2775=
507-1-karthik.poosa@intel.com?part=3D2
