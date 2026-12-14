Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF312606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OVQhN941
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE4D410F4C7;
	Mon, 14 Dec 2026 10:20:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7254F10F4D0;
 Mon, 14 Dec 2026 10:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797243637; x=1828779637;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=xKu1h7n45gI7qK9agQasXE1h8yP6lpVHhkmM6TNP7v0=;
 b=OVQhN9414h8GY3X0SjfWsjdLLbRfPThYgRlQWMUB3Six+9ISCQnlx6h6
 aSBIk7L/yS2+3/e1eABx0jIvPBS6qSf0xVOeUICm9Xkd2PTkGbhTgVoKc
 yG9yWcBafScfVKhsl3bDn5aHHv/xfMz418enhAcKhehI2bpUdg5r+lZ2x
 lCUnftUkhCVV9rIhL98e/GSQgq5zU6t+M9hxoyZ+gzpwl6H6D5XcEWUjn
 LXyaqSZ6TrRAh8wZraJpfWS5l3WFqgViKLM7PPCl99b3ZZrxfpj6EaEJA
 gqc+/tdotxMWm3FLx2IhBy7SfySlWEJzrmY/JILWj2SwC8n406EJNrz6P g==;
X-CSE-ConnectionGUID: V90mY55uQu+JUf9tMhI+fw==
X-CSE-MsgGUID: QtHoyNgKSH2oEsd+juGT6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6209757"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6209757"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:20:37 -0800
X-CSE-ConnectionGUID: GtCoIdf4TiOnYg2k9elCog==
X-CSE-MsgGUID: 2AnAGhKNR3icLPDEUzy4BA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16610100"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.198])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:20:35 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 0/6] drm/i915 and drm/xe include cleanups
In-Reply-To: <v7xaoeiyjgzghxp23snnfzh4zo7lcmb5gbm75ysacmp4oo2bks@pz5kjaoxq7a4>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <cover.1796836312.git.jani.nikula@intel.com>
 <c7l75jidjpki7nzhhl6ae5lbo7sbies6d7amjney2as2aqfqdn@bugrsf2ndiue>
 <4a497d2e9e577584a18de43a073986bf73200d01@intel.com>
 <v7xaoeiyjgzghxp23snnfzh4zo7lcmb5gbm75ysacmp4oo2bks@pz5kjaoxq7a4>
Date: Mon, 14 Dec 2026 12:20:33 +0200
Message-ID: <5f5fad4739ec848ecde29ae1d8ee6d5d2f842d80@intel.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com> w=
rote:
> On Fri, Dec 11, 2026 at 12:03:56PM GMT, Jani Nikula wrote:
>> On Fri, 11 Dec 2026, Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com=
> wrote:
>> > On Wed, Dec 09, 2026 at 07:12:26PM GMT, Jani Nikula wrote:
>> >> Reduce the include footprint a bit.
>> >
>> > sorry if it's a dumb question, but how do you measure footprint of
>> > include's? patch 6/6 indicates that should be correlated with number of
>> > lines per header file, but does it have any impact? I thought all this
>> > is compiled away.
>>=20
>> In this particular case, it's just a gut feeling based on previous
>> scripted analysis over the years.
>>=20
>> Functionally, yes, it's all compiled away.
>>=20
>> However, to compile it away, you first have to preprocess *all* of it
>> for a compilation unit.
>>=20
>> For patch 6/6, total number of preprocessed lines in a header:
>>=20
>> - intel_display_core.h: 15861
>>=20
>> - intel_display_power.h: 49214
>
> so I'm bad at this since I got some completely bonkers numbers.

I'm also bad at this, because I copy-pasted those wrong. The numbers
were swapped. *facepalm*.

> Like the output file has 125953 lines via this command run from kernel
> tree's root:
>
> gcc -E 				\
> -I include 			\
> -I tools/include 		\
> -I arch/x86/include 		\
> -I ../bld/include 		\
> -I drivers/gpu/drm/xe 		\
> -I drivers/gpu/drm/i915 	\
> -I drivers/gpu/drm/i915/display \
> -I ../bld/arch/x86/include/generated 	\
> drivers/gpu/drm/xe/display/xe_display.c >xe_display.i
>
> and it required compiling the kernel to generate missing includes.
> Yet error log still outputs additional 699 lines.. Probably I
> misunderstood you and by "total number preprocessed lines in a header"
> you mean something completely different than "total number of lines in a
> header after preprocessing phase", right?
>
>>=20
>> More significantly, the recursive dependencies mean more headers that
>> cause the rebuild of the compilation units that include them.
>>=20
>> For patch 6/6, total unique recursive dependencies in a header:
>>=20
>> - intel_display_core.h: 673
>>=20
>> - intel_display_power.h: 331
>>=20
>
> for those I have no idea how to reproduce the calculations locally. :)
> Part of it is that I don't fully get what recursive dependencies mean
> here; is it just a changed header that is included by other header, thus
> causing all compilation units including super-header to be rebuild?

What I did was something like this:

$ echo '#include "intel_display_core.h"' > drivers/gpu/drm/i915/display/cor=
e.c
$ make KCFLAGS=3D"-P -H" drivers/gpu/drm/i915/display/core.i 2>core.txt
$ wc -l drivers/gpu/drm/i915/display/core.i
$ sed -nE 's/^\.+ //p' core.txt | sort -u | wc -l

Ditto for power. Adjust for out-of-tree builds.

-P supresses line markers in the output. The results would be even
bigger without that.

-H prints the included header tree to stderr, which gets redirected and
analyzed later with sed and sort.

Note that the results change depending on kconfig.

To figure out what I mean by recursive dependencies, do the above and
look at the -H stderr. It contains the header tree. Change *any* of
those headers, and the (phony) core.c would get rebuilt.

'make foo/bar/baz.i' takes baz.c and produces the preprocessor output
i.e. that has all the headers included. If it's always several times or
orders of magnitude bigger than needed, for every compilation unit,
it'll start to show.

(Unrelated here, but sometimes you want to see the assembly, use 'make
foo/bar/baz.s' to get that.)

>> Change any of the headers that get recursively included, and the
>> compilation unit gets rebuilt, whether the change is meaningful for that
>> unit or not. In this case, clearly it is not because it builds and works
>> with less. It's just useless dependencies causing rebuilds.
>>=20
>> I do a lot of 'git rebase -i upstream -x make' [1] while developing my
>> changes, I generally juggle those branches and commits a lot before
>> posting, and I really hate waiting for builds to complete. And it's just
>> a PITA if changing a header somewhere causes the entire driver to get
>> rebuild. So this is a fight I've chosen to fight over the years, and
>> whether people have actively noticed or not, it has had an impact on
>> build times.
>
> actually that sounds like an interesting data. How have the driver
> rebuild time changed over the course of past kernel releases. Maybe one
> gloomy winter evening I will try to collect it, if it hasn't already
> been done so.
>
>>=20
>> It's not a dumb question when someone throws around big words like
>> "footprint" without backing it up. But I hope this answers your
>> question. ;)
>
> It did answer it, thanks!
>
> BR,
> Micha=C5=82
>
>>=20
>>=20
>> BR,
>> Jani.
>>=20
>>=20
>> PS. If you're interested in dependency rabbit holes, see also [2].
>>=20
>>=20
>> [1] For some values of "upstream" and "make"
>>=20
>> [2] https://lwn.net/ml/linux-kernel/YdIfz+LMewetSaEB@gmail.com/
>>=20
>>=20
>> >
>> > BR,
>> > Micha=C5=82
>> >
>> >>=20
>> >> Jani Nikula (6):
>> >>   drm/i915/bw: stop including <drm/drm_atomic.h> from bw headers
>> >>   drm/i915/display: stop including <drm/drm_util.h> from intel_displa=
y.h
>> >>   drm/i915/dsi: stop including <drm/drm_crtc.h> from intel_dsi.h
>> >>   drm/i915/dp: reduce includes in intel_dp_link_training.h
>> >>   drm/i915/dvo: reduce includes in intel_dvo_dev.h
>> >>   drm/xe/display: reduce intel_display_core.h include to
>> >>     intel_display_power.h
>> >>=20
>> >>  drivers/gpu/drm/i915/display/intel_bw.h               | 2 +-
>> >>  drivers/gpu/drm/i915/display/intel_dbuf_bw.h          | 2 +-
>> >>  drivers/gpu/drm/i915/display/intel_display.h          | 2 --
>> >>  drivers/gpu/drm/i915/display/intel_dp_link_training.h | 4 +---
>> >>  drivers/gpu/drm/i915/display/intel_dsi.h              | 1 -
>> >>  drivers/gpu/drm/i915/display/intel_dvo_dev.h          | 2 +-
>> >>  drivers/gpu/drm/xe/display/xe_display.c               | 2 +-
>> >>  7 files changed, 5 insertions(+), 10 deletions(-)
>> >>=20
>> >>=20
>> >> base-commit: b841fa3ee2ecdcd28da10327e886c22058464112
>> >> --=20
>> >> 2.47.3
>> >>=20
>>=20
>> --=20
>> Jani Nikula, Intel

--=20
Jani Nikula, Intel
