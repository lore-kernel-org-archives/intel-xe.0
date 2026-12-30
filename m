Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E27606A683
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 19:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ta9ahNWt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC5C410E0C7;
	Wed, 30 Dec 2026 19:36:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D796D10E0C7
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 19:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798659408; x=1830195408;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=tOveQ0gkHyOg6Z41ra0F8Gb9fY6Gnf9VM+BVzPE54YY=;
 b=Ta9ahNWtGwzc6OR6bv1YFnodu+gKdjOrSFA47+BhNso/wFXL2KXRMrUJ
 rmgzCs0TZX39tgAR9k1PRp6iQm/SmtOcylx0q0cHD4JwzKEMxt43y89FL
 YLQvF0Axa4kVcQg/eB0ipO9UlW5RViEVPzdH2W8kSahkbgRKQpyJT2fmw
 hNLEVi1P1ecKo4HU/asbaVoeXXinYuIm6QTVixZ8SW2nNXOEtyPm4289j
 D182Eq0YfMen1B03e6WqzUyg1MBangYjXWahJ7ki5os6rxy5uV60HhXD0
 XHlkoEG/fLOghCxyvGmt/nn76Tapk+9e+ri0lCLerfBktUBZn7ah9FHXx g==;
X-CSE-ConnectionGUID: Gh4Y4k5CRbGNoa1IF5ZgOQ==
X-CSE-MsgGUID: jjEDS/7qSE6v+/ceqjTFug==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="1234004"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="1234004"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 11:36:48 -0800
X-CSE-ConnectionGUID: f0NUNDJFRpyvvU26RCCLPA==
X-CSE-MsgGUID: gr+sCKKESAq7E562gTIsYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20502327"
Received: from black.igk.intel.com ([10.91.253.5])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 11:36:45 -0800
Date: Wed, 30 Dec 2026 20:36:42 +0100
From: Raag Jadav <raag.jadav@intel.com>
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Cc: intel-xe@lists.freedesktop.org, rodrigo.vivi@intel.com,
 anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com
Subject: Re: [PATCH v1] drm/xe/drm_ras: Unregister nodes on driver unbind
Message-ID: <azVdSsLYtI32j_aY@black.igk.intel.com>
References: <20261230123004.12169-2-mallesh.koujalagi@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230123004.12169-2-mallesh.koujalagi@intel.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 06:00:05PM +0530, Mallesh Koujalagi wrote:
> The drm-ras nodes are unregistered by a drmm action, which runs only
> when the last reference to the DRM device is dropped. If userspace
> keeps the device open across unbind and rebind, the old nodes stay
> registered next to the new ones, and netlink lists every node twice.
> 
> Unregister the nodes with a devm action so that they are removed on
> unbind. Allocate the node names with drmm_kstrdup() so that they stay
> valid as long as the nodes themselves.
> 
> Fixes: b40db12b542f ("drm/xe/xe_drm_ras: Add support for XE DRM RAS")
> Cc: Raag Jadav <raag.jadav@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_drm_ras.c | 36 ++++++++++-----------------------
>  1 file changed, 11 insertions(+), 25 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_drm_ras.c b/drivers/gpu/drm/xe/xe_drm_ras.c
> index adc7793ffcd3..9c8e0c8d1355 100644
> --- a/drivers/gpu/drm/xe/xe_drm_ras.c
> +++ b/drivers/gpu/drm/xe/xe_drm_ras.c
> @@ -4,6 +4,8 @@
>   */
>  
>  #include <linux/bitmap.h>
> +#include <linux/device.h>
> +#include <linux/pci.h>
>  
>  #include <drm/drm_drv.h>
>  #include <drm/drm_managed.h>
> @@ -197,16 +199,11 @@ static int assign_node_params(struct xe_device *xe, struct drm_ras_node *node,
>  {
>  	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
>  	struct xe_drm_ras *ras = &xe->ras.nl_data;
> -	const char *device_name;
>  
> -	device_name = kasprintf(GFP_KERNEL, "%04x:%02x:%02x.%d",
> -				pci_domain_nr(pdev->bus), pdev->bus->number,
> -				PCI_SLOT(pdev->devfn), PCI_FUNC(pdev->devfn));
> -
> -	if (!device_name)
> +	node->device_name = drmm_kstrdup(&xe->drm, pci_name(pdev), GFP_KERNEL);
> +	if (!node->device_name)
>  		return -ENOMEM;
>  
> -	node->device_name = device_name;
>  	node->node_name = error_severity[severity];
>  	node->type = DRM_RAS_NODE_TYPE_ERROR_COUNTER;
>  	node->error_counter_range.first = DRM_XE_RAS_ERR_COMP_CORE_COMPUTE;
> @@ -230,16 +227,10 @@ static int assign_node_params(struct xe_device *xe, struct drm_ras_node *node,
>  	return 0;
>  }
>  
> -static void cleanup_node_param(struct drm_ras_node *node)
> -{
> -	kfree(node->device_name);
> -	node->device_name = NULL;
> -}
> -
> -static void cleanup_node(struct drm_device *drm, void *node)
> +/* Use devm to remove nodes on unbind, regardless of open fds. */

This should be explained where devm is actually used.

> +static void xe_drm_ras_unregister_node(void *node)

A good thing about static functions is that we can avoid all the needless
prefixes. unregister_node() sounds good enough to me but whatever you think
is best.

>  {
>  	drm_ras_node_unregister(node);
> -	cleanup_node_param(node);
>  }
>  
>  static int register_nodes(struct xe_device *xe)
> @@ -253,21 +244,19 @@ static int register_nodes(struct xe_device *xe)
>  
>  		ret = assign_node_params(xe, node, i);
>  		if (ret)
> -			goto free_param;
> +			goto null_info;
>  
>  		ret = drm_ras_node_register(node);
>  		if (ret)
> -			goto free_param;
> +			goto null_info;
>  
> -		ret = drmm_add_action_or_reset(&xe->drm, cleanup_node, node);
> +		ret = devm_add_action_or_reset(xe->drm.dev, xe_drm_ras_unregister_node, node);
>  		if (ret)
>  			goto null_info;
>  	}
>  
>  	return 0;
>  
> -free_param:
> -	cleanup_node_param(node);
>  null_info:
>  	ras->info[i] = NULL;
>  	return ret;
> @@ -327,9 +316,7 @@ int xe_drm_ras_register_retired_pages(struct xe_device *xe)

It's a bit unclear to me why xe_drm_ras_register_retired_pages() is a
standalone function and not part of xe_drm_ras_init()? Worth refactoring
at some point if it makes sense.

Raag

>  	if (!node)
>  		return -ENOMEM;
>  
> -	node->device_name = kasprintf(GFP_KERNEL, "%04x:%02x:%02x.%d",
> -				      pci_domain_nr(pdev->bus), pdev->bus->number,
> -				      PCI_SLOT(pdev->devfn), PCI_FUNC(pdev->devfn));
> +	node->device_name = drmm_kstrdup(&xe->drm, pci_name(pdev), GFP_KERNEL);
>  	if (!node->device_name)
>  		return -ENOMEM;
>  
> @@ -343,11 +330,10 @@ int xe_drm_ras_register_retired_pages(struct xe_device *xe)
>  	if (ret) {
>  		drm_err(&xe->drm, "Failed to register DRM RAS retired pages node (%pe)\n",
>  			ERR_PTR(ret));
> -		cleanup_node_param(node);
>  		return ret;
>  	}
>  
> -	return drmm_add_action_or_reset(&xe->drm, cleanup_node, node);
> +	return devm_add_action_or_reset(xe->drm.dev, xe_drm_ras_unregister_node, node);
>  }
>  
>  /**
> -- 
> 2.48.1
> 
