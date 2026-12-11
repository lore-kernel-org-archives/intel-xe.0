Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FA9606A6AB
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 14:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Irq9goZh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A65AB11344C;
	Fri, 11 Dec 2026 14:35:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D0701133C2;
 Fri, 11 Dec 2026 14:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999706; x=1828535706;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=U/NPF27j2G3fV/G+2nZg6jg7lXq5yZMT7L3cIAmRgdI=;
 b=Irq9goZhJio1fueQPu3un3toV3XfdoOOu/slywtGA8UMKn9WiJQZaOhs
 xhBp9iMK5Jj8M0LJ30FiaKm2v/C+kRpnRkRUisPMdN7i8GNo0lcInKTHd
 XKrcWOz8fZ7ZlkZO21f0BjtoIkNu7IufMVAic152irRA2v9LnB3BoH34v
 FWglNc1bXfonpyAPlorgTrv/BXikFCFzTLI6nHxCznSQPw/aY9Yfz6MYt
 eJhznn1c0Ovl2AbwJRRZzpu8dXCV4G7zFUJ46tT34qaTeiqG0UDOmjiCw
 Yxiqllr236Scv2Kl5oXfFxgKRH4awt8L+azOARXpSpap3b82yCBY25CmO A==;
X-CSE-ConnectionGUID: /rO35BSqSY+WytCOWXhEYg==
X-CSE-MsgGUID: 6pKsZiiwS3eRSpmWm6z2Ig==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6094435"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6094435"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:34:39 -0800
X-CSE-ConnectionGUID: FTsBD5ZzQ7SIVESI6oxHRw==
X-CSE-MsgGUID: QHyhfzoHSVeHX9e3p+dIEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="17842022"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:34:39 -0800
Date: Fri, 11 Dec 2026 15:34:33 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 0/6] drm/i915 and drm/xe include cleanups
Message-ID: <v7xaoeiyjgzghxp23snnfzh4zo7lcmb5gbm75ysacmp4oo2bks@pz5kjaoxq7a4>
References: <cover.1796836312.git.jani.nikula@intel.com>
 <c7l75jidjpki7nzhhl6ae5lbo7sbies6d7amjney2as2aqfqdn@bugrsf2ndiue>
 <4a497d2e9e577584a18de43a073986bf73200d01@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4a497d2e9e577584a18de43a073986bf73200d01@intel.com>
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:03:56PM GMT, Jani Nikula wrote:
> On Fri, 11 Dec 2026, Michał Grzelak <michal.grzelak@linux.intel.com> wrote:
> > On Wed, Dec 09, 2026 at 07:12:26PM GMT, Jani Nikula wrote:
> >> Reduce the include footprint a bit.
> >
> > sorry if it's a dumb question, but how do you measure footprint of
> > include's? patch 6/6 indicates that should be correlated with number of
> > lines per header file, but does it have any impact? I thought all this
> > is compiled away.
> 
> In this particular case, it's just a gut feeling based on previous
> scripted analysis over the years.
> 
> Functionally, yes, it's all compiled away.
> 
> However, to compile it away, you first have to preprocess *all* of it
> for a compilation unit.
> 
> For patch 6/6, total number of preprocessed lines in a header:
> 
> - intel_display_core.h: 15861
> 
> - intel_display_power.h: 49214

so I'm bad at this since I got some completely bonkers numbers.

Like the output file has 125953 lines via this command run from kernel
tree's root:

gcc -E 				\
-I include 			\
-I tools/include 		\
-I arch/x86/include 		\
-I ../bld/include 		\
-I drivers/gpu/drm/xe 		\
-I drivers/gpu/drm/i915 	\
-I drivers/gpu/drm/i915/display \
-I ../bld/arch/x86/include/generated 	\
drivers/gpu/drm/xe/display/xe_display.c >xe_display.i

and it required compiling the kernel to generate missing includes.
Yet error log still outputs additional 699 lines.. Probably I
misunderstood you and by "total number preprocessed lines in a header"
you mean something completely different than "total number of lines in a
header after preprocessing phase", right?

> 
> More significantly, the recursive dependencies mean more headers that
> cause the rebuild of the compilation units that include them.
> 
> For patch 6/6, total unique recursive dependencies in a header:
> 
> - intel_display_core.h: 673
> 
> - intel_display_power.h: 331
> 

for those I have no idea how to reproduce the calculations locally. :)
Part of it is that I don't fully get what recursive dependencies mean
here; is it just a changed header that is included by other header, thus
causing all compilation units including super-header to be rebuild?

> Change any of the headers that get recursively included, and the
> compilation unit gets rebuilt, whether the change is meaningful for that
> unit or not. In this case, clearly it is not because it builds and works
> with less. It's just useless dependencies causing rebuilds.
> 
> I do a lot of 'git rebase -i upstream -x make' [1] while developing my
> changes, I generally juggle those branches and commits a lot before
> posting, and I really hate waiting for builds to complete. And it's just
> a PITA if changing a header somewhere causes the entire driver to get
> rebuild. So this is a fight I've chosen to fight over the years, and
> whether people have actively noticed or not, it has had an impact on
> build times.

actually that sounds like an interesting data. How have the driver
rebuild time changed over the course of past kernel releases. Maybe one
gloomy winter evening I will try to collect it, if it hasn't already
been done so.

> 
> It's not a dumb question when someone throws around big words like
> "footprint" without backing it up. But I hope this answers your
> question. ;)

It did answer it, thanks!

BR,
Michał

> 
> 
> BR,
> Jani.
> 
> 
> PS. If you're interested in dependency rabbit holes, see also [2].
> 
> 
> [1] For some values of "upstream" and "make"
> 
> [2] https://lwn.net/ml/linux-kernel/YdIfz+LMewetSaEB@gmail.com/
> 
> 
> >
> > BR,
> > Michał
> >
> >> 
> >> Jani Nikula (6):
> >>   drm/i915/bw: stop including <drm/drm_atomic.h> from bw headers
> >>   drm/i915/display: stop including <drm/drm_util.h> from intel_display.h
> >>   drm/i915/dsi: stop including <drm/drm_crtc.h> from intel_dsi.h
> >>   drm/i915/dp: reduce includes in intel_dp_link_training.h
> >>   drm/i915/dvo: reduce includes in intel_dvo_dev.h
> >>   drm/xe/display: reduce intel_display_core.h include to
> >>     intel_display_power.h
> >> 
> >>  drivers/gpu/drm/i915/display/intel_bw.h               | 2 +-
> >>  drivers/gpu/drm/i915/display/intel_dbuf_bw.h          | 2 +-
> >>  drivers/gpu/drm/i915/display/intel_display.h          | 2 --
> >>  drivers/gpu/drm/i915/display/intel_dp_link_training.h | 4 +---
> >>  drivers/gpu/drm/i915/display/intel_dsi.h              | 1 -
> >>  drivers/gpu/drm/i915/display/intel_dvo_dev.h          | 2 +-
> >>  drivers/gpu/drm/xe/display/xe_display.c               | 2 +-
> >>  7 files changed, 5 insertions(+), 10 deletions(-)
> >> 
> >> 
> >> base-commit: b841fa3ee2ecdcd28da10327e886c22058464112
> >> -- 
> >> 2.47.3
> >> 
> 
> -- 
> Jani Nikula, Intel
