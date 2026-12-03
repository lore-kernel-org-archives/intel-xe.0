Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CBCD606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nEe3FlXT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22FA810EB68;
	Thu,  3 Dec 2026 20:02:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB49B112B74;
 Thu,  3 Dec 2026 20:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328130; x=1827864130;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=c8o96mlp4lL20a+qT27YPvtbrvhyxh0o+r7Tb+9cTVs=;
 b=nEe3FlXTnCih8S62mQbG/LsaSfP3FvT1YK7iwADpJYjGV5nOK+CmrewA
 fMzxluTEq1c+5OPBIA+m1tm5aF43VcAfJ2mi/5xOzNdce6VuKRne6hwQI
 CtNLLItM1kmPKu8UznJhSU2a8EpExI2d1JbALfFKLtTsSAVbiRkDEEBBM
 cjnD+34AYlSKNOO+lSj5/CVS5Y+JFbG3fkEdtazP57ZhgRRsEzdnX7e0G
 Ive16t7yhdfvO8r6w6MtiRtzfsJLj34Rwup+LMRZtkxWldpa6hQvxwFUq
 kEAgaLNT57Ov4lKo3CA0P7UjPOUEBzkhkGbTWn5SdSihpv27lFMUYgt8i Q==;
X-CSE-ConnectionGUID: 0FgyUtlHTJag3KrG/oMwfg==
X-CSE-MsgGUID: +0ggRVnPQxii8mnetj12/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5273856"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5273856"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:00:10 -0800
X-CSE-ConnectionGUID: pLNBuQYdSQGVgpQIvuRwQw==
X-CSE-MsgGUID: p7ab5lXpTECS2gWe+mT4cA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13936096"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:00:08 -0800
Date: Thu, 3 Dec 2026 21:00:00 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 1/9] drm/i915/ddi: Pass the atomic state to
 intel_ddi_port_sync_transcoders()
Message-ID: <oifydcrs7djx374k2xq2n52db5urejawwsfwmasnfcw43ony7a@ztfjypqdkysa>
References: <20261123225139.23087-1-ville.syrjala@linux.intel.com>
 <20261123225139.23087-2-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261123225139.23087-2-ville.syrjala@linux.intel.com>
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

On Tue, Nov 24, 2026 at 12:51:31AM GMT, Ville Syrjala wrote:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> Stop looking at the crtc_state->uapi.state footgun and just
> have the full atomic state passed into
> intel_ddi_port_sync_transcoders(). In this case it's trivial
> since the caller already has it passed in.
> 
> The crtc_state->uapi.state pointer is only valid up to
> swap_state() after which it becomes NULL. Thus any code
> using it cannot be reused between atomic_check() and
> atomic_commit(). It's best if people just forget that
> the pointer even exists. Then they are forced to pass in
> the atomic state explicitly, thus guaranteeing its existence.
> 
> Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

> ---
>  drivers/gpu/drm/i915/display/intel_ddi.c | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index e21c237b39f4..504265fd2671 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -4612,14 +4612,13 @@ static bool crtcs_port_sync_compatible(const struct intel_crtc_state *crtc_state
>  }
>  
>  static u16
> -intel_ddi_port_sync_transcoders(const struct intel_crtc_state *ref_crtc_state,
> +intel_ddi_port_sync_transcoders(struct intel_atomic_state *state,
> +				const struct intel_crtc_state *ref_crtc_state,
>  				int tile_group_id)
>  {
>  	struct intel_display *display = to_intel_display(ref_crtc_state);
>  	struct drm_connector *connector;
>  	const struct drm_connector_state *conn_state;
> -	struct intel_atomic_state *state =
> -		to_intel_atomic_state(ref_crtc_state->uapi.state);
>  	u16 transcoders = 0;
>  	int i;
>  
> @@ -4678,7 +4677,7 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
>  		    crtc_state->uapi.crtc->base.id, crtc_state->uapi.crtc->name);
>  
>  	if (connector->has_tile)
> -		port_sync_transcoders = intel_ddi_port_sync_transcoders(crtc_state,
> +		port_sync_transcoders = intel_ddi_port_sync_transcoders(state, crtc_state,
>  									connector->tile_group->id);
>  
>  	/*
> -- 
> 2.56.1
> 
