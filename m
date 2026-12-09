Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E74606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 11:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b0/1hORb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D28A10E759;
	Wed,  9 Dec 2026 11:22:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A18610E759;
 Wed,  9 Dec 2026 11:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796815361; x=1828351361;
 h=from:to:subject:in-reply-to:references:date:message-id:
 mime-version:content-transfer-encoding;
 bh=T4CWeTmaArhBzf3T/zdrE6uBkZ/dlQpxMNnQzSIlAIk=;
 b=b0/1hORb4j1ElKNNj9tWnBu5j7yhhOyW/cv4hHqd6VacOctyyld32BgD
 XGE5s7w7oGnGV14aclRKsSBZRc+0wbtRMpJUkkpddB2kEgpyIR+1Tox9t
 MmuESv6fuzYWVBw8tReb/u7n3GXF9AfBcEZCabckpT2tHmGfEsAn10f1p
 fgw5NLxlMzM8awdArcj+NdCLhEab76Yxtusbjz8c/RmqRzKMx0BhdfQ5c
 4eyjKulcuXqwDyQfBVHD3t5P9e6BP1QY3AlFI5LVdVJMc/T/JVIrOXXlP
 XZFS1VFWXHfhixuFRAGTrydFsHjfTxvRRH6A1zCrY86cyFwm8VhT95KvL w==;
X-CSE-ConnectionGUID: E423XTs+RFm6K/oc9T8ppA==
X-CSE-MsgGUID: RmY+F2UeQtiZSYv5OwG/HQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687977"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5687977"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:22:40 -0800
X-CSE-ConnectionGUID: D15ypluQTbO3lq/aHTDPMQ==
X-CSE-MsgGUID: uRgWNrBwQU2lKPQQqEcPpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15054524"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:22:39 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: sashiko-reviews@lists.linux.dev, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2] drm/xe: remove final compat i915 header
In-Reply-To: <sashiko-outbox-258568@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261209105209.1546943-2-jani.nikula@intel.com>
 <20261209110805.1606184-1-jani.nikula@intel.com>
 <sashiko-outbox-258568@kernel.org>
Date: Wed, 09 Dec 2026 13:22:37 +0200
Message-ID: <e5ebfdd20d2684778a9750cf16ac32ca5894e46c@intel.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/xe: removing compat i915_reg_defs.h breaks
>   CONFIG_DRM_XE_DISPLAY build
> --
>
> commit 0af19a12baf215f85f8126a5b2dc386ce7fa450d
> Author: Jani Nikula <jani.nikula@intel.com>
>
> drm/xe: remove final compat i915 header
>
> This commit deletes the last header under
> drivers/gpu/drm/xe/compat-i915-headers/ and removes all references to
> that directory from the xe Makefile and MAINTAINERS.
>
>> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
>> index acd32476356cc..3bfffdf5cbf62 100644
>> --- a/drivers/gpu/drm/xe/Makefile
>> +++ b/drivers/gpu/drm/xe/Makefile
>> @@ -216,7 +216,6 @@ endif
>>=20=20
>>  # i915 Display compat #defines and #includes
>>  subdir-ccflags-$(CONFIG_DRM_XE_DISPLAY) +=3D \
>> -	-I$(src)/compat-i915-headers \
>>  	-I$(srctree)/drivers/gpu/drm/i915/display/
>>=20=20
>>  # Rule to build display code shared with i915
>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h b/dr=
ivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
>> deleted file mode 100644
>> index 723279c975b11..0000000000000
>> --- a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
>> +++ /dev/null
>> @@ -1,6 +0,0 @@
>> -/* SPDX-License-Identifier: MIT */
>> -/*
>> - * Copyright =C2=A9 2023 Intel Corporation
>> - */
>> -
>> -#include "../../i915/i915_reg_defs.h"
>
> [Severity: High]
> Does removing compat-i915-headers/i915_reg_defs.h break building xe when
> CONFIG_DRM_XE_DISPLAY is enabled?
>
> drivers/gpu/drm/i915/display/intel_display_reg_defs.h still includes
> i915_reg_defs.h and depends on i915_reg_t and _MMIO().

You just failed to use patch 1, as only patch 2 was updated with v2.

BR,
Jani.


>
> With -I$(src)/compat-i915-headers removed, no include path in the xe
> build points to drivers/gpu/drm/i915/.  Compiling xe_display.c (via
> intel_display.h -> intel_display_reg_defs.h) then fails with a missing
> i915_reg_defs.h error.

--=20
Jani Nikula, Intel
