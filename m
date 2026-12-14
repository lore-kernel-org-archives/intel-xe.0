Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF45606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 05:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYwUXH2B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5523D10E2EB;
	Mon, 14 Dec 2026 05:28:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0727810E2EB;
 Mon, 14 Dec 2026 05:28:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3B5A460F9A;
 Mon, 14 Dec 2026 05:28:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C89D11F00936;
 Mon, 14 Dec 2026 05:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797226094;
 bh=wfF8CCalGarFvMHwPVK1su2bo8XVofXZfZRcGz4ptco=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KYwUXH2BsHXBYVFn5z663yjGq0kBS6UTcFhXAt/EPibv3/Y9zFqjtCWFunRCZP0ec
 y/SaM/CpZMqkiNHybq1E9NROilOE/DSgD+vQtFwObGbGBLSzsw0UYuvt8CtOuyH6G1
 x1gcH6i3zJlCAcfh4NmekUjenusUGo4EODIuqT5HtfpphGzoJcrL7Hn3GCKOgErV/z
 sbYq4L5CKjw8tUW8orxsAohVd+djQHmD6ci7BLvbI1fQY2AwCMLrmX/aoGUjVe9ZrZ
 El3SOkMbyoPjxmIzqmxuSmIvj3h+/K2kwSrvJoj29+fywSio8hjIkvfJ7z/GG04p9w
 KiqEw3fBr6F2Q==
Message-ID: <sashiko-outbox-267843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 17/18] drm/i915/dp: Apply link training fallback to
 the whole tile group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214050503.1231136-18-suraj.kandpal@intel.com>
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
 <20261214050503.1231136-18-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 05:28:14 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit e649d925207a6f75b365ecc08c75e223ebc354af
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Apply link training fallback to the whole tile group

This commit propagates a failing tile's reduced max link limits to the
other DP SST tiles in its sync group and queues modeset retries for all
affected tiles after both pipe enable passes complete.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/driv=
ers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a69..094aeec4328f0 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -1984,6 +1984,108 @@ int intel_dp_get_link_train_fallback_values(struc=
t intel_dp *intel_dp,
>  	return err;
>  }
[ ... ]
> +static void intel_dp_tile_group_fallback(struct intel_atomic_state *stat=
e,
> +					 struct intel_dp *intel_dp,
> +					 const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display =3D to_intel_display(intel_dp);
> +	struct intel_connector *connector =3D intel_dp->attached_connector;
> +	struct intel_digital_connector_state *conn_state;
> +	struct intel_dp_link_config max_link_limits;
> +	struct intel_connector *iter;
> +	enum transcoder primary;
> +	int i;
> +
> +	if (!sync_group_tile(crtc_state))
> +		return;
> +
> +	primary =3D sync_group_primary(crtc_state);
> +
> +	/*
> +	 * TODO: Copying the limits assumes the tiles have the same link caps,
> +	 * i.e. they are on ports with the same source capabilities. When sync
> +	 * groups span links with different caps, limit the link configs to the
> +	 * ones supported by all the tiles at the time of modeset, so that the
> +	 * fallback is consistent later.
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
Can copying max_link_limits verbatim raise a stricter limit from an
earlier fallback or store an unsupported rate in
iter_dp->link.caps->max_limits?

If both tiles fail across the two enable passes in
skl_commit_modeset_enables() with different enabled_configs (for example,
when intel_dp_tunnel_uhbr_lanes_wa_apply() disables UHBR configs on one
link), the second pass calls intel_dp_link_caps_reset_max_limits().

That drops the stricter limit propagated from the first pass and
overwrites the first tile's max_limits back upwards, so the retry modeset
picks mismatched link configs and loses sync-group formation.

Even on a single-tile failure across heterogeneous ports (such as a C20
PHY synced with a C10 PHY capped at 810000 kHz in mtl_max_source_rate()),
max_link_limits_valid() does not validate rate against the peer's
supported rates.

Storing an unsupported rate regresses i915_dp_max_link_rate_show() and
lets intel_dp_link_params_valid() accept unsupported rates during link
training autotest.

Clamping max_link_limits against each peer's current limits and supported
rates before calling intel_dp_link_caps_set_max_limits() would avoid both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214050503.1231=
136-1-suraj.kandpal@intel.com?part=3D17
