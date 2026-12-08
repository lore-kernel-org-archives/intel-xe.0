Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78043606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 05:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVYfqzyZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B4C510E448;
	Tue,  8 Dec 2026 05:59:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4997E10E06E;
 Tue,  8 Dec 2026 05:59:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C25A960534;
 Tue,  8 Dec 2026 05:59:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F96E1F00936;
 Tue,  8 Dec 2026 05:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796709576;
 bh=scgHiVb1VYbveOP+ZZT1kLPA9jGOM+mbSdFYfr2XEVw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fVYfqzyZ0Z2msMr7tfz0DpATlbVw1/cphwj5QWEEY+BalOLItQe0M9GkuK1lAUz9F
 gQzmzso8y+1hK2v1ZQ+fJOWIOF78RK/kp/gH4wDTPmpnnTFdRpRMlaaq7Mr6vIqI7o
 8TvulDj8svz99L1XYJchhs18hkVdNqCUZYm3uZ2pjikPZ1nevtSY8UWw+WAoBSkcwt
 rWMdAd6nnQIRVYK8w5Rt+cDw+M45epjJ9odQvlUZ0xT9zZmGYjvHJSZD3cVlo69sSU
 YQSPDGJNRgh+UyU1eWZIeeo6CXjhXcWgPRuPSELZAryEmcZ5yXI4Qi/UBLvKxQVkeW
 80RBU2vmrlByw==
Message-ID: <sashiko-outbox-255836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/i915/hdcp: Reject Type 1 on MST with an HDCP1.x
 sink in the topology
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208053714.2232045-4-suraj.kandpal@intel.com>
References: <20261208053714.2232045-1-suraj.kandpal@intel.com>
 <20261208053714.2232045-4-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:59:36 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/i915/hdcp: intel_hdcp_mst_type1_possible() ignores
  sibling CRTC state
- [Medium] drm/i915/hdcp: intel_hdcp_mst_type1_possible() uses stale
  sink capability
- [Medium] drm/i915: rejecting MST Type 1 in intel_hdcp_atomic_check()
  breaks DRM UAPI
- [Medium] drm/i915/hdcp: transient RX_CAPS error mis-caches HDCP1
  across MST port
- [Medium] drm/i915/hdcp: intel_hdcp_atomic_check() rejects MST Type 1
  state restore
--

commit 4774845ca266f56a99f30baee4fd7a528c1c1f32
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/hdcp: Reject Type 1 on MST with an HDCP1.x sink in the topology

This commit adds intel_hdcp_mst_type1_possible() so that
intel_hdcp_type1_possible() rejects HDCP Type 1 on an MST connector when
any registered sibling connector on the same MST port is cached as an
HDCP 1.x sink.

> diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/=
i915/display/intel_hdcp.c
> index a9ff8660aa739..63d53ed9af07f 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdcp.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
> @@ -2745,6 +2745,37 @@ void intel_hdcp_cleanup(struct intel_connector *co=
nnector)
[ ... ]
> +static bool intel_hdcp_mst_type1_possible(struct intel_connector *connec=
tor)
> +{
> +	struct intel_display *display =3D to_intel_display(connector);
> +	struct drm_connector_list_iter conn_iter;
> +	struct intel_connector *iter;
> +	bool possible =3D true;
> +
> +	drm_connector_list_iter_begin(display->drm, &conn_iter);
> +	for_each_intel_connector_iter(iter, &conn_iter) {
> +		if (iter->mst.dp !=3D connector->mst.dp ||
> +		    drm_connector_is_unregistered(&iter->base))
> +			continue;

[Severity: Medium]
Can a disconnected sink on a persistent MST hub port leave
iter->hdcp.sink_capability stuck at INTEL_HDCP_SINK_HDCP1?

When a sink is unplugged from a persistent MST hub port,
drm_dp_mst_handle_conn_stat() clears port->ddps and port->pdt while
leaving port->connector registered.

Because only mst_connector_detect_ctx() resets sink_capability, Type 1 on
an HDCP 2.2 sibling fails with -EINVAL until userspace reprobes the
unplugged connector.  With DRM_FORCE_OFF on that sibling, detect is
skipped and Type 1 stays rejected permanently.

Checking the live MST port plug state (port->ddps, port->pdt, and
port->ldps under mgr->base.lock) would filter out unplugged hub ports
without waiting for detect.

[Severity: Medium]
Should intel_hdcp_mst_type1_possible() ignore sibling MST connectors that
have no active CRTC?

A plugged-in but disabled HDCP 1.x display stays registered with
INTEL_HDCP_SINK_HDCP1 cached, even though disabled MST connectors release
their VCPI time slots and are excluded from
intel_hdcp_required_content_stream().

On MST hubs that only report HDCP1_DEVICE_DOWNSTREAM for active streams,
this regresses Type 1 on an HDCP 2.2 sibling by returning -EINVAL unless
the HDCP 1.x display is physically unplugged.

Since drm_atomic_helper_check_modeset() holds connection_mutex, passing
the atomic state and skipping siblings whose resulting crtc is NULL
avoids this while hdcp2_authenticate_repeater_topology() still enforces
RxInfo at authentication time.

> +
> +		if (iter->hdcp.sink_capability =3D=3D INTEL_HDCP_SINK_HDCP1) {
> +			drm_dbg_kms(display->drm,
> +				    "[CONNECTOR:%d:%s] HDCP1.x sink [CONNECTOR:%d:%s] on the same MS=
T topology\n",
> +				    connector->base.base.id, connector->base.name,
> +				    iter->base.base.id, iter->base.name);
> +			possible =3D false;
> +			break;
> +		}

[Severity: Medium]
Could a transient RX_CAPS AUX error during detect on one sibling reject
Type 1 for the entire MST port?

During mst_connector_detect_ctx() -> intel_hdcp_check_sink_capability(),
intel_dp_hdcp_get_remote_capability() and shim->hdcp_2_2_get_capability()
discard negative AUX errors while leaving *hdcp_capable true, which caches
INTEL_HDCP_SINK_HDCP1 instead of INTEL_HDCP_SINK_UNKNOWN.

With this check, a single mis-cached sibling makes
intel_hdcp_atomic_check() return -EINVAL for every connector on the same
mst.dp, blocking the commit from reaching _intel_hdcp_enable() and the
retry loop in hdcp2_authentication_key_exchange().

[ ... ]

> @@ -2755,6 +2786,9 @@ static bool intel_hdcp_type1_possible(struct intel_=
connector *connector)
>  	if (hdcp->sink_capability =3D=3D INTEL_HDCP_SINK_HDCP1)
>  		return false;
> =20
> +	if (connector->mst.dp && !intel_hdcp_mst_type1_possible(connector))
> +		return false;

[Severity: Medium]
Does returning -EINVAL from intel_hdcp_atomic_check() for an HDCP 2.2 MST
connector violate the DRM Content Protection UAPI?

The Content Protection UAPI in drivers/gpu/drm/drm_connector.c states that
UNDESIRED -> DESIRED transitions cannot fail and that DESIRED is preserved
so the kernel retries authentication across downstream device changes.
Only setting ENABLED directly returns -EINVAL in core DRM.

Rejecting DESIRED + TYPE1 here fails bundled modesets or pageflips from
conforming compositors when an HDCP 1.x sibling is present.  It also
breaks later ENABLED -> DESIRED commits if an HDCP 1.x sibling is plugged
in while Type 1 is active.

[Severity: Medium]
Will this cause intel_hdcp_atomic_check() to fail display state
restoration on resume or display reset?

When an HDCP 2.2 MST connector is active with ENABLED + TYPE1 and any
sibling on the same mst.dp caches INTEL_HDCP_SINK_HDCP1,
drm_atomic_helper_suspend() duplicates the ENABLED state and
drm_atomic_helper_disable_all() downgrades the live state to DESIRED.

On __intel_display_driver_resume() or intel_display_reset_finish(),
drm_atomic_helper_commit_duplicated_state() commits old_cp =3D=3D DESIRED
against new_cp =3D=3D ENABLED with TYPE1.

Because the Type 1 check in intel_hdcp_atomic_check() runs before the
DESIRED -> ENABLED exemption, it sees old_cp !=3D new_cp and returns
-EINVAL, aborting the restore commit and leaving all displays blank.

Exempting the kernel-internal DESIRED -> ENABLED transition with unchanged
hdcp_content_type before checking intel_hdcp_type1_possible() would avoid
breaking state restoration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208053714.2232=
045-1-suraj.kandpal@intel.com?part=3D3
