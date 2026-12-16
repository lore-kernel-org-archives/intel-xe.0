Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D127C606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OGNHV/b5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B4ED112A5D;
	Wed, 16 Dec 2026 15:59:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8D3B10E49E;
 Wed, 16 Dec 2026 15:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797436761; x=1828972761;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=N4dxwT9+hOL01mKUrOjLdQXzZlogyYEYY6h/kgG2Wz4=;
 b=OGNHV/b5izqUYwV45r3H0bP5kRSjNBFJ4Ay24Tz/q6jyiAyp39oa0VQ7
 +FdhhUazmAi8FbXosLcc8R7k5ibuJuByhPAnxPpGJ/0Q1qFXqDrlCLFMd
 go8uzJ3bhRJTkypkk8GtiOJCIfedUgvKlSvscxW77FRf3TTGT3cBVKdaS
 kkxE7ZSKLdwAcOlbO5c0WDO59JbWmIqy9h2l6Z1R5Pnn7YEp4d6UawJl+
 0i4owT8ZJjWjyAGxMEzDRhTNhyYVdwfy8VwQr/a10Gk2eDkMPKuzPf0qz
 JqzalMP3i6e1aU6q1fAkc4UEYdIrWGX4TJNog4s6iTqnni89qogkGabwt Q==;
X-CSE-ConnectionGUID: dqFRgSXVSPeazh4b9cBYKA==
X-CSE-MsgGUID: 37diuyMgTTGmkz+5XywMxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6522588"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6522588"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:59:21 -0800
X-CSE-ConnectionGUID: dgmKNwbcSiCrHFS9k9EnpQ==
X-CSE-MsgGUID: VWISlUyQT9CJQX/1OTE0/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19001210"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.111])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:59:18 -0800
Date: Wed, 16 Dec 2026 17:59:14 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 chaitanya.kumar.borah@intel.com, jani.nikula@intel.com
Subject: Re: [PATCH] drm/i915/display: Join MBUS before writing the new DDB
 allocation
Message-ID: <ayK1Usx1BmijycsP@intel.com>
References: <20261216064954.2147507-1-suraj.kandpal@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216064954.2147507-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:19:55PM +0530, Suraj Kandpal wrote:
> Bspec says MBUS joining must be configured first and the DBUF
> reallocated afterwards when going down to a single pipe. On the MMIO
> commit path intel_pre_update_crtc() already writes PLANE_BUF_CFG via
> the plane noarm hooks, and that currently happens before
> intel_dbuf_mbus_pre_ddb_update() sets MBUS_JOIN. So for a split ->
> joined transition with pipe A/B staying active pipe A gets its >2048 block
> allocation written while MBUS_CTL still says split.

PLANE_BUF_CFG isn't self-arming so the current order should be
just fine. Are you seeing some kind of issue with the current
order?

> 
> Do the MBUS join update before the noarm plane programming.
> 
> Bspec: 68868, 68907
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_display.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index 19caae633d29..e25e0d539c68 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -7260,6 +7260,8 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
>  		}
>  	}
>  
> +	intel_dbuf_mbus_pre_ddb_update(state);
> +
>  	/*
>  	 * Whenever the number of active pipes changes, we need to make sure we
>  	 * update the pipes in the right order so that their ddb allocations
> @@ -7278,8 +7280,6 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
>  		intel_pre_update_crtc(state, crtc);
>  	}
>  
> -	intel_dbuf_mbus_pre_ddb_update(state);
> -
>  	while (update_pipes) {
>  		/*
>  		 * Commit in reverse order to make joiner primary
> -- 
> 2.34.1

-- 
Ville Syrjälä
Intel
