Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8CE606A32F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X/mIT4Kf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9C9910F601;
	Mon,  7 Dec 2026 19:20:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3F4D10F602;
 Mon,  7 Dec 2026 19:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671245; x=1828207245;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 in-reply-to:mime-version;
 bh=z3zjl7H/lDjsKXxAR7ZR8ZepDdjmiKr1mzj56iclviY=;
 b=X/mIT4KfQdgxqufoQg8kg90OmUi8x3xtQr1Dfhpl90y5jFdVJ4bxxUYe
 L9rpFYVb1tjzYKzM0XH+by/wssBQQayL8kX2/bxWUxjEPF5Y/1vaaqXjx
 c/zqKiOxLyb2mqihCfeTNK3y5n4Uu7fygT5H+Tdzrt+Thk/L1/lCELstn
 q3cTo42loyjKoeTjzULLlXO/gtGsLPO/P5UWMxgRES3SE7ch/+C1+FU8T
 BMZdeRZAnyGAJ4vSMUru1iSpZvujXXHRf87RAHbsfuoyMT70pAPcAchuW
 /xXjWmLMIi/EEgoWefseYpVDxbHvHCH9VucY9iQIqZlPfiuBHVS43BzGU g==;
X-CSE-ConnectionGUID: k4RLOJZaR+CKxZD5v2NjjA==
X-CSE-MsgGUID: kuE8a7gmQW+tznu8VW/QFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="53770"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="53770"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:20:44 -0800
X-CSE-ConnectionGUID: UO1vy7MWRUWk41oQJfvbAQ==
X-CSE-MsgGUID: unF6ahLyTO6yl/6HBVXxQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14793494"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:20:44 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:20:43 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:20:43 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.32) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:20:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pCzEJAPaY63ZENd0pMYoEY2OyPTA0pvxcritMOeFdW+xTRNsR/T5VrxyWQFh5WfWveY6Y+2fiIims0UcKC9gonsw/MzRk7rRkNG7O9K0OYBlbhKydp6TV2sJjixdwNTSQoZnRfaQRzeDnBWuX0sQ2rGdPLuwvuTK520ElaXu2isr5rGIscTyItfPXiBNCEkC8p5QUFk2g1MT3paX9EOUoDCjOeMjsTIHSnK0SFxIP/ZU3Ibwvzoq8o4twN/aVngjP7CRBo1EIBdM+RjMNjvEw/IiZW7fSXJXN6B2pMQrf0OvQ6zIcjCZeaFlR30lNq7DNX63vI3WsZnG/bKGhRphcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I/vxa5gL90jmaGIaoHO6AFzDHpBAcYBenNYGX5ZHA8E=;
 b=tsUOz8fqwCMQm/ngvk+P5hw7EUIcq0xviZ/xQ3KL0/nuWoYnonOruD9VPdzeGEW+t18Hx8SwXKwcn9+HfPgxo0lG2cvc10zocVDeUtweSfshkEoxX9b7AyhWYWHxO6nqmHC7xJVi3EjCpb0y9adjNJBThczvM8z0CnRdHFv80HqSqlZJf89lAyiURqC9DYdTub3zBuPbveBfsH/d985DNZzaaNEL1S8yjKq6gsrqlCWlNeLT1BMqgxJ//QDGh9QSPP1XcQcCzTiBtQW47eRT8z90MEMM3ywCuoQauQgZIQK/4IA41fYLv1jsvu1FZLT/RkfMJsWCefYrFeV4Ud+fTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by CH8PR11MB9458.namprd11.prod.outlook.com (2603:10b6:610:2bc::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:20:42 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:20:42 +0000
Date: Mon, 7 Dec 2026 21:20:36 +0200
From: Imre Deak <imre.deak@intel.com>
To: Jani Nikula <jani.nikula@linux.intel.com>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 12/13] drm/i915/ddi_mgr: Handle DDI pool system suspend
 and resume
Message-ID: <axcHBDFd7FdDgRSD@ideak-desk.lan>
References: <20261126100755.1252635-1-imre.deak@intel.com>
 <20261126100755.1252635-13-imre.deak@intel.com>
 <8a94c7e3b2f58657a072ed654de3a031f2839fda@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8a94c7e3b2f58657a072ed654de3a031f2839fda@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GVYP280CA0024.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:fa::12) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|CH8PR11MB9458:EE_
X-MS-Office365-Filtering-Correlation-Id: e7310949-d26c-4741-da16-08df54972f2a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|5023799004|11063799006|4143699003|6133799003|261009223027099003|10063799003|261021135927099003|261021123027099003|261021121427099003|261021130227099003|261021133027099003|3023799007|22082099003|18002099003|261102123227099003|56012099006|261026130827099003|261026135527099003|261026121527099003|261022115727099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: ddqAnVZh1WMzA6mFL07gkvYlmw6Ug8jzsHJ5+PNS0myfXxppxJ8B/jwGwnipM+6H6CWSKwnF/R+1Yg69QyqDRCuYfcYdrWuUFwgkmgjew/1VTVQx4FGoD07ivdX9K0Ur5dvcCjbrXLLk6CqT4O6ffnbu7QUcBJJxAvsEuzqShiHlDjXhMg/BVAovQLhvPn3ORDkaMUuwK8RFEIdjQwKcDVLIf0T2RVZzuKG6IvPoSsIEx7raqOjujNkl54/k5eac/uBlSfVVGnTzlCuY1UP/o2vhF27JKzUAs9McdlKfnhAGajiLKnD4LQ/wgQabZG7OD4ffinUn33LjQL07LO0XZwuvubzAkFVm609aS+BqmjzMO+J6eHN87ZWuZs3UWaHgAK6GmfAWtSxZ54HD241aFw8dt888RKW5ly4/Uzenp3jJw2lwDlJak7VqK2PbrsZ/KWZ0+CCx7PVaduxYEJ8Fek/HDzaGD+zcedoPx/gUPWYH4DZ4ziv6b3cvvK7GaC9TxZhUo2ufizlHz3X1Kx94ciJ79yJHW37dlx8g53yQB2YFv3E45YnuL+gBiksLXmhKEvzpqLKfvzsp8Q+UBIr3/BvfcJeQ/7V1MP89I7fzROVk5uCOhHkY2YnP0uaFDo+Mfn6bx8cEPzJMICHsyDV0rd+dnQsnlJksx3JOeycDaIM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(10063799003)(261021135927099003)(261021123027099003)(261021121427099003)(261021130227099003)(261021133027099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026130827099003)(261026135527099003)(261026121527099003)(261022115727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hZF8Hgz7SNwFKUI8m1RwREF/1LMzRkY6tym0XZW7mQhBFqBY8sU706R9CuZs?=
 =?us-ascii?Q?PxEuWdlqiORLljfux+zd/xo3sRpXfB9NnGWba2n7cpFn/iuecBw4pBgItyDF?=
 =?us-ascii?Q?d3svovrdfANKO4zuvLPEwIMb2qZeYnzNS1n4VCJYxbwK4iAbEza32pkpnjAU?=
 =?us-ascii?Q?FNTJhPrx14pu+GlKQRnTQk65F5bV98YgLejaR9QpxNHC1YlV2pXQ99o2DXDS?=
 =?us-ascii?Q?oSrrrTSbK4r3KaXyHIJ5POGb7RrLCZaTByObDXu5rGdLluXAK4MJHvItMdci?=
 =?us-ascii?Q?5/mg9khL+C96zwfcD5bjamCFDCUW7GZO8laJ62ms7fUDwvFh1vroobLIkLBq?=
 =?us-ascii?Q?x5svJOQUx+EkmbitpHHiU/eKIw6olzkjdCp37tl1i/6J1bEULQvqISMQkeNC?=
 =?us-ascii?Q?vHtk1FxJp2k+s2YJnX5Whz5Sz0dOAFAEXOzEnMWX6fr0DiP1Fkmm7rCt+lGw?=
 =?us-ascii?Q?gfmyDR4zkvLZbz0aAPsGVO/BeQSERotnTMylzaVl+ZshWld6MnHiPblmGbVx?=
 =?us-ascii?Q?11lw/k1i0kFxIkF/OSdYolixAiwf1IaUDdJAQs7ZEDQa2W3sTkbSKqNUDp67?=
 =?us-ascii?Q?A1LOtNRXYPxdLlr2Hm228LTHa58oUQ4j9IBrqgFhb7+L1TVjLuLLpe/aZTE5?=
 =?us-ascii?Q?rWhvkPfKozPbi6JfFDHJWKlKiOf2NhJDc7XB2ynTQxLmW1A0AkmWv4WVEfeF?=
 =?us-ascii?Q?LSaWvr9ft7RbOfKst83Q0gDWuLW5UtYq6tfL9nocdnG4WNIIqLhPEc/4tBxC?=
 =?us-ascii?Q?ccT3AIjp05hcyzit/eh0FwcdiaHPEu6Unl0fKyKj5mKdr0tN/Tcv7XFfXjyO?=
 =?us-ascii?Q?cb/ej5GgyzXpmjpZpQVoz3MN05EkxtVGiAztEbVF9qqIdbuiqZOq510l0mxk?=
 =?us-ascii?Q?BJ2a5ZKIFZiAvr7oyMDmwVAGXaE5kM5Vad5QtraTI6rvkO/on1KJKxte9gLE?=
 =?us-ascii?Q?wxaZHfwvU4bDq9kKGUdNGvW7saFittuGwcFKWvEUkgQNzuvRNrOAuyYj3hfm?=
 =?us-ascii?Q?1OA9AMdFVZYHDWCqNWLwoFPzGVeVAA/yRAM5nihNd5bUSIyMOOSj9StllXD/?=
 =?us-ascii?Q?DIeahpqdMmFaByKxMRx0J3NbSvvtA+9/LluWnVZu3YZn8heaNxkvbjC/IupX?=
 =?us-ascii?Q?yt5NtuO5QMV07dszsSOSXAsHbqHnFa8CWkEY/RhQJDT7ujzrq4OJ+A7NsBaZ?=
 =?us-ascii?Q?yfDILnn8EV3xuZRIvrAYK2nsQ0gqLVbzHhnnkXAFafbf3ev+w835j4QRo1DY?=
 =?us-ascii?Q?lmWSf5jl2sr43lEEA/y3cwaUxh0Mf8qskrsNF6BqCXyOf9pn2WAiKzAVYZ6i?=
 =?us-ascii?Q?qv77k6Rc2sLoKaXMgFaSUlz1UKkmBvufHqc3tNYOwDF2MyTl0lKQeIhV3YR4?=
 =?us-ascii?Q?zjRp9G+WyQwRJmN8fRpHbUmR3IWBYtkitmWwpKd/ebWlJnqsaIfwngd3+yFM?=
 =?us-ascii?Q?aWbmUEJJdmkKAzQ8z+rBSByorusBZy/1ESjEE9eRqFSYM64EmVDy17GvHQft?=
 =?us-ascii?Q?adzG/uYKNky9CHG1wWs4SQE+eF3fR8+ahsijjGt9d0yM0ZTHHWv8CkYH4wly?=
 =?us-ascii?Q?iyW4s9kBlI34Z3jeQ0vhWngEDKwLJdUL8xt9DT1nJ5sFBL/pXc88IdPSl3Bw?=
 =?us-ascii?Q?9fi72sYZgMZ+3xHo+75iivwsmgkg0k0ubkhSu6RqFiqlggZx4EiIORdiZV98?=
 =?us-ascii?Q?+n53hnQwuPFY9MuIghCcnKITJaHkbrAynl0hKWFeMuqkKi7wpIcbh7Rwy0Jm?=
 =?us-ascii?Q?Oyu/onar1Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: FDR8MmXX3BFkq2KW75qNTzUDZJc2hImC3KXvgWRfZWO1kLbBdtceQZdhQhrbcz9oa4NjNBWlYAS6kDwtGQk8dcuSyWryd2Zs6uaq6C5giR8Y2TaR7UQ7xP8RrMoqybIVbvp1xwcXJUzsSm8ev+ntC8B6NUUCYtv7lYv5fLJb6RCVZ8cSl9ebKm7BOy4IwaF4R7zevptNQI7wROYO3ZCuijra7Pbt/9H37pN2Ly1nrq7sVwaZyKHwsciSgAQRdomeTCymiM4GiyfhMDc8g73/t2OGToZErlD5M7KHvWo+ZbZ0KzW/T/lB45fXAjdGSrZFacdDxf2ceD0COrdW3j/2kg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e7310949-d26c-4741-da16-08df54972f2a
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:20:41.9215 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CYa6CAlLlP1fQl5r727gy8RCNu9rnNnF1UrXiA0TRzqAX2Q8Vt1TaJfK+iePEFm8/Ph5GLGINNIH2ucxbJoA6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR11MB9458
X-OriginatorOrg: intel.com
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: imre.deak@intel.com
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 03:25:47PM +0200, Jani Nikula wrote:
> On Thu, 26 Nov 2026, Imre Deak <imre.deak@intel.com> wrote:
> > Firmware may change DDI assignments during system suspend. Rebuild the
> > legacy routes on normal resume after IRQ postinstall masks HPD, and
> > refresh encoder VBT data, Type-C mode and lane reversal before hardware
> > readout and modeset restore. Update the logical HPD pin to HW IRQ source
> > mappings while keeping each encoder's logical pin fixed, so HPD block
> > counts need not be moved between pins.
> >
> > Keep legacy assignments found in hardware. When a legacy PHY needs a
> > new assignment, prefer its pre-suspend DDI before identity or other free
> > DDIs, keeping the same DRM connector where possible.
> >
> > Rebuild source and common link limits when a route changes, resetting
> > link-training/recovery state while retaining cached sink capabilities
> > for normal resume and detection.
> >
> > Disable pool DDC adapters during suspend and restore their routes before
> > the resume modeset. On failed xe suspend recovery, preserve cached
> > allocations and HPD mappings because HW HPD IRQs stayed enabled
> > throughout the sequence.
> >
> > When restoring the pre-suspend display configuration, reject modesets
> > for HDMI connectors whose encoders no longer serve HDMI-capable legacy
> > PHYs, or DP connectors whose encoders now serve legacy PHYs without DP
> > support. If DDI configuration fails, switch the pool encoders to ALT-only
> > operation, allowing DP restores while keeping HDMI unavailable.
> >
> > Signed-off-by: Imre Deak <imre.deak@intel.com>
> > ---
> >  drivers/gpu/drm/i915/display/intel_ddi_mgr.c  | 77 +++++++++++++++++++
> >  drivers/gpu/drm/i915/display/intel_ddi_mgr.h  |  2 +
> >  .../drm/i915/display/intel_display_driver.c   |  1 +
> >  drivers/gpu/drm/i915/display/intel_dp.c       |  9 +++
> >  drivers/gpu/drm/i915/display/intel_dp.h       |  1 +
> >  drivers/gpu/drm/i915/display/intel_tc.c       | 13 ++++
> >  drivers/gpu/drm/i915/display/intel_tc.h       |  1 +
> >  drivers/gpu/drm/i915/i915_driver.c            |  7 ++
> >  drivers/gpu/drm/xe/display/xe_display.c       |  6 ++
> >  9 files changed, 117 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > index 8f32e7c8dff27..a0157ff6afc04 100644
> > --- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > @@ -840,6 +840,83 @@ static void update_hpd_sources(struct intel_display *display)
> >  	}
> >  }
> >  
> > +void intel_ddi_mgr_suspend(struct intel_display *display)
> > +{
> > +	if (!intel_ddi_mgr_is_enabled(display->ddi_mgr))
> > +		return;
> > +
> > +	intel_gmbus_ddi_pool_update(display, false);
> > +}
> > +
> > +static void resume_ddi_resource(struct intel_display *display,
> > +				struct intel_encoder *encoder,
> > +				const struct intel_ddi_route *old_route)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	struct intel_digital_port *dig_port;
> > +	const struct intel_ddi_route *route;
> > +
> > +	if (!encoder)
> > +		return;
> > +
> > +	route = &mgr->route[encoder->port - PORT_TC1];
> > +	dig_port = enc_to_dig_port(encoder);
> > +	encoder->devdata = intel_ddi_mgr_get_devdata_for_ddi(display, encoder->port);
> > +	intel_tc_port_set_legacy(dig_port, mgr->enabled &&
> > +				route->mode == INTEL_DDI_ROUTE_LEGACY);
> > +	dig_port->lane_reversal = intel_ddi_mgr_encoder_has_lane_reversal(encoder);
> > +
> > +	if (mgr->enabled && old_route->mode == route->mode &&
> > +	    old_route->phy == route->phy)
> > +		return;
> > +
> > +	intel_dp_update_source_caps(&dig_port->dp);
> > +}
> > +
> > +static void resume_ddi_resources(struct intel_display *display)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	struct intel_encoder *encoders[INTEL_DDI_MGR_NUM_PORTS] = {};
> > +	struct intel_ddi_route old_route[INTEL_DDI_MGR_NUM_PORTS];
> > +	struct intel_encoder *encoder;
> > +	int ddi, err;
> > +
> > +	/* Only normal resume gets here, with HPD masked by IRQ postinstall. */
> > +	memcpy(old_route, mgr->route, sizeof(old_route));
> > +
> > +	err = configure_ddi_resources(display, old_route);
> > +	WRITE_ONCE(mgr->disabled_ddi_mask, 0);
> > +	if (err)
> > +		fallback_to_alt(mgr);
> > +	else
> > +		mgr->enabled = true;
> > +
> > +	update_hpd_sources(display);
> > +
> > +	if (err)
> > +		drm_err(display->drm, "DDIMGR: Cannot restore DDI pool: %d; using ALT mode\n", err);
> > +
> > +	for_each_intel_encoder(display->drm, encoder)
> > +		if (encoder->type == INTEL_OUTPUT_DDI &&
> > +		    intel_ddi_mgr_is_pool_ddi(display, encoder->port))
> > +			encoders[encoder->port - PORT_TC1] = encoder;
> > +
> > +	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++)
> > +		resume_ddi_resource(display, encoders[ddi], &old_route[ddi]);
> > +}
> > +
> > +void intel_ddi_mgr_resume(struct intel_display *display, bool suspend_failed)
> > +{
> > +	if (!display->ddi_mgr)
> > +		return;
> > +
> > +	/* Failed suspend leaves HPD IRQs enabled: preserve cached assignments. */
> > +	if (!suspend_failed)
> > +		resume_ddi_resources(display);
> > +
> > +	intel_gmbus_ddi_pool_update(display, true);
> > +}
> > +
> >  static u8 legacy_ddi_mismatch_mask(const struct intel_ddi_mgr *mgr, u32 resources)
> >  {
> >  	u8 ddi_mask = 0;
> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
> > index fddd69564b84d..6ddb30e826d4c 100644
> > --- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
> > @@ -14,6 +14,8 @@ struct intel_display;
> >  struct intel_encoder;
> >  
> >  void intel_ddi_mgr_init(struct intel_display *display);
> > +void intel_ddi_mgr_suspend(struct intel_display *display);
> > +void intel_ddi_mgr_resume(struct intel_display *display, bool suspend_failed);
> >  void intel_ddi_mgr_verify_state(struct intel_display *display);
> >  
> >  bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi);
> > diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/drivers/gpu/drm/i915/display/intel_display_driver.c
> > index b018608eae032..a9b03b4a1e76b 100644
> > --- a/drivers/gpu/drm/i915/display/intel_display_driver.c
> > +++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
> > @@ -780,6 +780,7 @@ static int __intel_display_driver_pm_suspend(struct intel_display *display, bool
> >  	intel_display_driver_suspend_access(display);
> >  
> >  	intel_encoder_suspend_all(display);
> > +	intel_ddi_mgr_suspend(display);
> >  
> >  	intel_dmc_suspend(display);
> >  
> > diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> > index 6f03a169931eb..60f041bd62979 100644
> > --- a/drivers/gpu/drm/i915/display/intel_dp.c
> > +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> > @@ -702,6 +702,15 @@ static bool intel_dp_set_common_link_params(struct intel_dp *intel_dp)
> >  	return params_changed;
> >  }
> >  
> > +/* Rebuild source limits after selecting a different physical port's VBT data. */
> > +void intel_dp_update_source_caps(struct intel_dp *intel_dp)
> > +{
> > +	intel_dp_set_source_rates(intel_dp);
> > +	intel_dp->reset_link_params = true;
> > +	intel_dp_set_common_link_params(intel_dp);
> > +	intel_dp_reset_link_params(intel_dp);
> > +}
> > +
> >  u32 intel_dp_mode_to_fec_clock(u32 mode_clock)
> >  {
> >  	return div_u64(mul_u32_u32(mode_clock, DP_DSC_FEC_OVERHEAD_FACTOR),
> > diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
> > index 36cd340d809f2..072facf627eba 100644
> > --- a/drivers/gpu/drm/i915/display/intel_dp.h
> > +++ b/drivers/gpu/drm/i915/display/intel_dp.h
> > @@ -59,6 +59,7 @@ void intel_dp_connector_sync_state(struct intel_connector *connector,
> >  void intel_dp_set_link_params(struct intel_dp *intel_dp,
> >  			      int link_rate, int lane_count);
> >  void intel_dp_set_source_rates(struct intel_dp *intel_dp);
> > +void intel_dp_update_source_caps(struct intel_dp *intel_dp);
> >  int intel_dp_get_active_pipes(struct intel_dp *intel_dp,
> >  			      struct drm_modeset_acquire_ctx *ctx,
> >  			      u8 *pipe_mask);
> > diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
> > index e01f367007424..df591966e08ef 100644
> > --- a/drivers/gpu/drm/i915/display/intel_tc.c
> > +++ b/drivers/gpu/drm/i915/display/intel_tc.c
> > @@ -1595,6 +1595,19 @@ static bool tc_port_is_enabled(struct intel_tc_port *tc)
> >  	       DDI_BUF_CTL_ENABLE;
> >  }
> >  
> > +void intel_tc_port_set_legacy(struct intel_digital_port *dig_port, bool legacy)
> > +{
> > +	struct intel_display *display = to_intel_display(dig_port);
> > +	struct intel_tc_port *tc = to_tc_port(dig_port);
> > +
> > +	mutex_lock(&tc->lock);
> > +
> > +	drm_WARN_ON(display->drm, tc->mode != TC_PORT_DISCONNECTED || tc->link_refcount);
> > +	tc->legacy_port = legacy;
> > +
> > +	mutex_unlock(&tc->lock);
> > +}
> > +
> >  /**
> >   * intel_tc_port_init_mode: Read out HW state and init the given port's TypeC mode
> >   * @dig_port: digital port
> > diff --git a/drivers/gpu/drm/i915/display/intel_tc.h b/drivers/gpu/drm/i915/display/intel_tc.h
> > index 6719aea5bd582..6d32eeb91d8da 100644
> > --- a/drivers/gpu/drm/i915/display/intel_tc.h
> > +++ b/drivers/gpu/drm/i915/display/intel_tc.h
> > @@ -96,6 +96,7 @@ void intel_tc_port_set_fia_lane_count(struct intel_digital_port *dig_port,
> >  				      int required_lanes);
> >  
> >  void intel_tc_port_init_mode(struct intel_digital_port *dig_port);
> > +void intel_tc_port_set_legacy(struct intel_digital_port *dig_port, bool legacy);
> >  void intel_tc_port_sanitize_mode(struct intel_digital_port *dig_port,
> >  				 const struct intel_crtc_state *crtc_state);
> >  void intel_tc_port_lock(struct intel_digital_port *dig_port);
> > diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
> > index 923b239714b7e..8f87ad87d45ac 100644
> > --- a/drivers/gpu/drm/i915/i915_driver.c
> > +++ b/drivers/gpu/drm/i915/i915_driver.c
> > @@ -54,6 +54,7 @@
> >  #include "display/i9xx_display_sr.h"
> >  #include "display/intel_cdclk.h"
> >  #include "display/intel_crtc.h"
> > +#include "display/intel_ddi_mgr.h"
> >  #include "display/intel_display_device.h"
> >  #include "display/intel_display_driver.h"
> >  #include "display/intel_display_power.h"
> > @@ -1237,6 +1238,12 @@ static int i915_drm_resume(struct drm_device *dev)
> >  	 */
> >  	intel_irq_resume(dev_priv);
> >  
> > +	/*
> > +	 * TODO: Move this to display code, keeping it before
> > +	 * drm_mode_config_reset().
> > +	 */
> 
> Why not do it now?

The resume order would need to be changed wrt. i915_gem_resume() at
least. That probably shouldn't cause an issue, but I'd still like to
leave it out from this patchset, as it's probably needed in stable as
well.

> 
> > +	intel_ddi_mgr_resume(display, false);
> > +
> >  	if (intel_display_device_present(display))
> >  		drm_mode_config_reset(dev);
> >  
> > diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
> > index b36a7cc83420d..a267dc9ed93d4 100644
> > --- a/drivers/gpu/drm/xe/display/xe_display.c
> > +++ b/drivers/gpu/drm/xe/display/xe_display.c
> > @@ -301,6 +301,12 @@ void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed)
> >  
> >  	intel_dmc_resume(display);
> >  
> > +	/*
> > +	 * TODO: Move this to display code, keeping it before
> > +	 * drm_mode_config_reset().
> > +	 */
> > +	intel_ddi_mgr_resume(display, suspend_failed);
> > +
> >  	if (intel_display_device_present(display))
> >  		drm_mode_config_reset(&xe->drm);
> 
> -- 
> Jani Nikula, Intel
