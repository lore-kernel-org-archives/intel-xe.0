Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43419606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 06:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mqrix/+R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 068BF10E426;
	Tue,  8 Dec 2026 06:08:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A36D710EA79;
 Tue,  8 Dec 2026 06:07:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C420F60A82;
 Tue,  8 Dec 2026 06:07:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605121F00936;
 Tue,  8 Dec 2026 06:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796710072;
 bh=90QYz/FUOzXi589c022dh9Y4+hDfkMf5z0kU83VVhSI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Mqrix/+RnO20G2NIoEmsx84ICg/uUU7wmR4JX6loCVaowbR7pdf0TWAC7WgqMuLtS
 d1o+JIpk1d6hsffDlFjxb/bXSA/+jsXOpNX9tpbPDzPF6Mj5E5xb6fzeFmeyV3fkEl
 E/yrRe2IXJcty4gGBV+oKKMPHXoCuLPfzsRVfS+yK5LHZFyb0B9ZAh9+mQDA4nvFj7
 LXNZFxhmmBGOk2Lbd32vJwpL+Q12h9/dmalg5yulEQuCL620+GftV2jBcly97f0hrw
 cxUW7ymgVsjmJ99vNiF6Gar7kexHBR+h3kqtZXdKMU73+Ij8bx8ztTkqG+ct3wguJu
 tQkThj6ztjGCQ==
Message-ID: <sashiko-outbox-255859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] drm/i915/hdcp: Reject unachievable HDCP Type 1 at
 atomic check
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208053714.2232045-3-suraj.kandpal@intel.com>
References: <20261208053714.2232045-1-suraj.kandpal@intel.com>
 <20261208053714.2232045-3-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:07:52 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/i915/hdcp: intel_hdcp_atomic_check() breaks Content
  Protection UAPI
- [Medium] drm/i915/hdcp: intel_hdcp_type1_possible() misses SINK_NONE
  and force_hdcp14
- [Medium] drm/i915/hdcp: intel_hdcp_atomic_check() bypasses Type 1
  check before CRTC
- [Medium] drm/i915/hdcp: intel_hdcp_type1_possible() can falsely reject
  Type 1
- [Medium] drm/i915/hdcp: intel_hdcp_atomic_check() can reject
  duplicated restore state
- [Low] drm/i915/hdcp: intel_hdcp_type1_possible() ignores force_hdcp14
  override
--

commit 49bdd3a166fae8c747bb53f55912debb7d36d225
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/hdcp: Reject unachievable HDCP Type 1 at atomic check

This commit changes intel_hdcp_atomic_check() to return an error and
reject atomic commits requesting HDCP Type 1 with -EINVAL when the
connector or cached sink capability cannot support HDCP 2.2.

> diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/=
i915/display/intel_hdcp.c
> index 282af01eb34fe..a9ff8660aa739 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdcp.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
> @@ -2745,13 +2745,30 @@ void intel_hdcp_cleanup(struct intel_connector *c=
onnector)
>  	mutex_unlock(&hdcp->mutex);
>  }
> =20
> -void intel_hdcp_atomic_check(struct drm_atomic_commit *state,
> -			     struct drm_connector *connector,
> -			     struct drm_connector_state *old_state,
> -			     struct drm_connector_state *new_state)
> +static bool intel_hdcp_type1_possible(struct intel_connector *connector)
>  {
> +	struct intel_hdcp *hdcp =3D &connector->hdcp;
> +
> +	if (!hdcp->hdcp2_supported)
> +		return false;
> +
> +	if (hdcp->sink_capability =3D=3D INTEL_HDCP_SINK_HDCP1)
> +		return false;
> +
> +	return true;
> +}

[Severity: Medium]
Should intel_hdcp_type1_possible() also reject INTEL_HDCP_SINK_NONE?

intel_hdcp_update_sink_capability() caches connected sinks without HDCP
support as INTEL_HDCP_SINK_NONE.  Letting that fall through to return true
allows a Type 1 commit to pass atomic check, set crtc_state->mode_changed,
and fail silently in _intel_hdcp_enable(), leaving Content Protection stuck
at Desired with no uevent.

If INTEL_HDCP_SINK_NONE is rejected here, intel_hdcp_check_sink_capability()
should leave sink_capability as INTEL_HDCP_SINK_UNKNOWN on AUX/I2C errors so
transient read failures do not reject capable sinks.

[Severity: Low]
Should intel_hdcp_type1_possible() also return false when hdcp->force_hdcp14
is set?

When i915_force_hdcp14 is enabled via debugfs, _intel_hdcp_enable() skips
HDCP 2.2 and also skips HDCP 1.4 for Type 1, so Type 1 commits pass atomic
check and fail silently instead of behaving like an HDCP 1.4-only sink.

[Severity: Medium]
Can relying on cached INTEL_HDCP_SINK_HDCP1 here falsely reject valid
HDCP 2.2 sinks with -EINVAL?

intel_hdcp_check_sink_capability() ignores negative errors from
hdcp_2_2_get_capability() and get_remote_hdcp_capability(), and
intel_dp_hdcp_get_remote_capability() ignores _intel_dp_hdcp2_get_capabilit=
y()
errors before reading BCAPS.

If the HDCP 2.2 probe fails transiently while HDCP 1.4 succeeds,
sink_capability is cached as INTEL_HDCP_SINK_HDCP1 and Type 1 commits are
rejected before _intel_hdcp_enable() can re-probe the active link.

On DP MST, _intel_hdcp_enable() authenticates via the branch device rather
than get_remote_hdcp_capability(), so a failing remote HDCP 2.2 DPCD read
can reject Type 1 commits that authentication would otherwise accept.

The 2000ms re-check in commit "drm/i915/hdcp: Re-check the sink HDCP
capability after hotplug" still leaves a window where immediate hotplug
commits fail with -EINVAL and no uevent is sent if capability later upgrade=
s.

[ ... ]

>  	if (!new_state->crtc) {
> @@ -2762,7 +2779,17 @@ void intel_hdcp_atomic_check(struct drm_atomic_com=
mit *state,
>  		if (old_cp =3D=3D DRM_MODE_CONTENT_PROTECTION_ENABLED)
>  			new_state->content_protection =3D
>  				DRM_MODE_CONTENT_PROTECTION_DESIRED;
> -		return;
> +		return 0;
> +	}
> +
> +	if ((old_ct !=3D new_ct || old_cp !=3D new_cp) &&
> +	    new_cp !=3D DRM_MODE_CONTENT_PROTECTION_UNDESIRED &&
> +	    new_ct =3D=3D DRM_MODE_HDCP_CONTENT_TYPE1 &&
> +	    !intel_hdcp_type1_possible(connector)) {
> +		drm_dbg_kms(display->drm,
> +			    "[CONNECTOR:%d:%s] HDCP Type 1 is not possible\n",
> +			    connector->base.base.id, connector->base.name);
> +		return -EINVAL;
>  	}

[Severity: High]
Does returning -EINVAL here break the documented DRM Content Protection UAPI
and fail hotplug modesets?

drivers/gpu/drm/drm_connector.c documents that Desired persists across hotp=
lug
and downstream device changes, that userspace Undesired -> Desired transiti=
ons
cannot fail, and that userspace may not know the link's HDCP version.
Rejecting the commit fails any bundled modeset or plane update.

This also breaks hotplug recovery when swapping from an HDCP 2.2 sink to an
HDCP 1.4 sink before intel_hdcp_prop_work() downgrades content_protection to
Desired.  Because drm_atomic_connector_set_property() forbids userspace from
passing Enabled, a modeset passing Desired hits old_cp !=3D new_cp and fail=
s.

[Severity: Medium]
Can userspace bypass this Type 1 check by setting the HDCP properties before
attaching a CRTC?

When new_state->crtc is NULL, intel_hdcp_atomic_check() returns 0 before
calling intel_hdcp_type1_possible(), letting Desired + Type 1 be staged on a
disabled connector.  When a later commit attaches a CRTC without changing
either property, old_cp =3D=3D new_cp and old_ct =3D=3D new_ct skip the che=
ck.

_intel_hdcp_enable() then fails silently on an HDCP 1.4 sink, leaving Conte=
nt
Protection stuck at Desired with no uevent.  Checking !old_state->crtc here
would cover that transition.

[Severity: Medium]
Can this check reject drm_atomic_helper_commit_duplicated_state() during
system resume or GPU display reset and leave all displays disabled?

If detect updates hdcp->sink_capability to INTEL_HDCP_SINK_HDCP1 while
connector->state->content_protection is still Enabled (before
intel_hdcp_prop_work() runs), drm_atomic_helper_duplicate_state() saves
Enabled and drm_atomic_helper_disable_all() downgrades live state to Desire=
d.

On __intel_display_driver_resume() or intel_display_reset_finish(),
drm_atomic_helper_commit_duplicated_state() then submits old_cp =3D=3D Desi=
red
with new_cp =3D=3D Enabled.  Because this check does not exclude state->dup=
licated
or Desired -> Enabled, it returns -EINVAL and aborts display restoration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208053714.2232=
045-1-suraj.kandpal@intel.com?part=3D2
