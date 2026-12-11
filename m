Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2A8606A690
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 10:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C1FrQ3h+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B24D81132D8;
	Fri, 11 Dec 2026 10:04:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB33A1132D8;
 Fri, 11 Dec 2026 10:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796983442; x=1828519442;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=X9FFngR69T+fD9rnG0mhXR337D+ogLXmeUSs4rY7daU=;
 b=C1FrQ3h+X7yOzqBnsmvReQqV0mtXnPaf9h1Ct1dLEm1FUNWCmqZKUIKa
 UuOBShF+DCSLpasPPp2X5CclDOq/9THD/Kuz3yChHYXO9xcduHHgAIB3N
 I37S3FoOML2eXWPEDGO9x5it+geDXeLnCiFLyD9hHF6Ivb4eMi3lhhirQ
 ShSMG2V0MMy1y/tHCQ3oqWcSJZiJm6eqQBdD2XEicUe4dBYHUcLoeKNmK
 Bd6K6Ug927NEM1d/M6BtGqELhW3QD/WP5VBVmwXp0AtYlmmYmZOrfdsoz
 mKtYdVWL26fYXmWbW+pq6vSgCtQgeryCPJKU8n4RMESTZgc+nsoh9WJp/ g==;
X-CSE-ConnectionGUID: Y3PjpVVwT5aGghwtF/PM7Q==
X-CSE-MsgGUID: io3J9iGyTL6Y5wrtP8mlog==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5850654"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5850654"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:04:01 -0800
X-CSE-ConnectionGUID: MfJ10nRCQOO9uv8HxmJxew==
X-CSE-MsgGUID: ka7JpgD0SzKb3Bp6BNvP3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15724340"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.187])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:03:59 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 0/6] drm/i915 and drm/xe include cleanups
In-Reply-To: <c7l75jidjpki7nzhhl6ae5lbo7sbies6d7amjney2as2aqfqdn@bugrsf2ndiue>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <cover.1796836312.git.jani.nikula@intel.com>
 <c7l75jidjpki7nzhhl6ae5lbo7sbies6d7amjney2as2aqfqdn@bugrsf2ndiue>
Date: Fri, 11 Dec 2026 12:03:56 +0200
Message-ID: <4a497d2e9e577584a18de43a073986bf73200d01@intel.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com> w=
rote:
> On Wed, Dec 09, 2026 at 07:12:26PM GMT, Jani Nikula wrote:
>> Reduce the include footprint a bit.
>
> sorry if it's a dumb question, but how do you measure footprint of
> include's? patch 6/6 indicates that should be correlated with number of
> lines per header file, but does it have any impact? I thought all this
> is compiled away.

In this particular case, it's just a gut feeling based on previous
scripted analysis over the years.

Functionally, yes, it's all compiled away.

However, to compile it away, you first have to preprocess *all* of it
for a compilation unit.

For patch 6/6, total number of preprocessed lines in a header:

- intel_display_core.h: 15861

- intel_display_power.h: 49214

More significantly, the recursive dependencies mean more headers that
cause the rebuild of the compilation units that include them.

For patch 6/6, total unique recursive dependencies in a header:

- intel_display_core.h: 673

- intel_display_power.h: 331

Change any of the headers that get recursively included, and the
compilation unit gets rebuilt, whether the change is meaningful for that
unit or not. In this case, clearly it is not because it builds and works
with less. It's just useless dependencies causing rebuilds.

I do a lot of 'git rebase -i upstream -x make' [1] while developing my
changes, I generally juggle those branches and commits a lot before
posting, and I really hate waiting for builds to complete. And it's just
a PITA if changing a header somewhere causes the entire driver to get
rebuild. So this is a fight I've chosen to fight over the years, and
whether people have actively noticed or not, it has had an impact on
build times.

It's not a dumb question when someone throws around big words like
"footprint" without backing it up. But I hope this answers your
question. ;)


BR,
Jani.


PS. If you're interested in dependency rabbit holes, see also [2].


[1] For some values of "upstream" and "make"

[2] https://lwn.net/ml/linux-kernel/YdIfz+LMewetSaEB@gmail.com/


>
> BR,
> Micha=C5=82
>
>>=20
>> Jani Nikula (6):
>>   drm/i915/bw: stop including <drm/drm_atomic.h> from bw headers
>>   drm/i915/display: stop including <drm/drm_util.h> from intel_display.h
>>   drm/i915/dsi: stop including <drm/drm_crtc.h> from intel_dsi.h
>>   drm/i915/dp: reduce includes in intel_dp_link_training.h
>>   drm/i915/dvo: reduce includes in intel_dvo_dev.h
>>   drm/xe/display: reduce intel_display_core.h include to
>>     intel_display_power.h
>>=20
>>  drivers/gpu/drm/i915/display/intel_bw.h               | 2 +-
>>  drivers/gpu/drm/i915/display/intel_dbuf_bw.h          | 2 +-
>>  drivers/gpu/drm/i915/display/intel_display.h          | 2 --
>>  drivers/gpu/drm/i915/display/intel_dp_link_training.h | 4 +---
>>  drivers/gpu/drm/i915/display/intel_dsi.h              | 1 -
>>  drivers/gpu/drm/i915/display/intel_dvo_dev.h          | 2 +-
>>  drivers/gpu/drm/xe/display/xe_display.c               | 2 +-
>>  7 files changed, 5 insertions(+), 10 deletions(-)
>>=20
>>=20
>> base-commit: b841fa3ee2ecdcd28da10327e886c22058464112
>> --=20
>> 2.47.3
>>=20

--=20
Jani Nikula, Intel
