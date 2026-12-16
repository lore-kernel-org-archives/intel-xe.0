Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E153D606A324
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAQxlUQx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C9E510E968;
	Wed, 16 Dec 2026 13:44:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA0C710E7E7
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:44:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 941B5437E3;
 Wed, 16 Dec 2026 13:44:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695AB1F00936;
 Wed, 16 Dec 2026 13:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428692;
 bh=OJmRXgZZjmcFnj1pDB2QNh9w4rfxMnK7/bH3EddOfJQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RAQxlUQxP+zAd9AZZsV8orxT4IbfjwO27IoMublu7v7oHFa8lA7Xa1xYRXCBPQb1a
 bjot/vx2TeL4alPIhWsaX1zTpvQ/692Pjk5bqc2lviMwWXJcQsowk2TCsNCct96tMf
 NNtQa2TIlr0wbkP56bPT/xQ6lRriVweznHLNMDkAJz/w2jXL5veOp8a7zqllgtaMCN
 XeHikbxsjzinDXjrDTMV108Y2K/5Eo4OVXa1H8ed/9XVO7IGbUBg9ehbf/tfbVJqZq
 VN08tZkxmpVs7cctsQOvxs1mgNe9uAwZ/IxLSXaxsWnY9DDaRMr/aM3qh62tp9b3Hu
 1YVl4tYwVq0uQ==
Message-ID: <sashiko-outbox-273091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 06/15] drm/xe/pf: Handle VF GuC debug log feature during
 save/restore
To: "Satyanarayana K V P" <satyanarayana.k.v.p@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216133426.526063-23-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-23-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:44:52 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/pf: pf_release_debug_log() sends blocking H2G during
  teardown
--

commit b3d8b504985a71c63990e73b7f332c7226fb0cfb
Author: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

drm/xe/pf: Handle VF GuC debug log feature during save/restore

This commit includes the per-VF GuC debug log setting in VF config
save, validation, and restore.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm=
/xe/xe_gt_sriov_pf_config.c
> index 5058b22f38731..7b32cd01430da 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

[ ... ]

> @@ -3328,6 +3334,13 @@ static int pf_restore_vf_config_klv(struct xe_gt *=
gt, unsigned int vfid,
>  			return -EBADMSG;
>  		return pf_provision_preempt_timeout(gt, vfid, value[0]);
> =20
> +	case GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY:
> +		if (len !=3D GUC_KLV_VF_CFG_GUC_LOG_ENABLE_LEN || value[0] > 1)
> +			return -EBADMSG;
> +		if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +			return -EKEYREJECTED;
> +		return xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, value[0]);
> +
>  	/* auto-generate case statements */
>  #define define_threshold_key_to_provision_case(TAG, NAME, VER...)			\
>  	case MAKE_GUC_KLV_VF_CFG_THRESHOLD_KEY(TAG):					\

[Severity: Medium]
Should pf_release_debug_log() avoid sending a blocking GuC H2G during
pf_release_vf_config()?

In commit "drm/xe/pf: Add sysfs controls for VF GuC log access",
pf_release_debug_log() unconditionally calls
xe_gt_sriov_pf_config_set_debug_log_locked():

drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:pf_release_debug_log() {
	...
	err =3D xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, false);
	pf_pick_vf_config(gt, vfid)->debug_log =3D 0;
	...
}

Unlike the other helpers in pf_release_vf_config(), which only release or
reset host state, this issues a blocking H2G for every VF.

Because fini_config() is registered after guc_action_disable_ct(), devm
LIFO teardown runs fini_config() -> pf_release_vf_config() while CT is
still marked enabled.  During xe_pci_error_slot_reset() after a Secondary
Bus Reset wipes GuC, each VF stalls for a 1-second timeout per GT.

Because pf_send_vf_cfg_reset() already resets the VF configuration in GuC,
pf_release_debug_log() only needs to clear config->debug_log.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133426.5260=
63-17-satyanarayana.k.v.p@intel.com?part=3D6
