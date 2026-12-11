Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DF9606A686
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 08:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gfo1LXcB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4095F113234;
	Fri, 11 Dec 2026 08:55:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D79F7113232;
 Fri, 11 Dec 2026 08:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796979346; x=1828515346;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=7sqD+3uTffLERba1Ym0naif6ZNIwyZZBWpJfLDDpdoI=;
 b=gfo1LXcBGKz2XTcgUrvCwRUGTywVSyXhW6spat9YWeTIl5I2Fl5IQseZ
 PKOm8quDG+vBX9nnVs5lOBTalBg7sUyLEqgm4CLJffL7uxJovLvxwsLQM
 9kCavYyz38omvljCRkpYwRppI4WFr2ESw4Qj4J+HzQTHIRGUqpF3tdTt6
 blOfeVXqAqw7+5EVy+ryEx3He/qF+/2ZbIsXDEtZ5a2eVYNCj2yzXKwik
 NnXba8Cei0aIxcUAe5xoSyuGwz6PTl8Ioew7ZVlhTq67n2EWt1O9oQEhG
 zBIP0p5NToLynFdmam1EQcq0jVr9XkBsv1SKgkec5K2Q5UCNBw0/3QzpQ Q==;
X-CSE-ConnectionGUID: 0P/AI65OS9SI3aO9Gugxjg==
X-CSE-MsgGUID: rs8B98HJQrCBet5ybyXT1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5916513"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5916513"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 00:55:46 -0800
X-CSE-ConnectionGUID: YP+mHegSSuC/YtOnHVf5HQ==
X-CSE-MsgGUID: pkgCP6OiTb6H3tXdlJBSgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7314091"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.187])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 00:55:44 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 1/6] drm/i915/bw: stop including <drm/drm_atomic.h> from
 bw headers
In-Reply-To: <aym6dxek4rmogsvbsvnqrsvxecjmh4ybknz2v6zlgik32y7ib2@e6col3vwt2xi>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <cover.1796836312.git.jani.nikula@intel.com>
 <d5292df0656ecc5da5133d4230092aed98b0bf47.1796836312.git.jani.nikula@intel.com>
 <aym6dxek4rmogsvbsvnqrsvxecjmh4ybknz2v6zlgik32y7ib2@e6col3vwt2xi>
Date: Fri, 11 Dec 2026 10:55:41 +0200
Message-ID: <006a906d582a914899232e0c305429f76aee9761@intel.com>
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com> w=
rote:
> On Wed, Dec 09, 2026 at 07:12:27PM GMT, Jani Nikula wrote:
>> Neither intel_bw.h nor intel_dbuf_bw.h need <drm/drm_atomic.h> for
>> anything. Replace with <linux/types.h>.
>
> turns out most of display don't need to include drm_atomic.h at all:
>
> intel_atomic.c _____________.
> intel_dp_mst.c ____________. \
> 			    \ \
> 			     v v
> 			intel_display_types.h -> drm_dp_mst_helper.h -> drm_atomic.h
> 			     ^ ^
> intel_vrr.c ________________/ /
> intel_load_detect.c _________/
>
> .. although thought my build system is broken.
>
> should we include it in this series? or should I send a new series
> dropping drm_atomic.h from the files above (excluding
> drm_dp_mst_helper.h)?

I'm doing this from the POV of who includes, not what gets included. IMO
dropping the includes from intel_bw.h and intel_dbug_bw.h is obviously
correct and easy to check. Further cleanups can follow.

> otherwise:
>
> Reviewed-by: Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com>

Thanks!

>
> BR,
> Micha=C5=82
>
>>=20
>> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
>> ---
>>  drivers/gpu/drm/i915/display/intel_bw.h      | 2 +-
>>  drivers/gpu/drm/i915/display/intel_dbuf_bw.h | 2 +-
>>  2 files changed, 2 insertions(+), 2 deletions(-)
>>=20
>> diff --git a/drivers/gpu/drm/i915/display/intel_bw.h b/drivers/gpu/drm/i=
915/display/intel_bw.h
>> index 99b447388245..661c8c44b4dd 100644
>> --- a/drivers/gpu/drm/i915/display/intel_bw.h
>> +++ b/drivers/gpu/drm/i915/display/intel_bw.h
>> @@ -6,7 +6,7 @@
>>  #ifndef __INTEL_BW_H__
>>  #define __INTEL_BW_H__
>>=20=20
>> -#include <drm/drm_atomic.h>
>> +#include <linux/types.h>
>>=20=20
>>  struct intel_atomic_state;
>>  struct intel_bw_state;
>> diff --git a/drivers/gpu/drm/i915/display/intel_dbuf_bw.h b/drivers/gpu/=
drm/i915/display/intel_dbuf_bw.h
>> index 61875b9d5969..330a4464dd9b 100644
>> --- a/drivers/gpu/drm/i915/display/intel_dbuf_bw.h
>> +++ b/drivers/gpu/drm/i915/display/intel_dbuf_bw.h
>> @@ -6,7 +6,7 @@
>>  #ifndef __INTEL_DBUF_BW_H__
>>  #define __INTEL_DBUF_BW_H__
>>=20=20
>> -#include <drm/drm_atomic.h>
>> +#include <linux/types.h>
>>=20=20
>>  struct intel_atomic_state;
>>  struct intel_dbuf_bw_state;
>> --=20
>> 2.47.3
>>=20

--=20
Jani Nikula, Intel
