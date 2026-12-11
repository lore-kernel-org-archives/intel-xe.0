Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DAD606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 09:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bnbl0dhW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB129113297;
	Fri, 11 Dec 2026 09:31:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FB74113297;
 Fri, 11 Dec 2026 09:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796981479; x=1828517479;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=irKZ63/PvyRbcej5obnWwzpfJNOZHfdGTX+S9R8v6n4=;
 b=Bnbl0dhWniPLCrNtHiaHbpS/kpgnnbXIfrp58ZHfL6cBT7EEgg4WDa2Z
 fSQiyvepFKD1MIiH0QGUEXwpjVUrYdmVh1TYjRWCbmtsSpqqGgYHJwccC
 NlO4uSKimVqYQk6y+lVDQ2L3v0v+2ByVS4qynl1hu5p2m0WEbK51JApII
 P1gf5Mk7SIYpoQr+mslNueZui2vL7WrhBBHIO9+WzBUzjk4NiKEpf80Tm
 YPHQWLLzl/j9akXCAG2bJtnjCoHZU1SLyROVXnz16G1+4EhTtSw2SPaeF
 dT2onopo5qMfoEuEVeaXG2RKjgsfy4HzBrqBdOY4vkENlsGonmVUors35 g==;
X-CSE-ConnectionGUID: fJkckSOoTO+JUS0Tqe1u6Q==
X-CSE-MsgGUID: yb4cqaAjSGGOxB3IBxaLkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5900981"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5900981"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 01:31:07 -0800
X-CSE-ConnectionGUID: oAJdi0UFTp6fTiybQqvRoA==
X-CSE-MsgGUID: 8K/LujP5SCCzUeyY9n6zvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16032298"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.187])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 01:31:06 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, Uma
 Shankar <uma.shankar@intel.com>
Subject: Re: [PATCH 2/6] drm/i915/display: stop including <drm/drm_util.h>
 from intel_display.h
In-Reply-To: <rbt23nsqxyor7jq6cvbq3thw5pyersxfj6a7vqw5f3jq2xkd7n@cdmmlxaa4m3b>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <cover.1796836312.git.jani.nikula@intel.com>
 <09f4d2eec54f5de966ca42823e4c6200b5326a1d.1796836312.git.jani.nikula@intel.com>
 <rbt23nsqxyor7jq6cvbq3thw5pyersxfj6a7vqw5f3jq2xkd7n@cdmmlxaa4m3b>
Date: Fri, 11 Dec 2026 11:31:03 +0200
Message-ID: <ee5f5dbd784be563d6c77ecf330ad52da54479f9@intel.com>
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

On Fri, 11 Dec 2026, Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com> w=
rote:
> On Wed, Dec 09, 2026 at 07:12:28PM GMT, Jani Nikula wrote:
>> intel_display.h doesn't need anything from <drm/drm_util.h>. Remove it.
>
> looks like there are other files that could see the same:
>
> xe_gt.h
> xe_force_wake.c
> xe_device.h
> gt/intel_engine.h
>
> .. and even more outside of our drivers. Sorry for not drawing depedency
> graph but I'm plain lazy. :)
>
> Same question as with previous patch, but I guess here all that is not
> related to display code:

Same answer as previously, focusing on individual headers that do the
including. Further cleanups can follow.

IMO the most important part is for headers to include as little as
possible. This used to be *really* bad in i915 before we started
properly detaching display from it. Basically it ended up being
"everything includes everything", and when you touch a header,
everything gets rebuilt. That leads to a really poor developer
experience.

We still have headers in display that cause basically the entire driver
to be rebuilt, but those have structs that are so intertwined that it's
a lot of work to clean up. It would mean more allocations and using
opaque pointers in headers instead of embedding structs in structs.

But we should take care of the low-hanging fruit, and maintain the
*example* of keeping headers lean with minimal includes.

The broader point of setting the example is:

- Existing code establishes a precedent for subsequent contributions.

- Developers infer acceptable quality standards from the surrounding
  code.

- Technical debt directly increases the difficulty of implementing
  changes properly.

- Maintainers implicitly communicate acceptable standards through what
  they accept.

This is the logic behind a lot of my high-level review comments that
seem like nitpicking at times. It takes a lot of constant reminders to
maintain, let alone change, certain requirements or style in a driver
this size with this many contributors. It just doesn't happen by
"sending a memo" and expecting everyone to read it.

(See also the Broken Window Theory for software maintenance.)

> Reviewed-by: Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com>
>
>>=20
>> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
>> ---
>>  drivers/gpu/drm/i915/display/intel_display.h | 2 --
>>  1 file changed, 2 deletions(-)
>>=20
>> diff --git a/drivers/gpu/drm/i915/display/intel_display.h b/drivers/gpu/=
drm/i915/display/intel_display.h
>> index 8bb37dfe47fc..79c0621d6015 100644
>> --- a/drivers/gpu/drm/i915/display/intel_display.h
>> +++ b/drivers/gpu/drm/i915/display/intel_display.h
>> @@ -25,8 +25,6 @@
>>  #ifndef _INTEL_DISPLAY_H_
>>  #define _INTEL_DISPLAY_H_
>
> side question, but while checking I noticed there are header guards
> having varying form from file to file; should we stick to one
> convention, like __INTEL_HEADER_H__ instead of _INTEL_DISPLAY_H_?

Yes, absolutely. It's just a fight I've never really bothered fighting,
because it's something that should be automated, both the fixing and the
checking. Not as big of a deal.

There's also the mildly annoying fact that *both* of those forms violate
the C standard, "All identifiers that begin with an underscore and
either an uppercase letter or another underscore are always reserved for
any use."

Yet the kernel has thousands of them. Again, pick your battles.


BR,
Jani.


>
> BR,
> Micha=C5=82
>
>>=20=20
>> -#include <drm/drm_util.h>
>> -
>>  #include "intel_display_reg_defs.h"
>>  #include "intel_display_limits.h"
>>=20=20
>> --=20
>> 2.47.3
>>=20

--=20
Jani Nikula, Intel
