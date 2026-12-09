Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B56606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 06:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Clczkq7E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 663CA10FC77;
	Wed,  9 Dec 2026 06:43:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E607410FCA9;
 Wed,  9 Dec 2026 06:43:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B5AEF4163F;
 Wed,  9 Dec 2026 06:43:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B8861F0092B;
 Wed,  9 Dec 2026 06:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796798624;
 bh=S6atY5opiNvre37owm829Lm7rC7W2IFkYmG02yxn4Kw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Clczkq7EsTyJVR+9Yy532rg8C5+hVMovJTEQ52z02ap53zh/5xpkA6Ro+slGsGOHx
 cAh+XF4d3o/HA95WJoPMFqqZ64y2m3WT8xqQNRkMW+1NxjL1MUUdgoecE8u5LYBktQ
 qXrZthtLtcmZ/k7/t+7O2pEJ6ti3153/BsZT6EyOYPR45DUOa5A3ERepPgrcXaN5Li
 mn7Es5sSicFNSTZBu/sq2yV67NWZyob7aO3wtCI4GPBi1JXjXo5Omajg7EbIK21OhZ
 oe2NqiNbLFDHYLgpX+A4+CQsQJEb1RUPMYOLGpFLB6SRi16N0BFqQFbRx1lhBJcper
 etJA4PzQHY1fQ==
Message-ID: <sashiko-outbox-258154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 15/17] drm/i915/dp: Apply link training fallback to
 the whole tile group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209061353.3253273-16-suraj.kandpal@intel.com>
References: <20261209061353.3253273-1-suraj.kandpal@intel.com>
 <20261209061353.3253273-16-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:43:44 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/dp: tile fallback hits stale or clobbered
  needs_modeset_retry
- [Medium] drm/i915/dp: intel_dp_tile_group_fallback() overwrites peer
  max_limits
--

commit e2db0bd1baee7b6dc017884eea8b4088f79ed4e0
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/dp: Apply link training fallback to the whole tile group

When a tile in a port-sync or pipelock group falls back during link
training, this commit copies its new max link limits to the other tiles
in the same sync group within the atomic state and queues a modeset
retry for them.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/driv=
ers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a69..9e0519c0eda02 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -1984,6 +1984,60 @@ int intel_dp_get_link_train_fallback_values(struct=
 intel_dp *intel_dp,

[ ... ]

> +static void intel_dp_tile_group_fallback(struct intel_atomic_state *stat=
e,
> +					 struct intel_dp *intel_dp,
> +					 const struct intel_crtc_state *crtc_state)
> +{

[ ... ]

> +	intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits=
);
> +
> +	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {

[ ... ]

> +		iter_dp =3D intel_attached_dp(iter);
> +
> +		if (!intel_dp_link_caps_set_max_limits(iter_dp->link.caps, &max_link_l=
imits)) {
> +			drm_dbg_kms(display->drm,
> +				    "[CONNECTOR:%d:%s] Can't limit link to match sync group\n",
> +				    iter->base.base.id, iter->base.name);
> +			continue;
> +		}

[Severity: Medium]
Can this overwrite a peer tile's max_limits with a higher or unsupported
configuration?

Synced tiles can have asymmetric enabled_configs, such as when
intel_dp_tunnel_uhbr_lanes_wa_setup() disables 1-lane and 2-lane UHBR on
one port.  If both tiles fail link training in the same commit, the first
tile lowers the peer's max_limits.

When the second tile then runs intel_dp_get_link_train_fallback_values(),
it calls intel_dp_link_caps_reset_max_limits(), picks a higher fallback
tuple, and overwrites the first tile's max_limits back upwards.  The tiles
can then pick mismatched link configs on the retry modeset and fail to sync.

Also, on a lane-count step-down that raises the rate, copying max_link_limi=
ts
can set max_limits.rate above the peer's intel_dp_max_common_rate() because
max_link_limits_valid() does not check supported rates.  That exposes an
unsupported rate in debugfs and makes DP CTS autotest return DP_TEST_ACK.

> +
> +		intel_dp_queue_modeset_retry_for_link(state, &dp_to_dig_port(iter_dp)-=
>base,
> +						      iter_crtc_state);

[Severity: Medium]
Can this hit a stale needs_modeset_retry flag on a peer tile, or have the
freshly set flag cleared before the peer finishes enabling?

skl_commit_modeset_enables() enables sync-group pipes in two passes,
skipping intel_display_sync_enable_late() pipes in pass 1, and
intel_dp->needs_modeset_retry is only cleared per-encoder in
intel_dp_set_link_params() during pre_enable.

On a multi-step fallback, if a pass-2 tile failed in commit 1 (leaving
needs_modeset_retry true) and a pass-1 tile fails in commit 2,
intel_dp_queue_modeset_retry_for_link() returns early on the stale flag
and drops the peer's modeset_retry_work despite lowering its max_limits.

Pass 2 then clears needs_modeset_retry in intel_dp_set_link_params().  If
the peer trains at commit 2's rate, its link status stays
DRM_MODE_LINK_STATUS_GOOD and userspace never revalidates its mode.

Conversely, when needs_modeset_retry starts false and pass 1 sets it true
for a pass-2 peer, pass 2's intel_dp_set_link_params() immediately clears
it, so a pass-2 failure on that peer bypasses the deduplication check and
queues a duplicate modeset_retry_work and hotplug uevent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209061353.3253=
273-1-suraj.kandpal@intel.com?part=3D15
