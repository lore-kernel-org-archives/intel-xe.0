Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80B7606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 11:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Efw64OqF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D3EF10FCA8;
	Thu, 10 Dec 2026 11:30:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DAA910FCA8;
 Thu, 10 Dec 2026 11:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796902225; x=1828438225;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=Lq4BnqsBPomW11R0XdVr+LD5qjA2bXyFZEre6X2+mvM=;
 b=Efw64OqFEL69JRI/DIen5cq3Yyaw3tf/06K+B0Nx+dT7L7Fj0DVUzC2R
 ycDxgh8K6FSTThynW4ysCpuyVmof8bAjK655nOXPYZZDGdJujWZAdN1e1
 r4ZDjkJ4NGmFAcl+zKVFBxYCJrQIqw88P4Mp2jMYFkd6fJfeiJvH5FE/B
 U0dqBwk4sqjhL7fLv8U1djMm+TCMBBKLKyMkT/BAMuZ47JHfUyqmeh50E
 9XzHsySxCVQR+21IyykpNK3zp9y4wxlmpFYQ19UQ8koKSntxH+NEv70AV
 uA6Quk2PPMze5Qyzq/slyS0INhi1hZgkcLOrz8vSfF50cpD5keQog5qQT A==;
X-CSE-ConnectionGUID: Xq0dyZIlQuSXdb49Kmhm8w==
X-CSE-MsgGUID: sH31DwHMRQ2hZtD41/NRGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5769029"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5769029"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:30:25 -0800
X-CSE-ConnectionGUID: 1e2OKP15R8KkhYV0vVx7TQ==
X-CSE-MsgGUID: boRsiaU8QDSErwJjPAWW6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15513262"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.32])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:30:23 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 1/2] drm/i915: add shared register definition file
In-Reply-To: <tz47tnxbapvndiypl4tb44qzac4vywgmonjy5vdnndgxhxovy7@6fizokcgdbxa>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261209134255.1713973-1-jani.nikula@intel.com>
 <tz47tnxbapvndiypl4tb44qzac4vywgmonjy5vdnndgxhxovy7@6fizokcgdbxa>
Date: Thu, 10 Dec 2026 13:30:19 +0200
Message-ID: <bac827da79c9ac0628d3ddf00dd77b676b3d9b58@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com> w=
rote:
> On Wed, Dec 09, 2026 at 03:42:54PM GMT, Jani Nikula wrote:
>> The last direct i915 core file include from display is i915_reg_defs.h
>
> *included

I was using it as a noun. ;)

>> for the i915_reg_t type and _MMIO() macro. Add a shared reg_type.h file
>> for them. Call the type __intel_reg_t, and typedef in each user to avoid
>> using the wrong types.
>>=20
>> It would be preferrable for i915 and display each have their own types
>> and macros, but due to the GVT display register usage and all the
>
> Does it mean that each i915_reg_defs.h and intel_display_reg_defs.h would
> duplicate __intel_reg_t's definition and _MMIO() macro? Asking because
> intel_reg_t is only used in display, so to me it sounds like display's
> own type; but I suspect I mix "display's own type" with "type being
> typedef'd".

Yeah, maybe a bit vague. Basically with the patch at hand, all code that
includes intel_display_reg_defs.h or i915_reg_defs.h can use
intel_reg_t, i915_reg_t, or __intel_reg_t, and there's no build error,
because the underlying type is __intel_reg_t for all of them.

With distinct types, I mean intel_reg_t and i915_reg_t could not be used
interchangeably.

> Since that is a side question:
>
> Reviewed-by: Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com>

Thanks, series pushed to din.

BR,
Jani.

>
> BR,
> Micha=C5=82
>
>> includes, it gets a bit complicated. This is the easiest way out for the
>> time being.
>>=20
>> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
>> ---
>>  .../gpu/drm/i915/display/intel_display_reg_defs.h |  7 +++++--
>>  drivers/gpu/drm/i915/i915_reg_defs.h              |  8 +++-----
>>  include/drm/intel/reg_type.h                      | 15 +++++++++++++++
>>  3 files changed, 23 insertions(+), 7 deletions(-)
>>  create mode 100644 include/drm/intel/reg_type.h
>>=20
>> diff --git a/drivers/gpu/drm/i915/display/intel_display_reg_defs.h b/dri=
vers/gpu/drm/i915/display/intel_display_reg_defs.h
>> index d50bcebd58e5..e9bb3966c70b 100644
>> --- a/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
>> +++ b/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
>> @@ -6,9 +6,12 @@
>>  #ifndef __INTEL_DISPLAY_REG_DEFS_H__
>>  #define __INTEL_DISPLAY_REG_DEFS_H__
>>=20=20
>> -#include "i915_reg_defs.h"
>> +#include <drm/intel/pick.h>
>> +#include <drm/intel/reg_bits.h>
>> +#include <drm/intel/reg_type.h>
>>=20=20
>> -typedef i915_reg_t intel_reg_t;
>> +/* FIXME: drop the dependency on reg_type.h */
>> +typedef __intel_reg_t intel_reg_t;
>>=20=20
>>  #define INTEL_REG_INVALID _MMIO(0)
>>=20=20
>> diff --git a/drivers/gpu/drm/i915/i915_reg_defs.h b/drivers/gpu/drm/i915=
/i915_reg_defs.h
>> index e897d3ccbf9e..2885a7d65d14 100644
>> --- a/drivers/gpu/drm/i915/i915_reg_defs.h
>> +++ b/drivers/gpu/drm/i915/i915_reg_defs.h
>> @@ -8,12 +8,10 @@
>>=20=20
>>  #include <drm/intel/pick.h>
>>  #include <drm/intel/reg_bits.h>
>> +#include <drm/intel/reg_type.h>
>>=20=20
>> -typedef struct {
>> -	u32 reg;
>> -} i915_reg_t;
>> -
>> -#define _MMIO(r) ((const i915_reg_t){ .reg =3D (r) })
>> +/* FIXME: drop the dependency on reg_type.h */
>> +typedef __intel_reg_t i915_reg_t;
>>=20=20
>>  typedef struct {
>>  	u32 reg;
>> diff --git a/include/drm/intel/reg_type.h b/include/drm/intel/reg_type.h
>> new file mode 100644
>> index 000000000000..784b81af76bf
>> --- /dev/null
>> +++ b/include/drm/intel/reg_type.h
>> @@ -0,0 +1,15 @@
>> +/* SPDX-License-Identifier: MIT */
>> +/* Copyright =C2=A9 2026 Intel Corporation */
>> +
>> +#ifndef __DRM_INTEL_REG_TYPE_H__
>> +#define __DRM_INTEL_REG_TYPE_H__
>> +
>> +#include <linux/types.h>
>> +
>> +typedef struct {
>> +	u32 reg;
>> +} __intel_reg_t;
>> +
>> +#define _MMIO(r) ((const __intel_reg_t){ .reg =3D (r) })
>> +
>> +#endif
>> --=20
>> 2.47.3
>>=20

--=20
Jani Nikula, Intel
