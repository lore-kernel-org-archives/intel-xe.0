Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13474606A688
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dknIR2Rp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C87B2113485;
	Fri, 18 Dec 2026 08:44:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 989B3113485;
 Fri, 18 Dec 2026 08:44:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 139096225B;
 Fri, 18 Dec 2026 08:44:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA8011F0154E;
 Fri, 18 Dec 2026 08:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797583441;
 bh=64CANomTfWuSfK/RUMJwtqZv/xRqBej+oNxaeQp8Oxg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dknIR2Rpy+SqOQLq28QXcxzlUK+sR76C+EfzdwQkE1TIDM5cgg0CUEOfdmzo1TGZv
 plWxY82hkKI5nw+Tu7zb6niXOng0mwGyNnDm032rdRGIKEc+hmWH8wP3f2y8K6Hfrt
 vBcf+mz2FfNikIa6q2Cky+74ZwljJPmGnkII67yEP9wEp9bGEAfnzriPEgTFGrbgnD
 UhKMHlh4UvW7zJtpacxNfArMZK001gDyh5pLhmo4sath6g2JI/L+d9Qnsggp8mKy1X
 8C6dLa6VOrQN+PML4T+r800HMwlwS59sDkZhxbn9ImoqKbBImSlFaslZWJ5j9r0HHi
 ipJlewqT0XA4g==
Message-ID: <sashiko-outbox-277021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 13/18] drm/i915/pipelock: Compute pipelock groups
 for DP tiled displays
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218082039.3337621-14-suraj.kandpal@intel.com>
References: <20261218082039.3337621-1-suraj.kandpal@intel.com>
 <20261218082039.3337621-14-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:44:01 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/pipelock: stale Panel Replay VSC SDP left enabled
  after late disable
- [Medium] drm/i915/psr: sink Panel Replay DPCD stays enabled on
  pipelocked tiles
- [Medium] drm/i915/pipelock: misclassified DP branch downstream port
  types
--

commit df37a5a314a3310b09861094e3dcffe22649813a
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Compute pipelock groups for DP tiled displays

This commit enables pipelock group computation for DP tiled displays on
platforms with HAS_PIPELOCK(), adding compatibility checks and timing
generator delay calculation in intel_pipelock.c.  It also moves
intel_dp_compute_config_late() after intel_pipelock_compute_config() in
intel_ddi_compute_config_late().

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i=
915/display/intel_ddi.c
> index d8054b9e2f1ea..218753c1cf38e 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c

[ ... ]

> @@ -4712,13 +4722,6 @@ static int intel_ddi_compute_config_late(struct in=
tel_atomic_state *state,
>  	struct intel_display *display =3D to_intel_display(encoder);
>  	struct drm_connector *connector =3D conn_state->connector;
>  	u16 port_sync_transcoder_mask =3D 0;
> -	int ret =3D 0;
> -
> -	if (intel_crtc_has_dp_encoder(crtc_state))
> -		ret =3D intel_dp_compute_config_late(encoder, crtc_state, conn_state);
> -
> -	if (ret)
> -		return ret;
> =20
>  	drm_dbg_kms(display->drm, "[ENCODER:%d:%s] [CRTC:%d:%s]\n",
>  		    encoder->base.base.id, encoder->base.name,
> @@ -4744,6 +4747,12 @@ static int intel_ddi_compute_config_late(struct in=
tel_atomic_state *state,
>  			~REG_BIT(crtc_state->cpu_transcoder);
>  	}
> =20
> +	if (HAS_PIPELOCK(display))
> +		intel_pipelock_compute_config(crtc_state);
> +
> +	if (intel_crtc_has_dp_encoder(crtc_state))
> +		return intel_dp_compute_config_late(encoder, crtc_state, conn_state);
> +
>  	return 0;
>  }

[Severity: Medium]
Does this leave a stale Panel Replay VSC SDP enabled in crtc_state->infofra=
mes
after Panel Replay is disabled for pipelock?

intel_dp_compute_config() enables DP_SDP_VSC with Panel Replay revision 0x6
(or 0x7 with colorimetry) before late config runs.  When
intel_psr_compute_config_late() clears has_psr and has_panel_replay on a
pipelocked CRTC, DP_SDP_VSC is not cleared or recomputed.

At commit time, intel_dp_set_infoframes() clears VIDEO_DIP_ENABLE_VSC_HSW,
then calls intel_write_dp_sdp() for DP_SDP_VSC, which writes the stale Panel
Replay VSC SDP and re-enables VIDEO_DIP_ENABLE_VSC_HSW.  This can corrupt
sink frame updates or desynchronize pipelocked tiles.

[Severity: Medium]
Does sink DPCD PANEL_REPLAY_CONFIG still get DP_PANEL_REPLAY_ENABLE set on
pipelocked tiles even though source Panel Replay was disabled?

During modeset pre-enable, intel_ddi_pre_enable_dp() unconditionally calls
intel_psr_panel_replay_enable_sink(), which checks only
CAN_PANEL_REPLAY(intel_dp) && panel_replay_global_enabled(intel_dp) and does
not check crtc_state->has_panel_replay.

That leaves Panel Replay enabled in sink DPCD while the source drives
pipelocked transcoders without Panel Replay, risking sink misinterpretation
and desynchronized or corrupted tile updates.

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index 097c21bd64004..fddbc8f8dbc09 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> +bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
> +			     struct intel_connector *connector)
> +{

[ ... ]

> +	if (drm_dp_is_branch(intel_dp->dpcd) &&
> +	    !drm_dp_downstream_is_type(intel_dp->dpcd, intel_dp->downstream_por=
ts,
> +				       DP_DS_PORT_TYPE_DP)) {
> +		drm_dbg_kms(display->drm,
> +			    "[CONNECTOR:%d:%s] No pipelock behind a protocol converter\n",
> +			    connector->base.base.id, connector->base.name);
> +		return false;
> +	}

[Severity: Medium]
Can drm_dp_downstream_is_type() misclassify DP branch downstream ports here?

When a DPCD 1.1+ branch reports 0 downstream ports,
drm_dp_read_downstream_info() leaves intel_dp->downstream_ports zeroed.
Since DP_DS_PORT_TYPE_DP is 0, drm_dp_downstream_is_type() returns true and
allows pipelock behind protocol converters, risking broken tiled output.

Conversely, drm_dp_downstream_is_type() requires DP_DPCD_REV >=3D 0x11 with=
out
falling back to DP_DOWNSTREAMPORT_PRESENT, so DPCD 1.0 DP-to-DP branches are
always rejected as protocol converters.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218082039.3337=
621-1-suraj.kandpal@intel.com?part=3D13
