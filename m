Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338CE606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=As3Ywct/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF09B10E3E6;
	Wed, 16 Dec 2026 13:58:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF6DF10E3E6
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:58:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1BB33627F0;
 Wed, 16 Dec 2026 13:58:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B28A11F00936;
 Wed, 16 Dec 2026 13:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429521;
 bh=nO9gPl63yZsn/D9bSq7UKht9d/kUmPuwaxjSWL+H220=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=As3Ywct/SwQUT3BzHOc+WfX7355VJZwtihilgZeIoZnO6xLVsmCNKdjFAr4rhy7rO
 +XQcgscvjDQgalAKlwB+o1RHK5gedNP/BL96AnkRCPVbHBIdrW7YW9y66nfQe+8uxJ
 TidgsTDP0oLcRd905ZKg9UxJw8nIWuiKrxnqzKNN6H9eMcDCwEMeoKQVq/y0Yx/77S
 1gXo6BO3LyvqkyWmvgSegSpA3MQ/hezXIv2W700c9l7ArZ/5EhvbIkrYUQ84oI7v/b
 17zsuI0GFrThqyS8ms/XhNKHYvaePtGy4F4azpW6KeWLKPHaYmvDWKbs8rNWcLOSHx
 uZ07E0L8jcD3Q==
Message-ID: <sashiko-outbox-273132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 15/15] drm/xe/pf: Enable GuC error state capture for
 auto-provisioned VFs
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-32-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-32-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:58:41 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/xe: unconditional VF error capture KLV in encode_config()
- [Medium] drm/xe: unchecked dead KLV writes in
  pf_push_vf_debug_error_capture()
- [Medium] drm/xe: missing bounds checks in VF error capture buffer
  parsing
- [Medium] drm/xe/pf: pf_set_error_capture_locked() overwrites
  sriov_admin sysfs opt-out
- [Medium] drm/xe/pf: debug_error_capture is not cleared in
  pf_release_vf_config()
- [Low] drm/xe/pf: uninitialized err returned in
  pf_set_error_capture_locked()
--

commit a7c58d8c4a1b8885b238b4d3651ba536338aca4c
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/pf: Enable GuC error state capture for auto-provisioned VFs

This commit enables GuC error state capture for VFs 1..num_vfs on each GT
during SR-IOV auto-provisioning when the GuC firmware supports VF debug
logging.

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm=
/xe/xe_sriov_pf_provision.c
> index 1dafa2988f0e8..eeb4ed70682f7 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c

[ ... ]

> @@ -33,6 +35,26 @@ static bool pf_auto_provisioning_mode(struct xe_device=
 *xe)
>  	return xe->sriov.pf.provision.mode =3D=3D XE_SRIOV_PROVISIONING_MODE_AU=
TO;
>  }
> =20
> +static int pf_set_error_capture_locked(struct xe_gt *gt, unsigned int nu=
m_vfs)
> +{
> +	int err;
> +	unsigned int n;
> +
> +	if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +		return 0;
> +
> +	for (n =3D 1; n <=3D num_vfs; n++) {
> +		err =3D xe_gt_sriov_pf_config_set_error_capture_locked(gt, n, true);

[Severity: Medium]
Can this overwrite an administrator's explicit opt-out via sriov_admin
sysfs?

Writing 0 to sriov_admin/.bulk_profile/error_capture or
sriov_admin/vfN/profile/error_capture leaves the PF in
XE_SRIOV_PROVISIONING_MODE_AUTO, so pf_provision_vfs() unconditionally
re-enables debug_error_capture for every VF before VF init queries the GuC.

Unlike sibling helpers that check pf_needs_provision_lmem() or
pf_needs_provision_sched(), debug_error_capture is a plain bool and cannot
distinguish unset from explicitly disabled, making it impossible to opt out
of VF error capture in AUTO mode.

> +
> +		if (err) {
> +			xe_gt_sriov_err(gt, "Error enabling error state capture to VF%d\n", n=
);
> +			break;
> +		}
> +	}
> +
> +	return err;
> +}

[Severity: Low]
Can pf_set_error_capture_locked() return an uninitialized err when
num_vfs =3D=3D 0?

xe_sriov_pf_provision_vfs() is non-static and does not guard num_vfs > 0,
so the compiler cannot prove the loop runs at least once and flags err
under -Wmaybe-uninitialized, breaking builds with CONFIG_DRM_XE_WERROR=3Dy =
or
CONFIG_WERROR=3Dy.  Initializing int err =3D 0 avoids both the warning and
undefined behavior.

> @@ -43,6 +65,8 @@ static int pf_provision_vfs(struct xe_device *xe, unsig=
ned int num_vfs)
>  	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> =20
>  	for_each_gt(gt, xe, id) {
> +		err =3D pf_set_error_capture_locked(gt, num_vfs);
> +		result =3D result ?: err;

[Severity: Medium]
Is config->debug_error_capture left set after VF unprovisioning?

pf_unprovision_vfs() tears down provisioned state through
xe_gt_sriov_pf_config_release_locked() -> pf_release_vf_config(), which
clears debug_log via pf_release_debug_log() but never resets
config->debug_error_capture to false.

Because pf_validate_vf_config() includes debug_error_capture in valid_any,
xe_gt_sriov_pf_config_is_empty() keeps returning false for disabled VFs,
causing a later GT reset in xe_gt_sriov_pf_config_restart() to push stale
empty configurations with error capture enabled back into GuC.

[Severity: High]
Does encode_config() in drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
unconditionally emit GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE regardless
of GuC firmware version and VFID?

In commit "drm/xe/pf: Handle VF debug error state capture during
save/restore", encode_config() was updated to always append this KLV
without checking xe_gt_sriov_pf_debug_log_supported(gt).  During PF probe
(xe_gt_sriov_pf_config_init() -> pf_push_self_config() ->
pf_push_full_vf_config(gt, PFID)) and GT reset recovery on GuC firmware
older than 70.85.0, GuC rejects the unknown key and pf_push_vf_buf_klvs()
fails with -ENOKEY, breaking PF initialization and GT reset.

Even on GuC 70.85.0 and newer, pf_push_self_config() sends this VF-only KLV
for PFID, and on older GuC xe_gt_sriov_pf_config_save() writes it into
saved blobs that pf_restore_vf_config_klv() then rejects with
-EKEYREJECTED.

[Severity: Medium]
Does pf_push_full_vf_config() still call pf_push_vf_debug_error_capture()
and discard its returned dword count?

Commit "drm/xe/pf: Handle VF debug error state capture during save/restore"
added pf_push_vf_debug_error_capture() in
drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c, which writes 2 * totalvfs
uncounted per-VF KLVs into the PFID self-configuration buffer with no VFID
selector.  Since pf_set_error_capture_locked() now enables error capture
per VF, those dead writes appear to be leftover code.

Because pf_push_vf_debug_error_capture() also runs after the last
max_cfg_dwords check without bounds checking, a device reporting totalvfs
above roughly 1000 (accepted up to U16_MAX in xe_sriov_pf_readiness())
would overflow the default 2048-dword xe_guc_buf.

[Severity: Medium]
Now that VF error capture is enabled by default for auto-provisioned VFs,
are the buffer size and DMA-shared offsets validated in
drivers/gpu/drm/xe/xe_guc_capture.c?

In commit "drm/xe/vf: Query and register debug state capture buffer",
xe_guc_capture_vf_init() only checks if (!size) without verifying that size
exceeds XE_GUC_LOG_EVENT_DATA_OFFSET.  Then in commit "drm/xe/guc: Handle
GuC debug state capture notification for VF",
guc_capture_process_output_vf() copies size, start_ptr, and end_ptr from
capture.bo straight into buf without checking them against
xe_bo_size(capture.bo) - XE_GUC_LOG_EVENT_DATA_OFFSET (unlike
__guc_capture_process_output()).

If firmware or the host supplies out-of-range metadata (such as rd > size
with rd > wr), guc_capture_log_remove_bytes() either reads past
capture.bo->vmap or computes a negative copy_size that promotes to a huge
size_t and overflows the stack buffer out.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D15
