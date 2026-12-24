Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D90606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 05:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+gRTZt8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FBA110E459;
	Thu, 24 Dec 2026 05:00:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AD6310E3C3;
 Thu, 24 Dec 2026 05:00:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C96F243CFA;
 Thu, 24 Dec 2026 05:00:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921D91F000D9;
 Thu, 24 Dec 2026 05:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798088414;
 bh=elqHbsFoK2lDLoIGQKC8FHnnXB+wCUbF8Qb/frDe1fA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=E+gRTZt86MIfEZiNymzyTb2r+1qC/Hd+SbSDFHYzUTtfOLJf50qxu+9i+8To9HApc
 KtAxtYhhKfUqt6UJwAMkglK0klU4v7ELbZ3k2WJGJatW75v06Ut/+tnY2rNmd23pqe
 hj1VEA/zFA0xbdL6UqmFyDI12XE7hPnsaExu7u5PaFUnWI0oXIW8yBydopgxpPlJsS
 G7LZnJ/P7P4BJ3hBUytbqNBlfazRFdcRvTGBOr25VyfnqCeiEUKAdV9aBnFHWz9z13
 44vMD4sfEkRtIIAMOdAnJ35Ze4ybQ2Lhkdu5otztSCzQdPddjrMC6K+Fg14K1x2pc2
 ITILMrD7z/vtg==
Message-ID: <sashiko-outbox-286887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/i915/dp: Retry reading the EDID of a connected sink
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261224044913.3058476-1-suraj.kandpal@intel.com>
References: <20261223063751.2047775-1-suraj.kandpal@intel.com>
 <20261224044913.3058476-1-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 05:00:14 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/dp: intel_dp_get_edid() retries corrupt EDIDs on
  routine I2C DEFERs
- [Medium] drm/i915/dp: intel_dp_get_edid() sleeps 300+ ms under global
  KMS locks
- [Medium] drm/i915/dp: intel_dp_get_edid() accesses aux I2C counters
  without hw_mutex
--

commit 1ba2f7dd56a9a0efb0e12331c94a66d79f9bbec7
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Retry reading the EDID of a connected sink

This patch retries EDID reads in intel_dp_get_edid() up to four times,
100 ms apart, when DPCD detection indicates a connected sink and the
failed read recorded I2C NACKs or DEFERs.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index bc7d86d83cc91..2f763e08a1f64 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -6383,7 +6389,28 @@ intel_dp_get_edid(struct intel_dp *intel_dp)
>  		return drm_edid_dup(fixed_edid);
>  	}
> =20
> -	return drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
> +	while (true) {
> +		/* Count the NACKs and DEFERs of the last read only */
> +		if (retry) {
> +			intel_dp->aux.i2c_nack_count =3D 0;
> +			intel_dp->aux.i2c_defer_count =3D 0;
> +		}

[Severity: Medium]
Can these accesses to intel_dp->aux.i2c_nack_count and i2c_defer_count
race with concurrent I2C transfers on aux->ddc?

drm_dp_aux_register() exposes aux->ddc as a /dev/i2c-* adapter, and
drm_dp_i2c_xfer() serializes transfers with aux->hw_mutex rather than
mode_config.connection_mutex.  intel_dp_get_edid() resets and reads these
plain unsigned counters without holding aux->hw_mutex:

CPU0                              CPU1
intel_dp_get_edid()
  aux.i2c_nack_count =3D 0
  drm_edid_read_ddc()
                                  i2c_transfer()  (/dev/i2c-*)
                                    lock(&aux->hw_mutex)
                                    drm_dp_i2c_do_msg()
                                      aux->i2c_nack_count++  <-- data race
                                    unlock(&aux->hw_mutex)
  if (... && !aux.i2c_nack_count)  <-- sees CPU1's NACK, sleeps 100 ms

Besides the data race on the counters, an unrelated /dev/i2c-* NACK or
DEFER (for example from ddcutil) can make intel_dp_get_edid() misattribute
the failure and sleep up to 300 ms under global KMS locks.

> +
> +		drm_edid =3D drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
> +
> +		/*
> +		 * Only a sink that NACKed or deferred the read may answer later.
> +		 * A corrupt EDID, a disconnect or a forced off connector won't get
> +		 * any better.
> +		 */
> +		if (drm_edid || !--tries ||
> +		    (!intel_dp->aux.i2c_nack_count && !intel_dp->aux.i2c_defer_count))
> +			return drm_edid;

[Severity: Medium]
Will checking aux.i2c_defer_count still retry corrupt EDIDs and mid-read
disconnects?

In drm_dp_i2c_do_msg(), aux->i2c_defer_count is incremented on every
DP_AUX_I2C_REPLY_DEFER and never cleared when the transfer completes with
DP_AUX_I2C_REPLY_ACK.  Because DP AUX is much faster than DDC I2C,
DP_AUX_I2C_REPLY_DEFER is routine flow control during a 128-byte EDID
read.

When a connected sink returns a corrupt or all-zero EDID,
_drm_do_get_edid() sets connector->edid_corrupt, logs the bad EDID, and
returns NULL while i2c_defer_count is still non-zero.  intel_dp_get_edid()
then repeats drm_edid_read_ddc() four times, amplifying reads up to 16
full block transfers, adding 300 ms of sleep, and quadrupling
bad_edid_counter and null_edid_counter.

Similarly, if the cable disconnects mid-read after an earlier chunk saw a
DEFER or NACK, intel_dp_aux_xfer() aborts with -ENXIO but the stale counts
still trigger an extra 100 ms sleep and retry.  Checking
connector->base.edid_corrupt and whether the port is still connected, or
distinguishing failed I2C transfers from completed ones, would avoid these
retries.

> +
> +		drm_dbg_kms(display->drm, "[CONNECTOR:%d:%s] EDID read failed, retryin=
g\n",
> +			    connector->base.base.id, connector->base.name);
> +		msleep(INTEL_DP_EDID_READ_RETRY_MS);
> +	}

[Severity: Medium]
Is it safe to sleep up to 300 ms synchronously here while global KMS locks
are held?

intel_dp_detect() holds mode_config.connection_mutex, and callers such as
i915_hotplug_work_func() and drm_mode_getconnector() also hold
mode_config.mutex.  Sleeping across retries stalls concurrent atomic
commits touching connector state on unrelated healthy displays via
drm_atomic_get_connector_state(), and blocks hotplug handling and probing
for all other connectors.

For a sink that persistently replies DP_AUX_I2C_REPLY_DEFER, each
drm_edid_read_ddc() attempt itself takes roughly 77-120 ms, pushing a
single intel_dp_detect() call to ~610-780 ms.  On Type-C ports,
intel_ddi_hotplug() can also schedule up to five INTEL_HOTPLUG_RETRY runs,
multiplying the stall.

Could this retry asynchronously like INTEL_HOTPLUG_RETRY in
intel_ddi_hotplug(), releasing the KMS locks between attempts?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224044913.3058=
476-1-suraj.kandpal@intel.com?part=3D1
