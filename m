Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79F4606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 06:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CNdT6gdO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D88410EB50;
	Mon, 21 Dec 2026 06:51:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 063C110EB50
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 06:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797835876; x=1829371876;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=RHOo/IUMoOh571ZCdMjDh+HyVF8BhvVcSsZaNF59CCw=;
 b=CNdT6gdOCqVyFGVpBjukX7UgoFU4mRSnZ87g1hIp2xF+aeGadYc5Pjjj
 ske4Gz4vmg23DiW87M6kAZ12cHkvGdxebCe0ADVwu5Sd8zakxl+0h9dmx
 uiOkPcgF0rO+co6dS2tJTJXRtNXb3QqmdJ2IYh7hyPKWtJVyoYWnwedsy
 Ypt3i+HSF1o89zSXB8CvGH0vkeM6vCt6mQdXcWWi3lO+QQrKgpGRR90PQ
 /eYDC9Ir0DROhrMCr/U8cxpvZguL3mdoCwd+Hm8UXcK5c+76cL+nQzvVQ
 tIAjck3GHwapQ4dN0BY9eZiy6lzAqiZ9Ay3T3zt6jSe6+o1Q6DMw4nbGM w==;
X-CSE-ConnectionGUID: 5L0JkuLrRqCY+Y7bTvCavQ==
X-CSE-MsgGUID: otnHFQjWStGKHxED/cd0Bg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6875991"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6875991"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 22:51:04 -0800
X-CSE-ConnectionGUID: o1xGqdpwQP+oxgvAXVOIzA==
X-CSE-MsgGUID: kejjtChuR3CyB1baqWVS/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18855709"
Received: from aiddamse-mobl3.gar.corp.intel.com (HELO [10.247.151.202])
 ([10.247.151.202])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 22:51:01 -0800
Message-ID: <aa6b7096-0da8-45ed-9e7e-c3a458a05bf3@linux.intel.com>
Date: Mon, 21 Dec 2026 12:20:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe/vram: Use drm_info for VRAM information
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com,
 badal.nilawar@intel.com, riana.tauro@intel.com, karthik.poosa@intel.com,
 sk.anirban@intel.com
References: <20261221061412.2622343-2-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
In-Reply-To: <20261221061412.2622343-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 21-12-2026 11:44, Mallesh Koujalagi wrote:
> VRAM size and range messages describe the device configuration,
> not errors. Use drm_info() to avoid reporting them with a SIGID.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Badal Nilawar <badal.nilawar@intel.com>
> Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_vram.c | 22 ++++++++++++----------
>  1 file changed, 12 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
> index 946970236208..dfaec2d15a50 100644
> --- a/drivers/gpu/drm/xe/xe_vram.c
> +++ b/drivers/gpu/drm/xe/xe_vram.c
> @@ -229,15 +229,17 @@ struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
>  
>  static void print_vram_region_info(struct xe_device *xe, struct xe_vram_region *vram)
>  {
> +	struct drm_device *drm = &xe->drm;
> +
>  	if (vram->io_size < vram->usable_size)
> -		xe_log_info(xe, VRAM, "Small BAR device\n");
> -
> -	xe_log_info(xe, VRAM,
> -		    "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
> -		    vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
> -	xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
> -		    vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
> -		    &vram->io_start, vram->io_start + (u64)vram->io_size);
> +		drm_info(drm, "Small BAR device\n");
> +
> +	drm_info(drm,
> +		 "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
> +		 vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
> +	drm_info(drm, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
> +		 vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
> +		 &vram->io_start, vram->io_start + (u64)vram->io_size);
>  }
>  
>  static int vram_region_init(struct xe_device *xe, struct xe_vram_region *vram,
> @@ -324,8 +326,8 @@ int xe_vram_probe(struct xe_device *xe)
>  	err = determine_lmem_bar_size(xe, &lmem_bar);
>  	if (err)
>  		return err;
> -	xe_log_info(xe, VRAM, "VISIBLE VRAM: start %pa, size %#llx\n",
> -		    &lmem_bar.io_start, (u64)lmem_bar.io_size);
> +	drm_info(&xe->drm, "VISIBLE VRAM: start %pa, size %#llx\n",
> +		 &lmem_bar.io_start, (u64)lmem_bar.io_size);
>  

Reviewed-by: Aravind Iddamsetty  <aravind.iddamsetty@linux.intel.com>

Thanks,
Aravind.
>  	remain_io_size = lmem_bar.io_size;
>  
