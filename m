Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50058606A332
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 12:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F7VbPDYh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18F88113615;
	Fri, 18 Dec 2026 12:00:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 221C0113615
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 12:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797595233; x=1829131233;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=esJGzLYEWyyR62cHL5z93ZMimRDk+s8fukq6P1FegY0=;
 b=F7VbPDYhqCO74T6WdhgfFElKS/pMI0vUkcushVDYGtDjnysbjJL93DWn
 GlUFagrQWafEjt+wzCnxnDNYyX6FyacwdHVWtbz/HjEU9NVKr/m8akRUc
 XFTIiKrX2GWCoS7eDR1t6T1n5x/z2j46WsGK1WQvU7EYip30Whn/kGIUZ
 GI2JfKVbfUaHrbwURHULbH6Gr0MTfA45bpu8l0U4DTA6xCOyVC1snzLr0
 T1WkMf2/4mb5KSU/SDRood8jowZv/oZ2ICCLmxZRwxJVk/jw+5U8OGMJS
 UyAfenPeg1wmfHGjQbnz0vy1vGfkiDTAjf5ief0jsgc0AQZnypai4/xco A==;
X-CSE-ConnectionGUID: KF5J+CleQ0SJyvp/HWAm6Q==
X-CSE-MsgGUID: 9+tKUbb6S1O6w+7bX0FUuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6688249"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6688249"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:00:32 -0800
X-CSE-ConnectionGUID: 8gqF12OiQn6/q7TbgSHBxQ==
X-CSE-MsgGUID: 1TL17e1/S+u+xM90Rx61AA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17750218"
Received: from manusebx-mobl.ger.corp.intel.com (HELO [10.245.80.139])
 ([10.245.80.139])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:00:31 -0800
Message-ID: <c8a1c0ab-317e-4f13-bd3e-5713d4c594bd@linux.intel.com>
Date: Fri, 18 Dec 2026 13:00:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 03/12] drm/xe/pf: Add new provisioning mode
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-4-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261208100715.967706-4-piotr.piorkowski@intel.com>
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
> In addition to existing AUTO and CUSTOM modes, define PROFILE mode,
> which will be used to indicate that VFs provisioning was based on
> the data from the VGPU profile. In this mode, during VFs disabling,
> VFs will be unprovisioned, same as in the AUTO mode.
>
> v2: update kernel-doc of xe_sriov_pf_unprovision_vfs() and
>      xe_sriov_pf_reprovision_default() to mention profile mode (Sashiko)
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 19 ++++++++++++++-----
>   .../gpu/drm/xe/xe_sriov_pf_provision_types.h  |  4 ++++
>   2 files changed, 18 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> index 0ad1b51142f6b..b04b3a788152b 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> @@ -21,6 +21,8 @@ static const char *mode_to_string(enum xe_sriov_provisioning_mode mode)
>   		return "auto";
>   	case XE_SRIOV_PROVISIONING_MODE_CUSTOM:
>   		return "custom";
> +	case XE_SRIOV_PROVISIONING_MODE_PROFILE:
> +		return "profile";
>   	default:
>   		return "<invalid>";
>   	}
> @@ -33,6 +35,13 @@ static bool pf_auto_provisioning_mode(struct xe_device *xe)
>   	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_AUTO;
>   }
>   
> +static bool pf_custom_provisioning_mode(struct xe_device *xe)
> +{
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +
> +	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_CUSTOM;
> +}
> +
>   static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
>   {
>   	struct xe_gt *gt;
> @@ -92,7 +101,7 @@ int xe_sriov_pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
>   }
>   
>   /**
> - * xe_sriov_pf_unprovision_vfs() - Unprovision VFs in auto-mode.
> + * xe_sriov_pf_unprovision_vfs() - Unprovision VFs in auto or profile mode.
>    * @xe: the PF &xe_device
>    * @num_vfs: the number of VFs to unprovision
>    *
> @@ -106,7 +115,7 @@ int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs)
>   
>   	guard(mutex)(xe_sriov_pf_master_mutex(xe));
>   
> -	if (!pf_auto_provisioning_mode(xe))
> +	if (pf_custom_provisioning_mode(xe))
>   		return 0;
>   
>   	pf_unprovision_vfs(xe, num_vfs);
> @@ -135,7 +144,7 @@ static int pf_reprovision_default(struct xe_device *xe)
>   }
>   
>   /**
> - * xe_sriov_pf_reprovision_default() - Reprovision default PF in auto-mode.
> + * xe_sriov_pf_reprovision_default() - Reprovision default PF in auto or profile mode.
>    * @xe: the PF &xe_device
>    *
>    * This function can only be called on PF.
> @@ -148,7 +157,7 @@ int xe_sriov_pf_reprovision_default(struct xe_device *xe)
>   
>   	guard(mutex)(xe_sriov_pf_master_mutex(xe));
>   
> -	if (!pf_auto_provisioning_mode(xe))
> +	if (pf_custom_provisioning_mode(xe))
>   		return 0;
>   
>   	return pf_reprovision_default(xe);
> @@ -195,7 +204,7 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
>    * @xe: the PF &xe_device
>    * @mode: the new VFs provisioning mode
>    *
> - * When changing from AUTO to CUSTOM mode, any already allocated VFs resources
> + * When changing to CUSTOM mode, any already allocated VFs resources
>    * will remain allocated and will not be released upon VFs disabling.
>    *
>    * When changing back to AUTO mode, if VFs are not enabled, already allocated
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
> index a847b8a4c4da0..c8882474068bd 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
> @@ -18,10 +18,14 @@
>    * @XE_SRIOV_PROVISIONING_MODE_CUSTOM: Explicit VFs provisioning using uABI interfaces.
>    *                                     VFs resources remains allocated regardless if
>    *                                     VFs are enabled or not.
> + * @XE_SRIOV_PROVISIONING_MODE_PROFILE: VFs provisioned using predefined VGPU profile.
> + *                                      All VFs resources will be released when disabling VFs
> + *                                      and the mode will change back to the auto mode.
>    */
>   enum xe_sriov_provisioning_mode {
>   	XE_SRIOV_PROVISIONING_MODE_AUTO,
>   	XE_SRIOV_PROVISIONING_MODE_CUSTOM,
> +	XE_SRIOV_PROVISIONING_MODE_PROFILE,
>   };
>   static_assert(XE_SRIOV_PROVISIONING_MODE_AUTO == 0);
>   
