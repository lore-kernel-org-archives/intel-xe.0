Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E62606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 18:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FAv4Q2fy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1052F10EC3E;
	Wed,  9 Dec 2026 18:02:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10AF310EC3E;
 Wed,  9 Dec 2026 18:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796839321; x=1828375321;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=M/rbS4RlE8ONoDpbFlNXfYrath8Cs5yTyqKtVBUBxkQ=;
 b=FAv4Q2fyZ1jTn+HCj95k3aerrdfi5iah2Tmq6J0Pm/r6v/moyPpVwg9b
 xW55Yox6YbAafSmephk1GEXlZ6QvQKPFjnh4rQEINgxhnr0TezdHQa4Cf
 rX9Tb+AiJX+ZxGOUr+0pviBNztgSo7GbUTtU2Lf62vSil5LsIKF2R3P1S
 b8py8mHHpuaGjUrJ7Hn5zErYkMEAFGXj2BLU69n677Rx61Gs0pGt5q41t
 Z6zt5jez3fgpGbxKgkCpzg6k8RgQl0sBMLZWErcc+wcOO1SY+c8k49cI8
 apL+dDTTZsUd/g1xEwhckIBv6IfN5v1XjMeQyCoEXHmmF7XKEYKW3ZPzf w==;
X-CSE-ConnectionGUID: pmgq7UBvTEWPmSNu4AWo/g==
X-CSE-MsgGUID: /iaOCoZ4StqwKwHT5eRl/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5931194"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5931194"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:02:01 -0800
X-CSE-ConnectionGUID: 6diIvI8jTACO3WbCRQ07lg==
X-CSE-MsgGUID: X/b5LrlDTNyPtJLba7EOxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6839642"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.140])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:01:59 -0800
Date: Wed, 9 Dec 2026 20:01:55 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Mika Kahola <mika.kahola@intel.com>
Cc: intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
Subject: Re: [PATCH v4 0/4] drm/i915/display: Fix DSB timeouts with PSR2 and
 joiner
Message-ID: <axmXk0xDLlNKntt9@intel.com>
References: <20261207145541.1667401-1-mika.kahola@intel.com>
 <cover.1796827660.git.mika.kahola@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cover.1796827660.git.mika.kahola@intel.com>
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:51:04PM +0000, Mika Kahola wrote:
> This is an updated version of [1] with the following changes:
> 
> - Patch 1 is new. The final watermarks are now recomputed for the
>   pipes that the ddb allocation adds to the atomic state. Patch 2 adds
>   the joined pipes at that point as well, so they need it too
>   (Sashiko).
> 
> - Patch 4 (patch 3 in v3) no longer limits the deferred vblank wait to
>   the PSR trans push. Without that, non-PSR and pre-Xe2 joined pipes
>   were still committed a frame apart (Sashiko).
> 
> - Rebased on the current drm-tip.
> 
> Patches 2 and 3 (patches 1 and 2 in v3) are unchanged.

The commit order stuff looks super sketchy, and I think sashiko
also picked that up. I think we need to keep the push+joiner combo
disabled for now.

> 
> [1] https://lore.kernel.org/intel-xe/20261207145541.1667401-1-mika.kahola@intel.com/
> 
> Mika Kahola (4):
>   drm/i915/wm: Recompute the final watermarks for pipes added by the ddb
>     code
>   drm/i915/wm: Keep joined pipes together when the ddb changes
>   drm/i915/display: Leave the PSR frame change to the joiner primary
>   drm/i915/display: Wait for the ddb update after the joiner primary
>     commits
> 
>  drivers/gpu/drm/i915/display/intel_display.c | 78 +++++++++++++++++---
>  drivers/gpu/drm/i915/display/intel_display.h |  1 +
>  drivers/gpu/drm/i915/display/intel_psr.c     |  4 +
>  drivers/gpu/drm/i915/display/intel_vrr.c     |  5 ++
>  drivers/gpu/drm/i915/display/skl_watermark.c | 16 +++-
>  5 files changed, 91 insertions(+), 13 deletions(-)
> 
> -- 
> 2.43.0

-- 
Ville Syrjälä
Intel
