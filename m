Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C9A606A334
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 17:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iFVjiMWs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 500A01124F6;
	Wed,  9 Dec 2026 17:19:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 358041124C3;
 Wed,  9 Dec 2026 17:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796836283; x=1828372283;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=BJj17G2QQkFGbpCSv05stBtU/k5qfPgosE6woSFFREM=;
 b=iFVjiMWsotD8xNks9RGd3+7/t/5g5dLtdkdAPqhbbZtYVKKKICyHaiHU
 32kHeqQP5qqTkUVxdks4Eb3e9zgxnCjTZ8hC7U1KzEOBujsEjvg5Dp0sU
 N+V4NcwTqD6k+BeTSdefhhaDmJVyFcnTVlu664NYyaTvL8zGteNBybxTj
 nH7KRM+AJLGzLKPosB8u01cBIJoH7kRebT+Vq3nLokuZy6bJcX/uQ1A7S
 EicgAxqzD3DgRrhGqoDSJZ+VengslUHMwZeXGCHE5IZuafhGiJJM1h+AX
 fqNZRKnH3zp6kNknKcv1I0qMJ8ajnO/L2MdhE+woMdEwnj/OnKDoo2ODM A==;
X-CSE-ConnectionGUID: LFzhnb66Qc+RFsSro7Ag5w==
X-CSE-MsgGUID: pO2aya4ESP65wVcAwjwwJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5734517"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5734517"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:11:23 -0800
X-CSE-ConnectionGUID: rbK0/cVDSVWtZl5szaqENg==
X-CSE-MsgGUID: ofklQUn4RE+eRfRdHu8jrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6824267"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.140])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:11:22 -0800
Date: Wed, 9 Dec 2026 19:11:17 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Mika Kahola <mika.kahola@intel.com>
Cc: intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
Subject: Re: [PATCH] drm/i915/dsi: Allow 5 ms for link readiness
Message-ID: <axmLtaX1rNUGOESr@intel.com>
References: <20261209120341.2026634-1-mika.kahola@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209120341.2026634-1-mika.kahola@intel.com>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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

On Wed, Dec 09, 2026 at 12:03:41PM +0000, Mika Kahola wrote:
> Some DSI panels take longer than 2.5 ms to assert LINK_READY.
> Increase the wait timeout to 5 ms to accommodate them.
> 
> Signed-off-by: Mika Kahola <mika.kahola@intel.com>

We have a bug about this
https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17750

I wanted to double check there that the escape clock has the correct
frequency so that the bspec defined 2*<something>+500 number should
be sufficient. The slight complication there is that IIRC this is
an ADL and so needs to deal with the physical vs. virtual escape
clock complications.

The other fact to consider is that Windows also seems to use 5ms.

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
> -- 
> 2.43.0

-- 
Ville Syrjälä
Intel
