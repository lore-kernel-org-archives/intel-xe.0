Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097B9606A333
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 11:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DJcUbQv8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C968F10E16D;
	Tue,  1 Dec 2026 11:12:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83F3810E16D
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 11:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796123564; x=1827659564;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=xI62jUo408ejxaA20DUp/vuiSZ29QL+ZqaI25z3pyYQ=;
 b=DJcUbQv860YBHdT+m5GLrwH0Mlkp5Mm73FXas8sFPT2uwekoA5xU1fKs
 PAhDCsnMs0KKmPS90zeQ7c0Wrz+WvXlefqkfNBJd7BDzFfykDmR0r+XUb
 9IPmnWrXgVru0EyafXJZbuJR2ZpQnU62rF8Bjt49v0QX2DKuWrw5SyV2b
 5s8QM3GbKXx6KQKyyYrbNHzINzXnMbfpomeqTA88dilO9bzDfDk4BO35B
 +3iMWYT4y3M+5lOaglReD/r504SN7VPLJJaqzdpAXF6ZMsxxeVVYSjKP7
 GxybrEhj7VD0OrfwXA39Gv3CbItQ8dXOd6Qk5OaUn9frMNPY+/8N9l2jw A==;
X-CSE-ConnectionGUID: 0BNDONKGR+ymQmX4HhFU1g==
X-CSE-MsgGUID: EjkzIQw/RimCzWL055SthA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4998465"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4998465"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:12:44 -0800
X-CSE-ConnectionGUID: Qdv7cqxQT5G7aIZFZaF5gA==
X-CSE-MsgGUID: kKE265EVSrKWlX/jB6zG+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13190349"
Received: from black.igk.intel.com ([10.91.253.5])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:12:42 -0800
Date: Tue, 1 Dec 2026 12:12:38 +0100
From: Raag Jadav <raag.jadav@intel.com>
To: Badal Nilawar <badal.nilawar@intel.com>
Cc: intel-xe@lists.freedesktop.org, anshuman.gupta@intel.com,
 rodrigo.vivi@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, aravind.iddamsetty@intel.com,
 heikki.krogerus@linux.intel.com, himal.prasad.ghimiray@intel.com
Subject: Re: [PATCH v2 1/5] drm/xe: Request cold-reset recovery on AMC
 thermal trip alert
Message-ID: <aw6rpvPt_wi2g4Mh@black.igk.intel.com>
References: <20261201091109.1343470-7-badal.nilawar@intel.com>
 <20261201091109.1343470-8-badal.nilawar@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201091109.1343470-8-badal.nilawar@intel.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:41:11PM +0530, Badal Nilawar wrote:
> AMC powers down the SoC after reporting a thermal trip. Notify userspace
> through a uevent to attempt cold-reset recovery after the SoC cools down.
> 
> v2: Use DRM style logging (Anshuman)
> 
> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_amc.c | 33 +++++++++++++++++++++------------
>  1 file changed, 21 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
> index 37694e34271a..a673d56ad673 100644
> --- a/drivers/gpu/drm/xe/xe_amc.c
> +++ b/drivers/gpu/drm/xe/xe_amc.c
> @@ -4,7 +4,6 @@
>   */
>  
>  #include <linux/delay.h>
> -#include <linux/dev_printk.h>
>  #include <linux/err.h>
>  #include <linux/i2c.h>
>  #include <linux/pci_ids.h>
> @@ -12,6 +11,8 @@
>  #include <linux/string.h>
>  #include <linux/workqueue.h>
>  
> +#include <drm/drm_print.h>
> +
>  #include "regs/xe_i2c_regs.h"
>  
>  #include "xe_amc.h"
> @@ -115,6 +116,8 @@ static void xe_amc_work(struct work_struct *work)
>  	u8 alert_reason = AMC_ALERT_UNKNOWN;
>  	struct amc_response response;
>  	struct i2c_client *client;
> +	const char *alert_str;
> +	unsigned long recovery = 0;
>  	int ret;
>  
>  	xe_pm_runtime_get(xe);
> @@ -125,7 +128,7 @@ static void xe_amc_work(struct work_struct *work)
>  
>  	ret = i2c_master_send(client, (u8 *)request, sizeof(*request));
>  	if (ret < 0) {
> -		dev_err(&client->dev, "failed to send request (%d)\n", ret);
> +		drm_err(&xe->drm, "failed to send request (%d)\n", ret);

The dev_err() choice was deliberate here, as they are not the same device.

Raag

>  		goto out_reassert_interrupt;
>  	}
>  
> @@ -134,46 +137,52 @@ static void xe_amc_work(struct work_struct *work)
>  
>  	ret = i2c_master_recv(client, (u8 *)&response, sizeof(response));
>  	if (ret < 0) {
> -		dev_err(&client->dev, "failed to read response (%d)\n", ret);
> +		drm_err(&xe->drm, "failed to read response (%d)\n", ret);
>  		goto out_reassert_interrupt;
>  	}
>  
>  	if (!response.header.len) {
> -		dev_err(&client->dev, "empty response from AMC\n");
> +		drm_err(&xe->drm, "empty response from AMC\n");
>  		goto out_reassert_interrupt;
>  	}
>  
>  	if (memcmp(&response.message, &request->message, sizeof(struct amc_message))) {
> -		dev_err(&client->dev, "response does not match the request\n");
> +		drm_err(&xe->drm, "response does not match the request\n");
>  		goto out_reassert_interrupt;
>  	}
>  
>  	if (response.error) {
> -		dev_err(&client->dev, "AMC error 0x%02x\n", response.error);
> +		drm_err(&xe->drm, "AMC error 0x%02x\n", response.error);
>  		goto out_reassert_interrupt;
>  	}
>  
>  	alert_reason = response.value;
> -	dev_dbg(&client->dev, "Alert reason: %d\n", alert_reason);
> +	drm_dbg(&xe->drm, "Alert reason: %d\n", alert_reason);
>  
>  out_reassert_interrupt:
>  	xe_mmio_rmw32(amc->i2c->mmio, I2C_CONFIG_CMD, PCI_COMMAND_INTX_DISABLE, 0);
>  
>  	switch (alert_reason) {
>  	case AMC_ALERT_FW_DOWNLOAD:
> -	case AMC_ALERT_THERMAL_TRIP:
>  	case AMC_ALERT_OOB_REQUEST:
>  	case AMC_ALERT_OOB_RESET:
>  	case AMC_ALERT_CATERR:
> -		dev_warn(amc->i2c->drm_dev, "AMC Alert: %s\n", amc_alert[alert_reason]);
> -		xe_wedge_declare(i2c_client_to_xe_device(client),
> -				 DRM_WEDGE_RECOVERY_REBIND | DRM_WEDGE_RECOVERY_BUS_RESET);
> +		alert_str = amc_alert[alert_reason];
> +		recovery = DRM_WEDGE_RECOVERY_REBIND | DRM_WEDGE_RECOVERY_BUS_RESET;
> +		break;
> +	case AMC_ALERT_THERMAL_TRIP:
> +		alert_str = amc_alert[alert_reason];
> +		recovery = DRM_WEDGE_RECOVERY_COLD_RESET;
>  		break;
>  	default:
> -		dev_warn(amc->i2c->drm_dev, "unknown AMC alert: %d\n", alert_reason);
> +		alert_str = "unknown";
>  		break;
>  	}
>  
> +	drm_warn(&xe->drm, "AMC Alert: %s (%u)\n", alert_str, alert_reason);
> +	if (recovery)
> +		xe_wedge_declare(xe, recovery);
> +
>  	xe_pm_runtime_put(xe);
>  }
>  
> -- 
> 2.56.0
> 
