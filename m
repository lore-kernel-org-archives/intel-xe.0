Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4605C606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 22:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuiAl8VW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DDD710E2BE;
	Mon,  7 Dec 2026 22:38:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9471F10E2BE;
 Mon,  7 Dec 2026 22:38:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4C52F40664;
 Mon,  7 Dec 2026 22:38:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13F841F00936;
 Mon,  7 Dec 2026 22:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796683099;
 bh=+C1is3aXuNhz8EYTkGkznbcb0xxa1rDTbylUUbbI67w=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BuiAl8VW2RdoVardezyNmFH4FPFPfcQMv/7B5vcz8QAaECJ8AvijeJii8E/tAqYct
 vr3zkBmLfNgXrB0f1TtZdtD2CT/mFid23HZBVi/i8yoWNQx3J/j9B/I4qnVXLxNEjO
 YXqSB/Qi1GILh04l73Jl8jjnr9lymsH0AdJFYQkxoiZA54nYldk/KZofM4aYUdRG3Y
 hQiJVRgca0+PG2ViQI+LJwVfc7svg3wmo6S/fEVfGslwnBJPcXwySOf/xupupIxX+g
 TqHL37gjXEi/6ZYOPrRhZco4F1EK/5z/sDXXXqBENrOCWe2Ij69YgFh0PAJAAzD7lw
 D4FRj+s6ArfGA==
Message-ID: <sashiko-outbox-255313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/13] drm/i915/ddi_mgr: Register encoders with
 dynamic DDI support
To: "Imre Deak" <imre.deak@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207192418.1584765-10-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-10-imre.deak@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:38:18 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/i915/ddi_mgr: HDMI init overwrites shared HDCP protocol on
  pool DDIs
- [Medium] drm/i915/ddi_mgr: data race on connector->encoder in
  connector_dig_port()
- [Medium] drm/i915/ddi_mgr: -ENODEV in connector atomic check aborts
  init/resume commits
- [Medium] drm/i915/ddi_mgr: ALT fallback uses non-DP VBT entry, capping
  DP to 1 lane
- [Medium] drm/i915/ddi_mgr: stale DDI_BUF_PORT_REVERSAL inherited on
  reallocated DDI
- [Medium] drm/i915/ddi_mgr: find_alt_devdata() may pick eDP VBT entry
  outside pool
- [Low] drm/i915/ddi_mgr: unavailable DP connectors run 32-retry DPCD
  probes
--

commit 443f0c8f3c1f58de4ef8511480002c872b0d7cb7
Author: Imre Deak <imre.deak@intel.com>

drm/i915/ddi_mgr: Register encoders with dynamic DDI support

This commit registers DP and, when needed, HDMI connectors for encoders in
the dynamic DDI pool, selects their VBT devdata, lane reversal, and legacy
Type-C mode from the active allocation, and rejects modesets on unavailable
pool connectors.

> diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/dr=
m/i915/display/intel_atomic.c
> index 8badcd4c04aea..874df5e60cedc 100644
> --- a/drivers/gpu/drm/i915/display/intel_atomic.c
> +++ b/drivers/gpu/drm/i915/display/intel_atomic.c

[ ... ]

> @@ -129,6 +130,9 @@ int intel_digital_connector_atomic_check(struct drm_c=
onnector *conn,
>  	if (!new_state->crtc)
>  		return 0;
> =20
> +	if (!intel_ddi_mgr_connector_available(to_intel_connector(conn)))
> +		return -ENODEV;
> +
>  	crtc_state =3D drm_atomic_get_new_crtc_state(state, new_state->crtc);

[Severity: Medium]
Can returning -ENODEV here abort the entire restore commit on system resume
and leave unaffected displays like eDP blank?

If a system suspends with an active legacy HDMI output on a pool DDI and
firmware reallocates that DDI to a DP-alt sink during suspend,
intel_ddi_mgr_resume() updates the route before
__intel_display_driver_resume() commits the saved state in one
drm_atomic_helper_commit_duplicated_state() call.  Because the unavailable
connector is still attached to its CRTC, this check fails the whole commit
instead of letting unaffected CRTCs restore.

The same failure can hit intel_initial_commit() at boot if
intel_ddi_mgr_init() falls back to ALT mode while BIOS left a legacy HDMI
output active without PHY ownership set.  Detaching or disabling unavailable
pool connectors before committing during resume and initial sanitization
would avoid aborting the other CRTCs.

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i=
915/display/intel_ddi.c
> index 25e8dedd17093..c8af8417a45b6 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c

[ ... ]

> @@ -5297,6 +5298,12 @@ void intel_ddi_init(struct intel_display *display,
>  		intel_bios_encoder_supports_hdmi(devdata);
>  	init_dp =3D intel_bios_encoder_supports_dp(devdata);
> =20
> +	if (intel_ddi_mgr_is_pool_ddi(display, port)) {
> +		init_dp =3D true;
> +		init_hdmi =3D intel_ddi_mgr_pool_supports_hdmi(display);
> +		devdata =3D intel_ddi_mgr_get_devdata_for_ddi(display, port);
> +	}
> +
>  	if (intel_bios_encoder_is_lspcon(devdata)) {

[Severity: High]
Does initializing both DP and HDMI connectors on every pool DDI clobber the
shared HDCP protocol on dig_port and break HDCP 2.2 on DP links?

When any dynamic legacy port in the pool supports HDMI, intel_ddi_init()
registers the DP connector first and the HDMI connector second.  In
intel_hdmi_init_connector() -> intel_hdcp_init() ->
initialize_hdcp_port_data(), the shared dig_port->hdcp.port_data.protocol is
overwritten with HDCP_PROTOCOL_HDMI.  _intel_hdcp_enable() never refreshes
data->protocol from hdcp->shim->protocol before
intel_hdcp_gsc_initiate_session(), so GSC firmware receives
HDCP_PROTOCOL_HDMI for DP-alt, TBT-alt, and legacy DP SST sessions.

Updating dig_port->hdcp.port_data.protocol from hdcp->shim->protocol in
_intel_hdcp_enable() under dig_port->hdcp.mutex would prevent the clobber.

[Severity: Low]
Will registering a DP connector on an HDMI-only legacy pool DDI cause
32-retry DPCD probe sleeps whenever an HDMI monitor is connected?

Because the legacy TC PHY asserts live HPD for the HDMI sink,
intel_digital_port_connected() returns true.  Even with AUX access gated to
return -ENXIO in commit "drm/i915/ddi_mgr: Keep AUX access consistent with
DDI pool routes", drm_dp_dpcd_access() does not stop on -ENXIO and sleeps
500-600 us across 31 retries (~15.5-18.6 ms) on every long HPD in
intel_dp_hpd_pulse() and on every intel_dp_detect() probe while holding
mode_config.mutex and connection_mutex.

Bailing out early in intel_dp_detect() and intel_dp_hpd_pulse() when the DP
connector or its AUX channel is unavailable would avoid these stalls.

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/d=
rm/i915/display/intel_ddi_mgr.c
> index dab802536935d..9c9e3ad6d0027 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c

[ ... ]

> +bool intel_ddi_mgr_encoder_has_lane_reversal(struct intel_encoder *encod=
er)
> +{
> +	struct intel_display *display =3D to_intel_display(encoder);
> +
> +	if (!intel_ddi_mgr_is_legacy_pool_encoder(encoder))
> +		return false;
> +
> +	return intel_bios_encoder_lane_reversal(encoder->devdata) ||
> +		intel_de_read(display, DDI_BUF_CTL(encoder->port)) & DDI_BUF_PORT_REVE=
RSAL;
> +}

[Severity: Medium]
Can reading DDI_BUF_PORT_REVERSAL here without checking DDI_BUF_CTL_ENABLE
inherit stale lane reversal from a different legacy PHY?

intel_ddi_buf_disable() clears only DDI_BUF_CTL_ENABLE and leaves
DDI_BUF_PORT_REVERSAL latched in DDI_BUF_CTL(port).  Across driver reload,
kexec, or BIOS handoff while PW_2 stays powered, a disabled DDI is not in
busy_ddi_mask and can be reallocated to a non-reversed legacy PHY.
ORing in the stale DDI_BUF_PORT_REVERSAL bit then sets
dig_port->lane_reversal on the new PHY and programs reversed lanes,
breaking output on that port.

Only consulting DDI_BUF_PORT_REVERSAL when DDI_BUF_CTL_ENABLE is set would
limit hardware readout to active inherited routes.

> +const struct intel_bios_encoder_data *
> +intel_ddi_mgr_get_devdata_for_ddi(struct intel_display *display, enum po=
rt ddi)
> +{
> +	struct intel_ddi_mgr *mgr =3D display->ddi_mgr;
> +	enum tc_port phy =3D legacy_phy_for_ddi(display, ddi);
> +
> +	if (phy !=3D TC_PORT_NONE)
> +		return intel_bios_encoder_data_lookup(display, tc_to_port(phy));
> +
> +	/*
> +	 * Routes are all ALT if the manager fell back to ALT mode, in which
> +	 * case DDIs with a legacy VBT entry can also serve alt-mode sinks.
> +	 */
> +	if (intel_ddi_mgr_is_pool_ddi(display, ddi) && mgr->alt_devdata)
> +		return mgr->alt_devdata;
> +
> +	return intel_bios_encoder_data_lookup(display, ddi);
> +}

[Severity: Medium]
If mgr->alt_devdata is NULL and a pool DDI whose own VBT entry is HDMI-only
operates in ALT mode, does falling back to intel_bios_encoder_data_lookup()
clamp its DP link to 1 lane?

intel_ddi_mgr only activates on VBT version >=3D 264, so
intel_bios_dp_max_lane_count() unconditionally returns
devdata->child.dp_max_lane_count + 1 without checking
intel_bios_encoder_supports_dp().  On an HDMI-only entry where
dp_max_lane_count is zero, that returns 1, and
intel_dp_max_source_lane_count() caps the alt-mode DP link to a single lane.

Checking intel_bios_encoder_supports_dp() in intel_bios_dp_max_lane_count()
(or not applying non-DP VBT entries to DP link limits) would avoid this cap.

> +static struct intel_digital_port *connector_dig_port(struct intel_connec=
tor *connector)
> +{
> +	if (intel_attached_encoder(connector))
> +		return intel_attached_dig_port(connector);
> +
> +	if (connector->mst.dp)
> +		return dp_to_dig_port(connector->mst.dp);
> +
> +	return NULL;
> +}

[Severity: Medium]
Is there a data race on connector->encoder for DP MST connectors here?

For MST connectors, connector->encoder is initialized to NULL and written
without modeset locks in mst_stream_pre_enable() during an asynchronous
non-blocking commit.  A concurrent atomic check (such as
DRM_MODE_ATOMIC_TEST_ONLY) reaches connector_dig_port() under
connection_mutex and performs two plain reads of connector->encoder before
checking the immutable connector->mst.dp:

CPU0 (atomic_check)              CPU1 (commit_work)
mst_connector_atomic_check()
  ...
    connector_dig_port()
      intel_attached_encoder()   mst_stream_pre_enable()
        read conn->encoder         conn->encoder =3D encoder  <-- data race

Checking connector->mst.dp before intel_attached_encoder(connector), as
intel_attached_dp() does, avoids reading the mutable connector->encoder
field on MST connectors altogether.

[ ... ]

> +static bool is_alt_devdata(const struct intel_bios_encoder_data *vbt)
> +{
> +	return vbt && (intel_bios_encoder_supports_typec_usb(vbt) ||
> +		       intel_bios_encoder_supports_tbt(vbt));
> +}
> +
> +/*
> + * Prefer an alt-mode VBT entry for a DDI in the pool. Firmware can
> + * assign a pool DDI to an alt-mode sink even when all in-pool VBT
> + * entries describe legacy ports. In that case, use the link limits
> + * from an alt-mode VBT entry for a DDI outside the pool, if available.
> + */
> +static const struct intel_bios_encoder_data *
> +find_alt_devdata(struct intel_display *display, u8 pool_ddi_mask)
> +{
> +	const struct intel_bios_encoder_data *in_pool_vbt =3D NULL;
> +	const struct intel_bios_encoder_data *out_of_pool_vbt =3D NULL;
> +	int ddi;
> +
> +	for (ddi =3D 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
> +		const struct intel_bios_encoder_data *vbt;
> +
> +		vbt =3D intel_bios_encoder_data_lookup(display, ddi_to_port(ddi));
> +		if (!is_alt_devdata(vbt))
> +			continue;
> +
> +		if (pool_ddi_mask & BIT(ddi)) {
> +			if (!in_pool_vbt)
> +				in_pool_vbt =3D vbt;
> +		} else if (!out_of_pool_vbt) {
> +			out_of_pool_vbt =3D vbt;
> +		}
> +	}

[Severity: Medium]
Can find_alt_devdata() pick an out-of-pool eDP VBT entry when no in-pool
alt-mode entry exists, causing alt-mode pool encoders to be misclassified as
eDP?

verify_ddi_pool() rejects eDP entries only for in-pool DDIs, and
is_alt_devdata() does not exclude eDP or require DP support.  On
DISPLAY_VER >=3D 30, eDP-on-TC is supported outside the pool and intel_bios=
.c
does not clear stray dp_usb_type_c or tbt bits on eDP entries.  If such an
entry is selected as mgr->alt_devdata, _intel_dp_is_port_edp() matches it in
intel_dp_init_connector(), turning the alt-mode pool encoder into
INTEL_OUTPUT_EDP and tearing it down when eDP PPS/DPCD initialization fails.

Rejecting eDP entries and requiring intel_bios_encoder_supports_dp() in
is_alt_devdata() would keep out-of-pool candidates consistent with
verify_ddi_pool().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207192418.1584=
765-1-imre.deak@intel.com?part=3D9
