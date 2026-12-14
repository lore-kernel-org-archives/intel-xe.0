Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73561606A6AE
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NR0A5AIl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26D5B10F47B;
	Mon, 14 Dec 2026 11:21:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DC9A10F518;
 Mon, 14 Dec 2026 11:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797247303; x=1828783303;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=8xXTA/kh+R1OK9Infom+kkHnHVGLshGUSGJ6AQNXLm0=;
 b=NR0A5AIl9Th2Gr3l6ArpUnIYq6xtASZC9mu2QVPjiIZ4QXwDtm/fTCJm
 nDymZMuAB33cXHuN7RgqZtlBicp6zQgf3uM8DkQJXYjLcQ76mio0aILG3
 qf9ahf4YW6pLuYiibihR5K+DPed3LsJivZh/0vIH584I0Rov3Mk47vHKQ
 NL1aqbukkfKll7PFh8xBczvb9jODpzlGcbrDka8HXEHa+4x3Omgj27aOK
 kAfMkgtnSv/h9M9Tmac9y4SOrHv4BPp5HIgn/eb6bNzDcVt8m4JUtjWaF
 MGQeTgYIUTxoCvJifG0ef7pD5JTrynESBxU5VW/k4sNBu+cCfede7LpKa Q==;
X-CSE-ConnectionGUID: Z8XJ/DeaQwOODBbD7MqKAQ==
X-CSE-MsgGUID: d6pV6H30QUyTnHF8GIuhlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="127660"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="127660"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:21:43 -0800
X-CSE-ConnectionGUID: hy84Iy2mSky9NL6+rAPZhA==
X-CSE-MsgGUID: kOZFJc8yQzKezg/nihUjUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16400611"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.198])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:21:41 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Mark Rose <markrose@markrose.ca>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, Ville
 =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maarten Lankhorst <dev@lankhorst.se>
Subject: Re: [PATCH 1/4] drm/i915/display: stop using the configurable fence
 timeout
In-Reply-To: <20261213032343.9789-1-markrose@markrose.ca>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <1880e49c9270049d5dfd944a1cbf712d664d02aa.1789069102.git.jani.nikula@intel.com>
 <20261213032343.9789-1-markrose@markrose.ca>
Date: Mon, 14 Dec 2026 13:21:38 +0200
Message-ID: <8d73980917397fa18189c075d71c2f93dec806ba@intel.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026, Mark Rose <markrose@markrose.ca> wrote:
> Hi Jani,
>
> Since this went into v7.4-rc1, intel_atomic_commit_fence_wait() waits
> for each plane fence with dma_fence_wait(fence, false), and nothing else
> bounds that wait. The full wedge on display reset from 3aef9c94c02b
> signals every i915 fence, but it can't signal a fence from another
> driver: with a PRIME/dma-buf framebuffer whose exporter never signals,
> the commit now waits forever. In 7.3 it went ahead after
> i915_fence_timeout(), whose Kconfig entry describes it as the "Timeout
> for unsignaled foreign fences".
>
> The wait is in commit_tail, uninterruptible. A stuck flip freezes that
> CRTC. A stuck nonblocking modeset holds the ordered i915_modeset
> workqueue, and every later blocking modeset waits for it in
> flush_workqueue(), including the one from drm_atomic_helper_suspend(),
> so suspend hangs too.
>
> I see the aim is to match xe, which runs this same code and has always
> waited without a limit, so xe has the same exposure, and
> drm_atomic_helper_wait_for_fences() doesn't bound the wait either. Was
> that intended for foreign fences? If not, the options I see are to keep
> a timeout for foreign fences in both drivers, to time out and wedge, or
> to make the wait interruptible so the commit can be abandoned. I'm happy
> to test a patch on a Comet Lake laptop.
>
> Thanks,
> Mark
>
> ---
> This was found by an AI-assisted review (Claude) of the i915 driver,
> from the code; I have not reproduced a stuck fence on hardware yet.

See drivers/dma-buf/dma-fence.c, fence cross-driver contract:

- Fences must complete in a reasonable time.

- Drivers should not try to second guess timeout handling of fences from
  other drivers.

Please report back if you see an actual reproducible issue.


BR,
Jani.


-- 
Jani Nikula, Intel
