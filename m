Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13274606A682
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 07:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvJYgp7v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACE7810E8FC;
	Tue, 29 Dec 2026 07:47:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35F5B10E457;
 Tue, 29 Dec 2026 07:47:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7805A609F8;
 Tue, 29 Dec 2026 07:47:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 154F81F000DA;
 Tue, 29 Dec 2026 07:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798530451;
 bh=1SBEk5b2QRy7MhU4O1uSirXdreXsDrI6HxQnPqPy+M8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dvJYgp7vk9ZwhziUDWwSCHRnFfPKPSQLz/NWmu6GRm+p7DAwVl97OvSJqg0k+ZXQM
 o7UMYCfiVsXLfoTT3dW1vs5+I4GH5yIuLXprfQsoy9GCPufVuHRh3E9Ptuj8KP9Vi/
 1Rw/0RQVg1TfCnnkR7C8zwkScea/6k3vWRQ1unvRvyEUBQT1sLIPxJIvdybF36H+8v
 6UDBJKMmgJF8Wp39Bw/Uw/tz1UIZtzMW72V0VI3UXh2bIKHkylkMi3owJ4K7dVrBYP
 hRVn0VDEE28p/ezd0SOMEXo2I5DKbIoasRFNqA20BVwh1FPsVJo/8BoL/9CtVcrsFR
 ckuVLgRjUCS1w==
Message-ID: <sashiko-outbox-291259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/i915/dp: Retry reading the EDID of a connected sink
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261229073307.9959-1-suraj.kandpal@intel.com>
References: <20261223063751.2047775-1-suraj.kandpal@intel.com>
 <20261229073307.9959-1-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 07:47:30 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/dp: intel_dp_get_edid() accesses aux I2C counters
  without hw_mutex
--

commit 82569e87846fb9b3886e39c343d26326b2f5480f
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Retry reading the EDID of a connected sink

This patch retries reading the EDID up to three times, 100 ms apart, when a
connected DP sink fails the read with I2C NACKs.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index bc7d86d83cc91..9e1f48cb47b08 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -6383,7 +6393,27 @@ intel_dp_get_edid(struct intel_dp *intel_dp)
>  		return drm_edid_dup(fixed_edid);
>  	}
> =20
> -	return drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
> +	/*
> +	 * FIXME: Workaround for sinks that NACK EDID reads for a while, even
> +	 * though DPCD reads already work. Drop it once the cause is understood
> +	 * and handled properly.
> +	 */
> +	while (true) {
> +		if (retry) {
> +			intel_dp->aux.i2c_nack_count =3D 0;
> +			intel_dp->aux.i2c_defer_count =3D 0;
> +		}
> +
> +		drm_edid =3D drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
> +		if (drm_edid || !--tries || !intel_dp->aux.i2c_nack_count ||
> +		    time_after(jiffies, retry_until) ||
> +		    !intel_digital_port_connected(encoder))
> +			return drm_edid;
> +
> +		drm_dbg_kms(display->drm, "[CONNECTOR:%d:%s] EDID read failed, retryin=
g\n",
> +			    connector->base.base.id, connector->base.name);
> +		msleep(INTEL_DP_EDID_READ_RETRY_MS);
> +	}
>  }

[Severity: Medium]
Can these unlocked accesses to intel_dp->aux.i2c_nack_count and
i2c_defer_count race with concurrent I2C transfers on aux.ddc?

drm_dp_aux_register() exposes aux.ddc to /dev/i2c-* userspace traffic (such
as ddcutil) while intel_dp_detect() runs.  i2c_transfer() serializes
drm_dp_i2c_do_msg() with aux->hw_mutex only, whereas intel_dp_get_edid()
holds the DRM modeset locks without aux->hw_mutex.

CPU0                              CPU1
intel_dp_detect()                 /dev/i2c-* -> i2c_transfer()
  intel_dp_get_edid()               lock(&aux->hw_mutex)
    aux.i2c_nack_count =3D 0          drm_dp_i2c_do_msg()
                                      aux->i2c_nack_count++  <-- data race
                                    unlock(&aux->hw_mutex)
    drm_edid_read_ddc() -> NULL
    if (... !aux.i2c_nack_count)
    msleep(100)

With no common lock on these plain unsigned counters, a concurrent increment
can overwrite the reset or be lost.  An unrelated /dev/i2c-* NACK during a
non-NACK EDID failure can also make intel_dp_get_edid() sleep up to ~300 ms
while holding mode_config.connection_mutex and mode_config.mutex.

Separately, i915_digport_work_func() -> intel_dp_autotest_edid() reads both
counters without holding any locks while intel_dp_get_edid() zeroes them.

Acquiring intel_dp->aux.hw_mutex around the counter resets and read, or
making the counters atomic, would eliminate the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229073307.9959=
-1-suraj.kandpal@intel.com?part=3D1
