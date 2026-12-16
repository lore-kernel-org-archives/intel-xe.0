Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3716606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3UTvIrR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B49610E296;
	Wed, 16 Dec 2026 13:44:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38C9310E296
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:44:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 12A7943676;
 Wed, 16 Dec 2026 13:44:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63651F00936;
 Wed, 16 Dec 2026 13:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428687;
 bh=dnZfgsNSDqgSvbWBV32Ux2lNiJfNJkB0ljAhLKGKEjc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=b3UTvIrRrrAhOQzmQCceyHLo6+16+lEeCbDB4yVvm2kpXsIEwPi2C3AL3JCIIQO8Y
 Yq04ULAOA/63/2lzAlpT8m18daCg2DE+eWHC3L7oCJorCB4nhpaHl0wW9mazdyNmW3
 0aky89XZ8jdN7Bu74wAmc29e0WR/etJUWcw3gnaOqOb56aiye/Ir0cfAKsVWUJM3J/
 r1Kr/vJbKRMXi3if6Mghaqs2pYHd70J6Kzlr1KxYi7tkKx57JCxESHdmDGLoE+rCSJ
 g3p3e3vUBYYUUiFi/kw78/Py929yqDciXEX14GZbOX+Q5lqtCN+mcuT5NhOQX6ISQg
 c5S1RCAub4qBg==
Message-ID: <sashiko-outbox-273090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 10/15] drm/xe/pf: Handle VF debug error state capture
 during save/restore
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-27-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-27-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:44:46 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe/pf: encode_config() emits error capture KLV
  unconditionally
- [High] drm/xe/pf: broken pf_push_vf_debug_error_capture() loop and
  ignored return
- [High] drm/xe/pf: pf_release_vf_config() omits resetting
  debug_error_capture
- [Low] drm/xe/pf: commit message contradicts diff and omits PFID
  capture helper
--

commit 8e7c02fd2297016c3d9989b5045a28039a1cd1e9
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/pf: Handle VF debug error state capture during save/restore

This commit adds VF debug error state capture handling to VF config
encoding, validation, restoration, and PF self-configuration.

> Include the per-VF debug error state capture setting in the VF
> provisioning state that is saved and restored. The KLV is emitted
> by default when VFs are provisioned so blobs saved without it keep
> restoring with error capture disabled.

[Severity: Low]
Does the commit message match what the diff does?  The patch also adds
pf_push_vf_debug_error_capture() in the PFID path with the comment
"Enable debug error state capture for all VFs", which is not mentioned
here and contradicts the claim that capture defaults to disabled.  In
addition, emitting the KLV unconditionally in encode_config() does not
preserve compatibility for blobs saved on older GuC firmware.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm=
/xe/xe_gt_sriov_pf_config.c
> index b4ac5b145465c..7bf1f288f74fa 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -375,9 +375,30 @@ static u32 encode_config(struct xe_gt *gt, u32 *cfg,=
 const struct xe_gt_sriov_co
>  		cfg[n++] =3D 1;
>  	}
> =20
> +	cfg[n++] =3D PREP_GUC_KLV_TAG(VF_CFG_DEBUG_STATE_CAPTURE_ENABLE);
> +	cfg[n++] =3D config->debug_error_capture;
> +
>  	return n;
>  }

[Severity: High]
Can emitting VF_CFG_DEBUG_STATE_CAPTURE_ENABLE unconditionally break PF
init and VF provisioning on GuC firmware older than 70.85.0?

pf_push_full_vf_config() calls encode_config() during
xe_gt_sriov_pf_config_init() and GT reset recovery.  On GuC older than
70.85.0, GuC does not recognize KLV 0x0601, so pf_push_vf_buf_klvs()
fails with -ENOKEY.

Even on GuC 70.85.0+, this sends a per-VF KLV inside PFID
self-configuration, violating the GuC ABI.  It also writes the KLV into
blobs saved by xe_gt_sriov_pf_config_save() when capture is disabled,
causing pf_restore_vf_config_klv() to reject them with -EKEYREJECTED on
GuC older than 70.85.0.  Gating emission on config->debug_error_capture,
matching VF_CFG_GUC_LOG_ENABLE above, would avoid all three issues.

> +static u32 pf_push_vf_debug_error_capture(struct xe_gt *gt, u32 *cfg, u3=
2 num_dwords)
> +{
> +	struct xe_device *xe =3D gt_to_xe(gt);
> +	int n;
> +
> +	xe_gt_assert(gt, IS_SRIOV_PF(xe));
> +
> +	if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +		return num_dwords;
> +
> +	for (n =3D 1; n <=3D xe_sriov_pf_get_totalvfs(xe); n++) {
> +		cfg[num_dwords++] =3D PREP_GUC_KLV_TAG(VF_CFG_DEBUG_STATE_CAPTURE_ENAB=
LE);
> +		cfg[num_dwords++] =3D true;
> +	}
> +
> +	return num_dwords;
> +}
> +
>  static int pf_push_full_vf_config(struct xe_gt *gt, unsigned int vfid)
>  {
>  	struct xe_gt_sriov_config *config =3D pf_pick_vf_config(gt, vfid);
> @@ -416,6 +437,9 @@ static int pf_push_full_vf_config(struct xe_gt *gt, u=
nsigned int vfid)
> =20
>  		/* fake PF GGTT config covers full GGTT range except reserved WOPCM */
>  		num_dwords +=3D encode_ggtt(cfg + num_dwords, ggtt_start, ggtt_size, t=
rue);
> +
> +		/* Enable debug error state capture for all VFs */
> +		pf_push_vf_debug_error_capture(gt, cfg, num_dwords);
>  	}
> =20
>  	num_klvs =3D xe_guc_klv_count(cfg, num_dwords);

[Severity: High]
Does pf_push_vf_debug_error_capture() have any effect here, and is its
buffer encoding valid?

pf_push_full_vf_config() discards the returned num_dwords, so
xe_guc_klv_count() and pf_push_vf_buf_klvs() never transmit any of the
written KLVs.

Even if num_dwords were updated, each GUC_ACTION_PF2GUC_UPDATE_VF_CFG
applies to a single VFID (here PFID).  The loop ignores n and appends
totalvfs duplicate copies of VF_CFG_DEBUG_STATE_CAPTURE_ENABLE into
PFID's buffer without configuring VFs 1..totalvfs or updating their
debug_error_capture state.

In addition, the loop writes 2 * totalvfs dwords into cfg without
checking max_cfg_dwords (2048 dwords for the default SZ_8K xe_guc_buf
cache), which can write out of bounds if totalvfs exceeds ~996.

[ ... ]

> @@ -3282,7 +3306,8 @@ static int pf_validate_vf_config(struct xe_gt *gt, =
unsigned int vfid)
> =20
>  	/* also check optional EQ/PT/PRIO */
>  	valid_any =3D valid_any || pf_non_default_sched(gt, vfid) ||
> -		xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid);
> +		xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid) ||
> +		xe_gt_sriov_pf_config_get_error_capture_locked(gt, vfid);
> =20
>  	return valid_all ? 0 : valid_any ? -ENOKEY : -ENODATA;
>  }

[Severity: High]
Does pf_release_vf_config() forget to clear config->debug_error_capture?

Both xe_gt_sriov_pf_config_release_locked() and
xe_gt_sriov_pf_config_restore() reset the VF in GuC and rely on
pf_release_vf_config() to clear host state, which resets debug_log but
leaves debug_error_capture set.

Because pf_validate_vf_config() now includes debug_error_capture in
valid_any, xe_gt_sriov_pf_config_is_empty() returns false for a released
VF, and xe_gt_sriov_pf_config_restart() re-pushes debug_error_capture to
GuC after a GT reset.  Restoring a blob that omits the KLV also leaves
debug_error_capture enabled in PF state instead of disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D10
