Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EE9606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 05:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyanTPG+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30FDE10E170;
	Tue,  8 Dec 2026 05:59:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D85B10E06E;
 Tue,  8 Dec 2026 05:59:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3446960098;
 Tue,  8 Dec 2026 05:59:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C55441F00936;
 Tue,  8 Dec 2026 05:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796709570;
 bh=BJxzZx/OueaK2qxZaSfC6JfvYKbwVI14Du1mxuBjcG4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TyanTPG+ZxbsbsvAKTN95SKI8lJfitcBrFLLUS/VZGhdWXy/I3x/BoTuCYHNpHkXO
 HfJebRAtDBECWTPEiS85zUvxOkFPNoPnRbzlY6H9hbYoP47kINNHtYQybfBGHKQ6bu
 XbhSzgiOm36PpNclNYx25FhpRPv75z8GFAwY6Cl9Nkd7naGR2RCDTxVrgyvnPa6vok
 a39XIbH/Lyj7GuLu2yzoMDc4qgvvK/GN5FeXDpRwTemohEsP+TaIcxGhMF39fqmwBl
 JYWuF6exfTpQENyFZpoWiM46KspsZ/pCDgJbvQPbcT7DAdeKDTTr3qmTE6WR2h03wb
 xqoB5nioQEcHA==
Message-ID: <sashiko-outbox-255835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] drm/i915/hdcp: Cache the sink HDCP capability at
 detect
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208053714.2232045-2-suraj.kandpal@intel.com>
References: <20261208053714.2232045-1-suraj.kandpal@intel.com>
 <20261208053714.2232045-2-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:59:30 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/i915/hdcp: intel_dp_force() and intel_hdmi_force() skip
  sink_capability
- [Medium] drm/i915/hdcp: intel_hdcp_check_sink_capability() ignores bus
  read errors
- [Low] drm/i915/hdcp: wasted HDCP 1.4 read and misleading log on HDCP
  2.2 sinks
- [Low] drm/i915/hdcp: update sink capability after putting
  POWER_DOMAIN_GMBUS
--

commit f272c8e65198c5180f3f7b51be07db6bf6368b96
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/hdcp: Cache the sink HDCP capability at detect

This commit adds intel_hdcp_update_sink_capability() to sample and cache
the sink's HDCP capability in connector->hdcp.sink_capability during DP,
DP MST, and HDMI connector detection.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index bc7d86d83cc91..23a4e7ca13284 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -6754,6 +6754,8 @@ intel_dp_detect(struct drm_connector *_connector,
>  						 status,
>  						 intel_dp->dpcd,
>  						 intel_dp->downstream_ports);
> +
> +	intel_hdcp_update_sink_capability(connector, status);
>  out_vdd_off:
>  	intel_pps_vdd_off(intel_dp);
> =20

[Severity: Medium]
Should intel_dp_force() and intel_hdmi_force() also call
intel_hdcp_update_sink_capability()?

When connector->force is set (e.g., via video=3D or sysfs),
drm_helper_probe_single_connector_modes() calls connector->funcs->force()
instead of the detect callback.  Because neither intel_dp_force() nor
intel_hdmi_force() updates hdcp->sink_capability, forcing a connector off
leaves a stale capability from the previous sink, and forcing one on never
samples the attached sink.

With the later atomic check patches in this series, a stale
INTEL_HDCP_SINK_HDCP1 causes HDCP Type 1 commits to fail with -EINVAL even
after switching to an HDCP 2.2 sink, while a connector forced on from boot
stays at INTEL_HDCP_SINK_UNKNOWN.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/=
i915/display/intel_hdcp.c
> index 1eb740243bbac..282af01eb34fe 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdcp.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
> @@ -312,6 +312,67 @@ static void intel_hdcp_get_remote_capability(struct =
intel_connector *connector,
>  		*hdcp2_capable =3D false;
>  }
> =20
> +static void intel_hdcp_check_sink_capability(struct intel_connector *con=
nector,
> +					     bool *hdcp_capable,
> +					     bool *hdcp2_capable)
> +{
> +	const struct intel_hdcp_shim *shim =3D connector->hdcp.shim;
> +
> +	*hdcp_capable =3D false;
> +	*hdcp2_capable =3D false;
> +
> +	if (shim->get_remote_hdcp_capability) {
> +		shim->get_remote_hdcp_capability(connector, hdcp_capable,
> +						 hdcp2_capable);
> +
> +		/* HDCP2.2 is authenticated with the MST branch device */
> +		if (*hdcp2_capable)
> +			shim->hdcp_2_2_get_capability(connector->mst.dp->attached_connector,
> +						      hdcp2_capable);
> +		return;
> +	}
> +
> +	if (shim->hdcp_2_2_get_capability)
> +		shim->hdcp_2_2_get_capability(connector, hdcp2_capable);
> +
> +	*hdcp_capable =3D intel_hdcp_get_capability(connector);
> +}

[Severity: Medium]
Can ignoring negative return values from the capability shims cache an
HDCP 2.2 sink as INTEL_HDCP_SINK_HDCP1 after a transient bus error?

As noted in hdcp2_authentication_key_exchange(), DP and MST docks often
return AUX errors on HDCP 2.2 registers during suspend/resume.  If
hdcp_2_2_get_capability() fails with a transport error such as -ETIMEDOUT
or -EBUSY while the HDCP 1.4 read succeeds,
intel_hdcp_update_sink_capability() caches INTEL_HDCP_SINK_HDCP1 instead
of INTEL_HDCP_SINK_UNKNOWN.

With the follow-up commits "drm/i915/hdcp: Reject unachievable HDCP Type 1
at atomic check" and "drm/i915/hdcp: Reject Type 1 on MST with an HDCP1.x
sink in the topology", that causes Type 1 atomic commits to fail with
-EINVAL (across the whole MST port on MST).  The follow-up commit
"drm/i915/hdcp: Re-check the sink HDCP capability after hotplug" only
re-checks once after 2000 ms, so commits during that window still fail and
a persistent error leaves the cache stuck at INTEL_HDCP_SINK_HDCP1.

Propagating unambiguous transport errors (such as -ETIMEDOUT, -EBUSY,
-EAGAIN, -EPROTO, -ENOMEM) and leaving sink_capability at
INTEL_HDCP_SINK_UNKNOWN would avoid false rejections.

> +void intel_hdcp_update_sink_capability(struct intel_connector *connector,
> +				       enum drm_connector_status status)
> +{
> +	struct intel_display *display =3D to_intel_display(connector);
> +	struct intel_hdcp *hdcp =3D &connector->hdcp;
> +	bool hdcp_capable, hdcp2_capable;
> +	u8 capability;
> +
> +	if (!hdcp->shim)
> +		return;
> +
> +	if (status !=3D connector_status_connected) {
> +		hdcp->sink_capability =3D INTEL_HDCP_SINK_UNKNOWN;
> +		return;
> +	}
> +
> +	intel_hdcp_check_sink_capability(connector, &hdcp_capable,
> +					 &hdcp2_capable);
> +
> +	if (hdcp2_capable)
> +		capability =3D INTEL_HDCP_SINK_HDCP2;
> +	else if (hdcp_capable)
> +		capability =3D INTEL_HDCP_SINK_HDCP1;
> +	else
> +		capability =3D INTEL_HDCP_SINK_NONE;
> +
> +	hdcp->sink_capability =3D capability;
> +
> +	drm_dbg_kms(display->drm,
> +		    "[CONNECTOR:%d:%s] Sink HDCP capability: %s\n",
> +		    connector->base.base.id, connector->base.name,
> +		    capability =3D=3D INTEL_HDCP_SINK_HDCP2 ? "HDCP2.2 HDCP 1.4" :
> +		    capability =3D=3D INTEL_HDCP_SINK_HDCP1 ? "HDCP1.4" : "None");
> +}

[Severity: Low]
Does intel_hdcp_check_sink_capability() need to call
intel_hdcp_get_capability() when *hdcp2_capable is already true?

When hdcp2_capable is true, intel_hdcp_update_sink_capability() sets
INTEL_HDCP_SINK_HDCP2 and discards hdcp_capable, so the extra GMBUS BKSV
or DP AUX BCAPS read on every connected HDCP 2.2 HDMI/DP SST detect is
unused.

Also, the drm_dbg_kms() message prints "HDCP2.2 HDCP 1.4" whenever
capability is INTEL_HDCP_SINK_HDCP2, even if hdcp_capable was false.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/=
i915/display/intel_hdmi.c
> index 26aafaaa0e51a..9a76929ab15d0 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdmi.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
> @@ -2644,6 +2644,8 @@ intel_hdmi_detect(struct drm_connector *_connector,=
 bool force)
>  	if (status !=3D connector_status_connected)
>  		cec_notifier_phys_addr_invalidate(intel_hdmi->cec_notifier);
> =20
> +	intel_hdcp_update_sink_capability(connector, status);
> +
>  	return status;
>  }

[Severity: Low]
Should intel_hdcp_update_sink_capability() be called before
intel_display_power_put(display, POWER_DOMAIN_GMBUS, wakeref)?

intel_hdmi_detect() drops POWER_DOMAIN_GMBUS right above, so on a
connected HDMI sink each subsequent HDCP DDC read in gmbus_xfer() has to
synchronously re-acquire and release POWER_DOMAIN_GMBUS (and any backing
power well).  Calling it before releasing the wakeref avoids that
power-domain churn, matching intel_dp_detect() keeping VDD on across the
call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208053714.2232=
045-1-suraj.kandpal@intel.com?part=3D1
