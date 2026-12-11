Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53F0606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 14:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fCLApUsi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FE3610ECF3;
	Fri, 11 Dec 2026 14:39:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA9F0113464;
 Fri, 11 Dec 2026 14:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999958; x=1828535958;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=BND2w+4rS42SXYRsV3hWD9FV5a34yvc1Z6V9XaVaaqI=;
 b=fCLApUsi4/BlW3IhpzzCCcQ7b62Z6JxO4fYh88rmFi2zUI3yB8Fj1l+s
 b+iLplIXi0H2hiXLayFOXUOXRQTq2nqQQf8eNOMz/WyMJ/4f/+1P8JOES
 ZEeohQg7vrow3WjhGs8rvBzPRgG3QnLZvip9VZmGiZQJaVSy6vfh/UFge
 GFSsLxJbynGpS8MNoQ2xhu6g6nO/GxXjv1U9GjaR5XOdBSzaNJ0/1XMT5
 Tl7xOVklT29r4kHlNbhe8nepqzMSVVWSsqOHFSmsmUjeIowUYe6lV3Zv2
 TGilkRVokXD2MU0cieK46sCmquHQq9TcLS6F5a8ax4qZQcEEoIouD5+AT w==;
X-CSE-ConnectionGUID: c0zDbed0Tci5ClTc5GtHLQ==
X-CSE-MsgGUID: FRtbGuWKQ5i4I3Dffz0cKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5900492"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5900492"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:39:18 -0800
X-CSE-ConnectionGUID: CaPeageuRp2vCg4xpKOUzg==
X-CSE-MsgGUID: jN3ae35tR4C4VJ4a8QHfLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15646508"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:39:17 -0800
Date: Fri, 11 Dec 2026 15:39:11 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 Uma Shankar <uma.shankar@intel.com>
Subject: Re: [PATCH 2/6] drm/i915/display: stop including <drm/drm_util.h>
 from intel_display.h
Message-ID: <kchnojryktd64xpgt3yebucepw4htf552mdbdgtibdfmo4ev2q@ht56tmzbfe3f>
References: <cover.1796836312.git.jani.nikula@intel.com>
 <09f4d2eec54f5de966ca42823e4c6200b5326a1d.1796836312.git.jani.nikula@intel.com>
 <rbt23nsqxyor7jq6cvbq3thw5pyersxfj6a7vqw5f3jq2xkd7n@cdmmlxaa4m3b>
 <ee5f5dbd784be563d6c77ecf330ad52da54479f9@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ee5f5dbd784be563d6c77ecf330ad52da54479f9@intel.com>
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

On Fri, Dec 11, 2026 at 11:31:03AM GMT, Jani Nikula wrote:
> On Fri, 11 Dec 2026, Michał Grzelak <michal.grzelak@linux.intel.com> wrote:
> > On Wed, Dec 09, 2026 at 07:12:28PM GMT, Jani Nikula wrote:
> >> intel_display.h doesn't need anything from <drm/drm_util.h>. Remove it.
> >
> > looks like there are other files that could see the same:
> >
> > xe_gt.h
> > xe_force_wake.c
> > xe_device.h
> > gt/intel_engine.h
> >
> > .. and even more outside of our drivers. Sorry for not drawing depedency
> > graph but I'm plain lazy. :)
> >
> > Same question as with previous patch, but I guess here all that is not
> > related to display code:
> 
> Same answer as previously, focusing on individual headers that do the
> including. Further cleanups can follow.
> 
> IMO the most important part is for headers to include as little as
> possible. This used to be *really* bad in i915 before we started
> properly detaching display from it. Basically it ended up being
> "everything includes everything", and when you touch a header,
> everything gets rebuilt. That leads to a really poor developer
> experience.
> 
> We still have headers in display that cause basically the entire driver
> to be rebuilt, but those have structs that are so intertwined that it's
> a lot of work to clean up. It would mean more allocations and using
> opaque pointers in headers instead of embedding structs in structs.
> 
> But we should take care of the low-hanging fruit, and maintain the
> *example* of keeping headers lean with minimal includes.
> 
> The broader point of setting the example is:
> 
> - Existing code establishes a precedent for subsequent contributions.
> 
> - Developers infer acceptable quality standards from the surrounding
>   code.
> 
> - Technical debt directly increases the difficulty of implementing
>   changes properly.
> 
> - Maintainers implicitly communicate acceptable standards through what
>   they accept.
> 
> This is the logic behind a lot of my high-level review comments that
> seem like nitpicking at times. It takes a lot of constant reminders to
> maintain, let alone change, certain requirements or style in a driver
> this size with this many contributors. It just doesn't happen by
> "sending a memo" and expecting everyone to read it.
> 
> (See also the Broken Window Theory for software maintenance.)
> 
> > Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>
> >
> >> 
> >> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
> >> ---
> >>  drivers/gpu/drm/i915/display/intel_display.h | 2 --
> >>  1 file changed, 2 deletions(-)
> >> 
> >> diff --git a/drivers/gpu/drm/i915/display/intel_display.h b/drivers/gpu/drm/i915/display/intel_display.h
> >> index 8bb37dfe47fc..79c0621d6015 100644
> >> --- a/drivers/gpu/drm/i915/display/intel_display.h
> >> +++ b/drivers/gpu/drm/i915/display/intel_display.h
> >> @@ -25,8 +25,6 @@
> >>  #ifndef _INTEL_DISPLAY_H_
> >>  #define _INTEL_DISPLAY_H_
> >
> > side question, but while checking I noticed there are header guards
> > having varying form from file to file; should we stick to one
> > convention, like __INTEL_HEADER_H__ instead of _INTEL_DISPLAY_H_?
> 
> Yes, absolutely. It's just a fight I've never really bothered fighting,
> because it's something that should be automated, both the fixing and the
> checking. Not as big of a deal.
> 
> There's also the mildly annoying fact that *both* of those forms violate
> the C standard, "All identifiers that begin with an underscore and
> either an uppercase letter or another underscore are always reserved for
> any use."
> 

This came unexpected. Like when you man dup3 or man feature_test_macros
you literally see _onionillions_ of macros named similar way, which are
widely used I suppose. There is even an passage:

"According to which of the above feature test macros are defined,
<features.h> internally defines various other macros  that  are  checked
by  other glibc  header  files.   These macros have names prefixed by
two underscores (e.g., __USE_MISC)."

.. eh, what to do.

> Yet the kernel has thousands of them. Again, pick your battles.

> 
> 
> BR,
> Jani.

Besides, thanks for all the details on this thread, really! I never had
the chance to better understand and get hands on actual maintainance
work. And I'll need to read more thouroughly about Broken Window Theory
during 0xmas ;)

PS. apparently onionillion is an existent word and number. It's 10^Onion :)

BR,
Michał

> 
> 
> >
> > BR,
> > Michał
> >
> >>  
> >> -#include <drm/drm_util.h>
> >> -
> >>  #include "intel_display_reg_defs.h"
> >>  #include "intel_display_limits.h"
> >>  
> >> -- 
> >> 2.47.3
> >> 
> 
> -- 
> Jani Nikula, Intel
