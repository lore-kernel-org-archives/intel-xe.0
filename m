Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EAA606A339
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 13:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aBuzZ6Sz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD0CB10E81B;
	Wed,  9 Dec 2026 13:24:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BAB610E81B;
 Wed,  9 Dec 2026 13:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796822664; x=1828358664;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=6U4EQUTrKlF3azLFdGqW0G7f53ggpN4DSYmVNfoM5DQ=;
 b=aBuzZ6SzqTFBr7lkTJuXG0+ye7kSfEAaTpQ+veBUbnXXg4DHhVNXl5mj
 YinDUOJ8KwCwxWbcu8gZ8nCNl4x5lQn0Wt6a2xJK93iiHUuWG0BGYX9Kq
 o7r7zh8z8vLisbdtXqhCTKREwEGFcoM/cHtGfnG5hvZB5RJBGuvnevz5f
 L+iSRIQLbCZWAS3XnN1U2UQHRxIZ8KhO4Gd/ZPggLGDxmuSt0R4I8faaW
 lXeYDv3uj5FqysRuNpgdGjZxU2JH+B/EW1DCMH8P55Aexo2zVvVzRu4nr
 AAJCQ705Y32xfdLhKSH9Uz06Ca88fZNjnFJv6O7NrOI86qPY01UP/FsY+ Q==;
X-CSE-ConnectionGUID: p8bE7l1wQcWrCT+J/MFO7w==
X-CSE-MsgGUID: 2kQDi0LCQm+uWwFnzHVanQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5773698"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5773698"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:24:16 -0800
X-CSE-ConnectionGUID: 02WceJUKQdq5C1RPLI6myA==
X-CSE-MsgGUID: L0MiOMHgSCS4kmLC0i/wdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17219747"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:24:14 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Mika Kahola <mika.kahola@intel.com>, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org
Cc: Mika Kahola <mika.kahola@intel.com>
Subject: Re: [PATCH] drm/i915/dsi: Allow 5 ms for link readiness
In-Reply-To: <20261209120341.2026634-1-mika.kahola@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261209120341.2026634-1-mika.kahola@intel.com>
Date: Wed, 09 Dec 2026 15:24:11 +0200
Message-ID: <834013101d0439639457d14d23167da584bf4e2d@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026, Mika Kahola <mika.kahola@intel.com> wrote:
> Some DSI panels take longer than 2.5 ms to assert LINK_READY.
> Increase the wait timeout to 5 ms to accommodate them.
>
> Signed-off-by: Mika Kahola <mika.kahola@intel.com>

Should this have Fixes or Cc: stable?

> ---
>  drivers/gpu/drm/i915/display/icl_dsi.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/icl_dsi.c b/drivers/gpu/drm/i915/display/icl_dsi.c
> index ea0cdb7822f39..921939ffa7ea8 100644
> --- a/drivers/gpu/drm/i915/display/icl_dsi.c
> +++ b/drivers/gpu/drm/i915/display/icl_dsi.c
> @@ -864,7 +864,7 @@ gen11_dsi_configure_transcoder(struct intel_encoder *encoder,
>  
>  		ret = intel_de_wait_for_set_us(display,
>  					       DSI_TRANS_FUNC_CONF(dsi_trans),
> -					       LINK_READY, 2500);
> +					       LINK_READY, 5000);
>  		if (ret)
>  			drm_err(display->drm, "DSI link not ready\n");
>  	}

-- 
Jani Nikula, Intel
