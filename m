Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA04606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 11:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ax+oEhHp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5683113613;
	Fri, 18 Dec 2026 11:59:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8190F113613
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 11:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797595176; x=1829131176;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=0cGJ3gHdTKDY9UQ7bWY+2dCNxO4f+/2ZlpH9YuXyWyI=;
 b=ax+oEhHpakHtOr56cx4FGwNu7y3Sqo+/mYiJjzNHoocz6Jr6GOk7z2w2
 3H+JaxfoL7cijS08cb03cIUcJTkGb51yx8g/E/JC0+CUdeEsWZnkLN1Dx
 R+/1dNN9VfyyZslxj8N1ftClADVdHiXeVcVad2OTw6J3IInYOVaymTSqw
 BZrlFaIWu4ZQfjfkIGV51MP2F7dpxhwujAq5Rc6F8WT65yKtMj9lQZEt6
 emRkQ7cDSym/nbCueLW64IRsTTyHeCwv2W5bW4Htd24CCfIzsjt8YDA6m
 lDfvHdkGIT760DOvW0X9zKUMvBK0hqOPgRZ+PCcPk3pSuWV06ydlJ2m7O w==;
X-CSE-ConnectionGUID: zmyd6unuS+OYbMyqdGwe8w==
X-CSE-MsgGUID: p/Tz3D9VTo6hzOqhMh2qQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1511056"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1511056"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 03:59:36 -0800
X-CSE-ConnectionGUID: 9EcXnQD+Qba3DK6BCKhMKQ==
X-CSE-MsgGUID: XdF56RfyRKq45E4+edEZXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18153928"
Received: from manusebx-mobl.ger.corp.intel.com (HELO [10.245.80.139])
 ([10.245.80.139])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 03:59:34 -0800
Message-ID: <1ef8fb2a-230b-408d-8347-2d9f8381eb3e@linux.intel.com>
Date: Fri, 18 Dec 2026 12:59:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/12] drm/xe/pf: Introduce VGPU Profile
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-2-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261208100715.967706-2-piotr.piorkowski@intel.com>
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
> The VGPU Profile declares the possible usage of the underlying SR-IOV
> capable hardware for the specific workloads that would meet expected
> performance. Start adding necessary functions and structures to allow
> management of those VGPU profiles. Actual VGPU Profile definitions will
> be provided later.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>   drivers/gpu/drm/xe/Makefile                   |   1 +
>   drivers/gpu/drm/xe/xe_sriov_pf.c              |   5 +
>   drivers/gpu/drm/xe/xe_sriov_pf_profiles.c     | 224 ++++++++++++++++++
>   drivers/gpu/drm/xe/xe_sriov_pf_profiles.h     |  22 ++
>   .../gpu/drm/xe/xe_sriov_pf_profiles_types.h   |  73 ++++++
>   drivers/gpu/drm/xe/xe_sriov_pf_types.h        |   4 +
>   6 files changed, 329 insertions(+)
>   create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
>   create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
>   create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
>
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index acd32476356cc..658b21df45fb8 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -200,6 +200,7 @@ xe-$(CONFIG_PCI_IOV) += \
>   	xe_sriov_pf_control.o \
>   	xe_sriov_pf_debugfs.o \
>   	xe_sriov_pf_migration.o \
> +	xe_sriov_pf_profiles.o \
>   	xe_sriov_pf_provision.o \
>   	xe_sriov_pf_service.o \
>   	xe_sriov_pf_sysfs.o \
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf.c b/drivers/gpu/drm/xe/xe_sriov_pf.c
> index ce0db26203ec7..d87aeea406864 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf.c
> @@ -16,6 +16,7 @@
>   #include "xe_sriov_pf.h"
>   #include "xe_sriov_pf_helpers.h"
>   #include "xe_sriov_pf_migration.h"
> +#include "xe_sriov_pf_profiles.h"
>   #include "xe_sriov_pf_service.h"
>   #include "xe_sriov_pf_sysfs.h"
>   #include "xe_sriov_printk.h"
> @@ -106,6 +107,10 @@ int xe_sriov_pf_init_early(struct xe_device *xe)
>   	if (err)
>   		return err;
>   
> +	err = xe_sriov_pf_profiles_init(xe);
> +	if (err)
> +		return err;
> +
>   	xe_guard_init(&xe->sriov.pf.guard_vfs_enabling, "vfs_enabling");
>   
>   	xe_sriov_pf_service_init(xe);
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
> new file mode 100644
> index 0000000000000..60df62f299bcf
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
> @@ -0,0 +1,224 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <drm/drm_managed.h>
> +
> +#include "xe_assert.h"
> +#include "xe_device.h"
> +#include "xe_sriov.h"
> +#include "xe_sriov_pf_helpers.h"
> +#include "xe_sriov_pf_profiles.h"
> +#include "xe_sriov_printk.h"
> +
> +/**
> + * DOC: VGPU Profile
> + *
> + * The VGPU Profile declares the possible usage of the underlying SR-IOV capable
> + * hardware for the specific workloads that would meet expected performance.
> + *
> + * The definition of each VGPU Profile includes at least:
> + *
> + *  * name of the profile
> + *  * number of supported VFs
> + *  * configuration details for the PF
> + *  * configuration details for each VF
> + *
> + * While most of the PF and VFs configuration tuning could be done manually
> + * using already exposed sriov_admin sysfs attributes, some of the parameters
> + * might be either assigned by the PF in suboptimal way or are not available
> + * over the sysfs at all, but require debugfs tweaks instead.
> + *
> + * The VGPU PF configuration includes, if applicable:
> + *
> + *  * execution quantum,
> + *  * preemption timeout,
> + *  * scheduling priority.
> + *
> + * Similarly, the VGPU VFs configuration includes, if applicable:
> + *
> + *  * execution quantum,
> + *  * preemption timeout,
> + *  * scheduling priority,
> + *  * GGTT size (on each tile),
> + *  * VRAM size (total, split evenly between tiles),
> + *  * GuC context and doorbells.
> + *
> + * Each VGPU Profile definition is associated with one or more PCI device IDs
> + * of the PF, so only profiles compatible with the given device can be selected.
> + */
> +
> +static void vgpu_profile_fini(struct xe_vgpu_profile *profile)
> +{
> +	kfree(profile->name);
> +	kfree(profile->desc);
> +	kfree(profile->devids);
> +	list_del(&profile->link);
> +}
> +
> +static void vgpu_profile_free(struct xe_vgpu_profile *profile)
> +{
> +	vgpu_profile_fini(profile);
> +	kfree(profile);
> +}
> +
> +static struct xe_vgpu_profile *find_profile(const struct list_head *head, const char *name)
> +{
> +	struct xe_vgpu_profile *profile;
> +
> +	list_for_each_entry(profile, head, link) {
> +		if (sysfs_streq(name, profile->name))
> +			return profile;
> +	}
> +
> +	return NULL;
> +}
> +
> +static void delete_profiles(struct list_head *head)
> +{
> +	struct xe_vgpu_profile *profile, *next;
> +
> +	list_for_each_entry_safe(profile, next, head, link)
> +		vgpu_profile_free(profile);
> +}
> +
> +static unsigned int pf_num_profiles(struct xe_device *xe)
> +{
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +
> +	return list_count_nodes(&xe->sriov.pf.profiles.profiles);
> +}
> +
> +static void pf_delete_profiles(struct xe_device *xe)
> +{
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +
> +	delete_profiles(&xe->sriov.pf.profiles.profiles);
> +
> +	xe_assert(xe, !pf_num_profiles(xe));
> +}
> +
> +static void action_pf_profiles_fini(struct drm_device *drm, void *arg)
> +{
> +	struct xe_device *xe = arg;
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +	pf_delete_profiles(xe);
> +}
> +
> +/**
> + * xe_sriov_pf_profiles_init() - Initialize VGPU Profile Manager.
> + * @xe: the PF &xe_device
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_sriov_pf_profiles_init(struct xe_device *xe)
> +{
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +
> +	INIT_LIST_HEAD(&xe->sriov.pf.profiles.profiles);
> +
> +	return drmm_add_action_or_reset(&xe->drm, action_pf_profiles_fini, xe);
> +}
> +
> +/**
> + * xe_sriov_pf_profiles_enum_locked() - Enumerate available VGPU profiles.
> + * @xe: the PF &xe_device
> + * @names: array where to store VGPU profile names
> + * @size: size of the @names array
> + *
> + * Only up to @size names will be stored in the @names array.
> + * Note: The caller must hold the master PF mutex.
> + *
> + * Return: number of the available VGPU profiles.
> + */
> +size_t xe_sriov_pf_profiles_enum_locked(struct xe_device *xe, const char *names[], size_t size)
> +{
> +	const struct list_head *head = &xe->sriov.pf.profiles.profiles;
> +	struct xe_vgpu_profile *profile;
> +	size_t ret = 0;
> +
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +
> +	list_for_each_entry(profile, head, link) {
> +		if (ret < size)
> +			names[ret] = profile->name;
> +		ret++;
> +	}
> +
> +	return ret;
> +}
> +
> +/**
> + * xe_sriov_pf_profiles_find_locked() - Find the VGPU profile.
> + * @xe: the PF &xe_device
> + * @name: name of the VGPU profile to find
> + *
> + * Note: The caller must hold the master PF mutex.
> + *
> + * Return: the VGPU Profile definition or NULL if not found.
> + */
> +const struct xe_vgpu_profile *xe_sriov_pf_profiles_find_locked(struct xe_device *xe,
> +							       const char *name)
> +{
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +
> +	return find_profile(&xe->sriov.pf.profiles.profiles, name);
> +}
> +
> +static void vgpu_profile_print(const struct xe_vgpu_profile *profile,
> +			       struct drm_printer *p)
> +{
> +	unsigned int n;
> +
> +	drm_printf(p, "Name: %s\n", profile->name);
> +	drm_printf(p, "Description: %s\n",
> +		   profile->desc && *profile->desc ? profile->desc : "(none)");
> +	drm_puts(p, "Device IDs:");
> +	for (n = 0; n < profile->num_devids; n++)
> +		drm_printf(p, " %#06x", profile->devids[n]);
> +	drm_puts(p, "\n");
> +	drm_printf(p, "Number of VFs: %u\n", profile->num_vfs);
> +	drm_printf(p, "PF configuration: EQ %u%s, PT %u%s, PRIORITY %u%s\n",
> +		   profile->pf.eq, xe_sriov_pf_exec_quantum_unit(profile->pf.eq),
> +		   profile->pf.pt, xe_sriov_pf_preempt_timeout_unit(profile->pf.pt),
> +		   profile->pf.priority, xe_sriov_pf_sched_priority_unit(profile->pf.priority));
> +	drm_printf(p, "VF configuration: EQ %u%s, PT %u%s, PRIORITY %u%s\n",
> +		   profile->vf.eq, xe_sriov_pf_exec_quantum_unit(profile->vf.eq),
> +		   profile->vf.pt, xe_sriov_pf_preempt_timeout_unit(profile->vf.pt),
> +		   profile->vf.priority, xe_sriov_pf_sched_priority_unit(profile->vf.priority));
> +	drm_printf(p, "VF resources: CTXs %u, DBs %u, GGTT %llu%s, VRAM %llu%s\n",
> +		   profile->vf.num_ctxs,
> +		   profile->vf.num_dbs,
> +		   profile->vf.ggtt_size / SZ_1K,
> +		   profile->vf.ggtt_size ? "KiB per tile" : "(invalid)",
> +		   profile->vf.vram_size / SZ_1M,
> +		   profile->vf.vram_size ? "MiB total" : "(none)");
> +}
> +
> +/**
> + * xe_sriov_pf_profiles_print() - Print details about available profiles.
> + * @xe: the PF &xe_device
> + * @p: the &drm_printer
> + *
> + * This function is for PF use only.
> + */
> +void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p)
> +{
> +	const struct list_head *head = &xe->sriov.pf.profiles.profiles;
> +	struct xe_vgpu_profile *profile;
> +
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	drm_printf(p, "Number of profiles: %u\n", pf_num_profiles(xe));
> +	list_for_each_entry(profile, head, link) {
> +		drm_puts(p, "----\n");
> +		vgpu_profile_print(profile, p);
> +	}
> +}
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
> new file mode 100644
> index 0000000000000..680c584f9ff4d
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
> @@ -0,0 +1,22 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_SRIOV_PF_PROFILES_H_
> +#define _XE_SRIOV_PF_PROFILES_H_
> +
> +#include <linux/types.h>
> +
> +struct drm_printer;
> +struct xe_device;
> +struct xe_vgpu_profile;
> +
> +int xe_sriov_pf_profiles_init(struct xe_device *xe);
> +void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p);
> +
> +size_t xe_sriov_pf_profiles_enum_locked(struct xe_device *xe, const char *names[], size_t size);
> +const struct xe_vgpu_profile *xe_sriov_pf_profiles_find_locked(struct xe_device *xe,
> +							       const char *name);
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
> new file mode 100644
> index 0000000000000..77cdcf85e5222
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
> @@ -0,0 +1,73 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_SRIOV_PF_PROFILES_TYPES_H_
> +#define _XE_SRIOV_PF_PROFILES_TYPES_H_
> +
> +#include <linux/types.h>
> +
> +/**
> + * struct xe_vgpu_profile - VGPU Profile definition
> + */
> +struct xe_vgpu_profile {
> +	/** @name: short name of the profile, can't contain spaces */
> +	char *name;
> +
> +	/** @desc: full description of this profile */
> +	char *desc;
> +
> +	/** @devids: PCI device IDs of the PF for which this profile is applicable */
> +	u16 *devids;
> +
> +	/** @num_devids: number of entries in @devids */
> +	unsigned int num_devids;
> +
> +	/** @num_vfs: number of VFs supported by this profile */
> +	u16 num_vfs;
> +
> +	/** @pf: VGPU PF config */
> +	struct xe_vgpu_pf_config {
> +		/** @pf.eq: PF execution quantum */
> +		u32 eq;
> +		/** @pf.pt: PF preemption timeout */
> +		u32 pt;
> +		/** @pf.priority: PF scheduling priority */
> +		u32 priority;
> +	} pf;
> +
> +	/** @vf: VGPU VFs config */
> +	struct xe_vgpu_vf_config {
> +		/** @vf.eq: execution quantum assigned for each VF */
> +		u32 eq;
> +		/** @vf.pt: preemption timeout assigned for each VF */
> +		u32 pt;
> +		/** @vf.priority: scheduling priority assigned for each VF */
> +		u32 priority;
> +		/** @vf.ggtt_size: GGTT size assigned per VF on each tile */
> +		u64 ggtt_size;
> +		/**
> +		 * @vf.vram_size: total VRAM size (if applicable) assigned per VF,
> +		 * split evenly between tiles
> +		 */
> +		u64 vram_size;
> +		/** @vf.num_ctxs: number of GuC context IDs assigned per VF */
> +		u32 num_ctxs;
> +		/** @vf.num_dbs: number of GuC doorbells IDs assigned per VF */
> +		u32 num_dbs;
> +	} vf;
> +
> +	/** @link: list link */
> +	struct list_head link;
> +};
> +
> +/**
> + * struct xe_sriov_pf_profiles - PF VGPU profiles management
> + */
> +struct xe_sriov_pf_profiles {
> +	/** @profiles: list of known VGPU profiles */
> +	struct list_head profiles;
> +};
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_types.h
> index b0253e1ae5da4..b9a780ea4960d 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_types.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_types.h
> @@ -11,6 +11,7 @@
>   
>   #include "xe_guard.h"
>   #include "xe_sriov_pf_migration_types.h"
> +#include "xe_sriov_pf_profiles_types.h"
>   #include "xe_sriov_pf_provision_types.h"
>   #include "xe_sriov_pf_service_types.h"
>   
> @@ -48,6 +49,9 @@ struct xe_device_pf {
>   	/** @master_lock: protects all VFs configurations across GTs */
>   	struct mutex master_lock;
>   
> +	/** @profiles: VGPU profiles management. */
> +	struct xe_sriov_pf_profiles profiles;
> +
>   	/** @provision: device level provisioning data. */
>   	struct xe_sriov_pf_provision provision;
>   
