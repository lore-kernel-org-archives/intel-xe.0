Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B122F606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 12:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ePref0Mc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DF74113633;
	Fri, 18 Dec 2026 12:16:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8CCA113633
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 12:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797596177; x=1829132177;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=oMSb6rnxzED464emvcPPgBesdBvhV6WAuOVxaxhGBxw=;
 b=ePref0McFRnR71SMsfzQPfQfYLjq4IdNI3fuYwOifDtERvdjXlVZ92Hq
 HZtbbiOJBDMMSFvLFujU/6WFDQmcS8RwIXnIEvhgEPn4hDA0R7Fqr6sCz
 vx8XqKPpRePOmaMVYliMWJNBWACiB1qzUgHXv+hxRzKTZhEBn4iY0oGbO
 97mcLu34+dthwU7vr9V9xhHHjmPc9pe5LVQhETOe/Wv21ofmTUDixFk7C
 4RSMYjAAuqGuHoupT+6e94SNlXSn4GqsBpl0/beb4pgBD4tNu+ELisjX3
 Rnq0C7SC3EtasFNNOea/5ENQbXStVVIQUghzk1M2QpqN9kt286zuLVGSH A==;
X-CSE-ConnectionGUID: dQU1vdZ4Sg6z9yMu3QFWAQ==
X-CSE-MsgGUID: 5znSoKOwTvuTBR8vv2m0oA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6759103"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6759103"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:16:17 -0800
X-CSE-ConnectionGUID: +g2mM3bQQTqxHbhj0NGuHA==
X-CSE-MsgGUID: vHDbXJ1aSF+wuk3t8vxlGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17907561"
Received: from manusebx-mobl.ger.corp.intel.com (HELO [10.245.80.139])
 ([10.245.80.139])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:16:15 -0800
Message-ID: <0c483166-8878-4e49-a93b-142d87dd0e4c@linux.intel.com>
Date: Fri, 18 Dec 2026 13:16:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 04/12] drm/xe/pf: Enumerate provisioning modes
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-5-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261208100715.967706-5-piotr.piorkowski@intel.com>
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
> We will want to expose the list of provisioning modes to the user,
> together with the currently active mode. Add component level function
> to avoid cross-component data access.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.c | 59 ++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.h |  1 +
>   2 files changed, 60 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> index b04b3a788152b..7645151b944e4 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> @@ -10,6 +10,7 @@
>   #include "xe_lmtt.h"
>   #include "xe_sriov.h"
>   #include "xe_sriov_pf_helpers.h"
> +#include "xe_sriov_pf_profiles.h"
>   #include "xe_sriov_pf_provision.h"
>   #include "xe_sriov_pf_provision_types.h"
>   #include "xe_sriov_printk.h"
> @@ -224,6 +225,64 @@ int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provision
>   	return pf_change_mode(xe, mode, __builtin_return_address(0));
>   }
>   
> +static size_t pf_enum_modes(struct xe_device *xe, const char *names[], size_t size)
> +{
> +	size_t count = 0;
> +
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +
> +	/* auto is always available */
> +	if (count < size)
> +		names[count] = mode_to_string(XE_SRIOV_PROVISIONING_MODE_AUTO);
> +	count++;
> +
> +	/* custom is always available, as it can be selected explicitly */
> +	if (count < size)
> +		names[count] = mode_to_string(XE_SRIOV_PROVISIONING_MODE_CUSTOM);
> +	count++;
> +
> +	count += xe_sriov_pf_profiles_enum_locked(xe, names ? names + count : NULL,
> +						  size > count ? size - count : 0);
> +
> +	return count;
> +}
> +
> +/**
> + * xe_sriov_pf_provision_query_modes() - Query available and active provisioning modes.
> + * @xe: the PF &xe_device
> + * @names: where to store the allocated array with the provisioning mode names
> + * @active: where to store the index of the active mode in the @names array
> + *
> + * The provisioning mode names include the names of the available VGPU profiles,
> + * which remain valid as long as the device is alive.
> + * The caller must release the @names array using kfree().
> + * This function can only be called on PF.
> + *
> + * Return: number of the provisioning modes in @names or a negative error code.
> + */
> +int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names, int *active)
> +{
> +	const char *active_name;
> +	const char **array;
> +	size_t count;
> +
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	count = pf_enum_modes(xe, NULL, 0);
> +	array = kcalloc(count, sizeof(*array), GFP_KERNEL);
> +	if (!array)
> +		return -ENOMEM;
> +	pf_enum_modes(xe, array, count);
> +
> +	active_name = mode_to_string(xe->sriov.pf.provision.mode);
> +
> +	*active = match_string(array, count, active_name);
> +	*names = array;
> +	return count;
> +}
> +
>   /**
>    * xe_sriov_pf_provision_bulk_apply_eq() - Change execution quantum for all VFs and PF.
>    * @xe: the PF &xe_device
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> index b15e4d7ad9404..19af49798515f 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> @@ -33,6 +33,7 @@ int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs);
>   int xe_sriov_pf_reprovision_default(struct xe_device *xe);
>   
>   int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode);
> +int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names, int *active);
>   
>   /**
>    * xe_sriov_pf_provision_set_custom_mode() - Change VFs provision mode to custom.
