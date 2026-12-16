Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2046D606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 16:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGkFMQGo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D51EA10EE1D;
	Wed, 16 Dec 2026 16:52:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 938B810EE1D
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 16:52:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8DEBA62DB2;
 Wed, 16 Dec 2026 16:52:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 323361F01562;
 Wed, 16 Dec 2026 16:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797439972;
 bh=5jYoPB92wFrBZjjJYH6p9k4BAVBc6TIFyUuQcBXZc5Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TGkFMQGoJuJI19byOxQJhHdXklaJGmH1eRd32V09Go3cdDhZ2ndt6pEYMdUpRla6t
 dF05z8N4nX4AqhoxCKmbmUKPniKbjernQi2i9mcj0aUzvE0zLX/QFlGTXoKNqNVwq3
 5WFrPysIB1laPAIq0SQvosFSgl/AiQ9ca61fZgdUImHEVMmT9pT8gYyBl6oL7XcGIV
 UIZkRXXGIdU6sWN2kL8tn6G4rXk7ZGvSpmNH/ZhYsHOgjDkmUviObeuY8aHRJBmFj6
 dARMMq9QI3G7K2/DXeOLXrxTkHakG4rfLV1mBtP1HEas5/4wo0U3ZEsZoUNTeCE6gz
 8w1pY3S6CV8kg==
Message-ID: <sashiko-outbox-273537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/vsec: Do not wait again for an ocode firmware
 that failed to load
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216164348.1120500-2-rodrigo.vivi@intel.com>
References: <20261216164348.1120500-2-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:52:51 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/vsec: wait_for_fw() fails to check or set ocode_failed
  in retry loop
- [Low] drm/xe/vsec: commit message inaccurately claims hwmon blocks in
  wait_for_fw()
--

commit 14c96e70b9d9ade54923af3cc6eac3bcd18781ba
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe/vsec: Do not wait again for an ocode firmware that failed to load

This commit records when the CRI late-bind probe worker times out waiting
for the ocode firmware, so subsequent wait_for_fw() calls check firmware
readiness once instead of sleeping for another 20 seconds.

> On CRI, the late-bind probe worker waits up to 20 seconds for the ocode
> firmware, and gives up if it is not ready by then. But every PMT read
> waits up to 20 seconds again in wait_for_fw(), so with the ocode
> firmware missing, each read blocks for 20 seconds, even long after the
> probe gave up. hwmon does it with hwmon_lock held.

[Severity: Low]
Is the statement about hwmon holding hwmon_lock in wait_for_fw() accurate?

In xe_hwmon.c, both xe_pmt_telem_read() callers (xe_hwmon_energy_get() and
xe_hwmon_get_pwm_from_pmt()) are restricted to XE_BATTLEMAGE, where
wait_for_fw() returns true immediately.  On XE_CRESCENTISLAND, hwmon does
not use PMT reads, so it never blocks in wait_for_fw().

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 33a5237cf5b42..6f34a05f832d6 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c

[ ... ]

> @@ -344,6 +346,13 @@ static bool wait_for_fw(struct xe_device *xe)
>  	if (xe->info.platform !=3D XE_CRESCENTISLAND || xe->pmt.survivability_m=
ode)
>  		return true;
> =20
> +	if (READ_ONCE(xe->pmt.ocode_failed)) {
> +		if (!xe_sysctrl_is_oobmsm_fw_ready(xe))
> +			return false;
> +		WRITE_ONCE(xe->pmt.ocode_failed, false);
> +		return true;
> +	}
> +
>  	while (retries--) {
>  		if (xe_sysctrl_is_oobmsm_fw_ready(xe))
>  			return true;

[Severity: Medium]
Can wait_for_fw() still fall back to repeated 20-second stalls when ocode
fails to reload after resume, FLR, or D3cold?

xe->pmt.ocode_failed is only set in cri_late_bind_probe_work(), which runs
once during initial probe.  On system resume, FLR, or D3cold runtime
resume, xe_late_bind_pm_resume() reloads ocode without re-queuing that
worker.

If that reload fails, wait_for_fw() times out after 20 seconds without
setting ocode_failed, so every subsequent PMT read stalls for 20 seconds
again (up to 120 seconds in dgfx_pkg_residencies_show()).

Also, a caller that enters wait_for_fw() while cri_late_bind_probe_work()
is still retrying will not see ocode_failed become true inside the
while (retries--) loop, so it keeps sleeping for up to another 20 seconds.

Setting WRITE_ONCE(xe->pmt.ocode_failed, true) on timeout and re-checking
READ_ONCE(xe->pmt.ocode_failed) inside the retry loop would cover both
cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216164348.1120=
500-2-rodrigo.vivi@intel.com?part=3D1
