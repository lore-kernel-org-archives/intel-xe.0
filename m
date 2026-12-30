Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69B7606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 08:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIg/YgiK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACCBA10E2AA;
	Wed, 30 Dec 2026 08:07:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CA2210E14E
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 08:07:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 18D0360CBE;
 Wed, 30 Dec 2026 08:07:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B19811F000DA;
 Wed, 30 Dec 2026 08:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798618042;
 bh=Cn5Bqm1FjrEvshf999HmaIZY8qjFk34JnNpMEGYsCW4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kIg/YgiKQ3QEmCVnz6hLxJ0DaQeZ4D7nEhArDvU7lb8rfe7sF50g5wLkYZU6kPOdv
 q3ABk9Qcb3mix9NvqrIivQV9Gw1u2SfsuNGzGZqrKsrWmF+MpwgxKWMsCMUx7ECeJI
 tf3wwiZqW1uWeu8rQ22sBzqSX7MRgTVN4ZvQ12HK+ROwkqA0Z292EhT4lzTZhVGTIZ
 gxIgcTzquj+XXLG/EkWnV1X0XgRLG0SWEYW8Nbvm29TdPQTrwhB6kuh0XPbFznBMPA
 9a78IPxt1N7UuU5Om7Yf7l9+nEQ5M4mzJuvEb76GgSRNZ3Syg1Xb2Mv6EBpXg/HMT2
 5Q6PsRI2eFOrA==
Message-ID: <sashiko-outbox-292457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] drm/xe/hwmon: Expose memory voltage
To: "Karthik Poosa" <karthik.poosa@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261230080211.1670363-3-karthik.poosa@intel.com>
References: <20261230080211.1670363-1-karthik.poosa@intel.com>
 <20261230080211.1670363-3-karthik.poosa@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 08:07:22 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/hwmon: missing platform check exposes in2/in3 on
  non-CRI GPUs
- [Low] drm/xe/hwmon: commit message voltage names and labels contradict
  diff
--

commit 7b3ed68f0fb0eb7d902631befa6aff7f8fcfa4f3
Author: Karthik Poosa <karthik.poosa@intel.com>

drm/xe/hwmon: Expose memory voltage

This patch adds PMT-backed memory voltage hwmon channels (in2 and in3)
with labels and ABI documentation for Crescent Island.

> Expose memory voltages VCCDRQX, VCCDRQ, read from the PMT telemetry,
> as in2_input to in3_input with labels, mem_vccdrqx and mem_vccdrq.

[Severity: Low]
The code and ABI documentation use VCCDDRQX, VCCDDRQ, mem_vccddrqx, and
mem_vccddrq (with double D), while this paragraph still uses the single-D
spelling.

> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 02e889d69bfcf..b16a0bb7ebe89 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c

[ ... ]

> @@ -2491,6 +2524,8 @@ xe_hwmon_in_is_visible(struct xe_hwmon *hwmon, u32 =
attr, int channel)
>  	switch (attr) {
>  	case hwmon_in_input:
>  	case hwmon_in_label:
> +		if (channel >=3D IN_MEM_VCCDDRQX && channel <=3D IN_MEM_VCCDDRQ)
> +			return 0444;

[Severity: Medium]
Should this check hwmon->xe->info.platform =3D=3D XE_CRESCENTISLAND before
returning 0444?

xe_hwmon_register() runs on all non-VF discrete Xe GPUs, so this exposes
in2 and in3 on DG1, DG2, PVC, and Battlemage too.  Reading in2_input or
in3_input there always fails with -EOPNOTSUPP in
xe_hwmon_get_mem_voltage(), breaking tools like lm-sensors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230080211.1670=
363-1-karthik.poosa@intel.com?part=3D2
