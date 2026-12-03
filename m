Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524A9606A68E
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ik5jP+oU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1329E10E78B;
	Thu,  3 Dec 2026 20:06:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 565B5112B8F;
 Thu,  3 Dec 2026 20:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328406; x=1827864406;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=RxJoX2nsMNTqlgZgcSQAVfhnxbCx/Xag5VVuG2NTzEY=;
 b=Ik5jP+oU2Y7/EIiKIEmLC9zFYBRL5tg1uSIl7DbYIiWpzl50222RfZx9
 OCjwI9ltoJuOHbVkc4df53JhJFkeCFdmyTLraoMsKszng/Wnj4zsdEh5t
 4qlBnLJcqqEVyxeWigf5WfEbbihFCR9g1q1cbOpfO+OUes3Wjj1AWzuID
 LzEGNmUZG8z2D3mEG5nR8QIsGQkIo6on3LrwuBMZlXyUeZTBfomgDONo5
 Yk/hTXXf5mUoz2aWh8LJlO2Ss1t8SpyVovjMDkvkucOwwf/qTA74Q31nF
 7h9D1PbD6CceM3WUigktYgFymlQE7Ahy2DmhE/jjJ8AuOz38iN/+hhfpZ Q==;
X-CSE-ConnectionGUID: ra8x8EDgSrGRdKQH8bmedw==
X-CSE-MsgGUID: pmon/55pSdm3iVYqGe9epw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5299271"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5299271"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:06:39 -0800
X-CSE-ConnectionGUID: 2yPxIBGIRnuYFUXNAYW8CQ==
X-CSE-MsgGUID: zSnHMsFaTZGf6gppz370jA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14026585"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:06:38 -0800
Date: Thu, 3 Dec 2026 21:06:31 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 8/9] drm/i915/global_state: Remove the obj_state->state
 footgun
Message-ID: <bgoda47bbbmnnhsujllqvndufwnxac4uxcgxjudle46ikbhe3g@qu7otklvgacs>
References: <20261123225139.23087-1-ville.syrjala@linux.intel.com>
 <20261123225139.23087-9-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261123225139.23087-9-ville.syrjala@linux.intel.com>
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

On Tue, Nov 24, 2026 at 12:51:38AM GMT, Ville Syrjala wrote:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> Completely remove the dangerous obj_state->state pointer.
> This pointer is only valid up swap_state() after which
> it becomes NULL. Any code that uses this pointer can
> therefore not be used during the actual atomic commit
> phase without oopsing, or by adding completely broken
> NULL checks.
> 
> Let's remove the temptation entirely by removing the
> pointer. Now if anyone needs the overall atomic state
> in any global state related code they will have to pass
> it in explicitly, thus guaranteeing its existence.
> 
> Ideally we'd give all the core kms object types the same
> treatment, but that requires a full audit of the entire
> drm subsystem and drivers, which I've not done.
> 
> Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

> ---
>  drivers/gpu/drm/i915/display/intel_global_state.c | 4 ----
>  drivers/gpu/drm/i915/display/intel_global_state.h | 1 -
>  2 files changed, 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_global_state.c b/drivers/gpu/drm/i915/display/intel_global_state.c
> index ec9d1c9317f2..c4aea021fb82 100644
> --- a/drivers/gpu/drm/i915/display/intel_global_state.c
> +++ b/drivers/gpu/drm/i915/display/intel_global_state.c
> @@ -214,7 +214,6 @@ intel_atomic_get_global_obj_state(struct intel_atomic_state *state,
>  		intel_atomic_global_state_get(obj->state);
>  	state->global_objs[index].new_state = obj_state;
>  	state->global_objs[index].ptr = obj;
> -	obj_state->state = state;
>  
>  	state->num_global_objs = num_objs;
>  
> @@ -270,9 +269,6 @@ void intel_atomic_swap_global_state(struct intel_atomic_state *state)
>  
>  		assert_global_state_write_locked(display);
>  
> -		old_obj_state->state = state;
> -		new_obj_state->state = NULL;
> -
>  		state->global_objs[i].state = old_obj_state;
>  
>  		intel_atomic_global_state_put(obj->state);
> diff --git a/drivers/gpu/drm/i915/display/intel_global_state.h b/drivers/gpu/drm/i915/display/intel_global_state.h
> index 33656d74460b..8aef5c2ee4f2 100644
> --- a/drivers/gpu/drm/i915/display/intel_global_state.h
> +++ b/drivers/gpu/drm/i915/display/intel_global_state.h
> @@ -30,7 +30,6 @@ struct intel_global_obj {
>  
>  struct intel_global_state {
>  	struct intel_global_obj *obj;
> -	struct intel_atomic_state *state;
>  	struct intel_global_commit *commit;
>  	struct kref ref;
>  	bool changed, serialized;
> -- 
> 2.56.1
> 
