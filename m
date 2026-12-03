Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9032606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fZmw1ma0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75740112B96;
	Thu,  3 Dec 2026 20:10:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 247F5112B8B;
 Thu,  3 Dec 2026 20:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328645; x=1827864645;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=gOu8ciW86fXeh2fApxB3o84xlS0THSOYnGtDFb8JH5w=;
 b=fZmw1ma0cOTwA9/GDORDHsQ73kxoYqpgKn6iDiZo5MVRaTm8mvl+wYZT
 f2JiJStp7+oPSrIXlpj9AUMkEo4QCPrpd3V95bizV8YxJRREzgwpLKq+p
 on8kkm5lqBM0TXDwbdO1DN2W15vGrtMRrZVWJuWFPu2hkxhXBBGfC6eMc
 n3+vUEckTPV+VIk1W6FqPk+lIJE9RfCXyByfrgKpTRd4gsRg+Pdbp7c0F
 NQaNG4JAL10FH77BTzxYjHrSTZhZ4+WfrH9i6Q9xOF85HB/EnoCJQjir0
 7ZhP9OeH8sC0cPq8FyJmcJY1kAfIoQMt5o9LsIJAt7CR4K9Dk7zQ0QK7+ A==;
X-CSE-ConnectionGUID: +wgnWVunSp26itTseP1fyw==
X-CSE-MsgGUID: IH4TJsj1SCu1qCbFu8PefA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5299579"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5299579"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:44 -0800
X-CSE-ConnectionGUID: EMSc+lwvSB+NK4GhLrs7KA==
X-CSE-MsgGUID: Dj/TbgvkQsCJvcmwv0bnQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14180551"
Received: from ncintean-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.190])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:42 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 0/9] drm/i915: Eliminate foo_state->state pointer usage
In-Reply-To: <20261123225139.23087-1-ville.syrjala@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261123225139.23087-1-ville.syrjala@linux.intel.com>
Date: Thu, 03 Dec 2026 22:10:38 +0200
Message-ID: <1044378bb630d859238804c4ab5683a4cc4921f3@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 24 Nov 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> From: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
>
> The foo_state->state pointer is dangerous. Stop using it
> as much as possible. I think we're down to one use after
> this, but eliminating that one requires drm subsystem wide
> changes.

Acked-by: Jani Nikula <jani.nikula@intel.com>

>
> Ville Syrj=C3=A4l=C3=A4 (9):
>   drm/i915/ddi: Pass the atomic state to
>     intel_ddi_port_sync_transcoders()
>   drm/i915/mst: Pass the full atomic state to
>     intel_dp_mtp_tu_compute_config()
>   drm/i915/hdmi: Pass the full atomic state to intel_hdmi_bpc_possible()
>   drm/i915/fdi: Pass the full atomic state to ilk_check_fdi_lanes()
>   drm/i915/hdcp: Pass the full atomic state to intel_hdcp_atomic_check()
>   drm/i915/global_state: Pass the full atomic state into
>     intel_atomic_{lock,serialize}_global_state()
>   drm/i915/global_state: Store the display in the global object and use
>     it
>   drm/i915/global_state: Remove the obj_state->state footgun
>   drm/i915/sdvo: Add a FIXME about the connector_state->state footgun
>
>  drivers/gpu/drm/i915/display/g4x_hdmi.c       |   2 +-
>  drivers/gpu/drm/i915/display/intel_atomic.c   |   2 +-
>  drivers/gpu/drm/i915/display/intel_bw.c       |  25 ++--
>  drivers/gpu/drm/i915/display/intel_cdclk.c    |  18 +--
>  drivers/gpu/drm/i915/display/intel_dbuf_bw.c  |   2 +-
>  drivers/gpu/drm/i915/display/intel_ddi.c      |   9 +-
>  drivers/gpu/drm/i915/display/intel_dp.c       | 109 +++++++++++-------
>  drivers/gpu/drm/i915/display/intel_dp.h       |   6 +-
>  drivers/gpu/drm/i915/display/intel_dp_mst.c   |  63 +++++-----
>  drivers/gpu/drm/i915/display/intel_dp_mst.h   |   3 +-
>  drivers/gpu/drm/i915/display/intel_fdi.c      |  22 ++--
>  .../gpu/drm/i915/display/intel_global_state.c |  14 +--
>  .../gpu/drm/i915/display/intel_global_state.h |   8 +-
>  drivers/gpu/drm/i915/display/intel_hdcp.c     |   6 +-
>  drivers/gpu/drm/i915/display/intel_hdcp.h     |   4 +-
>  drivers/gpu/drm/i915/display/intel_hdmi.c     |  56 +++++----
>  drivers/gpu/drm/i915/display/intel_hdmi.h     |   7 +-
>  drivers/gpu/drm/i915/display/intel_pmdemand.c |   4 +-
>  drivers/gpu/drm/i915/display/intel_sdvo.c     |   4 +
>  drivers/gpu/drm/i915/display/skl_watermark.c  |  16 +--
>  20 files changed, 218 insertions(+), 162 deletions(-)

--=20
Jani Nikula, Intel
