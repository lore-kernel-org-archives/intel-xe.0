Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A0E606A336
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2h0wmJ9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B39B10FB88;
	Tue, 22 Dec 2026 17:10:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BD8A10FB91;
 Tue, 22 Dec 2026 17:10:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E511D44EC8;
 Tue, 22 Dec 2026 17:10:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B09FF1F000DC;
 Tue, 22 Dec 2026 17:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797959431;
 bh=4ZOIRsp+3xvCTKFJ+Qhv5GO1wr0o/kv+eBM7JRAfCBA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=b2h0wmJ9qZgIrRKgmqjm+g1zl/uBL7EDqVHLTLxtgvP14e1jBgTBW5fC8hflRUlfs
 aKdecCf6u65IfeNilPMA/5pHR968r6KGh0ZqIO6leuOtr6dVPHivjQwjJ4XKESq32V
 zvhgJ2wv/JcjcgjS9HfDGZhKoYHtQ/fK/lHsVtB5lz1/8iMRgsTxrfhn3U9hQVxHtp
 DdVYs+/iLL3m5/PYleLbrTKQ8orqY85z283x0y42cWN8ppXuX0WI841e056HpWXh17
 NQiCAsnbgQIUMBd3onzE/z4hqVwKLwwn1piGE6k6XnySmntzockKExQinzoW8xUQQc
 bOeMK+uk5jbZw==
Message-ID: <sashiko-outbox-284688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/pps: Don't use a tiny BIOS power up delay
 before the panel type is known
To: "Eriksen Xie" <xiaolu.xie@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222165646.1990539-1-xiaolu.xie@intel.com>
References: <20261222165646.1990539-1-xiaolu.xie@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:10:31 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/pps: pps.initializing cleared too late in
  intel_pps_init_late()
--

commit 02fc791d3037dc1d78986cd51de9b31c37b35a18
Author: Eriksen Xie <xiaolu.xie@intel.com>

drm/i915/pps: Don't use a tiny BIOS power up delay before the panel type is=
 known

This commit clamps the eDP power up delay to at least the spec limit in
pps_init_delays() while pps.initializing is set and VBT delays are
unavailable.

> diff --git a/drivers/gpu/drm/i915/display/intel_pps.c b/drivers/gpu/drm/i=
915/display/intel_pps.c
> index cb240b7d4acf3..37456924e5ffb 100644
> --- a/drivers/gpu/drm/i915/display/intel_pps.c
> +++ b/drivers/gpu/drm/i915/display/intel_pps.c
> @@ -1583,6 +1583,19 @@ static void pps_init_delays(struct intel_dp *intel=
_dp)
>  	assign_final(power_cycle);
>  #undef assign_final
> =20
> +	/*
> +	 * The panel specific VBT delays are not available until the panel
> +	 * type is known, which can require reading the EDID, i.e. powering
> +	 * up the panel. The delays read out from the PPS registers are only
> +	 * good for a panel the firmware has powered up itself, some firmware
> +	 * programs a tiny power up delay. If the panel is off and we have to
> +	 * power it up for the first AUX access, don't wait less than the spec
> +	 * limit. intel_pps_init_late() recalculates the delays once the panel
> +	 * type is known.
> +	 */
> +	if (intel_dp->pps.initializing && !pps_delays_valid(&vbt))
> +		final->power_up =3D max(final->power_up, spec.power_up);

[Severity: Medium]
Does checking intel_dp->pps.initializing here actually prevent the
spec.power_up clamp from applying during intel_pps_init_late()?

intel_pps_init_late() clears intel_dp->pps.initializing only after
recalculating the delays, and later callers return early once
pps_delays_valid(final) is true:

drivers/gpu/drm/i915/display/intel_pps.c:intel_pps_init_late() {
	...
		memset(&intel_dp->pps.pps_delays, 0, sizeof(intel_dp->pps.pps_delays));
		pps_init_delays(intel_dp);
		pps_init_registers(intel_dp, false);

		intel_dp->pps.initializing =3D false;
	...
}

On systems where VBT eDP PPS delays remain absent after
intel_bios_init_panel_late() (for example, when BDB_EDP is missing) and
firmware programmed a shorter delay, intel_pps_init_late() clamps
final->power_up to the 210 ms spec limit again and writes it to PP_ON.

That permanently inflates panel_power_up_delay and the hardware PP_ON
delay in steady state, adding blocking latency under display->pps.mutex
on every VDD-on and panel power-on.

Clearing intel_dp->pps.initializing before pps_init_delays() in
intel_pps_init_late() would restrict the clamp to initial probe as
intended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222165646.1990=
539-1-xiaolu.xie@intel.com?part=3D1
