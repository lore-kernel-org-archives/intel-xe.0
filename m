Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389C1606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 22:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eatrvUe5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2095113488;
	Thu, 17 Dec 2026 22:55:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE7AB113495
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 22:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797548145; x=1829084145;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=/A7lmU+deIxmWA/yWPJ+OfOoYaCcoET6sFyh/fQKBy4=;
 b=eatrvUe5Wz1wAwMkX89ojgDNHS7lQoD3lArre65rdXbTswUDAeBUfbTG
 LD16W7glRWdIDBsNcOMG1XiTh6mJAnWfOOxISTxiBGjGGgjeHyFb0C4kK
 td7p1UJCqFg8+jXjwBaVhFuiX3TFZaHdjeqK6FdA9FQ+x0G8yFwOVzasr
 LWXNgzdFtSsWizVQn0FN/f2jnq8pVGUezEJXoSset3Gkxsy/9woBnXKFZ
 SoZIZvzQJ9b+iSKZhsSui1USz39RTN0GckQDrqzjJcqDr2pFMuj/i1ubw
 PKVrUKTkvuGXPmiXJ+eBf+GXFwvKF8ELkb3+KZrKrxIHBRfabudC+QhEN Q==;
X-CSE-ConnectionGUID: ZGvhoXYHRGWxLuM4qTTyFw==
X-CSE-MsgGUID: nmd08gEoQkyluRmyoPJ7rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6555189"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6555189"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:55:45 -0800
X-CSE-ConnectionGUID: P5YG8Wr2RJqyoCX57l77+g==
X-CSE-MsgGUID: RXULgNG1SieMrWeAbpcu/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18107878"
Received: from slindbla-desk.ger.corp.intel.com (HELO localhost)
 ([10.245.245.235])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:55:44 -0800
Date: Fri, 18 Dec 2026 00:55:38 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: Re: =?utf-8?B?4pyXIFhlLkNJLkJBVDogZmFpbHVy?= =?utf-8?Q?e_fo?=
 =?utf-8?Q?r?= drm/xe: Enable unclaimed register detection on xe for LNL+
Message-ID: <ayRoarVJYftX_fsw@intel.com>
References: <20261217131737.11292-1-ville.syrjala@linux.intel.com>
 <179751938256.22211.17799662890741253378@4e37c511c3a2>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179751938256.22211.17799662890741253378@4e37c511c3a2>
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:56:22PM -0000, Patchwork wrote:
> == Series Details ==
> 
> Series: drm/xe: Enable unclaimed register detection on xe for LNL+
> URL   : https://patchwork.freedesktop.org/series/182013/
> State : failure
> 
> == Summary ==
> 
> CI Bug Log - changes from xe-6400-be513b0023ecc95c7444fce833860e7ff68927f7_BAT -> xe-pw-182013v1_BAT
> ====================================================
> 
> Summary
> -------
> 
>   **FAILURE**
> 
>   Serious unknown changes coming with xe-pw-182013v1_BAT absolutely need to be
>   verified manually.
>   
>   If you think the reported changes have nothing to do with the changes
>   introduced in xe-pw-182013v1_BAT, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
>   to document this new failure mode, which will reduce false positives in CI.
> 
>   
> 
> Participating hosts (0 -> 15)
> ------------------------------
> 
>   Additional (15): bat-bmg-1 bat-lnl-2 bat-ptl-1 bat-ptl-2 bat-ptl-vm bat-lnl-1 bat-bmg-vm bat-atsm-2 bat-bmg-3 bat-wcl-1 bat-wcl-2 bat-bmg-2 bat-nvls-1 bat-nvls-2 bat-adlp-7 
> 
> Possible new issues
> -------------------
> 
>   Here are the unknown changes that may have been introduced in xe-pw-182013v1_BAT:
> 
> ### IGT changes ###
> 
> #### Possible regressions ####
> 
>   * igt@kms_force_connector_basic@force-edid:
>     - bat-wcl-2:          NOTRUN -> [ABORT][1]
>    [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-wcl-2/igt@kms_force_connector_basic@force-edid.html
> 
>   * igt@xe_module_load@load:
>     - bat-wcl-1:          NOTRUN -> [ABORT][2]
>    [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-wcl-1/igt@xe_module_load@load.html

<4> [69.536214] xe 0000:00:02.0: [drm] Unclaimed read from register 0x490a4

That's the 3D LUT. Need to get the fixes for that merged...

> 
>   
> Known issues
> ------------
> 
>   Here are the changes found in xe-pw-182013v1_BAT that come from known issues:
> 
> ### IGT changes ###
> 
> #### Issues hit ####
> 
>   * igt@fbdev@eof:
>     - bat-ptl-1:          NOTRUN -> [SKIP][3] ([Intel XE#5773]) +4 other tests skip
>    [3]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@fbdev@eof.html
> 
>   * igt@fbdev@info:
>     - bat-atsm-2:         NOTRUN -> [SKIP][4] ([Intel XE#2134]) +4 other tests skip
>    [4]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@fbdev@info.html
> 
>   * igt@fbdev@nullptr:
>     - bat-bmg-2:          NOTRUN -> [SKIP][5] ([Intel XE#2134]) +4 other tests skip
>    [5]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-2/igt@fbdev@nullptr.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][6] ([Intel XE#2134]) +4 other tests skip
>    [6]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@fbdev@nullptr.html
> 
>   * igt@fbdev@write:
>     - bat-wcl-2:          NOTRUN -> [SKIP][7] ([Intel XE#7241]) +4 other tests skip
>    [7]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-wcl-2/igt@fbdev@write.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][8] ([Intel XE#8742]) +4 other tests skip
>    [8]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@fbdev@write.html
> 
>   * igt@kms_addfb_basic@addfb25-y-tiled-small-legacy:
>     - bat-ptl-1:          NOTRUN -> [SKIP][9] ([Intel XE#5765])
>    [9]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
>     - bat-lnl-1:          NOTRUN -> [SKIP][10] ([Intel XE#1466])
>    [10]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
>     - bat-wcl-2:          NOTRUN -> [SKIP][11] ([Intel XE#7245])
>    [11]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-wcl-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
>     - bat-bmg-2:          NOTRUN -> [SKIP][12] ([Intel XE#2233])
>    [12]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
>     - bat-bmg-1:          NOTRUN -> [SKIP][13] ([Intel XE#2233])
>    [13]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-1/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
>     - bat-nvls-1:         NOTRUN -> [SKIP][14] ([Intel XE#8757])
>    [14]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][15] ([Intel XE#8757])
>    [15]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][16] ([Intel XE#1466] / [Intel XE#2235])
>    [16]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
>     - bat-ptl-2:          NOTRUN -> [SKIP][17] ([Intel XE#5765])
>    [17]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html
> 
>   * igt@kms_addfb_basic@invalid-set-prop-any:
>     - bat-atsm-2:         NOTRUN -> [SKIP][18] ([i915#6077]) +30 other tests skip
>    [18]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@kms_addfb_basic@invalid-set-prop-any.html
> 
>   * igt@kms_cursor_legacy@basic-flip-after-cursor-atomic:
>     - bat-atsm-2:         NOTRUN -> [SKIP][19] ([Intel XE#1024] / [Intel XE#782] / [Intel XE#947]) +5 other tests skip
>    [19]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@kms_cursor_legacy@basic-flip-after-cursor-atomic.html
> 
>   * igt@kms_cursor_legacy@basic-flip-after-cursor-legacy:
>     - bat-bmg-2:          NOTRUN -> [SKIP][20] ([Intel XE#2489] / [Intel XE#3419]) +13 other tests skip
>    [20]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-2/igt@kms_cursor_legacy@basic-flip-after-cursor-legacy.html
> 
>   * igt@kms_cursor_legacy@basic-flip-before-cursor-varying-size:
>     - bat-ptl-1:          NOTRUN -> [SKIP][21] ([Intel XE#5766]) +13 other tests skip
>    [21]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@kms_cursor_legacy@basic-flip-before-cursor-varying-size.html
>     - bat-wcl-2:          NOTRUN -> [SKIP][22] ([Intel XE#7237]) +6 other tests skip
>    [22]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-wcl-2/igt@kms_cursor_legacy@basic-flip-before-cursor-varying-size.html
> 
>   * igt@kms_dsc@dsc-basic:
>     - bat-lnl-1:          NOTRUN -> [SKIP][23] ([Intel XE#8265])
>    [23]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@kms_dsc@dsc-basic.html
>     - bat-nvls-1:         NOTRUN -> [SKIP][24] ([Intel XE#8759])
>    [24]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@kms_dsc@dsc-basic.html
>     - bat-adlp-7:         NOTRUN -> [SKIP][25] ([Intel XE#8265])
>    [25]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@kms_dsc@dsc-basic.html
>     - bat-bmg-1:          NOTRUN -> [SKIP][26] ([Intel XE#8265])
>    [26]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-1/igt@kms_dsc@dsc-basic.html
>     - bat-ptl-2:          NOTRUN -> [SKIP][27] ([Intel XE#5907])
>    [27]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-2/igt@kms_dsc@dsc-basic.html
>     - bat-atsm-2:         NOTRUN -> [SKIP][28] ([Intel XE#1024] / [Intel XE#784] / [Intel XE#947])
>    [28]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@kms_dsc@dsc-basic.html
> 
>   * igt@kms_flip@basic-flip-vs-dpms:
>     - bat-lnl-2:          NOTRUN -> [SKIP][29] ([Intel XE#2235] / [Intel XE#2482]) +3 other tests skip
>    [29]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@kms_flip@basic-flip-vs-dpms.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][30] ([Intel XE#8756] / [Intel XE#8783]) +3 other tests skip
>    [30]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@kms_flip@basic-flip-vs-dpms.html
> 
>   * igt@kms_flip@basic-flip-vs-modeset:
>     - bat-ptl-1:          NOTRUN -> [SKIP][31] ([Intel XE#5769]) +3 other tests skip
>    [31]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@kms_flip@basic-flip-vs-modeset.html
>     - bat-wcl-2:          NOTRUN -> [SKIP][32] ([Intel XE#7240]) +3 other tests skip
>    [32]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-wcl-2/igt@kms_flip@basic-flip-vs-modeset.html
>     - bat-bmg-2:          NOTRUN -> [SKIP][33] ([Intel XE#2482]) +3 other tests skip
>    [33]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-2/igt@kms_flip@basic-flip-vs-modeset.html
> 
>   * igt@kms_force_connector_basic@force-connector-state:
>     - bat-lnl-1:          NOTRUN -> [SKIP][34] ([Intel XE#352]) +2 other tests skip
>    [34]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@kms_force_connector_basic@force-connector-state.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][35] ([Intel XE#2235] / [Intel XE#352]) +2 other tests skip
>    [35]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@kms_force_connector_basic@force-connector-state.html
> 
>   * igt@kms_frontbuffer_tracking@basic:
>     - bat-ptl-1:          NOTRUN -> [SKIP][36] ([Intel XE#5781])
>    [36]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@kms_frontbuffer_tracking@basic.html
>     - bat-bmg-2:          NOTRUN -> [SKIP][37] ([Intel XE#2434] / [Intel XE#2548] / [Intel XE#6314])
>    [37]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-2/igt@kms_frontbuffer_tracking@basic.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][38] ([Intel XE#8761] / [Intel XE#8773])
>    [38]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@kms_frontbuffer_tracking@basic.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][39] ([Intel XE#2235] / [Intel XE#2548] / [Intel XE#7779])
>    [39]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@kms_frontbuffer_tracking@basic.html
>     - bat-atsm-2:         NOTRUN -> [SKIP][40] ([Intel XE#1024] / [Intel XE#783] / [Intel XE#947])
>    [40]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@kms_frontbuffer_tracking@basic.html
> 
>   * igt@kms_hdmi_inject@inject-audio:
>     - bat-atsm-2:         NOTRUN -> [SKIP][41] ([Intel XE#540]) +3 other tests skip
>    [41]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@kms_hdmi_inject@inject-audio.html
>     - bat-lnl-1:          NOTRUN -> [SKIP][42] ([Intel XE#1470] / [Intel XE#2853])
>    [42]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@kms_hdmi_inject@inject-audio.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][43] ([Intel XE#1470] / [Intel XE#2235] / [Intel XE#2853])
>    [43]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@kms_hdmi_inject@inject-audio.html
> 
>   * igt@kms_pipe_crc_basic@compare-crc-sanitycheck-xr24:
>     - bat-lnl-2:          NOTRUN -> [SKIP][44] ([Intel XE#2235]) +13 other tests skip
>    [44]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@kms_pipe_crc_basic@compare-crc-sanitycheck-xr24.html
> 
>   * igt@kms_pipe_crc_basic@nonblocking-crc:
>     - bat-nvls-2:         NOTRUN -> [SKIP][45] ([Intel XE#8755]) +13 other tests skip
>    [45]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@kms_pipe_crc_basic@nonblocking-crc.html
>     - bat-atsm-2:         NOTRUN -> [SKIP][46] ([Intel XE#829] / [i915#1836]) +6 other tests skip
>    [46]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@kms_pipe_crc_basic@nonblocking-crc.html
> 
>   * igt@kms_prop_blob@basic:
>     - bat-atsm-2:         NOTRUN -> [SKIP][47] ([Intel XE#780])
>    [47]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@kms_prop_blob@basic.html
> 
>   * igt@kms_psr@psr-cursor-plane-move:
>     - bat-lnl-2:          NOTRUN -> [SKIP][48] ([Intel XE#2850] / [Intel XE#929]) +2 other tests skip
>    [48]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@kms_psr@psr-cursor-plane-move.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][49] ([Intel XE#8758] / [Intel XE#8784]) +2 other tests skip
>    [49]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@kms_psr@psr-cursor-plane-move.html
> 
>   * igt@kms_psr@psr-primary-page-flip:
>     - bat-atsm-2:         NOTRUN -> [SKIP][50] ([Intel XE#1024] / [Intel XE#947]) +6 other tests skip
>    [50]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@kms_psr@psr-primary-page-flip.html
> 
>   * igt@kms_psr@psr-sprite-plane-onoff:
>     - bat-ptl-1:          NOTRUN -> [SKIP][51] ([Intel XE#1406] / [Intel XE#5778]) +2 other tests skip
>    [51]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@kms_psr@psr-sprite-plane-onoff.html
>     - bat-bmg-2:          NOTRUN -> [SKIP][52] ([Intel XE#2234] / [Intel XE#2850]) +2 other tests skip
>    [52]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-2/igt@kms_psr@psr-sprite-plane-onoff.html
>     - bat-bmg-1:          NOTRUN -> [SKIP][53] ([Intel XE#2234] / [Intel XE#2850]) +2 other tests skip
>    [53]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-1/igt@kms_psr@psr-sprite-plane-onoff.html
> 
>   * igt@sriov_basic@enable-vfs-autoprobe-off:
>     - bat-lnl-1:          NOTRUN -> [SKIP][54] ([Intel XE#1091] / [Intel XE#2849]) +1 other test skip
>    [54]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@sriov_basic@enable-vfs-autoprobe-off.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][55] ([Intel XE#1091] / [Intel XE#2849]) +1 other test skip
>    [55]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@sriov_basic@enable-vfs-autoprobe-off.html
> 
>   * igt@xe_ccs@block-copy-compressed:
>     - bat-adlp-7:         NOTRUN -> [SKIP][56] ([Intel XE#455] / [Intel XE#488] / [Intel XE#5607]) +1 other test skip
>    [56]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_ccs@block-copy-compressed.html
> 
>   * igt@xe_compute_preempt@compute-preempt:
>     - bat-adlp-7:         NOTRUN -> [SKIP][57] ([Intel XE#6360]) +1 other test skip
>    [57]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_compute_preempt@compute-preempt.html
>     - bat-atsm-2:         NOTRUN -> [SKIP][58] ([Intel XE#8380]) +1 other test skip
>    [58]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@xe_compute_preempt@compute-preempt.html
> 
>   * igt@xe_evict@evict-beng-small:
>     - bat-adlp-7:         NOTRUN -> [SKIP][59] ([Intel XE#261] / [Intel XE#5564] / [Intel XE#688]) +9 other tests skip
>    [59]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_evict@evict-beng-small.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][60] ([Intel XE#6540] / [Intel XE#688]) +11 other tests skip
>    [60]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@xe_evict@evict-beng-small.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][61] ([Intel XE#8777]) +9 other tests skip
>    [61]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_evict@evict-beng-small.html
>     - bat-ptl-2:          NOTRUN -> [SKIP][62] ([Intel XE#5764]) +11 other tests skip
>    [62]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-2/igt@xe_evict@evict-beng-small.html
> 
>   * igt@xe_evict@evict-beng-small-cm:
>     - bat-ptl-1:          NOTRUN -> [SKIP][63] ([Intel XE#5764]) +11 other tests skip
>    [63]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@xe_evict@evict-beng-small-cm.html
>     - bat-ptl-vm:         NOTRUN -> [SKIP][64] ([Intel XE#5764]) +11 other tests skip
>    [64]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-vm/igt@xe_evict@evict-beng-small-cm.html
>     - bat-lnl-1:          NOTRUN -> [SKIP][65] ([Intel XE#6540] / [Intel XE#688]) +11 other tests skip
>    [65]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@xe_evict@evict-beng-small-cm.html
> 
>   * igt@xe_evict@evict-beng-small-multi-vm:
>     - bat-nvls-1:         NOTRUN -> [SKIP][66] ([Intel XE#8777]) +9 other tests skip
>    [66]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_evict@evict-beng-small-multi-vm.html
> 
>   * igt@xe_evict_ccs@evict-overcommit-parallel-nofree-samefd:
>     - bat-nvls-1:         NOTRUN -> [SKIP][67] ([Intel XE#8744]) +1 other test skip
>    [67]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_evict_ccs@evict-overcommit-parallel-nofree-samefd.html
>     - bat-adlp-7:         NOTRUN -> [SKIP][68] ([Intel XE#5563] / [Intel XE#688]) +1 other test skip
>    [68]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_evict_ccs@evict-overcommit-parallel-nofree-samefd.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][69] ([Intel XE#8744]) +1 other test skip
>    [69]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_evict_ccs@evict-overcommit-parallel-nofree-samefd.html
> 
>   * igt@xe_exec_balancer@no-exec-parallel-basic:
>     - bat-lnl-1:          NOTRUN -> [SKIP][70] ([Intel XE#7482]) +17 other tests skip
>    [70]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@xe_exec_balancer@no-exec-parallel-basic.html
> 
>   * igt@xe_exec_balancer@no-exec-virtual-basic:
>     - bat-lnl-2:          NOTRUN -> [SKIP][71] ([Intel XE#7482]) +17 other tests skip
>    [71]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@xe_exec_balancer@no-exec-virtual-basic.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][72] ([Intel XE#8741]) +17 other tests skip
>    [72]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_exec_balancer@no-exec-virtual-basic.html
> 
>   * igt@xe_exec_balancer@twice-parallel-basic:
>     - bat-ptl-vm:         NOTRUN -> [SKIP][73] ([Intel XE#7482]) +17 other tests skip
>    [73]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-vm/igt@xe_exec_balancer@twice-parallel-basic.html
> 
>   * igt@xe_exec_balancer@twice-parallel-userptr:
>     - bat-ptl-2:          NOTRUN -> [SKIP][74] ([Intel XE#7482]) +17 other tests skip
>    [74]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-2/igt@xe_exec_balancer@twice-parallel-userptr.html
> 
>   * igt@xe_exec_balancer@twice-virtual-basic:
>     - bat-ptl-1:          NOTRUN -> [SKIP][75] ([Intel XE#7482]) +17 other tests skip
>    [75]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@xe_exec_balancer@twice-virtual-basic.html
> 
>   * igt@xe_exec_balancer@twice-virtual-userptr-invalidate:
>     - bat-nvls-1:         NOTRUN -> [SKIP][76] ([Intel XE#8741]) +17 other tests skip
>    [76]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_exec_balancer@twice-virtual-userptr-invalidate.html
>     - bat-adlp-7:         NOTRUN -> [SKIP][77] ([Intel XE#7482]) +17 other tests skip
>    [77]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_exec_balancer@twice-virtual-userptr-invalidate.html
> 
>   * igt@xe_exec_fault_mode@invalid-va:
>     - bat-atsm-2:         NOTRUN -> [SKIP][78] ([Intel XE#8381])
>    [78]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@xe_exec_fault_mode@invalid-va.html
> 
>   * igt@xe_exec_fault_mode@twice-userptr-invalidate-imm:
>     - bat-atsm-2:         NOTRUN -> [SKIP][79] ([Intel XE#288]) +32 other tests skip
>    [79]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@xe_exec_fault_mode@twice-userptr-invalidate-imm.html
> 
>   * igt@xe_exec_fault_mode@twice-userptr-invalidate-prefetch:
>     - bat-adlp-7:         NOTRUN -> [SKIP][80] ([Intel XE#288] / [Intel XE#5561]) +33 other tests skip
>    [80]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_exec_fault_mode@twice-userptr-invalidate-prefetch.html
> 
>   * igt@xe_exec_mix_modes@exec-spinner-interrupted-dma-fence:
>     - bat-adlp-7:         NOTRUN -> [SKIP][81] ([Intel XE#8376]) +3 other tests skip
>    [81]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_exec_mix_modes@exec-spinner-interrupted-dma-fence.html
>     - bat-atsm-2:         NOTRUN -> [SKIP][82] ([Intel XE#8376]) +3 other tests skip
>    [82]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@xe_exec_mix_modes@exec-spinner-interrupted-dma-fence.html
> 
>   * igt@xe_exec_multi_queue@exec-sanity:
>     - bat-bmg-1:          NOTRUN -> [SKIP][83] ([Intel XE#8364]) +13 other tests skip
>    [83]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-1/igt@xe_exec_multi_queue@exec-sanity.html
> 
>   * igt@xe_exec_multi_queue@many-queues-basic:
>     - bat-ptl-1:          NOTRUN -> [SKIP][84] ([Intel XE#8364]) +13 other tests skip
>    [84]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@xe_exec_multi_queue@many-queues-basic.html
> 
>   * igt@xe_exec_multi_queue@many-queues-basic-smem:
>     - bat-lnl-2:          NOTRUN -> [SKIP][85] ([Intel XE#8364]) +13 other tests skip
>    [85]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@xe_exec_multi_queue@many-queues-basic-smem.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][86] ([Intel XE#8377]) +13 other tests skip
>    [86]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_exec_multi_queue@many-queues-basic-smem.html
> 
>   * igt@xe_exec_multi_queue@many-queues-preempt-mode-close-fd:
>     - bat-ptl-vm:         NOTRUN -> [SKIP][87] ([Intel XE#8364]) +13 other tests skip
>    [87]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-vm/igt@xe_exec_multi_queue@many-queues-preempt-mode-close-fd.html
> 
>   * igt@xe_exec_multi_queue@many-queues-preempt-mode-userptr:
>     - bat-atsm-2:         NOTRUN -> [SKIP][88] ([Intel XE#8364]) +13 other tests skip
>    [88]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@xe_exec_multi_queue@many-queues-preempt-mode-userptr.html
> 
>   * igt@xe_exec_multi_queue@many-queues-priority:
>     - bat-ptl-2:          NOTRUN -> [SKIP][89] ([Intel XE#8364]) +13 other tests skip
>    [89]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-2/igt@xe_exec_multi_queue@many-queues-priority.html
> 
>   * igt@xe_exec_multi_queue@priority:
>     - bat-lnl-1:          NOTRUN -> [SKIP][90] ([Intel XE#8364]) +13 other tests skip
>    [90]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@xe_exec_multi_queue@priority.html
>     - bat-bmg-2:          NOTRUN -> [SKIP][91] ([Intel XE#8364]) +13 other tests skip
>    [91]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-2/igt@xe_exec_multi_queue@priority.html
>     - bat-nvls-1:         NOTRUN -> [SKIP][92] ([Intel XE#8377]) +13 other tests skip
>    [92]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_exec_multi_queue@priority.html
>     - bat-adlp-7:         NOTRUN -> [SKIP][93] ([Intel XE#8364] / [Intel XE#8377]) +13 other tests skip
>    [93]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_exec_multi_queue@priority.html
>     - bat-bmg-vm:         NOTRUN -> [SKIP][94] ([Intel XE#8364]) +13 other tests skip
>    [94]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-vm/igt@xe_exec_multi_queue@priority.html
> 
>   * igt@xe_exec_system_allocator@eu-fault-2m-range-device-host:
>     - bat-adlp-7:         NOTRUN -> [SKIP][95] ([Intel XE#4915]) +11 other tests skip
>    [95]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_exec_system_allocator@eu-fault-2m-range-device-host.html
> 
>   * igt@xe_exec_system_allocator@partial-munmap-cpu-fault:
>     - bat-atsm-2:         NOTRUN -> [SKIP][96] ([Intel XE#8379]) +11 other tests skip
>    [96]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@xe_exec_system_allocator@partial-munmap-cpu-fault.html
> 
>   * igt@xe_huc_copy@huc_copy:
>     - bat-nvls-1:         NOTRUN -> [SKIP][97] ([Intel XE#8746])
>    [97]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_huc_copy@huc_copy.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][98] ([Intel XE#8746])
>    [98]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_huc_copy@huc_copy.html
>     - bat-atsm-2:         NOTRUN -> [SKIP][99] ([Intel XE#255])
>    [99]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@xe_huc_copy@huc_copy.html
> 
>   * igt@xe_live_ktest@xe_bo:
>     - bat-ptl-1:          NOTRUN -> [SKIP][100] ([Intel XE#5775]) +2 other tests skip
>    [100]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@xe_live_ktest@xe_bo.html
>     - bat-lnl-1:          NOTRUN -> [SKIP][101] ([Intel XE#2229]) +2 other tests skip
>    [101]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@xe_live_ktest@xe_bo.html
>     - bat-nvls-1:         NOTRUN -> [SKIP][102] ([Intel XE#8792])
>    [102]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_live_ktest@xe_bo.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][103] ([Intel XE#8792])
>    [103]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_live_ktest@xe_bo.html
> 
>   * igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit:
>     - bat-ptl-vm:         NOTRUN -> [SKIP][104] ([Intel XE#5775]) +2 other tests skip
>    [104]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-vm/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html
>     - bat-nvls-1:         NOTRUN -> [SKIP][105] ([Intel XE#8791] / [Intel XE#8792])
>    [105]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html
>     - bat-adlp-7:         NOTRUN -> [SKIP][106] ([Intel XE#2229] / [Intel XE#455]) +2 other tests skip
>    [106]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][107] ([Intel XE#2229]) +2 other tests skip
>    [107]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][108] ([Intel XE#8791] / [Intel XE#8792])
>    [108]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html
>     - bat-ptl-2:          NOTRUN -> [SKIP][109] ([Intel XE#5775]) +2 other tests skip
>    [109]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-2/igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit.html
> 
>   * igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit:
>     - bat-bmg-2:          NOTRUN -> [SKIP][110] ([Intel XE#2229])
>    [110]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html
>     - bat-bmg-vm:         NOTRUN -> [SKIP][111] ([Intel XE#2229])
>    [111]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-vm/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html
>     - bat-bmg-1:          NOTRUN -> [SKIP][112] ([Intel XE#2229])
>    [112]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-1/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html
> 
>   * igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit:
>     - bat-nvls-1:         NOTRUN -> [SKIP][113] ([Intel XE#9657])
>    [113]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
>     - bat-adlp-7:         NOTRUN -> [SKIP][114] ([Intel XE#9657])
>    [114]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][115] ([Intel XE#9657])
>    [115]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][116] ([Intel XE#9657])
>    [116]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
>     - bat-ptl-2:          NOTRUN -> [SKIP][117] ([Intel XE#9657])
>    [117]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-2/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
>     - bat-ptl-1:          NOTRUN -> [SKIP][118] ([Intel XE#9657])
>    [118]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
>     - bat-ptl-vm:         NOTRUN -> [SKIP][119] ([Intel XE#9657])
>    [119]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-vm/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
>     - bat-lnl-1:          NOTRUN -> [SKIP][120] ([Intel XE#9657])
>    [120]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit.html
> 
>   * igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit:
>     - bat-atsm-2:         NOTRUN -> [SKIP][121] ([Intel XE#2229])
>    [121]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit.html
>     - bat-nvls-1:         NOTRUN -> [SKIP][122] ([Intel XE#8791])
>    [122]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit.html
>     - bat-adlp-7:         NOTRUN -> [SKIP][123] ([Intel XE#2229] / [Intel XE#5488])
>    [123]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][124] ([Intel XE#8791])
>    [124]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit.html
> 
>   * igt@xe_mmap@vram:
>     - bat-ptl-1:          NOTRUN -> [SKIP][125] ([Intel XE#5776])
>    [125]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@xe_mmap@vram.html
>     - bat-ptl-vm:         NOTRUN -> [SKIP][126] ([Intel XE#5776])
>    [126]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-vm/igt@xe_mmap@vram.html
>     - bat-lnl-1:          NOTRUN -> [SKIP][127] ([Intel XE#1416])
>    [127]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@xe_mmap@vram.html
>     - bat-nvls-1:         NOTRUN -> [SKIP][128] ([Intel XE#8747])
>    [128]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_mmap@vram.html
>     - bat-adlp-7:         NOTRUN -> [SKIP][129] ([Intel XE#1008] / [Intel XE#5591])
>    [129]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_mmap@vram.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][130] ([Intel XE#8747])
>    [130]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_mmap@vram.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][131] ([Intel XE#1416])
>    [131]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@xe_mmap@vram.html
>     - bat-ptl-2:          NOTRUN -> [SKIP][132] ([Intel XE#5776])
>    [132]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-2/igt@xe_mmap@vram.html
> 
>   * igt@xe_pat@pat-index-auto:
>     - bat-adlp-7:         NOTRUN -> [SKIP][133] ([Intel XE#8434])
>    [133]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_pat@pat-index-auto.html
>     - bat-atsm-2:         NOTRUN -> [SKIP][134] ([Intel XE#8434])
>    [134]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@xe_pat@pat-index-auto.html
> 
>   * igt@xe_pat@pat-index-xe2:
>     - bat-atsm-2:         NOTRUN -> [SKIP][135] ([Intel XE#977])
>    [135]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@xe_pat@pat-index-xe2.html
>     - bat-adlp-7:         NOTRUN -> [SKIP][136] ([Intel XE#977])
>    [136]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_pat@pat-index-xe2.html
> 
>   * igt@xe_pat@pat-index-xehpc:
>     - bat-ptl-vm:         NOTRUN -> [SKIP][137] ([Intel XE#5777] / [Intel XE#7590])
>    [137]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-vm/igt@xe_pat@pat-index-xehpc.html
>     - bat-lnl-1:          NOTRUN -> [SKIP][138] ([Intel XE#1420] / [Intel XE#2838] / [Intel XE#7590])
>    [138]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@xe_pat@pat-index-xehpc.html
>     - bat-bmg-2:          NOTRUN -> [SKIP][139] ([Intel XE#1420] / [Intel XE#7590])
>    [139]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-2/igt@xe_pat@pat-index-xehpc.html
>     - bat-bmg-1:          NOTRUN -> [SKIP][140] ([Intel XE#1420] / [Intel XE#7590])
>    [140]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-1/igt@xe_pat@pat-index-xehpc.html
>     - bat-nvls-1:         NOTRUN -> [SKIP][141] ([Intel XE#8748])
>    [141]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_pat@pat-index-xehpc.html
>     - bat-adlp-7:         NOTRUN -> [SKIP][142] ([Intel XE#2838] / [Intel XE#979])
>    [142]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_pat@pat-index-xehpc.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][143] ([Intel XE#1420] / [Intel XE#2838] / [Intel XE#7590])
>    [143]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@xe_pat@pat-index-xehpc.html
>     - bat-bmg-vm:         NOTRUN -> [SKIP][144] ([Intel XE#1420] / [Intel XE#7590])
>    [144]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-vm/igt@xe_pat@pat-index-xehpc.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][145] ([Intel XE#8748])
>    [145]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_pat@pat-index-xehpc.html
>     - bat-ptl-2:          NOTRUN -> [SKIP][146] ([Intel XE#5777] / [Intel XE#7590])
>    [146]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-2/igt@xe_pat@pat-index-xehpc.html
>     - bat-atsm-2:         NOTRUN -> [SKIP][147] ([Intel XE#2838] / [Intel XE#979])
>    [147]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@xe_pat@pat-index-xehpc.html
>     - bat-ptl-1:          NOTRUN -> [SKIP][148] ([Intel XE#5777] / [Intel XE#7590])
>    [148]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@xe_pat@pat-index-xehpc.html
> 
>   * igt@xe_pat@pat-index-xelp:
>     - bat-bmg-2:          NOTRUN -> [SKIP][149] ([Intel XE#2245] / [Intel XE#7590])
>    [149]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-2/igt@xe_pat@pat-index-xelp.html
>     - bat-nvls-1:         NOTRUN -> [SKIP][150] ([Intel XE#8743])
>    [150]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_pat@pat-index-xelp.html
>     - bat-bmg-vm:         NOTRUN -> [SKIP][151] ([Intel XE#2245] / [Intel XE#7590])
>    [151]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-vm/igt@xe_pat@pat-index-xelp.html
>     - bat-bmg-1:          NOTRUN -> [SKIP][152] ([Intel XE#2245] / [Intel XE#7590])
>    [152]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-1/igt@xe_pat@pat-index-xelp.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][153] ([Intel XE#7590] / [Intel XE#977])
>    [153]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@xe_pat@pat-index-xelp.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][154] ([Intel XE#8743])
>    [154]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_pat@pat-index-xelp.html
>     - bat-ptl-2:          NOTRUN -> [SKIP][155] ([Intel XE#5771] / [Intel XE#7590])
>    [155]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-2/igt@xe_pat@pat-index-xelp.html
>     - bat-ptl-1:          NOTRUN -> [SKIP][156] ([Intel XE#5771] / [Intel XE#7590])
>    [156]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@xe_pat@pat-index-xelp.html
>     - bat-ptl-vm:         NOTRUN -> [SKIP][157] ([Intel XE#5771] / [Intel XE#7590])
>    [157]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-vm/igt@xe_pat@pat-index-xelp.html
>     - bat-lnl-1:          NOTRUN -> [SKIP][158] ([Intel XE#7590] / [Intel XE#977])
>    [158]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@xe_pat@pat-index-xelp.html
> 
>   * igt@xe_pat@pat-index-xelpg:
>     - bat-ptl-1:          NOTRUN -> [SKIP][159] ([Intel XE#5780] / [Intel XE#7590])
>    [159]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-1/igt@xe_pat@pat-index-xelpg.html
>     - bat-ptl-vm:         NOTRUN -> [SKIP][160] ([Intel XE#5780] / [Intel XE#7590])
>    [160]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-vm/igt@xe_pat@pat-index-xelpg.html
>     - bat-lnl-1:          NOTRUN -> [SKIP][161] ([Intel XE#7590] / [Intel XE#979])
>    [161]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@xe_pat@pat-index-xelpg.html
>     - bat-bmg-2:          NOTRUN -> [SKIP][162] ([Intel XE#2236] / [Intel XE#7590])
>    [162]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-2/igt@xe_pat@pat-index-xelpg.html
>     - bat-bmg-1:          NOTRUN -> [SKIP][163] ([Intel XE#2236] / [Intel XE#7590])
>    [163]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-1/igt@xe_pat@pat-index-xelpg.html
>     - bat-nvls-1:         NOTRUN -> [SKIP][164] ([Intel XE#8745])
>    [164]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-1/igt@xe_pat@pat-index-xelpg.html
>     - bat-adlp-7:         NOTRUN -> [SKIP][165] ([Intel XE#979])
>    [165]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-adlp-7/igt@xe_pat@pat-index-xelpg.html
>     - bat-lnl-2:          NOTRUN -> [SKIP][166] ([Intel XE#2236] / [Intel XE#7590] / [Intel XE#979])
>    [166]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@xe_pat@pat-index-xelpg.html
>     - bat-bmg-vm:         NOTRUN -> [SKIP][167] ([Intel XE#2236] / [Intel XE#7590])
>    [167]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-vm/igt@xe_pat@pat-index-xelpg.html
>     - bat-nvls-2:         NOTRUN -> [SKIP][168] ([Intel XE#8745])
>    [168]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-nvls-2/igt@xe_pat@pat-index-xelpg.html
>     - bat-ptl-2:          NOTRUN -> [SKIP][169] ([Intel XE#5780] / [Intel XE#7590])
>    [169]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-ptl-2/igt@xe_pat@pat-index-xelpg.html
>     - bat-atsm-2:         NOTRUN -> [SKIP][170] ([Intel XE#979])
>    [170]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-atsm-2/igt@xe_pat@pat-index-xelpg.html
> 
>   * igt@xe_peer2peer@read@read-gpua-vram01-gpub-vram01-p2p:
>     - bat-bmg-3:          NOTRUN -> [SKIP][171] ([Intel XE#6566]) +3 other tests skip
>    [171]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-bmg-3/igt@xe_peer2peer@read@read-gpua-vram01-gpub-vram01-p2p.html
> 
>   * igt@xe_sriov_flr@flr-vf1-clear:
>     - bat-lnl-2:          NOTRUN -> [SKIP][172] ([Intel XE#3342])
>    [172]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-2/igt@xe_sriov_flr@flr-vf1-clear.html
>     - bat-lnl-1:          NOTRUN -> [SKIP][173] ([Intel XE#3342])
>    [173]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/bat-lnl-1/igt@xe_sriov_flr@flr-vf1-clear.html
> 
>   
>   [Intel XE#1008]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1008
>   [Intel XE#1024]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1024
>   [Intel XE#1091]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1091
>   [Intel XE#1406]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1406
>   [Intel XE#1416]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1416
>   [Intel XE#1420]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1420
>   [Intel XE#1466]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1466
>   [Intel XE#1470]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1470
>   [Intel XE#2134]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2134
>   [Intel XE#2229]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2229
>   [Intel XE#2233]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2233
>   [Intel XE#2234]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2234
>   [Intel XE#2235]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2235
>   [Intel XE#2236]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2236
>   [Intel XE#2245]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2245
>   [Intel XE#2434]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2434
>   [Intel XE#2482]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2482
>   [Intel XE#2489]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2489
>   [Intel XE#2548]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2548
>   [Intel XE#255]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/255
>   [Intel XE#261]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/261
>   [Intel XE#2838]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2838
>   [Intel XE#2849]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2849
>   [Intel XE#2850]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2850
>   [Intel XE#2853]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2853
>   [Intel XE#288]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/288
>   [Intel XE#3342]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3342
>   [Intel XE#3419]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3419
>   [Intel XE#352]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/352
>   [Intel XE#455]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/455
>   [Intel XE#488]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/488
>   [Intel XE#4915]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4915
>   [Intel XE#540]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/540
>   [Intel XE#5488]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5488
>   [Intel XE#5561]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5561
>   [Intel XE#5563]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5563
>   [Intel XE#5564]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5564
>   [Intel XE#5591]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5591
>   [Intel XE#5607]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5607
>   [Intel XE#5764]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5764
>   [Intel XE#5765]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5765
>   [Intel XE#5766]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5766
>   [Intel XE#5769]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5769
>   [Intel XE#5771]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5771
>   [Intel XE#5773]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5773
>   [Intel XE#5775]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5775
>   [Intel XE#5776]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5776
>   [Intel XE#5777]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5777
>   [Intel XE#5778]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5778
>   [Intel XE#5780]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5780
>   [Intel XE#5781]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5781
>   [Intel XE#5907]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5907
>   [Intel XE#6314]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6314
>   [Intel XE#6360]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6360
>   [Intel XE#6540]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6540
>   [Intel XE#6566]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6566
>   [Intel XE#688]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/688
>   [Intel XE#7237]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7237
>   [Intel XE#7240]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7240
>   [Intel XE#7241]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7241
>   [Intel XE#7245]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7245
>   [Intel XE#7482]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7482
>   [Intel XE#7590]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590
>   [Intel XE#7779]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7779
>   [Intel XE#780]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/780
>   [Intel XE#782]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/782
>   [Intel XE#783]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/783
>   [Intel XE#784]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/784
>   [Intel XE#8265]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8265
>   [Intel XE#829]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/829
>   [Intel XE#8364]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364
>   [Intel XE#8376]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8376
>   [Intel XE#8377]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8377
>   [Intel XE#8379]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8379
>   [Intel XE#8380]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8380
>   [Intel XE#8381]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8381
>   [Intel XE#8434]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8434
>   [Intel XE#8741]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8741
>   [Intel XE#8742]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8742
>   [Intel XE#8743]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8743
>   [Intel XE#8744]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8744
>   [Intel XE#8745]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8745
>   [Intel XE#8746]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8746
>   [Intel XE#8747]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8747
>   [Intel XE#8748]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8748
>   [Intel XE#8755]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8755
>   [Intel XE#8756]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8756
>   [Intel XE#8757]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8757
>   [Intel XE#8758]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8758
>   [Intel XE#8759]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8759
>   [Intel XE#8761]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8761
>   [Intel XE#8773]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8773
>   [Intel XE#8777]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8777
>   [Intel XE#8783]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8783
>   [Intel XE#8784]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8784
>   [Intel XE#8791]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8791
>   [Intel XE#8792]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8792
>   [Intel XE#929]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/929
>   [Intel XE#947]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/947
>   [Intel XE#9657]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9657
>   [Intel XE#977]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/977
>   [Intel XE#979]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/979
>   [i915#1836]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1836
>   [i915#6077]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6077
> 
> 
> Build changes
> -------------
> 
>   * IGT: IGT_9248 -> IGT_9249
>   * Linux: xe-6400-be513b0023ecc95c7444fce833860e7ff68927f7 -> xe-pw-182013v1
> 
>   IGT_9248: 9248
>   IGT_9249: 9249
>   xe-6400-be513b0023ecc95c7444fce833860e7ff68927f7: be513b0023ecc95c7444fce833860e7ff68927f7
>   xe-pw-182013v1: 182013v1
> 
> == Logs ==
> 
> For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182013v1/index.html

-- 
Ville Syrjälä
Intel
