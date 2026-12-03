Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7451606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hXb9ieR9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C57810E78B;
	Thu,  3 Dec 2026 20:07:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E51B410EB5C;
 Thu,  3 Dec 2026 20:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328450; x=1827864450;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=s4o6KWKriDWZqGfwssAX2fa7oW3+t4946KwHZvrUhFM=;
 b=hXb9ieR98qkgmO0Gi4nvtsQ8FNQ0BEQLtgjXfYJU4WNJqUfzamEoWpT3
 0jA6qFmueYN6HrBHXAOk0CHMb3SoMMBdJAk5V/Y/+WWWvxK921NOJ/sxH
 EJf6Mf/QLSDFnFvKrpxJ8c5A94ePqbr4WpyG9QozNZp4wtM9v7I8AeQs6
 m9Ppihi6X037yhA+wCodiGNCTOvhO4Ow3v4S2PcF9E1D3P9A5rQVmEblM
 fbDDc8FptCM6ZPDM+rh7PtvrwjksHBj4Cwa64tBudPOs7KHEX0ws16bMe
 o0SoHYjRVgvhwYcV2f1/6ymX8HM9URGH0p3E2ySZdhyb3cqx3PibYevOh g==;
X-CSE-ConnectionGUID: VUFQ+eIQT6SGamkkvy3oxw==
X-CSE-MsgGUID: CThqUJ2rTmWAD1ikBznXBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5274741"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5274741"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:07:11 -0800
X-CSE-ConnectionGUID: pPcNlGc8T3OrhPSe9iUw9g==
X-CSE-MsgGUID: In8LKlBHRmiAKD8bYjLRYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13937978"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:07:10 -0800
Date: Thu, 3 Dec 2026 21:07:03 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 9/9] drm/i915/sdvo: Add a FIXME about the
 connector_state->state footgun
Message-ID: <c6tgismmruzjs7ylp4irr4o2jjyi5xnvobcas44xc3wrajcxxz@cygdcl6qvgi7>
References: <20261123225139.23087-1-ville.syrjala@linux.intel.com>
 <20261123225139.23087-10-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261123225139.23087-10-ville.syrjala@linux.intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 12:51:39AM GMT, Ville Syrjala wrote:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> The SDVO code still uses the perilous connector_state->state
> pointer in its .atomic_set_property() implementation.  In this
> we have no choice as the atomic core code doesn't pass in the
> full atomic state explicitly. That needs to be remedied, but
> in the meantime drop a FIXME into our code so that we'll remember
> to clean this up once the core atomic code has been changed.
> 
> The connector_state->state pointer is only valid up to
> swap_state() after which it becomes NULL. In this case we
> do know that it's valid, but it's still better to stop using
> it so as to not have any bad examples in the code that might
> get blindly copied around. The eventual goal should be to
> completely eliminate the danger by removing the
> foo_state->state pointers from all kms object states.
> 
> Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

> ---
>  drivers/gpu/drm/i915/display/intel_sdvo.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_sdvo.c b/drivers/gpu/drm/i915/display/intel_sdvo.c
> index 7b97f531acbf..eded145608ce 100644
> --- a/drivers/gpu/drm/i915/display/intel_sdvo.c
> +++ b/drivers/gpu/drm/i915/display/intel_sdvo.c
> @@ -2447,6 +2447,10 @@ intel_sdvo_connector_atomic_set_property(struct drm_connector *connector,
>  		state->tv.legacy_mode = intel_sdvo_connector->tv_format_supported[val];
>  
>  		if (state->crtc) {
> +			/*
> +			 * FIXME pass in the full atomic state to .atomic_set_property()
> +			 * and stop using the state->state pointer to get at it.
> +			 */
>  			struct drm_crtc_state *crtc_state =
>  				drm_atomic_get_new_crtc_state(state->state, state->crtc);
>  
> -- 
> 2.56.1
> 
