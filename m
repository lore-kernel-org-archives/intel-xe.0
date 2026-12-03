Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF015606A69A
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iNCNKbWZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3819112B81;
	Thu,  3 Dec 2026 20:06:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3428D112B83;
 Thu,  3 Dec 2026 20:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328374; x=1827864374;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=i52U37zhcyNcHb+0QFWyVrUw3s5e7pbCmjAqLF5CVjg=;
 b=iNCNKbWZgcRt/cOxHUHO/ThPdsy/WdnkOrYZK/EGbWZ8X2g6FX3as0fb
 4j6PZH8CrO/0iDt+lzmMD7V5IB0cXG4vOjnCcwDtjHs4j2iKn+QUnTDQj
 3fSlz8WxoY4HcccyoXmDa3U8NwrdyLwRCuPj7jF8TsofYs5oyDYyAUHP/
 PqLRhno1vxqbEoia3PvL+b9tNVWx+qLRyROwD20y9X0+/yYwIl7vhQ3wU
 8prbJzvZ7LG8qM/AaYq6QF9aKPCExM2WAVcE0Qodek/EAAgK3VJrTKvvx
 WhTB6zPCwdkD8Hnf+b+4sn5mr32SqoMKsVKq1EL+IjqGHWBk7YBngwKGV A==;
X-CSE-ConnectionGUID: nludPYQrQ7mxaVKi9dnefw==
X-CSE-MsgGUID: aPW2pYCoTq6TffhoyxkhgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5299213"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5299213"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:06:13 -0800
X-CSE-ConnectionGUID: SufSQo1+RlOgJaA3q0M95Q==
X-CSE-MsgGUID: 7Jtv7JyoQJWiPqVxwOoX5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14025567"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:06:12 -0800
Date: Thu, 3 Dec 2026 21:06:05 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 7/9] drm/i915/global_state: Store the display in the
 global object and use it
Message-ID: <e2qii7dddc72igkxo6rhdeesngpi3lfkjwplrsb76rlbfx2ry2@7drjscyzmrch>
References: <20261123225139.23087-1-ville.syrjala@linux.intel.com>
 <20261123225139.23087-8-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261123225139.23087-8-ville.syrjala@linux.intel.com>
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

On Tue, Nov 24, 2026 at 12:51:37AM GMT, Ville Syrjala wrote:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> A few global state related dbuf functions are currently digging
> out the intel_display pointer via the obj_state->state footgun.
> Just store the display pointer in the global object itself
> instead. Much safer.
> 
> The obj_state->state pointer is only valid up to swap_state()
> after which it becomes NULL. Thus any code using it cannot be
> reused between atomic_check() and atomic_commit().
> 
> intel_dbuf_enabled_slices() in particular look like something we
> might even reuse during atomic_commit(). Currently the result is
> getting cached in the dbuf_state itself, but since the function
> is pure we might at some point entertain the idea of simply
> removing the cached value and just always calling the function
> instead.
> 
> Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

> ---
>  drivers/gpu/drm/i915/display/intel_global_state.c | 1 +
>  drivers/gpu/drm/i915/display/intel_global_state.h | 1 +
>  drivers/gpu/drm/i915/display/skl_watermark.c      | 4 ++--
>  3 files changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_global_state.c b/drivers/gpu/drm/i915/display/intel_global_state.c
> index 436fbaa02831..ec9d1c9317f2 100644
> --- a/drivers/gpu/drm/i915/display/intel_global_state.c
> +++ b/drivers/gpu/drm/i915/display/intel_global_state.c
> @@ -119,6 +119,7 @@ void intel_atomic_global_obj_init(struct intel_display *display,
>  
>  	kref_init(&state->ref);
>  
> +	obj->display = display;
>  	obj->state = state;
>  	obj->funcs = funcs;
>  	list_add_tail(&obj->head, &display->global.obj_list);
> diff --git a/drivers/gpu/drm/i915/display/intel_global_state.h b/drivers/gpu/drm/i915/display/intel_global_state.h
> index 9759b9339d9b..33656d74460b 100644
> --- a/drivers/gpu/drm/i915/display/intel_global_state.h
> +++ b/drivers/gpu/drm/i915/display/intel_global_state.h
> @@ -23,6 +23,7 @@ struct intel_global_state_funcs {
>  
>  struct intel_global_obj {
>  	struct list_head head;
> +	struct intel_display *display;
>  	struct intel_global_state *state;
>  	const struct intel_global_state_funcs *funcs;
>  };
> diff --git a/drivers/gpu/drm/i915/display/skl_watermark.c b/drivers/gpu/drm/i915/display/skl_watermark.c
> index a5d933f7475c..b8ed1101261c 100644
> --- a/drivers/gpu/drm/i915/display/skl_watermark.c
> +++ b/drivers/gpu/drm/i915/display/skl_watermark.c
> @@ -494,7 +494,7 @@ static void intel_crtc_dbuf_weights(const struct intel_dbuf_state *dbuf_state,
>  				    unsigned int *weight_end,
>  				    unsigned int *weight_total)
>  {
> -	struct intel_display *display = to_intel_display(dbuf_state->base.state->base.dev);
> +	struct intel_display *display = dbuf_state->base.obj->display;
>  	enum pipe pipe;
>  
>  	*weight_start = 0;
> @@ -2477,7 +2477,7 @@ skl_ddb_add_affected_planes(struct intel_atomic_state *state,
>  
>  static u8 intel_dbuf_enabled_slices(const struct intel_dbuf_state *dbuf_state)
>  {
> -	struct intel_display *display = to_intel_display(dbuf_state->base.state->base.dev);
> +	struct intel_display *display = dbuf_state->base.obj->display;
>  	u8 enabled_slices;
>  	enum pipe pipe;
>  
> -- 
> 2.56.1
> 
