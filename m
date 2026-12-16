Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83BD606A32C
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 14:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qw3KYlBi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFA0E10E171;
	Wed, 16 Dec 2026 14:16:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72D2810E102;
 Wed, 16 Dec 2026 14:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797430573; x=1828966573;
 h=from:to:subject:in-reply-to:references:date:message-id:
 mime-version; bh=n6v53zUNxMs2x0SHgogeGKw4Ao6IqaJnD9P2ewgz7rY=;
 b=Qw3KYlBiwIh8923WX3zHSmZx0klqpHJPtUQM1KOY78AddWnZhdIVXrSk
 Mii37av9wip6MbPQokccGVIwuZOs/03je0rTP5rUMKocCGW45JCX9FjWh
 VBKt5+7Ws/TZhdIyt1rftMiao0kS6qmGef00uZ84XsvFOXAvx3ZIn7GCD
 pJkij7O/u33tBpjEkCvwYPH7JDAnu8tVZvh5STXrs0DaXhrhzL9toTAL6
 fEaFRCmYlNy+jApdr5Nj5ozVR5EtkSbORO1pAIJAwblPTH/PGFfl72He8
 ETbT3bhlJaXLBHpJtdniHr/GfSDzkvkSXRNEVrzXrmA4YJAZ7O8qjx2vS g==;
X-CSE-ConnectionGUID: ISuCIdBFQYO3jd7IPzzh7g==
X-CSE-MsgGUID: tSJswwJqSqyw9PQQZVTpdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6559502"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6559502"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:16:12 -0800
X-CSE-ConnectionGUID: mI3vra6XR46SrH2ErDg5Wg==
X-CSE-MsgGUID: xItoqN25STSrLMb2K88siA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17602892"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.20])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:16:10 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 02/16] drm/i915/kunit: Export the MSA placement WA
 Data M/N helper for testing
In-Reply-To: <605b3bdd-21d5-488c-8258-083fecbc010c@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-3-chaitanya.kumar.borah@intel.com>
 <d46b0d4d3815c127afc93c03326ebc7cf23fb830@intel.com>
 <605b3bdd-21d5-488c-8258-083fecbc010c@intel.com>
Date: Wed, 16 Dec 2026 16:16:08 +0200
Message-ID: <fc3bb158a635df03178d516324e5fd5e4ae01f9d@intel.com>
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com> wrote:
> On 12/14/2026 10:50 PM, Jani Nikula wrote:
>> On Mon, 14 Dec 2026, Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com> wrote:
>>> The KUnit tests added by a follow-up change need to call
>>> intel_dp_msa_wa_compute_m_n(), which is otherwise used only within
>>> intel_dp.c.
>>>
>>> Export it through a test ops table instead of exporting the helper
>>> directly, as done for the link caps and link training helpers. The
>>> shared display code is built into both i915 and xe, so a single exported
>>> symbol name would collide.
>>>
>>> Name the table intel_dp_msa_wa_test_ops, not intel_dp_test_ops, as the
>>> latter could be mistaken for part of the DP compliance test code in
>>> intel_dp_test.c. The members are generated from a single list, so
>>> exporting more intel_dp.c functions later is a matter of adding to it,
>>> generalizing the name if they are unrelated to the MSA WA.
>> 
>> At this point, I'd straight up reject any and all new code that a) uses
>> #ifdef I915, or b) adds different or duplicate behaviour for i915 and
>> xe.
>> 
>> The goal is to get to the new display module ASAP. Anything like this
>> ends up directly in a TODO list and patch series of stuff to clean
>> up. This is counterproductive.
>> 
>
> I had a bad feeling about it when I was taking "inspiration" from 
> 2eb9982ff179 ("drm/i915/kunit: Export link training and caps funcs for 
> testing").
>
> I will check on my side what we can do to keep it future proof. If you 
> have already thought about how xe and i915 will share kunit tests, do 
> let me know.

xe and i915 will *not* share kunit tests in the way that the commit
referenced above does. Or indeed in *any* way.

xe, i915, and display-module will all have their *own* kunit tests.

See [1] for a draft of what's being done.


BR,
Jani.


[1] https://lore.kernel.org/r/cover.1796814624.git.jani.nikula@intel.com


>
> Regards
>
> Chaitanya
>
>> BR,
>> Jani.
>> 
>>>
>>> No functional changes.
>>>
>>> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
>>> ---
>>>   drivers/gpu/drm/i915/display/intel_dp.c | 31 +++++++++++++++++++++++++
>>>   drivers/gpu/drm/i915/display/intel_dp.h | 26 +++++++++++++++++++++
>>>   2 files changed, 57 insertions(+)
>>>
>>> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
>>> index e9ce38152455..9fb284c7d5d4 100644
>>> --- a/drivers/gpu/drm/i915/display/intel_dp.c
>>> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
>>> @@ -39,6 +39,8 @@
>>>   #include <linux/types.h>
>>>   #include <asm/byteorder.h>
>>>   
>>> +#include <kunit/visibility.h>
>>> +
>>>   #include <drm/display/drm_dp_helper.h>
>>>   #include <drm/display/drm_dp_tunnel.h>
>>>   #include <drm/display/drm_dsc_helper.h>
>>> @@ -8262,3 +8264,32 @@ void intel_dp_link_cleanup(struct intel_dp *intel_dp)
>>>   	intel_dp_link_caps_cleanup(intel_dp->link.caps);
>>>   	intel_dp_link_training_cleanup(intel_dp->link.training);
>>>   }
>>> +
>>> +#if IS_ENABLED(CONFIG_KUNIT)
>>> +
>>> +#define __INIT_MEMBER(__name, __fn) \
>>> +	.__name = __fn,
>>> +
>>> +#define INTEL_DP_MSA_WA_TEST_OPS_INIT \
>>> +	INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__INIT_MEMBER)
>>> +
>>> +#ifdef I915
>>> +
>>> +const struct intel_dp_msa_wa_test_ops i915_display_dp_msa_wa_test_ops = {
>>> +	INTEL_DP_MSA_WA_TEST_OPS_INIT
>>> +};
>>> +EXPORT_SYMBOL_IF_KUNIT(i915_display_dp_msa_wa_test_ops);
>>> +
>>> +#else
>>> +
>>> +const struct intel_dp_msa_wa_test_ops intel_display_dp_msa_wa_test_ops = {
>>> +	INTEL_DP_MSA_WA_TEST_OPS_INIT
>>> +};
>>> +EXPORT_SYMBOL_IF_KUNIT(intel_display_dp_msa_wa_test_ops);
>>> +
>>> +#endif	/* I915 */
>>> +
>>> +#undef INTEL_DP_MSA_WA_TEST_OPS_INIT
>>> +#undef __INIT_MEMBER
>>> +
>>> +#endif	/* CONFIG_KUNIT */
>>> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
>>> index 3265d8424b30..873f717e8eb6 100644
>>> --- a/drivers/gpu/drm/i915/display/intel_dp.h
>>> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
>>> @@ -256,4 +256,30 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
>>>   				int link_rate, int lane_count, int link_bpp_x16,
>>>   				bool dsc, struct intel_link_m_n *m_n);
>>>   
>>> +#if IS_ENABLED(CONFIG_KUNIT)
>>> +
>>> +#define INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__X) \
>>> +	__X(msa_wa_compute_m_n,	intel_dp_msa_wa_compute_m_n)
>>> +
>>> +#define __DECLARE_MEMBER(__name, __fn) \
>>> +	typeof(__fn) *__name;
>>> +
>>> +#define INTEL_DP_MSA_WA_TEST_OPS_DECLARE \
>>> +	INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__DECLARE_MEMBER)
>>> +
>>> +struct intel_dp_msa_wa_test_ops {
>>> +	INTEL_DP_MSA_WA_TEST_OPS_DECLARE
>>> +};
>>> +
>>> +#undef INTEL_DP_MSA_WA_TEST_OPS_DECLARE
>>> +#undef __DECLARE_MEMBER
>>> +
>>> +#ifdef I915
>>> +extern const struct intel_dp_msa_wa_test_ops i915_display_dp_msa_wa_test_ops;
>>> +#else
>>> +extern const struct intel_dp_msa_wa_test_ops intel_display_dp_msa_wa_test_ops;
>>> +#endif	/* I915 */
>>> +
>>> +#endif	/* CONFIG_KUNIT */
>>> +
>>>   #endif /* __INTEL_DP_H__ */
>> 
>

-- 
Jani Nikula, Intel
