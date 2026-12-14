Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAE9606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 17:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gW4OjrdO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A350210F85B;
	Mon, 14 Dec 2026 17:20:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C786E10F862;
 Mon, 14 Dec 2026 17:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797268825; x=1828804825;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=MFCoxPYLzWrVXiFx6IYpNSi1XdXAS49KzPAIwGoPfVU=;
 b=gW4OjrdOj/LQLKhH55YoX4cbelNxCZtEDUXBY3sgGmJhihE6XYiP9Xo5
 1e8gvq+DE7JB67+w0kSHkS8KtVAVq21X15L9Yvx8ByADQ/DynUXHZEHZU
 nz5OAKDniSFC3g6cUP+36FoJ//WB2befFOZld+5DEyKaAln+l98Ji84uu
 duk2ot54IkCfsRp4ljf2klhTHm2KNtBIMRK8d/3jB3VUwI7FkzD9e8LS4
 8TeQw9PzgRRiYEJNkHb3tyFOLxoj9MAn+FFvieSNORPTytgOAfT8FsLCw
 GXcmR2WjzfITr6je/yWGBr3LJDbqVwy+EF5XUjFOg48rTFuduNqOcEaOg g==;
X-CSE-ConnectionGUID: a1NZd6b2TU6zG5qm2OId2A==
X-CSE-MsgGUID: KpQY2/LTQaKYxiEqAGHefQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6376758"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6376758"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:20:13 -0800
X-CSE-ConnectionGUID: kNHWG+1SSteg6xLDg89I4w==
X-CSE-MsgGUID: 6B0da5BXSm6SqpEYPMERQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16511293"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:20:10 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: Re: [PATCH v2 02/16] drm/i915/kunit: Export the MSA placement WA
 Data M/N helper for testing
In-Reply-To: <20261214093829.2227331-3-chaitanya.kumar.borah@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-3-chaitanya.kumar.borah@intel.com>
Date: Mon, 14 Dec 2026 19:20:07 +0200
Message-ID: <d46b0d4d3815c127afc93c03326ebc7cf23fb830@intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com> wrote:
> The KUnit tests added by a follow-up change need to call
> intel_dp_msa_wa_compute_m_n(), which is otherwise used only within
> intel_dp.c.
>
> Export it through a test ops table instead of exporting the helper
> directly, as done for the link caps and link training helpers. The
> shared display code is built into both i915 and xe, so a single exported
> symbol name would collide.
>
> Name the table intel_dp_msa_wa_test_ops, not intel_dp_test_ops, as the
> latter could be mistaken for part of the DP compliance test code in
> intel_dp_test.c. The members are generated from a single list, so
> exporting more intel_dp.c functions later is a matter of adding to it,
> generalizing the name if they are unrelated to the MSA WA.

At this point, I'd straight up reject any and all new code that a) uses
#ifdef I915, or b) adds different or duplicate behaviour for i915 and
xe.

The goal is to get to the new display module ASAP. Anything like this
ends up directly in a TODO list and patch series of stuff to clean
up. This is counterproductive.

BR,
Jani.

>
> No functional changes.
>
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_dp.c | 31 +++++++++++++++++++++++++
>  drivers/gpu/drm/i915/display/intel_dp.h | 26 +++++++++++++++++++++
>  2 files changed, 57 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index e9ce38152455..9fb284c7d5d4 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -39,6 +39,8 @@
>  #include <linux/types.h>
>  #include <asm/byteorder.h>
>  
> +#include <kunit/visibility.h>
> +
>  #include <drm/display/drm_dp_helper.h>
>  #include <drm/display/drm_dp_tunnel.h>
>  #include <drm/display/drm_dsc_helper.h>
> @@ -8262,3 +8264,32 @@ void intel_dp_link_cleanup(struct intel_dp *intel_dp)
>  	intel_dp_link_caps_cleanup(intel_dp->link.caps);
>  	intel_dp_link_training_cleanup(intel_dp->link.training);
>  }
> +
> +#if IS_ENABLED(CONFIG_KUNIT)
> +
> +#define __INIT_MEMBER(__name, __fn) \
> +	.__name = __fn,
> +
> +#define INTEL_DP_MSA_WA_TEST_OPS_INIT \
> +	INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__INIT_MEMBER)
> +
> +#ifdef I915
> +
> +const struct intel_dp_msa_wa_test_ops i915_display_dp_msa_wa_test_ops = {
> +	INTEL_DP_MSA_WA_TEST_OPS_INIT
> +};
> +EXPORT_SYMBOL_IF_KUNIT(i915_display_dp_msa_wa_test_ops);
> +
> +#else
> +
> +const struct intel_dp_msa_wa_test_ops intel_display_dp_msa_wa_test_ops = {
> +	INTEL_DP_MSA_WA_TEST_OPS_INIT
> +};
> +EXPORT_SYMBOL_IF_KUNIT(intel_display_dp_msa_wa_test_ops);
> +
> +#endif	/* I915 */
> +
> +#undef INTEL_DP_MSA_WA_TEST_OPS_INIT
> +#undef __INIT_MEMBER
> +
> +#endif	/* CONFIG_KUNIT */
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
> index 3265d8424b30..873f717e8eb6 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
> @@ -256,4 +256,30 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
>  				int link_rate, int lane_count, int link_bpp_x16,
>  				bool dsc, struct intel_link_m_n *m_n);
>  
> +#if IS_ENABLED(CONFIG_KUNIT)
> +
> +#define INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__X) \
> +	__X(msa_wa_compute_m_n,	intel_dp_msa_wa_compute_m_n)
> +
> +#define __DECLARE_MEMBER(__name, __fn) \
> +	typeof(__fn) *__name;
> +
> +#define INTEL_DP_MSA_WA_TEST_OPS_DECLARE \
> +	INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__DECLARE_MEMBER)
> +
> +struct intel_dp_msa_wa_test_ops {
> +	INTEL_DP_MSA_WA_TEST_OPS_DECLARE
> +};
> +
> +#undef INTEL_DP_MSA_WA_TEST_OPS_DECLARE
> +#undef __DECLARE_MEMBER
> +
> +#ifdef I915
> +extern const struct intel_dp_msa_wa_test_ops i915_display_dp_msa_wa_test_ops;
> +#else
> +extern const struct intel_dp_msa_wa_test_ops intel_display_dp_msa_wa_test_ops;
> +#endif	/* I915 */
> +
> +#endif	/* CONFIG_KUNIT */
> +
>  #endif /* __INTEL_DP_H__ */

-- 
Jani Nikula, Intel
