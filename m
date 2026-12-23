Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3B6606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 06:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq22Pfyw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 192ED10EA0B;
	Wed, 23 Dec 2026 06:50:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5423A10E72B;
 Wed, 23 Dec 2026 06:50:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 734FA6129B;
 Wed, 23 Dec 2026 06:50:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D8641F000D9;
 Wed, 23 Dec 2026 06:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798008640;
 bh=LtSbmeAufHP3L1hfpbL+BxJMiK/QtBG2Jpwy37jsMJQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Nq22PfywGUQVzV8S2ynfp53fBESMoBqsBvADD4Ns44t+U400BojA6GIZEXGJmADB2
 X2vKmxnDmY9AwoGOw8AZyq4NbX3Nks5R5DhQyYA+7va5YoEC5lVpO4K7QCiqC1ZbJB
 InJQng30RlW0KGWQ5H0Gzody2flwDWmttZ7sTVZz3hwM32e+F3usyU1gyBVsJlk/m3
 JlXuq28U3E1/1kXh4YRPRLLq4Oq3Bzs4E3lihMVrZOOTpe02EqigEQeD6OV5Sd8ZEE
 aCfxPLjZynOakeLeY2T/dPQkPCEGlY9WmKOUASj/fqLTgypTiVvGjzWsD5QWYOngEk
 79r76q8J/0NVg==
Message-ID: <sashiko-outbox-285668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261223063751.2047775-1-suraj.kandpal@intel.com>
References: <20261223063751.2047775-1-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 06:50:39 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/dp: intel_dp_get_edid() blindly retries on all NULL
  EDID reads
- [Medium] drm/i915/dp: intel_dp_get_edid() sleeps 300 ms holding global
  KMS locks
- [Medium] drm/i915/dp: intel_dp_get_edid() fails to reset I2C
  NACK/DEFER counts
--

commit fc150c5fb95f13f9db329849e82c805de753ff6f
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Retry reading the EDID of a connected sink

This commit retries failed DDC EDID reads up to four times, 100 ms apart,
when DPCD reports a connected sink during connector detection.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index bc7d86d83cc91..2e7e8dd5de2fe 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
[ ... ]
> @@ -6383,7 +6389,15 @@ intel_dp_get_edid(struct intel_dp *intel_dp)
>  		return drm_edid_dup(fixed_edid);
>  	}
> =20
> -	return drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
> +	while (true) {
> +		drm_edid =3D drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
> +		if (drm_edid || !--tries)
> +			return drm_edid;

[Severity: Medium]
Can this loop retry NULL returns from drm_edid_read_ddc() that cannot
succeed?

When a DP sink is attached to a DRM_FORCE_OFF connector,
intel_hotplug_detect_connector() still invokes intel_dp_detect(), and
drm_edid_read_ddc() returns NULL immediately without touching DDC.  This
loop then logs spurious retry messages and sleeps 300 ms.

For corrupt or all-zero EDIDs, _drm_do_get_edid() already retries corrupt
blocks four times and fails fast on EDID_BLOCK_ZERO, so retrying here
quadruples those reads, null_edid_counter/bad_edid_counter increments, and
bad-EDID dumps.

If the cable is unplugged mid-loop, intel_dp_aux_xfer() returns -ENXIO,
which drm_edid_read_ddc() turns into NULL, sleeping 300 ms on a disconnected
port.  On AUX timeouts, inner retries in drm_do_probe_ddc_edid() and
intel_dp_aux_xfer() push the total stall to around 700 ms per detect call.

> +		drm_dbg_kms(display->drm, "[CONNECTOR:%d:%s] EDID read failed, retryin=
g\n",
> +			    connector->base.base.id, connector->base.name);
> +		msleep(INTEL_DP_EDID_READ_RETRY_MS);
> +	}

[Severity: Medium]
Is it safe to call uninterruptible msleep() for up to 300 ms here while
holding drm_mode_config.connection_mutex and drm_mode_config.mutex?

intel_dp_detect() holds connection_mutex, and callers such as
i915_hotplug_work_func() also hold mode_config.mutex.  Sleeping here stalls
atomic commits on unrelated displays in drm_atomic_get_connector_state() and
blocks hotplug handling for all other connectors.

On Type-C ports, intel_ddi_hotplug() retries unchanged hotplug state up to
five times, amplifying this to 1.8+ seconds of global KMS lock stalls.
Reusing the asynchronous INTEL_HOTPLUG_RETRY mechanism would avoid holding
KMS locks across retries.

[ ... ]

> @@ -6736,7 +6750,8 @@ intel_dp_detect(struct drm_connector *_connector,
>  	intel_dp->aux.i2c_nack_count =3D 0;
>  	intel_dp->aux.i2c_defer_count =3D 0;
> =20
> -	intel_dp_set_edid(intel_dp);
> +	/* only retry if the DPCD says there is a sink */
> +	intel_dp_set_edid(intel_dp, status =3D=3D connector_status_connected);

[Severity: Medium]
Should intel_dp->aux.i2c_nack_count and i2c_defer_count be reset before each
retry attempt in intel_dp_get_edid()?

drm_dp_i2c_do_msg() monotonically increments both counters.  If earlier
failed attempts accumulate more than 6 I2C DEFERs before a retry succeeds,
intel_dp_autotest_edid() sees i2c_defer_count > 6 and falsely forces
INTEL_DP_RESOLUTION_FAILSAFE instead of writing DP_TEST_EDID_CHECKSUM.

When all retries fail during DP CTS 4.2.2.4 or 4.2.2.5, the counters also
accumulate up to four times the single-attempt NACK and DEFER counts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223063751.2047=
775-1-suraj.kandpal@intel.com?part=3D1
