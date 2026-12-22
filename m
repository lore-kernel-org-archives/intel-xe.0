Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAA3606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 00:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OGIwT10O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D86610EA8C;
	Tue, 22 Dec 2026 00:30:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCC5510EA8C;
 Tue, 22 Dec 2026 00:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797899425; x=1829435425;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=d9rKBaXqrvtUsDOnrDTMAhz0pZW0jW6U2jHYctBZzqY=;
 b=OGIwT10OE0AcoXI7iKDqit+aw0Q67FzClFJUmayfpp2dp1GBR0zVOTuy
 nJ6leBWKdkPKgxO7oiZ3zQLgP8RHqUymG3//CQKxS3uYsJbgwo386sQLS
 rZCNW7fMUqs9sGmZPArzXmkCjFgu08mjIkbq7ZLcYuj0tftonWmsg6L6V
 b4BimVoe7U5fyfbOnLz/swihJ/GJqDh7sDeMZuVMFtXif/qVHZCvwVyS5
 wN531K4UwKTf+4Ld67mxWD6RwaTWCW15ZwY8BGDExruLW86d7a4dwLz1n
 IgJ/sgbkzC4EFQXUWBsEmxq3Tx3CCjeAcNVS284ze8z9lxggeE9LRYLEO g==;
X-CSE-ConnectionGUID: rNyLZq8uR+mTiGjicBeoag==
X-CSE-MsgGUID: EIhkcdXmT5O3xh1iMvKtVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6932747"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6932747"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:30:24 -0800
X-CSE-ConnectionGUID: SLo8GGuXQdmeqS+VkXaJJA==
X-CSE-MsgGUID: llG46gnBRJOuVrFYvfbsuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="20608807"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.243])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:30:23 -0800
Date: Tue, 22 Dec 2026 02:30:18 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Mika Kahola <mika.kahola@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jouni.hogander@intel.com
Subject: Re: [PATCH v6 3/5] drm/i915/wm: Add all planes of a selective fetch
 pipe when the ddb changes
Message-ID: <aynEmj8i56sk-4v9@intel.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
 <20261221104915.289330-4-mika.kahola@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221104915.289330-4-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:49:13AM +0000, Mika Kahola wrote:
> Selective fetch is computed from all the planes of the pipe, so they
> are added to the atomic state before the plane check. A pipe that is
> added later by the ddb allocation gets only the planes whose ddb
> changes, and a joined pipe that is added with its peer gets none. The
> SU area is then computed without those planes and they keep their old
> selective fetch area.
> 
> On Lunar Lake, enabling a third pipe next to a joined PSR2 panel added
> the joiner primary to the atomic state without any of its planes.
> 
> Add all the enabled planes of such a pipe as well.
> 
> Fixes: 0d173898b111 ("drm/i915/display: Add enabled pipe planes into state for selective fetch")
> Signed-off-by: Mika Kahola <mika.kahola@intel.com>
> ---
>  drivers/gpu/drm/i915/display/skl_watermark.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/gpu/drm/i915/display/skl_watermark.c b/drivers/gpu/drm/i915/display/skl_watermark.c
> index 3163d565eb9a..08af646e9bbf 100644
> --- a/drivers/gpu/drm/i915/display/skl_watermark.c
> +++ b/drivers/gpu/drm/i915/display/skl_watermark.c
> @@ -2604,6 +2604,13 @@ skl_compute_ddb(struct intel_atomic_state *state)
>  		ret = skl_ddb_add_affected_planes(state, crtc);
>  		if (ret)
>  			return ret;
> +
> +		/* Selective fetch is computed from all the planes of the pipe */
> +		if (new_crtc_state->enable_psr2_sel_fetch) {
> +			ret = intel_plane_add_affected(state, crtc);
> +			if (ret)
> +				return ret;
> +		}

Not the correct place for this. The selective fetch code needs
to do things correctly itself.

>  	}
>  
>  	return 0;
> -- 
> 2.43.0

-- 
Ville Syrjälä
Intel
