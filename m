Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9023F606A339
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RaCxf3Q2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5818710F4E2;
	Mon, 14 Dec 2026 10:21:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA2C610F472;
 Mon, 14 Dec 2026 10:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797243667; x=1828779667;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=obZdPZpXiJPih7zPX8zoesSc4rW7GeSYG5hdZ4RE5Ck=;
 b=RaCxf3Q2xDGJdHcub2NzWzFPh/jaMZxfID7aVFqqa7WPGdPJxxjFLsfm
 /lMORlfVuJQtERBH+4GenFTCfntH9PkpbNOQEW+3Z0Gws/wwNd1LqkF61
 BR4ehIkrnuPG/KJfeP7Id8POrJkClcUTQdUS6Z8Vg68ptAHDzxV+TrvAb
 U03rtrrvX1vPyojzLDaERzNwUPGLMV0Ps9k3o/GyRefwiM5YtIcDlv7WA
 vgspXT0kU6vlNrmZF0LHyAVfhDXU5kUdjApR69ITiYELc9auCqA8Us2c5
 F7pYCDeIykEAkfNefLP9yUG645dcB63Bao5t+iN9PEVjEUKevg4RT5oEY w==;
X-CSE-ConnectionGUID: lhg0XK0fSuybOUi6KHTL+w==
X-CSE-MsgGUID: C8IDeibLRsqSZ1VBwTKDEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="575098"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="575098"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:21:07 -0800
X-CSE-ConnectionGUID: /xNOnuWYTiWTYOfAcZRdCw==
X-CSE-MsgGUID: sFOPdTJfSR+jV306fcDFRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18571292"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.198])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:21:05 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>, y@dev-417
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 6/6] drm/xe/display: reduce intel_display_core.h include
 to intel_display_power.h
In-Reply-To: <gmlserbfa3s7dylfctmotu32dysr2cikmm7xh7xegxfdz4hrgg@hrqtn6djpbnl>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <cover.1796836312.git.jani.nikula@intel.com>
 <b68a45dbfbe197b603775239061a63465eea7412.1796836312.git.jani.nikula@intel.com>
 <gmlserbfa3s7dylfctmotu32dysr2cikmm7xh7xegxfdz4hrgg@hrqtn6djpbnl>
Date: Mon, 14 Dec 2026 12:21:02 +0200
Message-ID: <44fde626ce0ef50d017d43cae96d5fb3be74b122@intel.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com> w=
rote:
> On Wed, Dec 09, 2026 at 07:12:32PM GMT, Jani Nikula wrote:
>> The intel_display_core.h has a significantly bigger footprint than
>> intel_display_power.h. Only include the latter as it's enough.
>>=20
>> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
>
> come to think of it, for archivization purposes, can we include here the
> metrics since you already collected them?

Done while pushing the series.

>
> otherwise:
>
> Reviewed-by: Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com>

Thanks for the review!

>
> BR,
> Micha=C5=82
>
>> ---
>>  drivers/gpu/drm/xe/display/xe_display.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>=20
>> diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/x=
e/display/xe_display.c
>> index 6a179d0683e5..9f452a1317f8 100644
>> --- a/drivers/gpu/drm/xe/display/xe_display.c
>> +++ b/drivers/gpu/drm/xe/display/xe_display.c
>> @@ -14,7 +14,7 @@
>>  #include <drm/intel/display_parent_interface.h>
>>=20=20
>>  #include "intel_display.h"
>> -#include "intel_display_core.h"
>> +#include "intel_display_power.h"
>>  #include "intel_display_device.h"
>>  #include "intel_display_driver.h"
>>  #include "intel_display_irq.h"
>> --=20
>> 2.47.3
>>=20

--=20
Jani Nikula, Intel
