Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10E4606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 17:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lankhorst.se header.i=@lankhorst.se header.a=rsa-sha256 header.s=default header.b=exH6ndgL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1A0110E117;
	Tue, 29 Dec 2026 17:12:31 +0000 (UTC)
Received: from lankhorst.se (unknown [141.105.120.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69D5610E117;
 Tue, 29 Dec 2026 17:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lankhorst.se;
 s=default; t=1798564343;
 bh=tiCTXJJ7YJQPwhOti865zVxt6cXs0OwveoQlorHrCYs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=exH6ndgL0ZlGOFn9Z3KEDaiMqYwgM5prxm725fSlc1yBFKaZ3qHexfC/xqOokEaJn
 L/j83SklgSwuEBTpQfEaZv37sX1B5vJW0rQ8ovzmu34s9Acs+DBrbHnSe3PYfS+Ujw
 a1BhucC0sHs1tdNdxR5U8VvFNWfAOMEQCVJGYnyGXt4s2q1ZW45zoConnr0HPzTAp1
 lDvLdq1ifj1qM7nA/6eQa5lXc4YK8tKw2lAJqRpnC4cxYalbF9+e2Fvu2dk4evN+46
 pyIj+vAJsAkMeAP7tY4QSrR2AA3RVVrxgRdHcIZR9eCAgJQ5rAYdabRQDUcGciFNJc
 hYI6R/dh+9TMg==
Message-ID: <fd2b0ec0-12cb-4387-8e83-a255e4357af1@lankhorst.se>
Date: Tue, 29 Dec 2026 18:12:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] drm/xe/display: Don't bind the initial FB over the
 firmware's GGTT range
To: Suraj Kandpal <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, chaitanya.kumar.borah@intel.com,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
References: <20261224035412.3035032-1-suraj.kandpal@intel.com>
 <20261224035412.3035032-5-suraj.kandpal@intel.com>
Content-Language: en-US
From: Maarten Lankhorst <dev@lankhorst.se>
In-Reply-To: <20261224035412.3035032-5-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://patchwork.freedesktop.org/series/170430/

On 12/24/26 04:54, Suraj Kandpal wrote:
> Now that the initial FB isn't assumed to be mapped 1:1 anymore, its new
> GGTT binding can end up overlapping the range the plane still scans out
> from, and overwrite live PTEs before the plane gets moved.
> 
> Keep the binding clear of that range instead, and low in the GGTT if it
> fits below it, like i915 does. The plane then gets moved to the new
> binding as before.
> 
> Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
> Cc: Maarten Lankhorst <dev@lankhorst.se>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
> v1 -> v2:
> - Bind the FB below or above the firmware's range instead of at it, so
>   a high firmware FB ends up low in the GGTT, and freeing the BO on an
>   error can't clear the PTEs the plane still uses (Sashiko)
> - Correct what the commit message says about i915 (Sashiko)
> - Rename from "drm/xe/display: Bind the initial FB at the firmware's
>   GGTT address"
> 
>  drivers/gpu/drm/xe/display/xe_initial_plane.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/display/xe_initial_plane.c b/drivers/gpu/drm/xe/display/xe_initial_plane.c
> index 64993c7c0248..8b2d7406b840 100644
> --- a/drivers/gpu/drm/xe/display/xe_initial_plane.c
> +++ b/drivers/gpu/drm/xe/display/xe_initial_plane.c
> @@ -121,8 +121,9 @@ initial_plane_bo(struct xe_device *xe,
>  			    dma_addr, &phys_base);
>  	}
>  
> -	bo = xe_bo_create_pin_map_at_novm(xe, tile0, size, phys_base,
> -					  ttm_bo_type_kernel, flags, 0, false);
> +	bo = xe_bo_create_pin_map_at_novm_avoid_ggtt(xe, tile0, size, phys_base,
> +						     base, ttm_bo_type_kernel,
> +						     flags, 0, false);
>  	if (IS_ERR(bo)) {
>  		drm_dbg_kms(&xe->drm,
>  			    "Failed to create bo phys_base=%pa size %u with flags %x: %li\n",
> @@ -130,6 +131,9 @@ initial_plane_bo(struct xe_device *xe,
>  		return NULL;
>  	}
>  
> +	drm_dbg_kms(&xe->drm, "Initial plane bound at GGTT 0x%x (firmware 0x%x)\n",
> +		    xe_bo_ggtt_addr(bo), base);
> +
>  	return bo;
>  }
>  

