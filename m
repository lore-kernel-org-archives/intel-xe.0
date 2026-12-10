Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68C0606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 07:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AT4NFfwU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B6321127F9;
	Thu, 10 Dec 2026 07:10:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE77210E818;
 Thu, 10 Dec 2026 07:10:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AADA860E18;
 Thu, 10 Dec 2026 07:10:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B6B1F00A07;
 Thu, 10 Dec 2026 07:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796886642;
 bh=4zZe8iRhEYztgE357cMnLGDLf6wCBknuCfQnvw+BGQk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=AT4NFfwUf/Du/U2Bz0yTjwIW3q6qs/+2foE/ZnxH+0qYTTZQs7aUC7n7wrA5gDQJR
 vpKI+ZwhDUoT0pUOQirS0ep17NUc+FSXktuzChzKmlmLoaaVKJOWVPZo/zsjCVzaBC
 oCAmy3o4IOdyWtw1LlPgQXJVB1PCnVstKJfSI4Vk02T/YfiPELQdKJ46TFpV63h16S
 sB+MPe7zkfrYaH/D6WLyfrf1cCrZzyz27Ppovm/k95sZr6i6J3Hyp0tHoiZHWpelLq
 8O8iW8hCprFGe7J3GCNz6Hv9+vYNd7TKgWlsgUXt6N/Q5Qhta8m1bVjJ4OTB/Y0/tQ
 OvhJcIX2zLQmg==
Message-ID: <sashiko-outbox-260377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 15/17] drm/i915/dp: Apply link training fallback to
 the whole tile group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210064158.3725998-16-suraj.kandpal@intel.com>
References: <20261210064158.3725998-1-suraj.kandpal@intel.com>
 <20261210064158.3725998-16-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:10:41 +0000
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
- [Low] drm/i915/dp: verbatim max_link_limits copy in
  intel_dp_tile_group_fallback()
--

commit 2e1e6328f85d576f01689a68641829913405ac1a
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Apply link training fallback to the whole tile group

When a DP SST tile in a port sync or pipelock group falls back during link
training, this commit copies its new max link limits to the other tiles in
the same sync group and queues modeset retries for all capped tiles after
both enable passes complete.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/driv=
ers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a69..79ab4c0546720 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -1984,6 +1984,109 @@ int intel_dp_get_link_train_fallback_values(struc=
t intel_dp *intel_dp,
>  	return err;
>  }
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
> +		if (!iter_crtc_state || !sync_group_tile(iter_crtc_state) ||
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

[Severity: Low]
Can copying max_link_limits verbatim to iter_dp->link.caps store an
unsupported rate or raise a stricter limit already set in this commit?

Sync groups can already span ports with different link.caps today, because
link.caps reflects per-port common limits rather than just sink caps (for
example, a C10 PHY capped at 810000 kHz paired with a C20 PHY up to
2000000 kHz on MTL/LNL/PTL).

If both tiles fail link training in the same commit across the two enable
passes, pass 2 calls intel_dp_link_caps_reset_max_limits() before reducing
from crtc_state.  Its higher fallback limits then overwrite pass 1's
stricter limit upwards, causing the retry to pick mismatched port clocks.

Because max_link_limits_valid() does not check rate against the peer's
supported rates, storing an unclamped rate makes
i915_dp_max_link_rate_show() report an impossible rate in debugfs and lets
intel_dp_link_params_valid() accept unsupported rates in compliance tests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210064158.3725=
998-1-suraj.kandpal@intel.com?part=3D15
