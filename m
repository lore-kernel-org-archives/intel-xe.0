Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA12606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 14:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QRZv6ZvG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72F6510E584;
	Tue, 22 Dec 2026 14:43:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BB4310E550;
 Tue, 22 Dec 2026 14:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797950575; x=1829486575;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=LqfyJu/bjTgt28wDinjOh04XFSTHfyKMOoYSeaz0omU=;
 b=QRZv6ZvGx1HAlUabdMBoYlMxSZUbGN+pBAqhSSPB2Ix5GQdVkCU4yYZt
 OndBCSm25f4xsRf/J7FDA61mh5gAaTxbXjp7rolvFZduWnXYRy68iaaCk
 Y8xkBaKusd67DQkAmCimm6A6GHsqtAHMMQRq8VJaU143/v+WS0HwYha6A
 CSSlWTal7Kkr0h1qHGepEVorh6DvO1MgiLr37sQ0MWnmOVvDuYD43QWTg
 C59lYZj3PWcdAtUmXwmIb2qF58tOjy1o5AAOXTDAeg2LdHi/D3jRjUruT
 PcW06A9G9UnCL1oKOPt6Jwen3DK5TNN8P7/J/U5MCVDAngcsgfmL/iLM3 Q==;
X-CSE-ConnectionGUID: SqhPJbqMSTOBp1/jkmLgCA==
X-CSE-MsgGUID: hzY4YcWkQrusu/S+cQ/PBw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7122798"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7122798"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:42:54 -0800
X-CSE-ConnectionGUID: M9rp/xCuReqYxTzc7w+Rdg==
X-CSE-MsgGUID: gJHU1FuTQCCTU5PVVoJGAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19001354"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.95])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:42:52 -0800
Date: Tue, 22 Dec 2026 16:42:47 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 Xizhe Tang <xizheTang2005@163.com>
Subject: Re: [PATCH 3/3] drm/i915/vrr:
 s/intel_vrr_possible()/has_vrr_tg_timings()/
Message-ID: <ayqMZwEAv-_c_3DF@intel.com>
References: <20260923164321.9230-1-ville.syrjala@linux.intel.com>
 <20260923164321.9230-3-ville.syrjala@linux.intel.com>
 <ca4a9abe-3a1d-4446-abae-b1c9d6bc0934@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca4a9abe-3a1d-4446-abae-b1c9d6bc0934@intel.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 07:18:36PM +0530, Nautiyal, Ankit K wrote:
> 
> On 9/23/2026 10:13 PM, Ville Syrjala wrote:
> > From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> >
> > Several places in the VRR code are using intel_vrr_possible() as
> > an indication whether whether we should program the VRR timing
> > generator registers or not. While the implementation is correct
> > the function name is very confusing. Rename the function to
> > has_vrr_tg_timings(), and make it static as it's no longer needed
> > outside intel_vrr.c.
> >
> > Cc: Xizhe Tang <xizheTang2005@163.com>
> > Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
> > Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> Makes sense to rename intel_vrr_possible.
> 
> (Nit: "whether whether" in the commit message.)
> 
> Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

Thanks. I pushed the series.

> 
> 
> As an aside, (not directly related to this patch) we currently do not 
> have explicitly track which timing generator is used and in which mode. 
> It is implied by the platform, vrr.enable, and the fixed_rr helper.
> 
> Can we have member to track this. e.g the VRR TG mode: fixed_rr, vrr, 
> cmrr or none(legacy TG is used)?

Something like that could probably make sense. Not quite sure
how it should look though since the actual TG we use is rather
dynamic for the !always_use_vrr_tg() case.

One simple approach I've been thinking of maybe doing is just
converting always_use_vrr_tg() into crtc_state->always_use_vrr_tg.
Currently testing always_use_vrr_tg() on pre-PTL is rather dodgy
since the GOP always boots with the legacy TG and we don't really
do a controlled switch over to the VRR TG. If we had
crtc_state->always_use_vrr_tg we might eg. just force a full
modeset when it changes.

> 
> 
> Regards,
> 
> Ankit
> 
> 
> > ---
> >   drivers/gpu/drm/i915/display/intel_vrr.c | 12 ++++++------
> >   drivers/gpu/drm/i915/display/intel_vrr.h |  1 -
> >   2 files changed, 6 insertions(+), 7 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
> > index bb2bfa8e76e2..2141462fcbcb 100644
> > --- a/drivers/gpu/drm/i915/display/intel_vrr.c
> > +++ b/drivers/gpu/drm/i915/display/intel_vrr.c
> > @@ -98,7 +98,7 @@ bool intel_vrr_is_in_range(struct intel_connector *connector, int vrefresh)
> >   		vrefresh <= info->monitor_range.max_vfreq;
> >   }
> >   
> > -bool intel_vrr_possible(const struct intel_crtc_state *crtc_state)
> > +static bool has_vrr_tg_timings(const struct intel_crtc_state *crtc_state)
> >   {
> >   	return crtc_state->vrr.flipline;
> >   }
> > @@ -383,7 +383,7 @@ void intel_vrr_set_fixed_rr_timings(const struct intel_crtc_state *crtc_state,
> >   {
> >   	struct intel_display *display = to_intel_display(crtc_state);
> >   
> > -	if (!intel_vrr_possible(crtc_state))
> > +	if (!has_vrr_tg_timings(crtc_state))
> >   		return;
> >   
> >   	intel_vrr_set_cmrr_timings(crtc_state, transcoder);
> > @@ -623,7 +623,7 @@ void intel_vrr_compute_guardband(struct intel_crtc_state *crtc_state)
> >   	struct drm_display_mode *pipe_mode = &crtc_state->hw.pipe_mode;
> >   	int guardband;
> >   
> > -	if (!intel_vrr_possible(crtc_state))
> > +	if (!has_vrr_tg_timings(crtc_state))
> >   		return;
> >   
> >   	if (intel_vrr_use_optimized_guardband(crtc_state))
> > @@ -695,7 +695,7 @@ void intel_vrr_set_transcoder_timings(const struct intel_crtc_state *crtc_state)
> >   		intel_de_rmw(display, CHICKEN_TRANS(display, cpu_transcoder),
> >   			     0, PIPE_VBLANK_WITH_DELAY);
> >   
> > -	if (!intel_vrr_possible(crtc_state)) {
> > +	if (!has_vrr_tg_timings(crtc_state)) {
> >   		intel_de_write(display,
> >   			       TRANS_VRR_CTL(display, cpu_transcoder), 0);
> >   		return;
> > @@ -1040,7 +1040,7 @@ void intel_vrr_transcoder_enable(const struct intel_crtc_state *crtc_state)
> >   
> >   	intel_vrr_set_transcoder_timings(crtc_state);
> >   
> > -	if (!intel_vrr_possible(crtc_state))
> > +	if (!has_vrr_tg_timings(crtc_state))
> >   		return;
> >   
> >   	if (intel_vrr_always_use_vrr_tg(display))
> > @@ -1051,7 +1051,7 @@ void intel_vrr_transcoder_disable(const struct intel_crtc_state *old_crtc_state)
> >   {
> >   	struct intel_display *display = to_intel_display(old_crtc_state);
> >   
> > -	if (!intel_vrr_possible(old_crtc_state))
> > +	if (!has_vrr_tg_timings(old_crtc_state))
> >   		return;
> >   
> >   	if (intel_vrr_always_use_vrr_tg(display))
> > diff --git a/drivers/gpu/drm/i915/display/intel_vrr.h b/drivers/gpu/drm/i915/display/intel_vrr.h
> > index f04e81593d99..b56aacb031fb 100644
> > --- a/drivers/gpu/drm/i915/display/intel_vrr.h
> > +++ b/drivers/gpu/drm/i915/display/intel_vrr.h
> > @@ -19,7 +19,6 @@ enum transcoder;
> >   
> >   bool intel_vrr_is_capable(struct intel_connector *connector);
> >   bool intel_vrr_is_in_range(struct intel_connector *connector, int vrefresh);
> > -bool intel_vrr_possible(const struct intel_crtc_state *crtc_state);
> >   void intel_vrr_check_modeset(struct intel_atomic_state *state);
> >   void intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
> >   			      struct drm_connector_state *conn_state);

-- 
Ville Syrjälä
Intel
