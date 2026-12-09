Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAFB606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 03:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lO6MtYsF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C44CE10EBB6;
	Wed,  9 Dec 2026 03:25:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F7E210EBB6;
 Wed,  9 Dec 2026 03:25:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3218D41AF3;
 Wed,  9 Dec 2026 03:25:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD261F00936;
 Wed,  9 Dec 2026 03:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796786734;
 bh=5NDJHChwxcNJTewZDyc0Ad5sSmGnHeK0/WBgIof35jo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lO6MtYsFEl4OWIrxw6UPW4nMnOctkF+TYLENlHqGdhrHF17qBqk32UUC+AaWOeJxy
 M1YLeKaxFj13XD3aJrteGILe5UkZYkHVKCD2POQOry8Mes0BJvBYOsnDTpdSW6fUmD
 MiRXGzRc7n68G2HLyVi1dcc9XBZrSQoPQXHKv9X9ZxuqWjRZX9TJvwgbyEzZkovXEE
 ubqcjKqkCscOTcC/ec7MA1JAs0gJNHFDRF65V58bRdmuc0jYNBTnG2SPNQTAPYIuZ6
 clq6KHrrmCFndtIsLiEW3Zw9SgoA18Ao8HQObzH80x5+9HnnX4f0QFXOIM4EqxpWk2
 OtRrvR2M5+awQ==
Message-ID: <sashiko-outbox-257973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/17] drm/i915/dp: Apply link training fallback to
 the whole tile group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209025429.2998691-16-suraj.kandpal@intel.com>
References: <20261209025429.2998691-1-suraj.kandpal@intel.com>
 <20261209025429.2998691-16-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:25:33 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/i915/dp: intel_dp_tile_group_fallback() matches
  tile_group not sync group
- [Medium] drm/i915/dp: unlocked tile_group read and missing NULL check
  in fallback
- [Medium] drm/i915/dp: missing modeset retry notification for synced
  peer tiles
- [Medium] drm/i915/dp: tile group fallback can overwrite peer
  max_limits upwards
--

commit b511c90415b1b53976b6714cf7ceac12cec5063d
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Apply link training fallback to the whole tile group

This commit adds intel_dp_tile_group_fallback() to copy the reduced max link
limits from a failing DP tile to the other synced tiles of the same tile
group in the atomic state.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/driv=
ers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a69..53b49febf9021 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -1984,6 +1984,44 @@ int intel_dp_get_link_train_fallback_values(struct=
 intel_dp *intel_dp,
>  	return err;
>  }
> =20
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
> +	int i;
> +
> +	if (!intel_crtc_in_sync_group(crtc_state))
> +		return;
> +
> +	intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits=
);
> +
> +	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {
> +		struct intel_crtc *iter_crtc =3D to_intel_crtc(conn_state->base.crtc);
> +		const struct intel_crtc_state *iter_crtc_state;
> +		struct intel_dp *iter_dp;
> +
> +		if (iter =3D=3D connector || !iter_crtc ||
> +		    iter->base.tile_group !=3D connector->base.tile_group)
> +			continue;

[Severity: Medium]
Can this comparison race with concurrent updates to connector->base.tile_gr=
oup
or falsely match when tile_group is NULL?

Nonblocking modesets run intel_atomic_commit_tail() on display->wq.modeset
without holding mode_config.connection_mutex, while intel_dp_force() updates
or clears connector->tile_group via _drm_update_tile_info() without flushing
pending commits:

kworker (modeset wq)              sysfs
intel_atomic_commit_tail()
  ...
  intel_dp_tile_group_fallback()
                                  intel_dp_force()
                                    intel_dp_set_edid()
                                      _drm_update_tile_info()
                                        connector->tile_group =3D NULL;
    iter->base.tile_group !=3D
    connector->base.tile_group    <-- data race / NULL =3D=3D NULL match

Besides the data race, clearing connector->base.tile_group to NULL causes
valid peers to be skipped while another synced connector with a NULL
tile_group matches.  Matching peers via the immutable sync_primary_transcod=
er
and sync_secondaries_mask fields in intel_crtc_state avoids reading
tile_group here.

> +
> +		iter_crtc_state =3D intel_atomic_get_new_crtc_state(state, iter_crtc);
> +		if (!iter_crtc_state || !intel_crtc_in_sync_group(iter_crtc_state))
> +			continue;

[Severity: Medium]
Can this apply fallback limits to connectors belonging to a different sync
group that share the same tile_group?

On a display with more than two tiles in one tile_group,
intel_ddi_port_sync_transcoder_mask() splits incompatible pairs (such as
tiles with different modes or timings) into independent sync groups, while
intel_modeset_tile_group() still pulls every connector of the tile_group
into the same intel_atomic_state.

Because this only checks intel_crtc_in_sync_group(iter_crtc_state) rather
than membership in crtc_state's own sync group, a fallback in one sync group
overwrites max_limits on the other group too, either throttling a healthy
group or raising a previously degraded group's limits back up.  Checking
sync_primary_transcoder and sync_secondaries_mask keeps fallback scoped to
the failing sync group.

> +
> +		iter_dp =3D intel_attached_dp(iter);
> +
> +		if (!intel_dp_link_caps_set_max_limits(iter_dp->link.caps, &max_link_l=
imits))
> +			drm_dbg_kms(display->drm,
> +				    "[CONNECTOR:%d:%s] Can't limit link to match tile group\n",
> +				    iter->base.base.id, iter->base.name);

[Severity: Medium]
Can intel_dp_link_caps_set_max_limits() raise a peer tile's max_limits
upwards or above its maximum supported rate?

set_max_link_limits() unconditionally replaces link_caps->max_limits without
clamping.  If two tiles with asymmetric enabled configs (for instance, one
port with 1-lane and 2-lane UHBR disabled by
intel_dp_tunnel_uhbr_lanes_wa_setup()) both fail in the same commit, the
first tile propagates a stricter limit to the second, but when the second
tile fails, intel_dp_get_link_train_fallback_values() resets its max_limits,
picks a higher config, and overwrites the first tile's max_limits back
upwards so the retry trains them at mismatched rates.

Even on a single-tile failure, when SST fallback drops lane count and resets
the rate to the failing tile's highest common rate, copying max_link_limits
directly onto a peer with a lower maximum common rate leaves
iter_dp->link.caps->max_limits.rate higher than what that peer supports.
Clamping against each peer's existing limits and supported common rates
avoids both cases.

[ ... ]

> @@ -2003,6 +2041,8 @@ static bool intel_dp_schedule_fallback_link_trainin=
g(struct intel_atomic_state *
>  		return false;
>  	}
> =20
> +	intel_dp_tile_group_fallback(state, intel_dp, crtc_state);
> +
>  	/* Schedule a Hotplug Uevent to userspace to start modeset */
>  	intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);

[Severity: Medium]
Should synced peer tiles also get a modeset retry notification when their
max_limits are lowered?

For DP SST links, intel_dp_queue_modeset_retry_for_link() only queues
modeset_retry_work for intel_dp->attached_connector, so peer tile connectors
stay at DRM_MODE_LINK_STATUS_GOOD and receive no hotplug uevent.

When the lowered max_limits can no longer drive the active mode, userspace
following the link-status protocol reprobes and lowers the mode only on the
failing connector.  During that retry commit, intel_modeset_tile_group()
pulls the peer tiles in with mode_changed =3D true, and atomic check rejects
their unchanged mode with -EINVAL against the lowered max_limits, blocking
link recovery.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209025429.2998=
691-1-suraj.kandpal@intel.com?part=3D15
