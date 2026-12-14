Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC66E606A681
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjEPPG/1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80FA610F4D2;
	Mon, 14 Dec 2026 10:21:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F9D210F472;
 Mon, 14 Dec 2026 10:21:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E468543A9C;
 Mon, 14 Dec 2026 10:21:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91B71F01563;
 Mon, 14 Dec 2026 10:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243686;
 bh=SLLzjmEhKd8oO4p/rnXYhl51K1dWfs7Wx0un/EtOf+c=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KjEPPG/1dsLbaxCT4DWiNxr8cIMJNREMQYjqDjAtZsVjhJ/0ooolyZRt+lRSefxz1
 o8LZZAtea85EHzR1tY1bj231aH1VSegqJudrDGYaWB1n4lwHEh1JyJ1oQYtOEtPWT5
 T3hDUTM7jSh9e/FZ4MhKHGRi7ltRC4SNaLn79Re1YtkM87LTQXmrmMMBENzSx6AeLH
 tMjZtnadtVD6mor53966Viv77HnZVBqQCH2H9u+sgWBRt/smxRgXpFlF9zSK7s3oAA
 e7793nSkzKiZwgX7ekRmPNH6y6bQfKATCW2NLmI6U5KKiT+T3Kp02XOo1eXa8/6WNb
 4GIXznxfRIjtw==
Message-ID: <sashiko-outbox-268294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/16] drm/i915/dp: Add a debugfs knob to disable the
 MSA placement WA
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214093829.2227331-17-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-17-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:21:26 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/dp: unlocked intel_msa_wa_enable debugfs write
  causes TOCTOU WARN
- [Low] drm/i915/dp: intel_msa_wa_enable debugfs exposed on unaffected
  platforms
--

commit 6ac479c4fcf6d0265d0bc18688d13b4b86acc53d
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/dp: Add a debugfs knob to disable the MSA placement WA

This commit adds a per-connector "intel_msa_wa_enable" debugfs boolean for
non-MST DisplayPort connectors so Wa_14027342164 can be disabled at runtime
for testing and debugging.

> diff --git a/drivers/gpu/drm/i915/display/intel_display_debugfs.c b/drive=
rs/gpu/drm/i915/display/intel_display_debugfs.c
> index 3289535650aa2..70950ce8d6cf4 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> @@ -1356,6 +1356,11 @@ void intel_connector_debugfs_add(struct intel_conn=
ector *connector)
>  				    connector, &i915_joiner_fops);
>  	}
> =20
> +	if (connector_type =3D=3D DRM_MODE_CONNECTOR_DisplayPort && !connector-=
>mst.dp) {
> +		debugfs_create_bool("intel_msa_wa_enable", 0644, root,
> +				    &intel_attached_dp(connector)->msa_wa_enable);
> +	}

[Severity: Low]
Should this check intel_display_wa(display, INTEL_DISPLAY_WA_14027342164)
before creating intel_msa_wa_enable?

INTEL_DISPLAY_WA_14027342164 only applies when DISPLAY_VER(display) =3D=3D =
35,
and intel_dp_init_connector() sets msa_wa_enable =3D true unconditionally.
On other platforms the file reads Y even though the WA never runs and
silently accepts no-op writes, so tests cannot use it to detect the WA.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 1a9a4dec0e95a..7c51b1d24cade 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1868,7 +1868,8 @@ static bool intel_dp_msa_wa_needed(struct intel_dp =
*intel_dp, bool is_mst,
>  {
>  	struct intel_display *display =3D to_intel_display(intel_dp);
> =20
> -	if (!intel_display_wa(display, INTEL_DISPLAY_WA_14027342164))
> +	if (!intel_dp->msa_wa_enable ||
> +	    !intel_display_wa(display, INTEL_DISPLAY_WA_14027342164))
>  		return false;

[Severity: Medium]
Can a concurrent write to intel_msa_wa_enable race with
intel_dp_compute_config() and trigger drm_WARN_ON()?

debugfs_create_bool() writes intel_dp->msa_wa_enable without holding
display->drm->mode_config.connection_mutex, while intel_dp_compute_config()
reads it twice via intel_dp_msa_wa_needed() without snapshotting it:

CPU0                                    CPU1
intel_dp_compute_config()
  intel_dp_compute_link_config_wide()
    intel_dp_msa_wa_link_config_valid()
      intel_dp_msa_wa_needed()
        reads msa_wa_enable =3D=3D false
                                        debugfs_write_file_bool()
                                          msa_wa_enable =3D true
  intel_dp_msa_wa_compute_config()
    intel_dp_msa_wa_needed()
      reads msa_wa_enable =3D=3D true
    intel_dp_msa_wa_compute_m_n()
      returns -ERANGE
    drm_WARN_ON(display->drm, ret)      <-- warning and modeset failure

If link selection accepts a config incompatible with the WA while
msa_wa_enable is false, enabling it before intel_dp_msa_wa_compute_config()
hits drm_WARN_ON(display->drm, ret) and fails the modeset.

A true-to-false write in the same window constrains link selection without
applying the Data M/N adjustment, and concurrent intel_dp_mode_valid()
reads also form a data race.

Using custom debugfs fops that acquire
display->drm->mode_config.connection_mutex (as in force_link_bpp_store())
would serialize updates against modesets and mode validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093829.2227=
331-1-chaitanya.kumar.borah@intel.com?part=3D16
