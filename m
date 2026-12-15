Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03799606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gv5GcQ+3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC56710F46E;
	Tue, 15 Dec 2026 03:48:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6688810E8E3;
 Tue, 15 Dec 2026 03:48:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CED8D6140F;
 Tue, 15 Dec 2026 03:48:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6786A1F00936;
 Tue, 15 Dec 2026 03:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797306531;
 bh=w4pUoYc8D/SQlqks1GzjdEcU/2uTjznIlTC0HDzyR1M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Gv5GcQ+3euVOv7EcBNOVLLMEeBjWO17c2cyXf8b6qUHmByNJZ8rPudTH9SifcoGaq
 Uld4/Al1zlNqeGR+XR2ypU4ZQtJ/u18lt4vEHuSFHlHRluZJJcmmr4HkcsN+pU0ajw
 PCkdS3+f8lWpYsBE4mNVj/dH0/jojhm1Vttn17l4g99c3CAsxVOM4JIGpTV0wSPrrs
 KgC5bu/0OQGk++HZ0+CHOxb/tlk++OV3hpg3ofp4q5K7J1O00wF2NONHzZbt4bsxg8
 s3BOwZv/kL24xxjzATBODikJBAQT1SYjfS8xlMefyxXKSlqdQSFPRXlichI+Dc3CdZ
 fKECifL3jbAJw==
Message-ID: <sashiko-outbox-269954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 14/18] drm/i915/pipelock: Allow pipelock on Type-C
 ports
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261215032321.1614255-15-suraj.kandpal@intel.com>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
 <20261215032321.1614255-15-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:48:51 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/pipelock: stale pipelock.tbt_alt_mode after
  commit-time PLL switch
- [Medium] drm/i915/pipelock: Type-C mode TOCTOU persistently pipelocks
  mismatched PLLs
- [Medium] drm/i915/pipelock: DP tunnel BW rebalance modesets single
  tile without peers
--

commit 66e05e9d43d9fa16fb20916f7b763af38f89081a
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Allow pipelock on Type-C ports

This commit enables pipelock on Type-C ports by recording each tile's
target TBT-alt mode during atomic check and comparing the corresponding
port DPLL state when grouping tiles.

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i=
915/display/intel_ddi.c
> index ef543b481be84..e728772865dc4 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -4608,6 +4608,15 @@ static int intel_ddi_compute_config(struct intel_a=
tomic_state *state,
>  	if (ret)
>  		return ret;
> =20
> +	/*
> +	 * TODO: The Type-C mode is only checked at atomic check time, so if it
> +	 * changes before the link is enabled, the tiles could briefly end up
> +	 * on different PLLs.
> +	 */
> +	if (intel_pipelock_connector_possible(to_intel_connector(conn_state->co=
nnector)))
> +		pipe_config->pipelock.tbt_alt_mode =3D
> +			intel_tc_port_link_in_tbt_alt_mode(enc_to_dig_port(encoder));

[Severity: Medium]
Can a Type-C mode change or connect fallback before enable leave tiles
persistently pipelocked on different PLLs?

intel_tc_port_link_in_tbt_alt_mode() drops tc->lock right after reading
the live HPD status, without pinning the mode across the commit:

Atomic commit                         Type-C HPD
intel_ddi_compute_config()
  intel_tc_port_link_in_tbt_alt_mode()
    lock/unlock tc->lock (DP-alt)
intel_pipelock_compute_config()
  pipelock.enable =3D true
                                      HPD changes to TBT-alt
intel_ddi_pre_pll_enable()
  intel_tc_port_get_link()
    tc_phy_connect() -> TBT-alt
  icl_update_active_dpll() -> TBT PLL
intel_ddi_enable_transcoder_func()
  programs GENLOCK_ENABLE             <-- mismatched PLLs

The same switch happens without an HPD change if tc_phy_connect() fails in
DP-alt mode and falls back to default_tc_mode() (TC_PORT_TBT_ALT).
icl_update_active_dpll() switches the active PLL without checking
pipelock.tbt_alt_mode, so TRANS_DDI_FUNC_CTL2 is still programmed with
GENLOCK_ENABLE | GENLOCK_MODE_LOCAL_SECONDARY across incompatible PLLs.

Contrary to the TODO comment, this mismatch is not brief.
__intel_tc_port_link_needs_reset() only triggers a reset when
tc->mode =3D=3D TC_PORT_DP_ALT && intel_tc_port_needs_reset(tc), so a tile
that switched or fell back to TC_PORT_TBT_ALT (or transitioned from
TBT-alt to a matching DP-alt HPD) never resets automatically and stays
locked to an incompatible clock domain until an unrelated modeset.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index 3f09a15436b7e..f0618dc93bb5b 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> @@ -116,13 +116,6 @@ bool intel_pipelock_possible(const struct intel_crtc=
_state *crtc_state,
>  	if (!intel_pipelock_connector_possible(connector))
>  		return false;
> =20
> -	if (intel_encoder_is_tc(&dp_to_dig_port(intel_dp)->base)) {
> -		drm_dbg_kms(display->drm,
> -			    "[CONNECTOR:%d:%s] No pipelock on a Type-C port\n",
> -			    connector->base.base.id, connector->base.name);
> -		return false;
> -	}
> -

[Severity: Medium]
Does allowing pipelock on Type-C ports expose tiled displays to
single-pipe DP tunnel bandwidth rebalancing?

When enabling another display in the same USB4/Thunderbolt DP tunnel group
exceeds available bandwidth, intel_dp_tunnel_atomic_check_link() ->
intel_link_bw_reduce_bpp() -> __intel_link_bw_reduce_bpp() adds all pipes
in failed_stream_mask to the atomic state via intel_atomic_get_crtc_state()
(without their connectors or planes), but forces a modeset on only one
pipe via intel_modeset_pipes_in_mask_early().

Neither intel_modeset_pipe() nor intel_atomic_check_config() adds
pipelock or tile-group peer CRTCs on the -EAGAIN retry.  The reduced-bpp
tile drops out of the pipelock group (sync_secondaries_mask =3D 0), while
the peer tile skips config recomputation and keeps pipelock.enable =3D true
and sync_primary_transcoder set.

intel_atomic_check() then flags that un-recomputed peer CRTC for a full
modeset via intel_cpu_transcoders_need_modeset() without its connector in
state right before intel_dpll_release(), corrupting DPLL/encoder state and
programming asymmetric pipelock state (or failing state verification in
intel_modeset_verify_crtc() if the peer was not in failed_stream_mask).

> @@ -140,6 +133,19 @@ bool intel_pipelock_possible(const struct intel_crtc=
_state *crtc_state,
>  	return true;
>  }
> =20
> +static const struct intel_dpll_hw_state *
> +pipelock_dpll_hw_state(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_atomic_state *state =3D to_intel_atomic_state(crtc_state->=
uapi.state);
> +	struct intel_encoder *encoder =3D intel_get_crtc_new_encoder(state, crt=
c_state);
> +	enum icl_port_dpll_id port_dpll_id =3D ICL_PORT_DPLL_DEFAULT;
> +
> +	if (intel_encoder_is_tc(encoder) && !crtc_state->pipelock.tbt_alt_mode)
> +		port_dpll_id =3D ICL_PORT_DPLL_MG_PHY;
> +
> +	return &crtc_state->icl_port_dplls[port_dpll_id].hw_state;
> +}

[Severity: Medium]
Could crtc_state->pipelock.tbt_alt_mode go stale on a non-modesetting peer
tile and make pipelock_dpll_hw_state() index the wrong icl_port_dplls[]
slot?

pipelock.tbt_alt_mode is only set in intel_ddi_compute_config().  When
intel_ddi_pre_pll_enable() -> icl_update_active_dpll() switches a tile's
active PLL at commit time after a Type-C mode change or fallback,
pipelock.tbt_alt_mode is left unchanged (and hardware readout in
mtl_ddi_tc_phy_get_config() also omits it).

On a later commit where one tile is forced to modeset (such as via
intel_link_bw_reduce_bpp() -> intel_modeset_pipes_in_mask_early()) while a
peer tile connector is already in the atomic state without modesetting,
intel_ddi_port_sync_transcoder_mask() runs intel_pipelock_compatible() on
the non-modesetting peer.

With a stale pipelock.tbt_alt_mode, intel_pipelock_compatible() either
falsely rejects pipelocking between two TBT-alt tiles or falsely matches a
modesetting DP-alt tile against a peer running on the TBT PLL by comparing
the peer's unused ICL_PORT_DPLL_MG_PHY slot.  Updating
crtc_state->pipelock.tbt_alt_mode in icl_update_active_dpll() and
mtl_ddi_tc_phy_get_config() would keep it consistent with the active DPLL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215032321.1614=
255-1-suraj.kandpal@intel.com?part=3D14
