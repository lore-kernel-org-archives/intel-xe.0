Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F16606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 14:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fBfKrPcf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BD5E11230A;
	Wed,  9 Dec 2026 14:37:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1C07112309;
 Wed,  9 Dec 2026 14:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796827035; x=1828363035;
 h=from:to:subject:in-reply-to:references:date:message-id:
 mime-version; bh=evgDlJ+BrBhAcfTYslO5tQFmYaifgW9fOoq3Zz8SlPY=;
 b=fBfKrPcfxpbVDZWxJ8VjKrz1mIALX6ASfXPpSC637QBN0UbDXZzAgSZd
 lizFpATdX3DJri3zdwXKv6pydhbijNx0bSY8IpZBnnexIIsojLcY6cOdG
 aKoYC3oacIsgiwyWNzTV9Ii569Bn5GYYhXVkEx73KUV7N0hcI2xFE55go
 3Py+QDXzfjL6mnPntQlcNlvrZN6i9KJKdniceKB0l7DWUiu2NbNH0R8Vx
 Tc2lyK0Z2Yn7Cz6X7iRXb3UZy9mjDuGxg+hBC0+aIOaM70wiloikFpMlo
 mgE3DyZwrp0wXYOIXwN+ujdyAm6mAnwsn0S1Td7mHdYQ4+3fpgS8ISJ+T Q==;
X-CSE-ConnectionGUID: IttTG28xQniMXQ2VqOddWg==
X-CSE-MsgGUID: aGDpQDzsTGWJs18LKCefeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5737613"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5737613"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 06:37:14 -0800
X-CSE-ConnectionGUID: UNRgn0hhR/2egqM8LjhSbA==
X-CSE-MsgGUID: k7TesKI2QYOcpgBVOIveWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15883501"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 06:37:12 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: "Kahola, Mika" <mika.kahola@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>
Subject: RE: [PATCH] drm/i915/dsi: Allow 5 ms for link readiness
In-Reply-To: <MW4PR11MB657011E2C5544DB294479D4CEF552@MW4PR11MB6570.namprd11.prod.outlook.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261209120341.2026634-1-mika.kahola@intel.com>
 <834013101d0439639457d14d23167da584bf4e2d@intel.com>
 <MW4PR11MB657011E2C5544DB294479D4CEF552@MW4PR11MB6570.namprd11.prod.outlook.com>
Date: Wed, 09 Dec 2026 16:37:10 +0200
Message-ID: <477d6612a6704bd351a102503218ebb408d1bc95@intel.com>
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

On Wed, 09 Dec 2026, "Kahola, Mika" <mika.kahola@intel.com> wrote:
>> -----Original Message-----
>> From: Jani Nikula <jani.nikula@linux.intel.com>
>> Sent: Wednesday, 9 December 2026 15.24
>> To: Kahola, Mika <mika.kahola@intel.com>; intel-xe@lists.freedesktop.org; intel-gfx@lists.freedesktop.org
>> Cc: Kahola, Mika <mika.kahola@intel.com>
>> Subject: Re: [PATCH] drm/i915/dsi: Allow 5 ms for link readiness
>> 
>> On Wed, 09 Dec 2026, Mika Kahola <mika.kahola@intel.com> wrote:
>> > Some DSI panels take longer than 2.5 ms to assert LINK_READY.
>> > Increase the wait timeout to 5 ms to accommodate them.
>> >
>> > Signed-off-by: Mika Kahola <mika.kahola@intel.com>
>> 
>> Should this have Fixes or Cc: stable?
>
> Fixes maybe not as I haven't received a confirmation from the original bug reporter. Cc: stable we could use as 5ms is in use with other driver implementation. 
>
> Thanks for the review!

Oh, forgot,

Acked-by: Jani Nikula <jani.nikula@intel.com>


>
> -Mika-
>> 
>> > ---
>> >  drivers/gpu/drm/i915/display/icl_dsi.c | 2 +-
>> >  1 file changed, 1 insertion(+), 1 deletion(-)
>> >
>> > diff --git a/drivers/gpu/drm/i915/display/icl_dsi.c b/drivers/gpu/drm/i915/display/icl_dsi.c
>> > index ea0cdb7822f39..921939ffa7ea8 100644
>> > --- a/drivers/gpu/drm/i915/display/icl_dsi.c
>> > +++ b/drivers/gpu/drm/i915/display/icl_dsi.c
>> > @@ -864,7 +864,7 @@ gen11_dsi_configure_transcoder(struct intel_encoder *encoder,
>> >
>> >  		ret = intel_de_wait_for_set_us(display,
>> >  					       DSI_TRANS_FUNC_CONF(dsi_trans),
>> > -					       LINK_READY, 2500);
>> > +					       LINK_READY, 5000);
>> >  		if (ret)
>> >  			drm_err(display->drm, "DSI link not ready\n");
>> >  	}
>> 
>> --
>> Jani Nikula, Intel

-- 
Jani Nikula, Intel
