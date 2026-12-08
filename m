Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7431606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1h7Xtkj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C09610F92E;
	Tue,  8 Dec 2026 10:28:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DD7510F929
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:28:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4B74760E87;
 Tue,  8 Dec 2026 10:28:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E67A71F00A04;
 Tue,  8 Dec 2026 10:28:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796725698;
 bh=EtQjcPrTM2Xhrept3hxy3o/vje1ON1fu8vMu8RVAw+Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=h1h7XtkjZ+KSeRMFHoAMDQ8I7CUbYY7l5PluSQdKiTqtelMdHMfi3QkZ6BjxDGH9g
 fQgR3gromQ33+E4Yovz16P83bZX5iZ6dVfmmZRsJTBwTY1tQ32pJHfcrE/267TkeBh
 lm38E7lAfFMY9D/ZR4eOTe/LDQG4bjxt3pWoLHIOgQbPT5p6JefpS37tc5OxaY7aML
 F2EaJFqi2XaAOSZo61j6/cJh0q6ssKQh1Yw3YjQ3spIyTE2OAKtwUtPjIeDhk2nFGc
 2tHk9xB1v6hsQDuYlStsEo4yRo1Miwy2hZUZ1yelcXsTul66oSHDztLjSyPNNG8cSq
 qk1AWEM7vYABw==
Message-ID: <sashiko-outbox-256189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/12] drm/xe/pf: Prepare to import VGPU Profiles
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208100715.967706-10-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-10-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:28:17 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/pf: order-dependent duplicate name check in
  pf_import_vgpu_profile()
--

commit c626793c1816d2f01a73051e8e57517811055427
Author: Michal Wajdeczko <michal.wajdeczko@intel.com>

drm/xe/pf: Prepare to import VGPU Profiles

This commit adds KLV blob parsing and validation to import or replace SR-IOV
VGPU profiles on the PF, and updates mode enumeration to copy profile names.

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c b/drivers/gpu/drm/=
xe/xe_sriov_pf_profiles.c
> index 7dfe28589fd11..bc582f15ab885 100644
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
> +
> +static int pf_import_vgpu_profile(struct vgpu_profiles_import_args *args,
> +				  const u32 *value, u16 len)
> +{

[ ... ]

> +	ret =3D pf_validate_vgpu_profile(args, &decoder_args);
> +	if (ret < 0)
> +		goto failed;
> +
> +	/* respect the number of VFs limited by the admin, like using max_vfs */
> +	if (profile->num_vfs > xe_sriov_pf_get_totalvfs(xe)) {
> +		xe_sriov_dbg(xe, "skipping profile %s: %u VFs over the limit %u\n",
> +			     profile->name, profile->num_vfs, xe_sriov_pf_get_totalvfs(xe));
> +		goto skipped;
> +	}
> +
> +	list_add_tail(&profile->link, &args->pending);
> +	xe_sriov_dbg(xe, "new profile: %s\n", profile->name);
> +	return 1;
> +
> +skipped:
> +	args->skipped++;
> +	vgpu_profile_free(profile);
> +	return 0;

[Severity: Low]
Can the duplicate-name check in pf_validate_vgpu_profile() miss collisions
depending on profile order in the blob?

When an applicable profile passes pf_validate_vgpu_profile() but exceeds
xe_sriov_pf_get_totalvfs(xe), pf_import_vgpu_profile() frees it at skipped:
without recording it in args->pending.

Given a blob with two applicable profiles sharing a name, one within
max_vfs and one above it, putting the over-limit profile first lets the
import succeed while the reverse order fails with -EEXIST.

Keeping skipped applicable profiles on a temporary list checked by
pf_validate_vgpu_profile() would make the check order-independent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208100715.9677=
06-1-piotr.piorkowski@intel.com?part=3D9
