Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6F5606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 05:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5r8ug6Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C69F210EB80;
	Mon, 14 Dec 2026 05:21:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E99F10E7B7;
 Mon, 14 Dec 2026 05:21:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 65E5661176;
 Mon, 14 Dec 2026 05:21:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3C1C1F00936;
 Mon, 14 Dec 2026 05:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797225684;
 bh=qrlxt6QrcILhClFBT6Zh3RLyvN2yGgZoWRNL3SBkQ3A=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=j5r8ug6YBUz+wlwyGCRCOYYg2vymBqcOB/RIkXc6/J9VHjCbpqaTS0tmJT/H39As6
 d13Z02ULSE8AzaWH3gxJYTcJd1vnstMNqvmLYvaySz9kGbMQweI9yFoPg4qrPBp87H
 uIkXzxMYdb2eFNXT/gP0kydiX+MWeaDdGq/UxTh2qXweu7+x4AUY46XmtNd1XINe9U
 8cRy152O4I4MgIv9q64Lxre1NbU2GHq9CW1GuwvIyv47EmKPSnj4eHeSV+dB8N9Uvs
 TxgiogQInkEewaz7QxbG0GS0xO17Ai1SWGAiDiY99/xfyL2be02WPOEWWaEsz/n58Q
 VsD+J8D6hGxZg==
Message-ID: <sashiko-outbox-267840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 12/18] drm/i915/pipelock: Turn PSR, panel replay and
 LOBF off on pipelocked CRTCs
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214050503.1231136-13-suraj.kandpal@intel.com>
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
 <20261214050503.1231136-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 05:21:23 +0000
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
- [Medium] drm/i915/psr: intel_psr_panel_replay_enable_sink() skips
  clearing sink PR
--

commit f42d26b2ebffabd510e44f661eec133fb1b2ce35
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Turn PSR, panel replay and LOBF off on pipelocked CRTCs

This patch disables PSR, panel replay, and LOBF in late config for
pipelocked CRTCs, recomputes the VSC SDP, and writes panel replay as
disabled in the sink DPCD for pipelocked tiles.

> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i=
915/display/intel_psr.c
> index 6c68d63a2c550..0eed052e17105 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c

[ ... ]

> @@ -851,16 +852,19 @@ static void intel_psr_enable_sink(struct intel_dp *=
intel_dp,
>  		drm_dp_dpcd_write_byte(&intel_dp->aux, DP_SET_POWER, DP_SET_POWER_D0);
>  }
> =20
> -void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp)
> +void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp,
> +					const struct intel_crtc_state *crtc_state)
>  {
>  	/*
>  	 * NOTE: We might want to trigger mode set when
>  	 * disabling/enabling Panel Replay via debugfs interface to
>  	 * ensure this bit is cleared/set accordingly.
>  	 */
> -	if (CAN_PANEL_REPLAY(intel_dp) && panel_replay_global_enabled(intel_dp))
> -		drm_dp_dpcd_write_byte(&intel_dp->aux, PANEL_REPLAY_CONFIG,
> -				       DP_PANEL_REPLAY_ENABLE);
> +	if (!CAN_PANEL_REPLAY(intel_dp) || !panel_replay_global_enabled(intel_d=
p))
> +		return;
> +
> +	drm_dp_dpcd_write_byte(&intel_dp->aux, PANEL_REPLAY_CONFIG,
> +			       intel_pipelock_enabled(crtc_state) ? 0 : DP_PANEL_REPLAY_ENABL=
E);
>  }

[Severity: Medium]
Can this early return leave DP_PANEL_REPLAY_ENABLE set in the sink DPCD
on a pipelocked tile?

intel_psr_disable_locked() never clears PANEL_REPLAY_CONFIG, so the bit
persists after a non-pipelocked modeset.  If Panel Replay is then turned
off via debugfs before a pipelocked modeset, panel_replay_global_enabled()
returns false and skips clearing PANEL_REPLAY_CONFIG.

Returning early only on !CAN_PANEL_REPLAY(intel_dp) and writing
DP_PANEL_REPLAY_ENABLE only when panel_replay_global_enabled(intel_dp)
&& !intel_pipelock_enabled(crtc_state) would ensure the sink bit is
cleared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214050503.1231=
136-1-suraj.kandpal@intel.com?part=3D12
