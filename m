Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F37F606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0gsEhci
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24F4D10ED3C;
	Tue, 15 Dec 2026 03:50:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C45010ECC3;
 Tue, 15 Dec 2026 03:50:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CF17741831;
 Tue, 15 Dec 2026 03:50:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962B21F00936;
 Tue, 15 Dec 2026 03:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797306621;
 bh=96Lx8uJTEbN2VtB4DqsyiZBSsm0kZ4oXW7/dIYjp/co=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=J0gsEhciYhzyF1KUDhxqstqM2xV20pehNWOeIoTYWPEKotuAMuSBgrR7lj/pozHZx
 IOHYxAmSleCmOmGJDJg5Xd8wqThHqvrBouWnZhgd/1dIsHcAd5rLdqDg27rdlDQyAe
 Polrc0mW7W8bvWRBbbkR0zhIGzzFb1HNQVRRiQN8qZbgATfij8+6IH2AY2ilrPlwBL
 rNSjxGfeOZNEVfWp307w7gOSsgPncLX7fhJ9ynO/x4ZGKqN+kRVObC0anmvZxcpwij
 uYKHz4+Z2/hAbCWCPyGASzdWecTjJBUHk6AgMOr902r1zC9CIQDQrTSUKIKoNRK9I0
 RbaP5K4wdKs/g==
Message-ID: <sashiko-outbox-269956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 13/18] drm/i915/pipelock: Compute pipelock groups
 for DP tiled displays
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261215032321.1614255-14-suraj.kandpal@intel.com>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
 <20261215032321.1614255-14-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:50:19 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/pipelock: stale Panel Replay VSC SDP left enabled
- [Medium] drm/i915/psr: sink Panel Replay DPCD still enabled for
  pipelocked tiles
- [Medium] drm/i915: intel_pipelock_possible() misses non-HDMI-VSDB
  protocol converters
--

commit 9c01891e744ebe43e820fb16e48dfd2fd1187bf1
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Compute pipelock groups for DP tiled displays

This commit computes pipelock sync groups for tiled DP displays on
platforms with pipelock, checking per-tile compatibility and computing the
timing generator start delay and per-frame sync mode.  It also moves DP
late config after pipelock group computation and blocks seamless refresh
rate changes on pipelocked CRTCs.

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i=
915/display/intel_ddi.c
> index 393a3ed79160b..ef543b481be84 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c

[ ... ]

> @@ -4713,13 +4723,6 @@ static int intel_ddi_compute_config_late(struct in=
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
> @@ -4745,6 +4748,12 @@ static int intel_ddi_compute_config_late(struct in=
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
Does turning off Panel Replay in intel_psr_compute_config_late() leave a
stale Panel Replay VSC SDP enabled on pipelocked CRTCs?

intel_dp_compute_vsc_sdp() runs earlier during compute_config and sets
DP_SDP_VSC with Panel Replay revision 0x6 or 0x7.  When
intel_psr_compute_config_late() clears has_psr and has_panel_replay for
pipelocked CRTCs, it leaves DP_SDP_VSC and the VSC payload untouched.

At commit time, intel_dp_set_infoframes() clears VIDEO_DIP_ENABLE_VSC_HSW
when !crtc_state->has_psr, then calls intel_write_dp_sdp() ->
hsw_write_infoframe(), which writes the stale Panel Replay VSC SDP and
re-enables VIDEO_DIP_ENABLE_VSC_HSW while source Panel Replay is off.

Recomputing or clearing the VSC SDP after disabling Panel Replay in late
config would avoid sending stale Panel Replay VSC SDPs and enforcing
unnecessary VSC guardband lines.

[Severity: Medium]
Can intel_ddi_pre_enable_dp() still enable Panel Replay in the sink DPCD
for pipelocked tiles?

intel_ddi_pre_enable_dp() unconditionally calls
intel_psr_panel_replay_enable_sink(), which only checks
CAN_PANEL_REPLAY() and panel_replay_global_enabled() before writing
DP_PANEL_REPLAY_ENABLE to PANEL_REPLAY_CONFIG.

Because crtc_state->has_panel_replay is ignored, the sink gets Panel
Replay enabled while the source runs pipelocked without Panel Replay and
never clears it on disable, risking frame-update corruption or tile
desynchronization.

Gating sink Panel Replay enablement on crtc_state->has_panel_replay (and
clearing it when disabled) would keep sink and source state consistent.

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index 4f8facffc0605..3f09a15436b7e 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> +bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
> +			     struct intel_connector *connector)
> +{

[ ... ]

> +	if (drm_dp_is_branch(intel_dp->dpcd) && intel_dp_has_hdmi_sink(intel_dp=
)) {
> +		drm_dbg_kms(display->drm,
> +			    "[CONNECTOR:%d:%s] No pipelock behind an HDMI converter\n",
> +			    connector->base.base.id, connector->base.name);
> +		return false;
> +	}

[Severity: Medium]
Does gating the protocol-converter check on intel_dp_has_hdmi_sink() miss
active converters when the sink EDID has no HDMI VSDB?

intel_dp_has_hdmi_sink() only checks connector->base.display_info.is_hdmi,
so a retiming DP-to-HDMI converter running in DVI mode (or an active
DP-to-DVI or DP-to-VGA converter) passes this check and allows pipelock,
breaking tile synchronization.

Checking the DPCD downstream port type in intel_dp->downstream_ports (for
example via drm_dp_downstream_is_tmds() and DP_DS_PORT_TYPE_*) would catch
retiming protocol converters regardless of EDID flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215032321.1614=
255-1-suraj.kandpal@intel.com?part=3D13
