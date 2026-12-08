Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B139606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZ6IbB4d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C89C10E53C;
	Tue,  8 Dec 2026 10:25:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F3C010E53C
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:25:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8D8F760E87;
 Tue,  8 Dec 2026 10:25:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336F31F0092B;
 Tue,  8 Dec 2026 10:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796725541;
 bh=cn/aXavSMH+1B4atbhnAjuE8buXd7LvTSy4ozgMcHm8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KZ6IbB4d/IOopPCN4+0Srt6OGYweR7SC1jotTVxmJErr9SJb+tVEy2wFfyBU1wBP+
 nipjVzdrKsi3XcSsCGMkmTjtHVolsjxH3ocxNEhPT4heFUgh0fnzfbN9C5iC9M24dO
 mf0vg2fk6u9TUZaMEntisT4RD31FRB+YCZnOOQ+McZfJ4sFBR7Rw2+hdYfCf4wM9T7
 RSzdOClv2yG4ZBBTbPpXCNctu0/DnIS4R/SSTafIpT7nSALFD57BAMqLgA88FMKxHP
 t4IAsdIleUV2nIK6aum61V+xdO7iIiiDiG9FwJgCmE0KooTVohUgiYQz7122Sb8IcB
 JJNWcxY9aFQdA==
Message-ID: <sashiko-outbox-256185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/12] drm/xe/pf: Provision VFs using VGPU profile
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208100715.967706-6-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-6-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:25:40 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/pf: stale mode in xe_sriov_pf_provision_profile() on
  reset failure
- [Low] drm/xe: duplicate mode transition logic in
  xe_sriov_pf_unprovision_vfs()
--

commit a08e78bca85fa9f944854299468b7d6f158530a6
Author: Michal Wajdeczko <michal.wajdeczko@intel.com>

drm/xe/pf: Provision VFs using VGPU profile

This commit adds xe_sriov_pf_provision_profile() to look up a named VGPU
profile and apply its PF and VF configuration, tracking the active profile
until the VFs are unprovisioned.

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm=
/xe/xe_sriov_pf_provision.c
> index 7645151b944e4..03e62f6b10500 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c

[ ... ]

> @@ -120,6 +131,20 @@ int xe_sriov_pf_unprovision_vfs(struct xe_device *xe=
, unsigned int num_vfs)
>  		return 0;
> =20
>  	pf_unprovision_vfs(xe, num_vfs);
> +
> +	/*
> +	 * The VGPU profile only lasts until its VFs are unprovisioned.
> +	 * The PF EQ, PT and scheduling priority are expected to be already
> +	 * restored to defaults by the xe_sriov_pf_reprovision_default().
> +	 */
> +	if (pf_profile_provisioning_mode(xe)) {
> +		xe_sriov_dbg(xe, "mode %s changed to %s\n",
> +			     mode_to_string(XE_SRIOV_PROVISIONING_MODE_PROFILE),
> +			     mode_to_string(XE_SRIOV_PROVISIONING_MODE_AUTO));
> +		xe->sriov.pf.provision.mode =3D XE_SRIOV_PROVISIONING_MODE_AUTO;
> +		xe->sriov.pf.provision.profile =3D NULL;
> +	}
> +
>  	return 0;
>  }

[Severity: Low]
This open-codes the mode transition, debug logging, and profile clearing th=
at
pf_set_mode() adds later in the same file.  Could pf_set_mode() be placed
earlier and reused here?

[ ... ]

> +int xe_sriov_pf_provision_profile(struct xe_device *xe, const char *name)
> +{
> +	const struct xe_vgpu_profile *profile;
> +	int ret;
> +
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	profile =3D xe_sriov_pf_profiles_find_locked(xe, name);
> +	if (!profile)
> +		return -EINVAL;
> +
> +	/*
> +	 * Start from a clean state, even if we are already in the auto mode,
> +	 * as VFs could be provisioned using sysfs.
> +	 */
> +	ret =3D pf_reset_provisioning(xe);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can this leave xe->sriov.pf.provision.mode stale when pf_reset_provisioning=
()
fails after releasing VF resources?

When VFs are disabled, pf_reset_provisioning() runs pf_unprovision_all_vfs()
before pf_reprovision_default().  If the latter fails when leaving custom
mode, all VF allocations are wiped while mode stays custom, so subsequent VF
enabling skips auto-provisioning and brings up VFs with no resources.

Calling pf_set_mode() for auto mode when ret !=3D -EBUSY (matching the
pf_provision_profile() error path below) would keep the mode consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208100715.9677=
06-1-piotr.piorkowski@intel.com?part=3D5
