Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E01606A681
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 16:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bJc+MxOC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D33B1138AA;
	Fri, 18 Dec 2026 16:41:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 095581138AA
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 16:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797612101; x=1829148101;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=PBqhLNXK+zodfVS7WoZ5Jc6FKTYofsUKR+WscAwKCZ0=;
 b=bJc+MxOCwjN8gEHs2okhaPqWqSPpjzkQ/uDPLvfEB7Lcq+8lpFtmkKjW
 7pS3Fi2Mb/TdInf8V6U+J87wCOHXyBJSDSO4yaf5CSIDv/Gs+T5C4GLGw
 AHgMBXHHXsqosguXDemu5oRCy11l1Exf413VG5dm31VpxnNGANoY6JZUQ
 h2usD0Z5uOf3znTTW59urxFLgVCgjv3mApUaxDqZa012IUR3kO+E2hUPl
 2JF6yybU/p0l66UZYKdj964rTpOjBfytilIrYjJB9fUR7OC21Kj2Z4BSP
 lW1bj/w5zlIXM9SltEI9KFUiYIH+WwSNeeC68gFQ5yBqpgpIY3CoPIE8S Q==;
X-CSE-ConnectionGUID: OnUy6s/2QNKDjwHnErzJZg==
X-CSE-MsgGUID: R+KIRD/fRqO5M9hyjW8lvw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6783399"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6783399"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:41:40 -0800
X-CSE-ConnectionGUID: U6z5qgZFRHis67tJmBBfog==
X-CSE-MsgGUID: z+5AfUDCS5G1/qy/nppIAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18071734"
Received: from manusebx-mobl.ger.corp.intel.com (HELO [10.245.80.139])
 ([10.245.80.139])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:41:39 -0800
Message-ID: <c6c173bd-e56f-4230-96dd-47ae061409fe@linux.intel.com>
Date: Fri, 18 Dec 2026 17:41:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/12] drm/xe/pf: Reconfigure VFs using VGPU profile
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-7-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261208100715.967706-7-piotr.piorkowski@intel.com>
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
> Add a function that replaces the current SR-IOV configuration with
> the one from the VGPU profile: it disables already enabled VFs,
> provisions the PF and VFs using the profile and enables as many VFs
> as the profile defines.
>
> The reconfiguration is rejected before disabling any VFs if the VGPU
> profile is unknown, or if any of the VFs is assigned, as we must not
> disable VFs that are in use. If enabling the profile fails, the VFs
> provisioning is reverted the same way as in the case of a failed VFs
> enabling using sriov_numvfs. The profiles are held from the initial
> check until the profile is used, so that they can't be replaced in
> the meantime, once replacing them will be possible.
>
> This function will be called from the sysfs and debugfs attributes,
> which are removed during the driver unbind with the device lock held,
> so like lock_device_hotplug_sysfs(), restart the syscall instead of
> waiting for the device lock to avoid a deadlock.
>
> v2: - don't allow switching to the auto mode while VFs are being enabled,
>        as it would release just provisioned VFs resources (Sashiko)
>      - don't mix goto with scoped_guard() in xe_pci_sriov_reconfigure()
>        (Sashiko)
>      - comment that the locking is the same as in sriov_numvfs_store()
>        (Sashiko)
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_pci_sriov.c             | 102 ++++++++++++++++++
>   drivers/gpu/drm/xe/xe_pci_sriov.h             |   8 ++
>   drivers/gpu/drm/xe/xe_sriov_pf_helpers.h      |  14 +++
>   drivers/gpu/drm/xe/xe_sriov_pf_profiles.c     |  37 +++++++
>   drivers/gpu/drm/xe/xe_sriov_pf_profiles.h     |   2 +
>   .../gpu/drm/xe/xe_sriov_pf_profiles_types.h   |   3 +
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.c    |  22 +++-
>   7 files changed, 184 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.c b/drivers/gpu/drm/xe/xe_pci_sriov.c
> index b0cfa6e46d8b1..dd5dd89dfbd95 100644
> --- a/drivers/gpu/drm/xe/xe_pci_sriov.c
> +++ b/drivers/gpu/drm/xe/xe_pci_sriov.c
> @@ -4,7 +4,9 @@
>    */
>   
>   #include <linux/bitops.h>
> +#include <linux/delay.h>
>   #include <linux/pci.h>
> +#include <linux/sched/signal.h>
>   
>   #include "regs/xe_bars.h"
>   #include "xe_assert.h"
> @@ -19,6 +21,7 @@
>   #include "xe_sriov_pf.h"
>   #include "xe_sriov_pf_control.h"
>   #include "xe_sriov_pf_helpers.h"
> +#include "xe_sriov_pf_profiles.h"
>   #include "xe_sriov_pf_provision.h"
>   #include "xe_sriov_pf_sysfs.h"
>   #include "xe_sriov_printk.h"
> @@ -221,6 +224,41 @@ static int pf_enable_vfs(struct xe_device *xe, int num_vfs)
>   	return ret;
>   }
>   
> +static int pf_enable_profile(struct xe_device *xe, const char *profile_name)
> +{
> +	int name_len = strchrnul(profile_name, '\n') - profile_name;
> +	int num_vfs, ret;
> +
> +	xe_sriov_dbg(xe, "enabling VGPU profile %.*s\n", name_len, profile_name);
> +
> +	ret = pf_enable_vfs_prepare(xe);
> +	if (ret < 0)
> +		goto failed;
> +
> +	ret = xe_sriov_pf_provision_profile(xe, profile_name);
> +	if (ret < 0)
> +		goto revert;
> +	num_vfs = ret;
> +
> +	ret = pf_enable_vfs_commit(xe, num_vfs);
> +	if (ret < 0)
> +		goto unprovision;
> +
> +	xe_sriov_info(xe, "Enabled profile %.*s with %d VF%s\n",
> +		      name_len, profile_name, ret, str_plural(ret));
> +	return 0;
> +
> +unprovision:
> +	xe_sriov_pf_reprovision_default(xe);
> +	xe_sriov_pf_unprovision_vfs(xe, num_vfs);
> +revert:
> +	pf_enable_vfs_revert(xe);
> +failed:
> +	xe_sriov_notice(xe, "Failed to enable profile %.*s (%pe)\n",
> +			name_len, profile_name, ERR_PTR(ret));
> +	return ret;
> +}
> +
>   static int pf_disable_vfs(struct xe_device *xe)
>   {
>   	struct device *dev = xe->drm.dev;
> @@ -286,6 +324,70 @@ int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs)
>   		return pf_disable_vfs(xe);
>   }
>   
> +/**
> + * xe_pci_sriov_reconfigure() - Configure SR-IOV using a VGPU profile name.
> + * @pdev: the Xe PF &pci_dev
> + * @profile_name: the VGPU profile name to use
> + *
> + * Replace any current SR-IOV configuration with the VGPU profile settings.
> + * Any already enabled VFs will be disabled first, unless they are assigned
> + * or the VGPU profile is unknown.
> + *
> + * This function is intended to be called from the sysfs or debugfs attributes,
> + * as it may restart the syscall if the device lock is contended.
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_pci_sriov_reconfigure(struct pci_dev *pdev, const char *profile_name)
> +{
> +	struct xe_device *xe = pdev_to_xe_device(pdev);
> +	int err;
> +
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +	xe_assert(xe, profile_name);
> +
> +	/*
> +	 * Don't disable the VFs if we can't enable them using the profile,
> +	 * and don't let the profile go away until we use it.
> +	 */
> +	err = xe_sriov_pf_profiles_hold(xe, profile_name);
> +	if (err)
> +		return err;
> +
> +	/*
> +	 * We are called from sysfs and debugfs attributes, which are removed
> +	 * during the driver unbind with the device lock held, and that removal
> +	 * waits for us to complete. Like lock_device_hotplug_sysfs() does, don't
> +	 * wait for the device lock, but restart the syscall instead.
> +	 */
> +	if (!device_trylock(&pdev->dev)) {
> +		xe_sriov_pf_profiles_release(xe);
> +		usleep_range(5000, 10000);
> +		return restart_syscall();
> +	}
> +
> +	if (pci_vfs_assigned(pdev)) {
> +		err = -EBUSY;
> +	} else {
> +		/*
> +		 * Same locking as in sriov_numvfs_store(): the device lock first,
> +		 * then the PCI rescan/remove lock around the VFs (re)configuration.
> +		 */
> +		pci_lock_rescan_remove();
> +		scoped_guard(xe_pm_runtime, xe) {
> +			err = pf_disable_vfs(xe);
> +			if (err)
> +				break;
> +			err = pf_enable_profile(xe, profile_name);
> +		}
> +		pci_unlock_rescan_remove();
> +	}
> +
> +	device_unlock(&pdev->dev);
> +	xe_sriov_pf_profiles_release(xe);
> +	return err;
> +}
> +
>   /**
>    * xe_pci_sriov_get_vf_pdev() - Lookup the VF's PCI device using the VF identifier.
>    * @pdev: the PF's &pci_dev
> diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.h b/drivers/gpu/drm/xe/xe_pci_sriov.h
> index b9105d71dbb1e..00957f10dda0b 100644
> --- a/drivers/gpu/drm/xe/xe_pci_sriov.h
> +++ b/drivers/gpu/drm/xe/xe_pci_sriov.h
> @@ -6,16 +6,24 @@
>   #ifndef _XE_PCI_SRIOV_H_
>   #define _XE_PCI_SRIOV_H_
>   
> +#include <linux/errno.h>
> +
>   struct pci_dev;
>   
>   #ifdef CONFIG_PCI_IOV
>   int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs);
> +int xe_pci_sriov_reconfigure(struct pci_dev *pdev, const char *profile_name);
>   struct pci_dev *xe_pci_sriov_get_vf_pdev(struct pci_dev *pdev, unsigned int vfid);
>   #else
>   static inline int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs)
>   {
>   	return 0;
>   }
> +
> +static inline int xe_pci_sriov_reconfigure(struct pci_dev *pdev, const char *profile_name)
> +{
> +	return -ENODEV;
> +}
>   #endif
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h b/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h
> index edee89cd823fa..2e563d695b1f3 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h
> @@ -10,6 +10,7 @@
>   #include "xe_assert.h"
>   #include "xe_device.h"
>   #include "xe_device_types.h"
> +#include "xe_pci_sriov.h"
>   #include "xe_sriov.h"
>   #include "xe_sriov_types.h"
>   
> @@ -98,6 +99,19 @@ static inline const char *xe_sriov_pf_sched_priority_unit(u32 priority)
>   		"(?)";
>   }
>   
> +/**
> + * xe_sriov_pf_reconfigure() - Configure SR-IOV using a VGPU profile name.
> + * @xe: the PF &xe_device
> + * @profile_name: the VGPU profile name to use
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +static inline int xe_sriov_pf_reconfigure(struct xe_device *xe, const char *profile_name)
> +{
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +	return xe_pci_sriov_reconfigure(to_pci_dev(xe->drm.dev), profile_name);
> +}
> +
>   static inline struct mutex *xe_sriov_pf_master_mutex(struct xe_device *xe)
>   {
>   	xe_assert(xe, IS_SRIOV_PF(xe));
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
> index 60df62f299bcf..7dfe28589fd11 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
> @@ -91,6 +91,43 @@ static unsigned int pf_num_profiles(struct xe_device *xe)
>   	return list_count_nodes(&xe->sriov.pf.profiles.profiles);
>   }
>   
> +/**
> + * xe_sriov_pf_profiles_hold() - Hold VGPU profiles if the profile is available.
> + * @xe: the PF &xe_device
> + * @name: name of the VGPU profile that must be available
> + *
> + * Prevent VGPU profiles from being replaced or deleted, until released by
> + * xe_sriov_pf_profiles_release(), so the profile can be used later.
> + *
> + * Return: 0 on success or -EINVAL if the profile is not available.
> + */
> +int xe_sriov_pf_profiles_hold(struct xe_device *xe, const char *name)
> +{
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	if (!find_profile(&xe->sriov.pf.profiles.profiles, name))
> +		return -EINVAL;
> +
> +	xe->sriov.pf.profiles.holds++;
> +	return 0;
> +}
> +
> +/**
> + * xe_sriov_pf_profiles_release() - Release VGPU profiles.
> + * @xe: the PF &xe_device
> + *
> + * Release VGPU profiles held by xe_sriov_pf_profiles_hold().
> + */
> +void xe_sriov_pf_profiles_release(struct xe_device *xe)
> +{
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	xe_assert(xe, xe->sriov.pf.profiles.holds);
> +	xe->sriov.pf.profiles.holds--;
> +}
> +
>   static void pf_delete_profiles(struct xe_device *xe)
>   {
>   	xe_assert(xe, IS_SRIOV_PF(xe));
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
> index 680c584f9ff4d..f917aaad93c15 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
> @@ -13,6 +13,8 @@ struct xe_device;
>   struct xe_vgpu_profile;
>   
>   int xe_sriov_pf_profiles_init(struct xe_device *xe);
> +int xe_sriov_pf_profiles_hold(struct xe_device *xe, const char *name);
> +void xe_sriov_pf_profiles_release(struct xe_device *xe);
>   void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p);
>   
>   size_t xe_sriov_pf_profiles_enum_locked(struct xe_device *xe, const char *names[], size_t size);
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
> index 77cdcf85e5222..63e9ccd13ec86 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
> @@ -68,6 +68,9 @@ struct xe_vgpu_profile {
>   struct xe_sriov_pf_profiles {
>   	/** @profiles: list of known VGPU profiles */
>   	struct list_head profiles;
> +
> +	/** @holds: number of holds preventing @profiles from being replaced */
> +	unsigned int holds;
>   };
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> index 03e62f6b10500..9aff4ca5401e6 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> @@ -11,6 +11,7 @@
>   #include "xe_gt_sriov_pf_policy.h"
>   #include "xe_lmtt.h"
>   #include "xe_sriov.h"
> +#include "xe_sriov_pf.h"
>   #include "xe_sriov_pf_helpers.h"
>   #include "xe_sriov_pf_profiles.h"
>   #include "xe_sriov_pf_provision.h"
> @@ -243,8 +244,8 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
>    * will remain allocated and will not be released upon VFs disabling.
>    *
>    * When changing back to AUTO mode, if VFs are not enabled, already allocated
> - * VFs resources will be immediately released. If VFs are still enabled, such
> - * mode change is rejected.
> + * VFs resources will be immediately released. If VFs are still enabled, or
> + * are being enabled, such mode change is rejected.
>    *
>    * The PROFILE mode can't be selected here, use xe_sriov_pf_provision_profile().
>    *
> @@ -254,12 +255,25 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
>    */
>   int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode)
>   {
> +	int err;
> +
>   	xe_assert(xe, IS_SRIOV_PF(xe));
>   	xe_assert(xe, mode != XE_SRIOV_PROVISIONING_MODE_PROFILE);
>   
> -	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +	/* switching to auto releases VFs resources, don't race with VFs enabling */
> +	if (mode == XE_SRIOV_PROVISIONING_MODE_AUTO) {
> +		err = xe_sriov_pf_lockdown(xe);
> +		if (err)
> +			return err;
> +	}
> +
> +	scoped_guard(mutex, xe_sriov_pf_master_mutex(xe))
> +		err = pf_change_mode(xe, mode, __builtin_return_address(0));
> +
> +	if (mode == XE_SRIOV_PROVISIONING_MODE_AUTO)
> +		xe_sriov_pf_end_lockdown(xe);
>   
> -	return pf_change_mode(xe, mode, __builtin_return_address(0));
> +	return err;
>   }
>   
>   static size_t pf_enum_modes(struct xe_device *xe, const char *names[], size_t size)
