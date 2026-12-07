Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E316606A321
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 09:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYRtUtza
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FA6610E46A;
	Mon,  7 Dec 2026 09:22:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87E4B10E491
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 09:22:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 43B494444F;
 Mon,  7 Dec 2026 09:22:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A291F0093B;
 Mon,  7 Dec 2026 09:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796635325;
 bh=HCb8cDlTcccYJqqhO7DwlsN+tI/37LpLG3k302VH6xo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=oYRtUtza4yolSH5MZWGn+RV4MabN5HoNnLXlNJEMgDKFH5LZsPreyVGWhUijmoGcY
 c3ql6fr7yVQocI2YWBZt4f7VXv1PI4x0XzgYPKEkBO4cc8aykMWtl6A92qRMgdCnJc
 q5UFWfBiil8mjOk5e7c3bO7Gk5uSPtmgb+1XMjCwLQBHaNtmOHmNWXGTGITEgBEo3X
 Jjc+k+Jx6dhXlQJQeNU/cQJ5vCQoerxdmCkDNc3cc0vT9Bw/5ugxKHvLwREkTNosoQ
 wSCr/19FbJ152PjVLpv0jurqy8ZYTVPr27wL4PIopWI0ruXYqCR+OycSNIOTaOsO3P
 MnxyoR2Ro44LA==
Message-ID: <sashiko-outbox-253685@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/hwmon: Add temporary workaround for incorrect
 PWM values from PMT
To: "Karthik Poosa" <karthik.poosa@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261207091139.3980515-1-karthik.poosa@intel.com>
References: <20261207091139.3980515-1-karthik.poosa@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:22:04 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe/hwmon: unversioned pwm /=3D 2 workaround in
  xe_hwmon_get_pwm_from_pmt()
- [Low] drm/xe/hwmon: undocumented pwm /=3D 2, stale doc, and misleading
  xe_dbg()
- [Low] drm/xe/hwmon: missing Fixes trailer for commit 2e62fd3fa53b
--

commit e3c1d1a7855ce7b5a35a6c70dfdc8b788864268d
Author: Karthik Poosa <karthik.poosa@intel.com>

> drm/xe/hwmon: Add temporary workaround for incorrect PWM values from PMT
>
> PWM values reported by PMT are currently twice the actual values.
> Until the issue is fixed in firmware, divide the reported PWM values by 2
> as a temporary workaround.
>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9884

[Severity: Low]
This fixes incorrect Battlemage PWM readings introduced when PMT PWM
support was added.  Should this include:

  Fixes: 2e62fd3fa53b ("drm/xe/hwmon: Expose pwm[1-3]")

> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 5416eba404a6a..94414900f2f63 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -2661,6 +2661,7 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmo=
n *hwmon, int channel, long *
>  		return -EOPNOTSUPP;
>  	}
> =20
> +	pwm /=3D 2;

[Severity: Medium]
Can halving pwm unconditionally for all XE_BATTLEMAGE devices break once
firmware fixes the 2x reporting bug?

Because kernels and GPU firmware are updated independently, fixed firmware
reporting 0..100% will be halved to 0..50%, silently passing the range
check in xe_hwmon_pwm_read() and reporting half speed (at most 128/255).

Reverting this workaround later will then break older firmware with -ERANGE
above 50%.  XE_BATTLEMAGE also covers multiple hardware variants under
INTEL_BMG_IDS that may not all share the firmware bug.

Could this workaround be gated on the firmware version from
xe_get_pcode_version() or the PMT telemetry GUID, or fall back to
xe_hwmon_get_active_table_pwm() when version detection is unavailable?

>  	xe_dbg(hwmon->xe, "fan %d: active pwm from PMT: %u\n", channel, pwm);

[Severity: Low]
Should this log the raw value before dividing, or note that it is already
halved, so debug logs can distinguish affected firmware from fixed
firmware?

Adding a brief comment on pwm /=3D 2 explaining the temporary firmware
workaround, and updating the @val kernel-doc on
xe_hwmon_get_pwm_from_pmt() which still describes it as the raw PMT
percentage, would also keep the code and docs consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207091139.3980=
515-1-karthik.poosa@intel.com?part=3D1
