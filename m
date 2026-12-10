Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84DC606A329
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 04:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgzSzE2t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A69810FB89;
	Thu, 10 Dec 2026 04:29:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53CD710FA35;
 Thu, 10 Dec 2026 04:29:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 12E6A4536E;
 Thu, 10 Dec 2026 04:29:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE1541F00936;
 Thu, 10 Dec 2026 04:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796876953;
 bh=XbioHRDgg1LX3LvGUjR4rG6UKyon1es3SAE+OIBjVZg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mgzSzE2tIugzBd2muDMHh8jBHL5Q2lv1yQUHeOy7gnEeWhZsbZfQ9T5PEgpI+PFD5
 3sbM2i5zZqat2Y9xM88No+DFg4E0sUMRLRa9zS7uQR1mvU1iZ8BGBBg5iGNQHjOD25
 1bzcdbjHyd65g6uwiCYraLc3wwwEl9sOT6AKDrd/caR2aKgf7yEuzV2y2PifVfwYqv
 bWt9Qmk6XAHe0IRQVUbzbqya3a6y+xd2QMiKv646HpEB7SgIL1kqK8ZlXt4G4LWe4w
 ogipyv47NRlxFEpUnkVtfblcx6Q/o4sbBO5SAeHsj2Zs41eXGGWLlXZyeXVFsPxfxQ
 SWWtNqr//WmFg==
Message-ID: <sashiko-outbox-260180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 15/17] drm/i915/dp: Apply link training fallback to
 the whole tile group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210040711.3662842-16-suraj.kandpal@intel.com>
References: <20261210040711.3662842-1-suraj.kandpal@intel.com>
 <20261210040711.3662842-16-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:29:12 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/dp: unsynchronized link.caps race in
  intel_dp_tile_group_fallback()
- [Medium] drm/i915/dp: verbatim max_link_limits copy across
  heterogeneous ports
--

commit e2f3e9f4937c44d2d99e549f974266036a6ef406
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Apply link training fallback to the whole tile group

This commit propagates link training fallback max link limits to all
tiles in the same sync group that are part of the atomic commit, and
queues modeset retries for peers whose active link configuration exceeds
the new limits once both enable passes finish.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/driv=
ers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a69..cb14998800a27 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -1984,6 +1984,103 @@ int intel_dp_get_link_train_fallback_values(struc=
t intel_dp *intel_dp,

[ ... ]

> +	/*
> +	 * TODO: The failing tile's limits are copied as they are, since all
> +	 * the tiles of a monitor advertise the same link caps. Once sync groups
> +	 * span links with different caps, take each tile's own caps into
> +	 * account: pick the lowest limits in fallback order, cap the rate to
> +	 * what each tile supports, and handle more than one tile failing in
> +	 * the same commit.
> +	 */
> +	intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits=
);
> +
> +	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {
> +		struct intel_crtc *iter_crtc =3D to_intel_crtc(conn_state->base.crtc);
> +		const struct intel_crtc_state *iter_crtc_state;
> +		struct intel_dp *iter_dp;
> +
> +		if (iter =3D=3D connector || !iter_crtc)
> +			continue;
> +
> +		iter_crtc_state =3D intel_atomic_get_new_crtc_state(state, iter_crtc);
> +		if (!iter_crtc_state || !intel_crtc_in_sync_group(iter_crtc_state) ||
> +		    sync_group_primary(iter_crtc_state) !=3D primary)
> +			continue;
> +
> +		iter_dp =3D intel_attached_dp(iter);
> +
> +		if (!intel_dp_link_caps_set_max_limits(iter_dp->link.caps, &max_link_l=
imits))
> +			drm_dbg_kms(display->drm,
> +				    "[CONNECTOR:%d:%s] Can't limit link to match sync group\n",
> +				    iter->base.base.id, iter->base.name);
> +	}
> +}

[Severity: Medium]
Can copying max_link_limits verbatim write an unsupported rate into a
peer tile's link.caps->max_limits?

intel_dp->link.caps tracks combined source, VBT, and sink capabilities,
not just sink caps, and crtcs_port_sync_compatible() allows port sync
across ports with different source limits whenever their active link
config matches.

On a platform with C10 (810000 kHz max in mtl_max_source_rate()) and C20
(up to 2000000 kHz) ports synced at 4x162000, a C20 fallback to 2x2000000
copies 2000000 kHz into the C10 peer's max_limits, since
max_link_limits_valid() does not validate the rate against common rates.

If both tiles fail in the same commit, Pass 2 also resets max_limits in
intel_dp_get_link_train_fallback_values() and overwrites Pass 1's
stricter limit on both tiles, letting the next modeset pick incompatible
link configs and break sync group formation.

[ ... ]

> @@ -2003,6 +2100,8 @@ static bool intel_dp_schedule_fallback_link_trainin=
g(struct intel_atomic_state *
>  		return false;
>  	}
> =20
> +	intel_dp_tile_group_fallback(state, intel_dp, crtc_state);
> +
>  	/* Schedule a Hotplug Uevent to userspace to start modeset */
>  	intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);

[Severity: Medium]
Does intel_dp_tile_group_fallback() race with concurrent atomic checks on
peer tiles' link.caps?

For a non-blocking modeset, intel_atomic_commit() queues commit_work and
releases modeset locks before skl_commit_modeset_enables() runs.  Pass 1
mutates peer link.caps->max_limits and queues modeset_retry_work before
Pass 2 finishes and before drm_atomic_helper_commit_hw_done() runs.

kworker (commit_work)                CPU1 (atomic ioctl)
intel_atomic_commit_tail()
  skl_commit_modeset_enables()
    ... (Pass 1, no modeset locks)
    intel_dp_tile_group_fallback()
      intel_dp_link_caps_set_max_limits()
                                     intel_atomic_check()
                                       intel_dp_compute_link_config_wide()
                                         intel_dp_link_caps_iter_start()
                                           <-- data race on link.caps
    intel_dp_queue_modeset_retry_for_link()
    ... (Pass 2)
  drm_atomic_helper_commit_hw_done()

Because intel_atomic_check() reads link.caps without waiting for hw_done
(swap_state only stalls afterward, and test-only checks never wait), a
concurrent commit can observe torn or asymmetric cross-tile limits and
compute mismatched port_clock or lane_count that break port sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210040711.3662=
842-1-suraj.kandpal@intel.com?part=3D15
