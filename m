Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D8A606A683
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 16:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZXvIyvuf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C7441138AA;
	Fri, 18 Dec 2026 16:41:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFBE21138AA
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 16:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797612076; x=1829148076;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=8kpX8QiFEmqI9CLqN8sk7l+hIlSu9tmnOUrPG/JwCHY=;
 b=ZXvIyvufzV8M8nqwi1BlWjdrSC/UOubBbLpz3DGT2QahCQe7l18/ZrFp
 Tb+gWJgzyJSgKSGqhCAJ3VtvZn9HtHqGsbxEt3HbuKtPOX+yfE+jS0BxR
 STXJ0LFTYBcvFENAS1XgqSPZrp6+Rhp7+CUkRoLCO2xWAQjTEfPhp2iTr
 j2ep9NYBnS4ykI8Sb2wjxzYFEbnCZ7MD/R3FYVRAtkId4WfniJSDwdf4i
 KB4Ua5KOL+D/D0GUA6rTbJUoLjXmmON1HPR+fuMFOjPN/Ckp+fgkPhyK/
 lCetBJDwTUp3BSqQoXw9RE2KVyxz8jf6OahMDfj0IEvTvifugbGHpT64b A==;
X-CSE-ConnectionGUID: RIPOYoOUQlOr1GIiNatXRQ==
X-CSE-MsgGUID: jL79mvwLQr6wk3QZyr93zg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6698101"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6698101"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:41:16 -0800
X-CSE-ConnectionGUID: j0nkKSBtSKyuwgZo17vaVQ==
X-CSE-MsgGUID: maXjPrJvS06eKyJpAXoEWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19768317"
Received: from manusebx-mobl.ger.corp.intel.com (HELO [10.245.80.139])
 ([10.245.80.139])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:41:14 -0800
Message-ID: <553a0359-f49a-4b84-8a02-4343e758d30c@linux.intel.com>
Date: Fri, 18 Dec 2026 17:41:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 05/12] drm/xe/pf: Provision VFs using VGPU profile
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-6-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261208100715.967706-6-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM,

Reviewed-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>

On 12/8/2026 11:07 AM, Piórkowski, Piotr wrote:
> From: Michal Wajdeczko <michal.wajdeczko@intel.com>
>
> Based on the VGPU Profile name we can find full profile definition
> and use it to reprovision PF and VFs.
>
> The selected profile is remembered while in the profile mode. Once
> the VFs are unprovisioned, either after disabling them or after a
> failed enabling, the mode changes back to the auto mode, so that VFs
> enabled later using sriov_numvfs are fairly provisioned again.
>
> Only the VFs from the profile are provisioned, including their
> execution quantum and preemption timeout, as otherwise the remaining
> VFs would keep these values and block the fair provisioning. The GGTT
> and VRAM sizes larger than available for all VFs are rejected upfront,
> as they would also overflow when aligned and be treated as no
> allocation.
>
> v2: - kernel-doc summary update of xe_sriov_pf_unprovision_vfs() moved
>        to the "Add new provisioning mode" patch (Sashiko)
>      - set the profile mode only after successful provisioning and always
>        fall back to the auto mode on failure (Sashiko)
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 194 +++++++++++++++++-
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |   1 +
>   .../gpu/drm/xe/xe_sriov_pf_provision_types.h  |   4 +
>   3 files changed, 194 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> index 7645151b944e4..03e62f6b10500 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> @@ -3,6 +3,8 @@
>    * Copyright © 2025 Intel Corporation
>    */
>   
> +#include "regs/xe_gtt_defs.h"
> +
>   #include "xe_assert.h"
>   #include "xe_device.h"
>   #include "xe_gt_sriov_pf_config.h"
> @@ -14,6 +16,7 @@
>   #include "xe_sriov_pf_provision.h"
>   #include "xe_sriov_pf_provision_types.h"
>   #include "xe_sriov_printk.h"
> +#include "xe_vram.h"
>   
>   static const char *mode_to_string(enum xe_sriov_provisioning_mode mode)
>   {
> @@ -43,6 +46,13 @@ static bool pf_custom_provisioning_mode(struct xe_device *xe)
>   	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_CUSTOM;
>   }
>   
> +static bool pf_profile_provisioning_mode(struct xe_device *xe)
> +{
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +
> +	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_PROFILE;
> +}
> +
>   static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
>   {
>   	struct xe_gt *gt;
> @@ -106,6 +116,7 @@ int xe_sriov_pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
>    * @xe: the PF &xe_device
>    * @num_vfs: the number of VFs to unprovision
>    *
> + * In the profile mode, this also changes the mode back to the auto mode.
>    * This function can only be called on PF.
>    *
>    * Return: 0 on success or a negative error code on failure.
> @@ -120,6 +131,20 @@ int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs)
>   		return 0;
>   
>   	pf_unprovision_vfs(xe, num_vfs);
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
> +		xe->sriov.pf.provision.mode = XE_SRIOV_PROVISIONING_MODE_AUTO;
> +		xe->sriov.pf.provision.profile = NULL;
> +	}
> +
>   	return 0;
>   }
>   
> @@ -178,6 +203,18 @@ static int pf_reset_provisioning(struct xe_device *xe)
>   	return pf_reprovision_default(xe);
>   }
>   
> +static void pf_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode, void *who)
> +{
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +
> +	if (mode != xe->sriov.pf.provision.mode)
> +		xe_sriov_dbg(xe, "mode %s changed to %s by %ps\n",
> +			     mode_to_string(xe->sriov.pf.provision.mode),
> +			     mode_to_string(mode), who);
> +	xe->sriov.pf.provision.mode = mode;
> +	xe->sriov.pf.provision.profile = NULL;
> +}
> +
>   static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode, void *who)
>   {
>   	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> @@ -193,10 +230,7 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
>   			return err;
>   	}
>   
> -	xe_sriov_dbg(xe, "mode %s changed to %s by %ps\n",
> -		     mode_to_string(xe->sriov.pf.provision.mode),
> -		     mode_to_string(mode), who);
> -	xe->sriov.pf.provision.mode = mode;
> +	pf_set_mode(xe, mode, who);
>   	return 0;
>   }
>   
> @@ -212,6 +246,8 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
>    * VFs resources will be immediately released. If VFs are still enabled, such
>    * mode change is rejected.
>    *
> + * The PROFILE mode can't be selected here, use xe_sriov_pf_provision_profile().
> + *
>    * This function can only be called on PF.
>    *
>    * Return: 0 on success or a negative error code on failure.
> @@ -219,6 +255,7 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
>   int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode)
>   {
>   	xe_assert(xe, IS_SRIOV_PF(xe));
> +	xe_assert(xe, mode != XE_SRIOV_PROVISIONING_MODE_PROFILE);
>   
>   	guard(mutex)(xe_sriov_pf_master_mutex(xe));
>   
> @@ -276,7 +313,10 @@ int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names,
>   		return -ENOMEM;
>   	pf_enum_modes(xe, array, count);
>   
> -	active_name = mode_to_string(xe->sriov.pf.provision.mode);
> +	xe_assert(xe, !pf_profile_provisioning_mode(xe) || xe->sriov.pf.provision.profile);
> +	active_name = pf_profile_provisioning_mode(xe) ?
> +		      xe->sriov.pf.provision.profile->name :
> +		      mode_to_string(xe->sriov.pf.provision.mode);
>   
>   	*active = match_string(array, count, active_name);
>   	*names = array;
> @@ -585,6 +625,150 @@ static u64 vram_per_tile(struct xe_tile *tile, u64 total)
>   	return div_u64(total, tcount);
>   }
>   
> +static int pf_check_profile_sizes(struct xe_device *xe, const struct xe_vgpu_profile *profile)
> +{
> +	struct xe_tile *tile;
> +	u64 vram = 0;
> +	unsigned int id;
> +
> +	if (profile->vf.ggtt_size > div_u64(GUC_GGTT_TOP, profile->num_vfs))
> +		return -E2BIG;
> +
> +	if (!xe_device_has_lmtt(xe))
> +		return 0;
> +
> +	for_each_tile(tile, xe, id)
> +		vram += xe_vram_region_usable_size(tile->mem.vram);
> +	if (profile->vf.vram_size > div_u64(vram, profile->num_vfs))
> +		return -E2BIG;
> +
> +	return 0;
> +}
> +
> +static int pf_provision_profile(struct xe_device *xe, const struct xe_vgpu_profile *profile)
> +{
> +	struct xe_gt *gt;
> +	unsigned int id;
> +	u64 vram;
> +	int result = 0;
> +	int err;
> +
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +	xe_sriov_dbg(xe, "provisioning %u VF%s using profile %s\n",
> +		     profile->num_vfs, str_plural(profile->num_vfs), profile->name);
> +
> +	err = pf_check_profile_sizes(xe, profile);
> +	if (err)
> +		return err;
> +
> +	for_each_gt_with_type(gt, xe, id, BIT(XE_GT_TYPE_MAIN)) {
> +		err = xe_gt_sriov_pf_config_bulk_set_ggtt_locked(gt, VFID(1), profile->num_vfs,
> +								 profile->vf.ggtt_size);
> +		result = result ?: err;
> +
> +		if (!xe_device_has_lmtt(xe))
> +			continue;
> +
> +		/* the profile VRAM size is the total size, split between tiles */
> +		vram = vram_per_tile(gt->tile, profile->vf.vram_size);
> +		err = xe_gt_sriov_pf_config_bulk_set_lmem_locked(gt, VFID(1), profile->num_vfs,
> +								 vram);
> +		result = result ?: err;
> +	}
> +
> +	for_each_gt(gt, xe, id) {
> +		err = xe_gt_sriov_pf_config_bulk_set_ctxs_locked(gt, VFID(1), profile->num_vfs,
> +								 profile->vf.num_ctxs);
> +		result = result ?: err;
> +		err = xe_gt_sriov_pf_config_bulk_set_dbs_locked(gt, VFID(1), profile->num_vfs,
> +								profile->vf.num_dbs);
> +		result = result ?: err;
> +		err = xe_gt_sriov_pf_config_bulk_set_vfs_exec_quantum_locked(gt, VFID(1),
> +									     profile->num_vfs,
> +									     profile->vf.eq);
> +		result = result ?: err;
> +		err = xe_gt_sriov_pf_config_bulk_set_vfs_preempt_timeout_locked(gt, VFID(1),
> +										profile->num_vfs,
> +										profile->vf.pt);
> +		result = result ?: err;
> +	}
> +
> +	/*
> +	 * As of today, this is the only way to change the VFs priority.
> +	 * It also impacts the PF priority, but it is set right below.
> +	 */
> +	err = pf_bulk_apply_priority(xe, profile->vf.priority);
> +	result = result ?: err;
> +
> +	for_each_gt(gt, xe, id) {
> +		err = xe_gt_sriov_pf_config_set_sched_priority_locked(gt, PFID,
> +								      profile->pf.priority);
> +		result = result ?: err;
> +		err = xe_gt_sriov_pf_config_set_exec_quantum_locked(gt, PFID, profile->pf.eq);
> +		result = result ?: err;
> +		err = xe_gt_sriov_pf_config_set_preempt_timeout_locked(gt, PFID, profile->pf.pt);
> +		result = result ?: err;
> +	}
> +
> +	if (result) {
> +		xe_assert(xe, result < 0);
> +		return result;
> +	}
> +
> +	return profile->num_vfs;
> +}
> +
> +/**
> + * xe_sriov_pf_provision_profile() - Provision VFs using a VGPU profile.
> + * @xe: the PF &xe_device
> + * @name: name of the VGPU profile to apply
> + *
> + * The VFs must be disabled. Any existing VFs provisioning is released and the
> + * provisioning mode is changed to the profile mode. It is changed back to the
> + * auto mode once VFs are unprovisioned, see xe_sriov_pf_unprovision_vfs(),
> + * or if the provisioning using the profile fails.
> + *
> + * Return: number of the VFs in the profile on success,
> + *         -EBUSY if VFs are enabled, or other negative error code on failure.
> + */
> +int xe_sriov_pf_provision_profile(struct xe_device *xe, const char *name)
> +{
> +	const struct xe_vgpu_profile *profile;
> +	int ret;
> +
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	profile = xe_sriov_pf_profiles_find_locked(xe, name);
> +	if (!profile)
> +		return -EINVAL;
> +
> +	/*
> +	 * Start from a clean state, even if we are already in the auto mode,
> +	 * as VFs could be provisioned using sysfs.
> +	 */
> +	ret = pf_reset_provisioning(xe);
> +	if (ret)
> +		return ret;
> +
> +	ret = pf_provision_profile(xe, profile);
> +	if (ret < 0) {
> +		/*
> +		 * Don't leave partially applied profile, VFs are still disabled.
> +		 * Even if the reset fails, VFs resources are already released,
> +		 * so switch to the auto mode anyway.
> +		 */
> +		pf_reset_provisioning(xe);
> +		pf_set_mode(xe, XE_SRIOV_PROVISIONING_MODE_AUTO, __builtin_return_address(0));
> +		return ret;
> +	}
> +
> +	pf_set_mode(xe, XE_SRIOV_PROVISIONING_MODE_PROFILE, __builtin_return_address(0));
> +	xe->sriov.pf.provision.profile = profile;
> +	return ret;
> +}
> +
>   /**
>    * xe_sriov_pf_provision_bulk_apply_vram() - Change VRAM provisioning for all VFs.
>    * @xe: the PF &xe_device
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> index 19af49798515f..5d59d27404542 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> @@ -28,6 +28,7 @@ int xe_sriov_pf_provision_bulk_apply_vram(struct xe_device *xe, u64 size);
>   int xe_sriov_pf_provision_apply_vf_vram(struct xe_device *xe, unsigned int vfid, u64 size);
>   int xe_sriov_pf_provision_query_vf_vram(struct xe_device *xe, unsigned int vfid, u64 *size);
>   
> +int xe_sriov_pf_provision_profile(struct xe_device *xe, const char *name);
>   int xe_sriov_pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs);
>   int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs);
>   int xe_sriov_pf_reprovision_default(struct xe_device *xe);
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
> index c8882474068bd..6ea36e82fb9f4 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
> @@ -8,6 +8,8 @@
>   
>   #include <linux/build_bug.h>
>   
> +struct xe_vgpu_profile;
> +
>   /**
>    * enum xe_sriov_provisioning_mode - SR-IOV provisioning mode.
>    *
> @@ -35,6 +37,8 @@ static_assert(XE_SRIOV_PROVISIONING_MODE_AUTO == 0);
>   struct xe_sriov_pf_provision {
>   	/** @mode: selected provisioning mode. */
>   	enum xe_sriov_provisioning_mode mode;
> +	/** @profile: VGPU profile used in the profile mode, NULL otherwise. */
> +	const struct xe_vgpu_profile *profile;
>   };
>   
>   #endif
