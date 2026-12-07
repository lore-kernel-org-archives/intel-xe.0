Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAF2606A689
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l7tDI+mB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6920110EE6A;
	Mon,  7 Dec 2026 14:19:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EAFA10EE55;
 Mon,  7 Dec 2026 14:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796653183; x=1828189183;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=fhDcjXsdLkl4NCYJ20ol0KPVEaVCCkVBHzYs8FZ97Rc=;
 b=l7tDI+mBPA4ytMqlzyOfVeqr8uges5DdEZ5FHEc0SV8L1TKvl4VanP0o
 nsYYDEftBTBrKMnKuvjCMik31LVKT8PGGxLpMQ9qmG94D9J2GsOxeJBM2
 3xLA3rVzPfmHrL8ptGrI27iwvfDrEyMv8S2bxKSa0hVrInKN5wAKqm/tu
 CkNeUbOiooOXy/3/TdiIuooB6uW2QLwOdi18qoqIEvE7qsgQCDcaA9k+2
 eIXeTuT+HEZOI3xhDWKx6NqcYtBjHul3eo6vj8YWEqzXJklVqqxD4DaWf
 htz3+FJ51UlAvUwPexLzMfQeslUfatlSUuqYwxQoMEiFNp/ujLj+zD+Wz w==;
X-CSE-ConnectionGUID: 25ZoMPAWTB+5hDt29AEBZQ==
X-CSE-MsgGUID: c8iVpNuBT9Wg/wyUv2LKrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5488806"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5488806"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:19:42 -0800
X-CSE-ConnectionGUID: gyATV2X+S62i1e56IcfMYA==
X-CSE-MsgGUID: fa8TJnuWRTO0VGiYx+5vRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15012629"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:04:06 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
 intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
Cc: Matthew Schwartz <matthew.schwartz@linux.dev>
Subject: Re: [PATCH 2/5] drm/i915/color: load the 3D LUT in the order the
 hardware indexes it
In-Reply-To: <68c3f6d5-4ef9-42a6-9fb1-c6ee13bdfed0@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
 <20261202143225.3049308-3-chaitanya.kumar.borah@intel.com>
 <43e532b1f53ef3bdfca5b7a2438cd877c023cbf3@intel.com>
 <68c3f6d5-4ef9-42a6-9fb1-c6ee13bdfed0@intel.com>
Date: Mon, 07 Dec 2026 16:04:03 +0200
Message-ID: <0e7acc53de4bc5701363bc276ab5027340148e9f@intel.com>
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

On Mon, 07 Dec 2026, "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com> wrote:
> On 12/7/2026 3:28 PM, Jani Nikula wrote:
>> On Wed, 02 Dec 2026, Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com> wrote:
>>> From: Matthew Schwartz <matthew.schwartz@linux.dev>
>>>
>>> The 3D LUT colorop blob is laid out with red as the fastest axis,
>>> index = R + n * (G + n * B). glk_load_lut_3d() writes the blob to
>>> LUT_3D_DATA front to back, but the hardware walks its table with blue as
>>> the fastest axis and red as the slowest. Every entry whose red and blue
>>> coordinates differ lands at the node with the two exchanged.
>>>
>>> Measured on Lunar Lake by programming the pipe-bound LUT through
>>> LUT_3D_INDEX and LUT_3D_DATA directly and decoding the pipe CRC of solid
>>> color frames. A table holding each node's own stream position reads back
>>> position B + 17 * G + 289 * R, and an identity table written in that
>>> order reproduces all of 70 sampled colors exactly.
>>>
>>> Write the table in hardware order.
>>>
>>> Bspec: 68894
>>> Fixes: 65db7a1f9cf7 ("drm/i915/color: Add 3D LUT to color pipeline")
>>> Signed-off-by: Matthew Schwartz <matthew.schwartz@linux.dev>
>>> Reviewed-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
>>> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
>>> ---
>>>   drivers/gpu/drm/i915/display/intel_color.c     | 18 +++++++++++++++---
>>>   drivers/gpu/drm/i915/display/intel_color.h     |  2 ++
>>>   .../drm/i915/display/intel_color_pipeline.c    |  2 +-
>>>   3 files changed, 18 insertions(+), 4 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
>>> index 742ae471540d..ea4e6c9f0309 100644
>>> --- a/drivers/gpu/drm/i915/display/intel_color.c
>>> +++ b/drivers/gpu/drm/i915/display/intel_color.c
>>> @@ -4112,8 +4112,8 @@ static void glk_load_lut_3d(struct intel_dsb *dsb,
>>>   {
>>>   	struct intel_display *display = to_intel_display(crtc->base.dev);
>>>   	const struct drm_color_lut32 *lut = blob->data;
>>> -	int i, lut_size = drm_color_lut32_size(blob);
>>>   	enum pipe pipe = crtc->pipe;
>>> +	int r, g, b;
>>>   
>>>   	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY) {
>>>   		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, not loading LUTs\n",
>>> @@ -4121,9 +4121,21 @@ static void glk_load_lut_3d(struct intel_dsb *dsb,
>>>   		return;
>>>   	}
>>>   
>>> +	/*
>>> +	 * The hardware walks the table with blue as the fastest axis, the
>>> +	 * colorop blob with red.
>>> +	 */
>>>   	intel_de_write_dsb(display, dsb, LUT_3D_INDEX(pipe), LUT_3D_AUTO_INCREMENT);
>>> -	for (i = 0; i < lut_size; i++)
>>> -		intel_de_write_dsb(display, dsb, LUT_3D_DATA(pipe), glk_3dlut_10(&lut[i]));
>>> +	for (r = 0; r < LUT_3D_SIZE; r++) {
>>> +		for (g = 0; g < LUT_3D_SIZE; g++) {
>>> +			for (b = 0; b < LUT_3D_SIZE; b++) {
>>> +				int i = r + LUT_3D_SIZE * (g + LUT_3D_SIZE * b);
>>> +
>>> +				intel_de_write_dsb(display, dsb, LUT_3D_DATA(pipe),
>>> +						   glk_3dlut_10(&lut[i]));
>> 
>> The bounds checks on the property blob are lost.
>> 
>
> I intentionally did not flag it because 
> drm_atomic_color_set_data_property() already does that through 
> drm_property_replace_blob_from_id().
>
> Do you think it is still worth re-checking in glk_load_lut_3d(), or is 
> relying on the core enough here?

More than anything, it's about helping people (and increasingly LLMs)
read the code and double-check the assumptions.

For the casual reader, it takes a while to double-check where the limits
for the blob are checked, and that they hold for the loop at hand. Even
the functions you mention depend on colorop->size, so there's a few
levels of indirection.

With the previous loop, the code does rely on the core checks, but is
*also* locally and obviously correct. I'm sure this could be written in
a way that satisfies both.

BR,
Jani.


>
> Regards
> Chaitanya
>
>> BR,
>> Jani.
>> 
>>> +			}
>>> +		}
>>> +	}
>>>   	intel_de_write_dsb(display, dsb, LUT_3D_INDEX(pipe), 0);
>>>   }
>>>   
>>> diff --git a/drivers/gpu/drm/i915/display/intel_color.h b/drivers/gpu/drm/i915/display/intel_color.h
>>> index 9d11741423ef..02ef30390558 100644
>>> --- a/drivers/gpu/drm/i915/display/intel_color.h
>>> +++ b/drivers/gpu/drm/i915/display/intel_color.h
>>> @@ -18,6 +18,8 @@ struct drm_property_blob;
>>>   enum pipe;
>>>   enum plane_id;
>>>   
>>> +#define LUT_3D_SIZE 17
>>> +
>>>   void intel_color_init_hooks(struct intel_display *display);
>>>   int intel_color_init(struct intel_display *display);
>>>   void intel_color_crtc_init(struct intel_crtc *crtc);
>>> diff --git a/drivers/gpu/drm/i915/display/intel_color_pipeline.c b/drivers/gpu/drm/i915/display/intel_color_pipeline.c
>>> index 77f65182e3e3..0c73072819fb 100644
>>> --- a/drivers/gpu/drm/i915/display/intel_color_pipeline.c
>>> +++ b/drivers/gpu/drm/i915/display/intel_color_pipeline.c
>>> @@ -88,7 +88,7 @@ struct intel_colorop *intel_color_pipeline_plane_add_colorop(struct drm_plane *p
>>>   		break;
>>>   	case INTEL_PLANE_CB_3DLUT:
>>>   		ret = drm_plane_colorop_3dlut_init(dev, &colorop->base, plane,
>>> -						   &intel_colorop_funcs, 17,
>>> +						   &intel_colorop_funcs, LUT_3D_SIZE,
>>>   						   DRM_COLOROP_LUT3D_INTERPOLATION_TETRAHEDRAL,
>>>   						   true);
>>>   		break;
>> 
>

-- 
Jani Nikula, Intel
