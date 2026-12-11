Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E10606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 21:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TpiMDzld
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1968610E9C2;
	Fri, 11 Dec 2026 21:03:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB3DC10E425;
 Fri, 11 Dec 2026 21:02:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797022980; x=1828558980;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=H/bc/9sDA+DK498fvhZXlN0j/A09sdBe9e2aM/dh0uU=;
 b=TpiMDzldm7Zo+TDTg9lG4Kbr6oJhl8D9xEOPK3ajCnWlKXtwVxij1fb/
 rx2CCxkePHWlIFnMGqKaWv4jV4wXheGBKrWO1uVA1dMhCAF56OAT/6LdE
 miWcd0Q8XA1WcFNIaWiAk729RUPF5D8ZFfKOz/Y80W4mWddMuiTWoUIvV
 yxN2R8Al6JC8AGE670g1MMmqCHHcFcMI+Z+HsOT7eXWt74J5pKgcQJh+b
 QeyuJ+PHRR0PGJQhCywR++y4Yvf010pMzTy/82N1Fxg4OM45rZ8YjJujr
 AWPjgmBIGxRXr8m7okWicS0N6roa2I8CPtT14eYO47S1S7VB7qCZm2XAc w==;
X-CSE-ConnectionGUID: RvMXf58OSYO8oZ2u7lPdfw==
X-CSE-MsgGUID: waNof1C/SlSn1Az2WEuXqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6070599"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6070599"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:03:00 -0800
X-CSE-ConnectionGUID: v0Nffy7WTpGA1IaSWjVBFA==
X-CSE-MsgGUID: 8y5GzZFBTaGgYlQZ+QTT1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17682362"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:02:58 -0800
Date: Fri, 11 Dec 2026 22:02:52 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 5/6] drm/i915/dvo: reduce includes in intel_dvo_dev.h
Message-ID: <fkjs5egp3yvxyekyostzr76xgetn2k3bu6mbsjwgkfzxbbp6sl@neopsosxme5g>
References: <cover.1796836312.git.jani.nikula@intel.com>
 <6d285c8d28179a20b07c1092df584ec8fb588bbd.1796836312.git.jani.nikula@intel.com>
 <acz74drn2lw3pzp2la5iswwjpze3uwphxsmwbwqxsl7ffcvteb@tswv4edbixnq>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <acz74drn2lw3pzp2la5iswwjpze3uwphxsmwbwqxsl7ffcvteb@tswv4edbixnq>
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 03:33:35PM GMT, Michał Grzelak wrote:
> On Wed, Dec 09, 2026 at 07:12:31PM GMT, Jani Nikula wrote:
> > Replace intel_display_ref_defs.h with <linux/types.h>.
> > 
> > Signed-off-by: Jani Nikula <jani.nikula@intel.com>
> 
> Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>
> 

Gah, so the genius here noticed the typo but haven't written it
down:

*intel_display_reg_defs.h

Fortunately Sashiko was quicker. R-B still holds.

BR,
Michał

> BR,
> Michał
> 
> > ---
> >  drivers/gpu/drm/i915/display/intel_dvo_dev.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/drivers/gpu/drm/i915/display/intel_dvo_dev.h b/drivers/gpu/drm/i915/display/intel_dvo_dev.h
> > index 1f049f79a534..3fa52a1b77f6 100644
> > --- a/drivers/gpu/drm/i915/display/intel_dvo_dev.h
> > +++ b/drivers/gpu/drm/i915/display/intel_dvo_dev.h
> > @@ -23,7 +23,7 @@
> >  #ifndef __INTEL_DVO_DEV_H__
> >  #define __INTEL_DVO_DEV_H__
> >  
> > -#include "intel_display_reg_defs.h"
> > +#include <linux/types.h>
> >  
> >  #include "intel_display_limits.h"
> >  
> > -- 
> > 2.47.3
> > 
