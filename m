Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193EA606A32C
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 09:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a+9/AEkc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D57F210E221;
	Mon, 14 Dec 2026 09:44:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6126310E221
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 09:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797241488; x=1828777488;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=3ObRd3Jwx08PDtxneqhu6jv1Ogala5s8zk7T7r5//QI=;
 b=a+9/AEkccg7pm2x+HUZD43LA1cscjiO6X3IibApOEnm1A8OJHf+WZfH9
 5QjMOFDt6Z5syKgzSY1X0V2Sokp75EYEClva//QTM8ooPRsWS2gF5RKY6
 ebNR8xKBOTaU3EpmxKexNoUFkHuV0l3By+WGx+4zBDceqd/vBy8sY/wCx
 Vfc2x8U2v8pOYdCET3amDG7qoFQw1NvbvZOnIZVbfiwT8oWC6zYwo2BvQ
 LEQ8xQpYKWG6gLluesLJ8VNPcJ/IaIh8CRbJqqgDc7uWGJSFzXO8CSB5W
 T6Q5iegxc+nA7RUDUlCG0M/Z+MQ6cXopPvb6MeJ3cp7ZxnbZd34WlKmS0 g==;
X-CSE-ConnectionGUID: pf6j/VKxQZeEAgtrapZKQw==
X-CSE-MsgGUID: OSs7dx+OS5mU1A4orhvAjw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6182291"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6182291"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 01:44:48 -0800
X-CSE-ConnectionGUID: NPGXtZLrSvuB3RRSncCQuQ==
X-CSE-MsgGUID: pkinCtPNR6OJU4IijisooQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16612424"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 01:44:42 -0800
Date: Mon, 14 Dec 2026 10:44:35 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v1 1/1] drm/i915/buf_trans: fix NVL's default buf trans
 table for edp
Message-ID: <d2hanjppyl6xsyc4qli5bc46q247wj24xqjd3ggs3mdsu5ahq6@xmivv57ier2q>
References: <20261210103114.2557047-1-michal.grzelak@linux.intel.com>
 <20261210103114.2557047-2-michal.grzelak@linux.intel.com>
 <sashiko-outbox-260824@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-260824@kernel.org>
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:39:43AM GMT, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/i915/display: inverted use_edp_low_vswing() in
>   xe3plpd_get_lt_buf_trans()
> --
> 
> commit 581b767871abe87e5711630fe370118a2cc842aa
> Author: Michał Grzelak <michal.grzelak@linux.intel.com>
> 
> drm/i915/buf_trans: fix NVL's default buf trans table for edp
> 
> This commit updates xe3plpd_get_lt_buf_trans() to restrict the eDP buffer
> translation table to link rates below HBR3 and based on the panel's VBT
> vswing setting, falling back to the DP1.4 table otherwise.
> 
> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c b/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
> > index cc5912178d9cd..3cba97fdc50b6 100644
> > --- a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
> > @@ -1778,7 +1778,8 @@ xe3plpd_get_lt_buf_trans(struct intel_encoder *encoder,
> >  {
> >  	if (intel_crtc_has_dp_encoder(crtc_state) && intel_dp_is_uhbr(crtc_state))
> >  		return intel_get_buf_trans(&xe3plpd_lt_trans_uhbr, n_entries);
> > -	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP))
> > +	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP) &&
> > +		 !use_edp_low_vswing(encoder) && crtc_state->port_clock < 810000)
> >  		return intel_get_buf_trans(&xe3plpd_lt_trans_edp, n_entries);
> >  	else
> >  		return intel_get_buf_trans(&xe3plpd_lt_trans_dp14, n_entries);
> 
> [Severity: High]
> Is the !use_edp_low_vswing(encoder) check inverted?
> 
> use_edp_low_vswing() returns connector->panel.vbt.edp.low_vswing, which is
> true when low vswing is requested and false for high/default vswing,
> matching the other platform helpers in this file.
> 
> With the negation, eDP panels below HBR3 that request high vswing still
> select the low-vswing xe3plpd_lt_trans_edp table, while panels requesting
> low vswing get the higher-vswing xe3plpd_lt_trans_dp14 table.

Yes, it is inverted. Need to correct it.

BR,
Michał

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210103114.2557047-1-michal.grzelak@linux.intel.com?part=1
