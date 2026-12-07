Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C254B606A31F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 11:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sk76nVqQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 838BE10E515;
	Mon,  7 Dec 2026 11:11:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5868C10E515
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 11:11:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 054D743B68;
 Mon,  7 Dec 2026 11:11:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0C51F00936;
 Mon,  7 Dec 2026 11:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796641904;
 bh=FpFosheSo0rgw11P4y1/qmQkm2CUyxAPU8oqhX7k3a4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Sk76nVqQQ3tHCZW/JhqohxXZSP5Tfl0idEjdyeEF+XWfqrKFDw1xSxvHE4RLGb8be
 AhCTzcYb46uOUBHMO5r8sBgBaIhN1oKfXuINPkK8VJSPbKSD3e2D6RQFcdiaAy6JAk
 ODF/lRp5aZlzsU7Eu0vTfR8o9BAk/nlBgObY0Ib/vHUNNAES/mAcmvSmvdZ6zJm5tB
 l+by3pgm3wYg/O1UU+yo/tnx1/fJye0V6D7YG2s943umuiOB0RFwwuQwPV7BnQ/8un
 vdQXbHv2+iu5beNiv/YyG4rYN0PpUiDw51qUtX36ugS2fJFrzqJbIbeDoiZhbCWmym
 y/KgElvjWd4DQ==
Message-ID: <sashiko-outbox-253867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 09/12] drm/xe/pf: Prepare to import VGPU Profiles
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207104626.649886-10-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
 <20261207104626.649886-10-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:11:44 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/pf: xe_sriov_pf_provision_profile() can leave
  provision.profile set
- [Low] drm/xe/pf: pf_import_vgpu_profile() skips validation over
  max_vfs
--

commit f556796052f95eac9185ff9a1d9241237c9c4409
Author: Michal Wajdeczko <michal.wajdeczko@intel.com>

drm/xe/pf: Prepare to import VGPU Profiles

This commit adds KLV-based parsing and validation to import or replace
SR-IOV VGPU profiles from binary blobs, along with a check for whether
profiles are currently in use and name copying when querying provisioning
modes.

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c b/drivers/gpu/drm/=
xe/xe_sriov_pf_profiles.c
> index 7dfe28589fd11..6e53ab827e3d0 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c

[ ... ]

> +static int pf_validate_vgpu_profile(struct vgpu_profiles_import_args *ar=
gs,
> +				    const struct vgpu_profile_decoder_args *decoder_args)
> +{
> +	const struct xe_vgpu_profile *profile =3D decoder_args->profile;
> +	struct xe_device *xe =3D args->xe;
> +
> +	if (profile->num_vfs > xe->sriov.pf.device_total_vfs)
> +		return -ERANGE;
> +	if (xe_device_has_lmtt(xe)) {
> +		if (!test_bit(VGPU_FIELD_VF_VRAM, decoder_args->seen))
> +			return -ENOKEY;
> +		if (!profile->vf.vram_size)
> +			return -ERANGE;
> +	}
> +	if ((!args->replace && find_profile(&xe->sriov.pf.profiles.profiles, pr=
ofile->name)) ||
> +	    find_profile(&args->pending, profile->name))
> +		return -EEXIST;
> +	return 0;
> +}

[ ... ]

> +	/* respect the number of VFs limited by the admin, like using max_vfs */
> +	if (profile->num_vfs > xe_sriov_pf_get_totalvfs(xe) &&
> +	    profile->num_vfs <=3D xe->sriov.pf.device_total_vfs) {
> +		xe_sriov_dbg(xe, "skipping profile %s: %u VFs over the limit %u\n",
> +			     profile->name, profile->num_vfs, xe_sriov_pf_get_totalvfs(xe));
> +		goto skipped;
> +	}
> +
> +	ret =3D pf_validate_vgpu_profile(args, &decoder_args);
> +	if (ret < 0)
> +		goto failed;

[Severity: Low]
Should pf_validate_vgpu_profile() run before the max_vfs skip check?

When max_vfs lowers xe_sriov_pf_get_totalvfs(xe) below device_total_vfs,
an applicable profile with num_vfs in between jumps to skipped before
pf_validate_vgpu_profile() runs.  On a discrete GPU, a malformed profile
that omits GUC_KLV_VF_CFG_LMEM_SIZE, sets vram_size to 0, or duplicates an
existing profile name is silently skipped instead of rejecting the blob.

This breaks the all-or-nothing import semantics and lets
xe_sriov_pf_profiles_replace() overwrite existing profiles with the
remaining valid entries from a malformed blob.  Moving
pf_validate_vgpu_profile() before the skip check keeps validation
consistent regardless of max_vfs and removes the redundant
device_total_vfs bound check.

[ ... ]

> +static bool pf_profiles_in_use(struct xe_device *xe)
> +{
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +
> +	/* the profile used by the VFs must stay until the VFs are unprovisione=
d */
> +	return xe->sriov.pf.provision.profile || xe->sriov.pf.profiles.holds;
> +}

[Severity: Medium]
Can xe->sriov.pf.provision.profile stay set after a failed profile
provisioning, leaving pf_profiles_in_use() returning true with no VFs
enabled?

In commit "drm/xe/pf: Provision VFs using VGPU profile",
xe_sriov_pf_provision_profile() assigns xe->sriov.pf.provision.profile
before calling pf_provision_profile() and ignores errors from the rollback
call to pf_change_mode():

drivers/gpu/drm/xe/xe_sriov_pf_provision.c:xe_sriov_pf_provision_profile() {
    ...
	xe->sriov.pf.provision.profile =3D profile;

	ret =3D pf_provision_profile(xe, profile);
	if (ret < 0)
		/* don't leave partially applied profile, VFs are still disabled */
		pf_change_mode(xe, XE_SRIOV_PROVISIONING_MODE_AUTO, __builtin_return_addr=
ess(0));
    ...
}

If pf_provision_profile() fails and the rollback pf_change_mode() ->
pf_reset_provisioning() also fails (for example during a GuC H2G error),
pf_change_mode() returns early before clearing
xe->sriov.pf.provision.mode and xe->sriov.pf.provision.profile.

Its caller pf_enable_profile() then jumps to revert without calling
xe_sriov_pf_unprovision_vfs(), leaving zero VFs enabled while
provision.profile remains set and causing xe_sriov_pf_profiles_replace()
to fail with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207104626.6498=
86-1-piotr.piorkowski@intel.com?part=3D9
