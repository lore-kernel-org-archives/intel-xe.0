Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7393606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fqkt2D88
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACC88112B89;
	Thu,  3 Dec 2026 20:07:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33E7B112B85;
 Thu,  3 Dec 2026 20:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328471; x=1827864471;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=AxGwQhCZlBtJBvMKsEGEBWX6aYGqWkjWArB5v7r55zk=;
 b=Fqkt2D88/TFupKSzpJ9MoIzSThOhvtS7emCvHzB6wd10gdLfNW+yNA6j
 4YIVwH4bwcSGeQy8rEOVj2ADNEOJkgUipGQRCS+qbqgKLtG7RqSOBX/j7
 FDA05UTBgS/ATpmT1JRSFE+kMpplyZF0/oMNindtPtuaxs0MGlhVtbnRC
 vYnPSz50hlmCkcOtBiK/Ds3sZ5Ap17npud68lt2CdpQMsMa1MAjLZ0pfE
 Qw82fjm7BOWHXKhv0O4ZZ9m6rzuwHG77JBkN0rYW+7jwGQnvNY5JKzgdL
 z/+m3axEQzloIR/R4rkrkhA4DFHTcgtE3aq4o6bp2Y/oScQLfHfwLo1nu g==;
X-CSE-ConnectionGUID: PDq9EBJFTF268uLdupMzJA==
X-CSE-MsgGUID: ucw2Kc5RSF+DXXfZ3UISxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5299391"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5299391"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:07:50 -0800
X-CSE-ConnectionGUID: NlE6YFxLRpGyavXwzmI52g==
X-CSE-MsgGUID: 3FAPJQRKSJiCNVXuv4sKpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14180354"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:07:49 -0800
Date: Thu, 3 Dec 2026 21:07:43 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 0/9] drm/i915: Eliminate foo_state->state pointer usage
Message-ID: <z3klceg46retasrenkkzmds4mvmqqnljshc6vlsz6mz4pobp4h@l4gzwrdsnwfy>
References: <20261123225139.23087-1-ville.syrjala@linux.intel.com>
 <awTGJ81kc4gvIk4s@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <awTGJ81kc4gvIk4s@intel.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 01:03:03AM GMT, Ville Syrjälä wrote:
> On Tue, Nov 24, 2026 at 12:51:30AM +0200, Ville Syrjala wrote:
> > From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> > 
> > The foo_state->state pointer is dangerous. Stop using it
> > as much as possible. I think we're down to one use after
> > this, but eliminating that one requires drm subsystem wide
> > changes.
> 
> Actually there are a few more. Some also require drm core/driver
> changes, one is in some broken PSR w/a code that probably just
> needs to get axed, and a few are in the ILK watermark
> intel_atomic_crtc_state_for_each_plane_state() macro that
> definitely needs to get nuked.

yeah.. are intel_prepare_plane_fb() and intel_cleanup_plane_fb()
relevant here? Asking because they also use uapi.state, but I don't
know if it is a completely different story since it is derived from
drm_plane_state.

BR,
Michał

> 
> > 
> > Ville Syrjälä (9):
> >   drm/i915/ddi: Pass the atomic state to
> >     intel_ddi_port_sync_transcoders()
> >   drm/i915/mst: Pass the full atomic state to
> >     intel_dp_mtp_tu_compute_config()
> >   drm/i915/hdmi: Pass the full atomic state to intel_hdmi_bpc_possible()
> >   drm/i915/fdi: Pass the full atomic state to ilk_check_fdi_lanes()
> >   drm/i915/hdcp: Pass the full atomic state to intel_hdcp_atomic_check()
> >   drm/i915/global_state: Pass the full atomic state into
> >     intel_atomic_{lock,serialize}_global_state()
> >   drm/i915/global_state: Store the display in the global object and use
> >     it
> >   drm/i915/global_state: Remove the obj_state->state footgun
> >   drm/i915/sdvo: Add a FIXME about the connector_state->state footgun
> > 
> >  drivers/gpu/drm/i915/display/g4x_hdmi.c       |   2 +-
> >  drivers/gpu/drm/i915/display/intel_atomic.c   |   2 +-
> >  drivers/gpu/drm/i915/display/intel_bw.c       |  25 ++--
> >  drivers/gpu/drm/i915/display/intel_cdclk.c    |  18 +--
> >  drivers/gpu/drm/i915/display/intel_dbuf_bw.c  |   2 +-
> >  drivers/gpu/drm/i915/display/intel_ddi.c      |   9 +-
> >  drivers/gpu/drm/i915/display/intel_dp.c       | 109 +++++++++++-------
> >  drivers/gpu/drm/i915/display/intel_dp.h       |   6 +-
> >  drivers/gpu/drm/i915/display/intel_dp_mst.c   |  63 +++++-----
> >  drivers/gpu/drm/i915/display/intel_dp_mst.h   |   3 +-
> >  drivers/gpu/drm/i915/display/intel_fdi.c      |  22 ++--
> >  .../gpu/drm/i915/display/intel_global_state.c |  14 +--
> >  .../gpu/drm/i915/display/intel_global_state.h |   8 +-
> >  drivers/gpu/drm/i915/display/intel_hdcp.c     |   6 +-
> >  drivers/gpu/drm/i915/display/intel_hdcp.h     |   4 +-
> >  drivers/gpu/drm/i915/display/intel_hdmi.c     |  56 +++++----
> >  drivers/gpu/drm/i915/display/intel_hdmi.h     |   7 +-
> >  drivers/gpu/drm/i915/display/intel_pmdemand.c |   4 +-
> >  drivers/gpu/drm/i915/display/intel_sdvo.c     |   4 +
> >  drivers/gpu/drm/i915/display/skl_watermark.c  |  16 +--
> >  20 files changed, 218 insertions(+), 162 deletions(-)
> > 
> > -- 
> > 2.56.1
> 
> -- 
> Ville Syrjälä
> Intel
