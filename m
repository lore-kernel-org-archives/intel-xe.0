Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A7B606A32A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 15:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nXtV6skm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDEE911231F;
	Wed,  2 Dec 2026 15:42:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2131F11232D;
 Wed,  2 Dec 2026 15:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796226164; x=1827762164;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=xE6zDoH12taYSjr1NSnQ4awb3qIZNLaryxuu8Aa8vbs=;
 b=nXtV6skmaMmkzMbWth+BBxy9aTkpNCEOKMhr3M810bPtzfVMSp7gCEuc
 dqfNI7ObTfl10Teik6DdeOjEFtjdO8RavGM8vAyZdIkHLZa7pL3mGJbpa
 oKA8GRyabukWwuxU2qBw/b7C0vs1fYmdoBqE10x/TFqPe/SFA69EaWpSp
 nSm34sFmDt3LxUX2RSE6K4j00jceNsGBqGaF2KkkLsP+wVMZU4dAA0I9Z
 aTpjR+ZelNHxAMH++ReAMIdPcUizFcN0Snvh1Y8/kK2Q6s781x/4BevjW
 iHmwAmU27BMYxfDtrKgLPjjNSFQPLrMt6a1OUYB5UG4ZH8XvFWQuYgG35 w==;
X-CSE-ConnectionGUID: gIA/+gsrRguAXl+jBhNytA==
X-CSE-MsgGUID: 2k1xbNAIQo6naVeI1LdxbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5120507"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5120507"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:44 -0800
X-CSE-ConnectionGUID: KiPxkEzBTW+oJR0Uj9PIzw==
X-CSE-MsgGUID: D8569HlPSeiGPxZ2eDkVFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13357131"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:42:42 -0800
Date: Wed, 2 Dec 2026 16:42:36 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
 =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@intel.com>
Subject: Re: [PATCH v1 2/4] drm/i915/display: s/vbt_firmware/i915_vbt/
Message-ID: <3k6bngyxpo7to7lhpgrj36mo7ier27wm5i7mjwx3dtb5g53cg7@fwtocuezo2tt>
References: <20261126180614.224327-1-michal.grzelak@linux.intel.com>
 <20261126180614.224327-3-michal.grzelak@linux.intel.com>
 <be71cd02d72d9c0ec10a4d143768236739d5c935@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <be71cd02d72d9c0ec10a4d143768236739d5c935@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 05:25:43PM GMT, Jani Nikula wrote:
> On Thu, 26 Nov 2026, Michał Grzelak <michal.grzelak@linux.intel.com> wrote:
> > There is a naming incosistency between debugfs file for capturing VBT
> > and module parameter for passing custom one. Stick to one convention of
> > naming it i915_vbt.
> 
> Please don't rename module parameters for the heck of it. It's a PITA
> for users. Internally to the kernel, you can rename stuff willy nilly,
> but user facing stuff is different.
> 
> Module parameters should *not* repeat the module name, anyway. Even less
> so for our display parameters which are shared between drivers.
> 
> This would now become i915.i915_vbt, xe.i915_vbt, or (future)
> intel-display.i915_vbt, depending on the driver.
> 
> Please drop the patch altogether.
> 
> The direction we're headed is prefixing the names of the display debugfs
> files intel_ instead of i915_. But even there it's just a PITA all over
> the place to rename i915_vbt to intel_vbt, because all the documentation
> and muscle memory everywhere is i915_vbt.
> 

Agreed on all. Just dropped the patch from my development branch.

BR,
Michał

> BR,
> Jani.
> 
> 
> >
> > Cc: Jani Nikula <jani.nikula@intel.com>
> > Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
> > Signed-off-by: Michał Grzelak <michal.grzelak@linux.intel.com>
> > ---
> >  drivers/gpu/drm/i915/display/intel_bios.c           | 2 +-
> >  drivers/gpu/drm/i915/display/intel_display_params.c | 2 +-
> >  drivers/gpu/drm/i915/display/intel_display_params.h | 2 +-
> >  3 files changed, 3 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/i915/display/intel_bios.c
> > index 01ba0372bbe47..9bd2bc2e042b4 100644
> > --- a/drivers/gpu/drm/i915/display/intel_bios.c
> > +++ b/drivers/gpu/drm/i915/display/intel_bios.c
> > @@ -3185,7 +3185,7 @@ static struct vbt_header *firmware_get_vbt(struct intel_display *display,
> >  {
> >  	struct vbt_header *vbt = NULL;
> >  	const struct firmware *fw = NULL;
> > -	const char *name = display->params.vbt_firmware;
> > +	const char *name = display->params.i915_vbt;
> >  	int ret;
> >  
> >  	if (!name || !*name)
> > diff --git a/drivers/gpu/drm/i915/display/intel_display_params.c b/drivers/gpu/drm/i915/display/intel_display_params.c
> > index 20398deaa4878..25390b7fe93ad 100644
> > --- a/drivers/gpu/drm/i915/display/intel_display_params.c
> > +++ b/drivers/gpu/drm/i915/display/intel_display_params.c
> > @@ -36,7 +36,7 @@ intel_display_param_named_unsafe(dmc_firmware_path, charp, 0400,
> >  	"DMC firmware path to use instead of the default one. "
> >  	"Use /dev/null to disable DMC and runtime PM.");
> >  
> > -intel_display_param_named_unsafe(vbt_firmware, charp, 0400,
> > +intel_display_param_named_unsafe(i915_vbt, charp, 0400,
> >  	"Load VBT from specified file under /lib/firmware");
> >  
> >  intel_display_param_named_unsafe(lvds_channel_mode, int, 0400,
> > diff --git a/drivers/gpu/drm/i915/display/intel_display_params.h b/drivers/gpu/drm/i915/display/intel_display_params.h
> > index 50096a5c961cb..a647f84743d20 100644
> > --- a/drivers/gpu/drm/i915/display/intel_display_params.h
> > +++ b/drivers/gpu/drm/i915/display/intel_display_params.h
> > @@ -24,7 +24,7 @@ struct drm_printer;
> >   */
> >  #define INTEL_DISPLAY_PARAMS_FOR_EACH(param) \
> >  	param(char *, dmc_firmware_path, NULL, 0400) \
> > -	param(char *, vbt_firmware, NULL, 0400) \
> > +	param(char *, i915_vbt, NULL, 0400) \
> >  	param(int, lvds_channel_mode, 0, 0400) \
> >  	param(int, panel_use_ssc, -1, 0600) \
> >  	param(int, vbt_sdvo_panel_type, -1, 0400) \
> 
> -- 
> Jani Nikula, Intel
