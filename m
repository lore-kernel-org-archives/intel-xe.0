Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EA3606A335
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 06:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffipkvgV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67C8A10FECD;
	Wed,  9 Dec 2026 06:40:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CF5510FDBE;
 Wed,  9 Dec 2026 06:40:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2C47A43C51;
 Wed,  9 Dec 2026 06:40:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62E51F00936;
 Wed,  9 Dec 2026 06:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796798406;
 bh=SNn7+TkerEMwIwQfLLXu2nSaI+qKT7ADr6Gn4fY5cj8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ffipkvgV1H2m4lOai+9rVEFG2cZ3pLixSl/vVCFeXyoNSqfO+AemfQKSX2kvXdvlG
 dvaE8FFJOYrJL91AK1Hpyt8zD/enGFBaKJWmaBj3diL/85i+M+T5lyrJ5utBnBpMkV
 ozFkaaCqYcw5DMrMQrjQDjLVXLatAjDw5hxCp4Ga4DQ/X31IV6rQyMHZVxLE8TDfsu
 aatUDCF5M4Y3pQvHEy3VvyEFqT1f4fDsO2q2NBfDRSl/RoGBmWsKgRjUt1lxzNHVe7
 5T5EY0JqGKs8g2nVIHquKCG1t3aAteyhy9NG8UcMjIHAm96qVFtWK8r/xB4yv7WFjS
 e95hvsaTRz0Xw==
Message-ID: <sashiko-outbox-258146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/17] drm/i915/pipelock: Equalize the guardband
 across a pipelock group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209061353.3253273-15-suraj.kandpal@intel.com>
References: <20261209061353.3253273-1-suraj.kandpal@intel.com>
 <20261209061353.3253273-15-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:40:05 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915: unlocked tc->mode read in pipelock_tbt() during
  atomic check
--

commit d26484b3f52786e14d16bfe23d42feab15329e45
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Equalize the guardband across a pipelock group

This commit drops the VRR guardband equality check from
intel_pipelock_compatible() and raises each tile's guardband to the
group maximum in intel_pipelock_compute_config().

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index 6059f1dfa46c2..7ddb8686b7e8d 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> @@ -163,8 +163,34 @@ bool intel_pipelock_enabled(const struct intel_crtc_=
state *crtc_state)
>  	return HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
>  }
> =20
> -void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state)
> +static int pipelock_group_guardband(struct intel_atomic_state *state, u1=
6 transcoder_mask)
>  {
> +	const struct intel_crtc_state *crtc_state;
> +	struct intel_crtc *crtc;
> +	int guardband =3D 0;
> +
> +	for_each_new_intel_crtc_in_state(state, crtc, crtc_state) {
> +		if (crtc_state->hw.enable &&
> +		    transcoder_mask & BIT(crtc_state->cpu_transcoder))
> +			guardband =3D max_t(int, guardband, crtc_state->vrr.guardband);
> +	}
> +
> +	return guardband;
> +}
> +
> +void intel_pipelock_compute_config(struct intel_atomic_state *state,
> +				   struct intel_crtc_state *crtc_state,
> +				   u16 transcoder_mask)
> +{
> +	int guardband;
> +
> +	if (!transcoder_mask)
> +		return;
> +
> +	guardband =3D pipelock_group_guardband(state, transcoder_mask);
> +	if (guardband !=3D crtc_state->vrr.guardband)
> +		intel_vrr_set_guardband(crtc_state, guardband);

[Severity: Medium]
Can pipelock_tbt() race on tc->mode when intel_ddi_compute_config_late()
builds transcoder_mask for each CRTC?

Introduced in commit "drm/i915/pipelock: Compute pipelock groups for DP
tiled displays", pipelock_tbt() reads tc->mode via
intel_tc_port_in_tbt_alt_mode() without holding tc->lock or a TC link
reference.  During atomic check, a disabled Type-C port has
tc->link_refcount =3D=3D 0 because intel_tc_port_get_link() is only called
later in intel_ddi_pre_enable_dp().

Meanwhile, intel_tc_port_disconnect_phy_work() runs on a workqueue 1000 ms
after intel_tc_port_unlock() when tc->link_refcount is zero and updates
tc->mode under tc->lock without taking DRM modeset locks:

CPU0                                 kworker
intel_modeset_pipe_config_late()
  /* CRTC 0 */
  intel_ddi_compute_config_late()
    intel_pipelock_compatible()
      pipelock_tbt()
        read tc->mode (TBT_ALT)
    intel_pipelock_compute_config()
      intel_vrr_set_guardband(...)
                                     intel_tc_port_disconnect_phy_work()
                                       mutex_lock(&tc->lock)
                                       intel_tc_port_update_mode(...)
                                         tc->mode =3D TC_PORT_DISCONNECTED
                                       mutex_unlock(&tc->lock)
  /* CRTC 1 */
  intel_ddi_compute_config_late()
    intel_pipelock_compatible()
      pipelock_tbt()
        read tc->mode                <-- mismatch, asymmetric group

When this happens between CRTC iterations, one tile sets
sync_secondaries_mask and raises vrr.guardband to the group maximum, while
its peer leaves sync_primary_transcoder as INVALID_TRANSCODER and keeps
its original guardband, breaking transcoder ordering and state
verification.

Even without a concurrent race, once intel_tc_port_disconnect_phy_work()
sets tc->mode to TC_PORT_DISCONNECTED on an idle TBT-alt port,
pipelock_tbt() returns false and can falsely treat it as compatible with a
DP-alt or native port.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209061353.3253=
273-1-suraj.kandpal@intel.com?part=3D14
