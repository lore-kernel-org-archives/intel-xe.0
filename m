Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22963606A31F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 11:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gK3K0vr/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF71710F1F2;
	Mon,  7 Dec 2026 11:14:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5B3010F1F2
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 11:14:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E3DD961B5D;
 Mon,  7 Dec 2026 11:14:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89CA71F00936;
 Mon,  7 Dec 2026 11:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796642044;
 bh=2qf7FjslUmfD3pSlP9lpwbZLS6jpBFwG6SIDHuLnGlo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gK3K0vr/qibkYrd1WTrJKW5EI+qj/HK1NikgTWWWrNp8s6FLzzMXdPLG87tTCFRaO
 KyZBpAcW1HiQdzNrwcI1Oa9lCnWJbbCD7nwr0bUjan3X7UDUf6Ib1kkflPiG3lJoNW
 V3V5R0YE3ttdf/8DHtm00Tif3AoQrKvtB3N2euFpDqA0uIKETj/E721ksxfopin2rQ
 oDElEknroFNpjiIdMY1QLDBeSgqmx133yKo84dXYqpjcXBlkr7E08PLQQihJSFAvKQ
 272NQC0dATKUKu1u8Pn8mG93Fnr1z2Ylz/Y8ayu27fwKjZ0sMGThH/1CoJvMUcYbBi
 MLYxDAKRbFbcQ==
Message-ID: <sashiko-outbox-253875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 05/12] drm/xe/pf: Provision VFs using VGPU profile
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207104626.649886-6-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
 <20261207104626.649886-6-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:14:04 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/pf: stale PROFILE mode on failure in
  xe_sriov_pf_provision_profile()
--

commit c2b80a008d1e1bb5f0d26ead2f64d3acc7442a6c
Author: Michal Wajdeczko <michal.wajdeczko@intel.com>

drm/xe/pf: Provision VFs using VGPU profile

This commit adds xe_sriov_pf_provision_profile() to provision PF and VF
resources from a named VGPU profile, and resets the provisioning mode back
to auto when VFs are unprovisioned or profile provisioning fails.

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm=
/xe/xe_sriov_pf_provision.c
> index 69292fa032f75..a9c1bb670ba1a 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c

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
> +
> +	ret =3D pf_change_mode(xe, XE_SRIOV_PROVISIONING_MODE_PROFILE, __builti=
n_return_address(0));
> +	if (ret)
> +		return ret;
> +	xe->sriov.pf.provision.profile =3D profile;
> +
> +	ret =3D pf_provision_profile(xe, profile);
> +	if (ret < 0)
> +		/* don't leave partially applied profile, VFs are still disabled */
> +		pf_change_mode(xe, XE_SRIOV_PROVISIONING_MODE_AUTO, __builtin_return_a=
ddress(0));
> +
> +	return ret;
> +}

[Severity: Medium]
Can a failed pf_provision_profile() leave provision.mode stuck in
XE_SRIOV_PROVISIONING_MODE_PROFILE with a stale provision.profile?

When pf_provision_profile() fails on a GuC H2G error, the rollback calls
pf_change_mode(xe, XE_SRIOV_PROVISIONING_MODE_AUTO, ...) and ignores its
return value.  pf_reset_provisioning() unprovisions all VFs and calls
pf_reprovision_default(), which hits the same GuC channel and returns early:

drivers/gpu/drm/xe/xe_sriov_pf_provision.c:pf_change_mode() {
	if (mode =3D=3D XE_SRIOV_PROVISIONING_MODE_AUTO) {
		int err;

		err =3D pf_reset_provisioning(xe);
		if (err)
			return err;
	}
	...
	xe->sriov.pf.provision.mode =3D mode;
	xe->sriov.pf.provision.profile =3D NULL;
}

The same happens if the initial pf_reset_provisioning() fails while already
in profile mode.  With provision.mode stuck in profile mode and all VF
resources released, later VF enabling via sriov_numvfs skips fair
auto-provisioning in xe_sriov_pf_provision_vfs() and enables empty VFs.

Deferring the mode and profile assignment until after
pf_provision_profile() succeeds, and clearing mode and profile once
pf_unprovision_all_vfs() has run on failure, would avoid leaving a failed
profile marked active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207104626.6498=
86-1-piotr.piorkowski@intel.com?part=3D5
