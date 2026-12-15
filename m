Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA67D606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 16:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AF7mDeBF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5F7010ED1E;
	Tue, 15 Dec 2026 16:35:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16F6510ED1E;
 Tue, 15 Dec 2026 16:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797352520; x=1828888520;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=kCmxiQdHf53sRUGz1xSOVbVxo3Nb2HplIqEio7WXva4=;
 b=AF7mDeBF06OmE0yZoWWgquzdA+ng+FxCccvSiDSJV5At45JNUbhLrwdI
 dkBg9qAluaOa1Y05L4uOlLJ3uQpQXaqu+evnpoOZVh5Acyv/VKiqxqJiQ
 Fh2pLIHQtHenw01LPVAwS6UDeA3LOS88CRnqWATapPaKeqfoYjKmRyMpJ
 BpLkf7u/FSS/m6RhCRSI12PMX46hqI7HLhQBqqJE9swJu8PnUOKO2wg20
 P1rd4f054fScCL1sGeD21M3z+h6TIRTCt6FCxWH89sXlMxVuKXEieWk53
 5NLiAKhf5uby+4b8Ds89z1uTlb4lyyk+MhWmx52uH8bjhBWbM37xdUnxs A==;
X-CSE-ConnectionGUID: RLiFLHjmSOKy/B59yNGd7g==
X-CSE-MsgGUID: mUtiuAfxRoWxUh1hFaAvsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6431695"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6431695"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 08:35:19 -0800
X-CSE-ConnectionGUID: 4wJhY3JbQEi/iDkr35TH/Q==
X-CSE-MsgGUID: PCauavPrR0yf465eRWsNNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17169834"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.164])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 08:35:17 -0800
Date: Tue, 15 Dec 2026 18:35:12 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 1/4] drm/i915: Call
 intel_display_driver_mmio_suspend_late() during system suspend
Message-ID: <ayFsQFmGmkQkJxy3@intel.com>
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
 <sashiko-outbox-271007@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-271007@kernel.org>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 03:49:08PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/i915: intel_display_driver_mmio_suspend_late() runs on
>   suspend failure
> --
> 
> commit 5f7e7b2fb964ed53c7fa880f79ea6a16325b5232
> Author: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> drm/i915: Call intel_display_driver_mmio_suspend_late() during system suspend
> 
> This commit adds a call to intel_display_driver_mmio_suspend_late() in
> i915_drm_suspend_late() to align system suspend with runtime suspend.
> 
> > diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
> > index 017871b9aaa2d..0fbde92b5eaf2 100644
> > --- a/drivers/gpu/drm/i915/i915_driver.c
> > +++ b/drivers/gpu/drm/i915/i915_driver.c
> > @@ -1137,6 +1137,8 @@ static int i915_drm_suspend_late(struct drm_device *dev, bool hibernation)
> >  	if (!dev_priv->uncore.user_forcewake_count)
> >  		intel_runtime_pm_driver_release(rpm);
> >  
> > +	intel_display_driver_mmio_suspend_late(display);
> > +
> >  	return ret;
> >  }
> 
> [Severity: Low]
> Should intel_display_driver_mmio_suspend_late() be skipped when
> vlv_suspend_complete() fails?
> 
> When vlv_suspend_complete() returns an error, i915_drm_suspend_late()
> rolls back display suspend via intel_display_driver_pm_resume_early()
> but still falls through here.  Because suspend is aborted, the paired
> intel_display_driver_mmio_resume_early() does not run.
> 
> If an unclaimed access is latched, intel_de_arm_unclaimed_mmio_detection()
> logs a misleading suspend error, enables oneshot reporting, and clears
> display->mmio.unclaimed_mmio_check despite the rollback.  By contrast,
> i915_pm_runtime_suspend() returns early on failure and skips this call.

I've been tempted to just kill the entire vlv_suspend_complete() error
handling. It should never happen so it's just dead code that complicates
things for no good reason.

-- 
Ville Syrjälä
Intel
