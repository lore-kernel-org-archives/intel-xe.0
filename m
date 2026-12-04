Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C776B606A32D
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 20:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cNmKg+na
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BE58113169;
	Fri,  4 Dec 2026 20:20:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA74810E3DF
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 20:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796415609; x=1827951609;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=XtB1XYko4Z8ZJQjo0OhwLQOBaWCLN8ZJvhS4l6+7VA4=;
 b=cNmKg+najY9QzOJEEeUBef+SeUzVH/m0yf0BAYjKiMGrt+96fBKmfnxI
 XYHDr6zIpwa/eERyiLol7ege44fM2uq5NYbuKaR/Q1Mo8bh9spZZ0YpcZ
 5CqWM4jB1FIFz9UAYCLKBFKILcUj2KxlL7QfrbK/dvwCsWhetoI9OY+6I
 VtKV67WXWmhiAp9KH8BQ95LiggmOY7bFi5Jh7XXsdbZPeS3j1BtgoS27J
 DrOZbUIFlg8a7vuH+hFMvDzT5o/hv7blZ9UCQaOxtWJOvfQ6PksLmOLMP
 Cc+ZfRb8Her8nIUUN1sTyQvjp9X1OdVIBPn6ODgYlfqZGxvw2s5jC+Qu+ Q==;
X-CSE-ConnectionGUID: /Dx0oa3WQFGUpNu8MBRy+g==
X-CSE-MsgGUID: I/+u+5DnSGy6l8zc6iSYNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5328003"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5328003"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 12:20:08 -0800
X-CSE-ConnectionGUID: x2bFIQ8RQDuLGM2GECD6mg==
X-CSE-MsgGUID: Yt/gVymIT7uSJxb4GtFqDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14027059"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 12:20:08 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 12:20:08 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 12:20:08 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.7) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 12:20:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NOT4ydOfLMl2yuf8JIrQt0AXXpsXDcANkFExH4AMuBnpePmJlq3AccKCR6zIlDYxnXLjXcbqKJ+Va8cFz5ZtBWvxmZBTv8k07fp5hiAcXMNdJ7YrHxjA4E/RUug0W/gX7cj7FBMEeWPQ3VQHdO8jRL6pGRTWzzZ49fYuCP9iamu3eRWXx8HWGJUn/jo0Gu2AMuYPQneHyDrK4uGs93e4hK6k7tEIq3e97bbHmkB5DOhXPEjnj48ixzRfdQPREoy2cQilPs9R/ZVrWRZ3MN7L26exeK4GtLyurhfPmi9vnz09q0/NhazHvtxJklPmiv3wVsp9qHsVdfv9dOv1YTJ4NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XtB1XYko4Z8ZJQjo0OhwLQOBaWCLN8ZJvhS4l6+7VA4=;
 b=ND2TJyIvJkkzbO6YEWPtEh01wHDqz5/IPoijG0cEYHTNaf9QERNA4qvXWiYIRIataZtaKbgtpnp661vTf3rO/iN3zOeN0zK0b7G/IOAOA5fxLCJ9OLzbvvUUv6vwaiFwEUw9Zwi9HMLdIyBQO9OH3JM+9cPQ0Oou1CqM2SLJT3yu7d4TdjkN83xdh167lApvo473xn0qDthihF+zRcuzjhHSLRrkxko8/3UtXAyer3kdZM8yv3JAb5uDqMhVwCKuPXw3LM816J3sMR+yHs/RsHjc/UOlNU0KXbCmrkcGgM5v60FPD88OArrLN1PmK5xbJEh0JVGbmZcXvfcBd0H0Mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by MN2PR11MB4566.namprd11.prod.outlook.com (2603:10b6:208:24e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 20:20:01 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 20:20:01 +0000
Date: Fri, 4 Dec 2026 12:19:59 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Carl Zhang <carl.zhang@intel.com>, "Tony
 Ye" <tony.ye@intel.com>, Matthew Brost <matthew.brost@intel.com>, Matthew
 Auld <matthew.auld@intel.com>, Gustavo Sousa <gustavo.sousa@intel.com>
Subject: Re: [PATCH] drm/xe: Order video decode engines even physical
 instances first
Message-ID: <20261204201959.GR6134@mdroper-desk1>
References: <20261204190130.937235-2-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204190130.937235-2-rodrigo.vivi@intel.com>
X-ClientProxiedBy: SJ0PR03CA0098.namprd03.prod.outlook.com
 (2603:10b6:a03:333::13) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|MN2PR11MB4566:EE_
X-MS-Office365-Filtering-Correlation-Id: 785929ae-67f1-459b-e19b-08df5243f9a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|56012099006|261026121527099003|261022113327099003|261022075727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: DhrpD2WgQ9xojmAtt23QaHOBzU++z799BP+pRmqdqvsTW1O8xr1Xp9oqL1KYf3Wv3MaabqNgbKWa92sBMhWYnJbHccOkxYW9nQLZUyw1AAGbzw22L3T5hgHjT8Yq78AvpIEBpKCdhA56eaBwkXfLJftmbcAbv4n3VXRph5xDABNr+BArS8h/mks0yst14Ifxy/cu6aV8B6rephGN3vUHmGCWWUTigyKqnbddoH2cpZVbnMI/HeQtPw1WXF6/ETlu/qRuilxik+OnlGmvtIIreQTM99Ol3vS4U05/b76JdHFNnOPdOCuuBznPankz2vigBRAckxFH/IjV170zcsaQeHepPIOUDa39321+v/heHwrCJGVRTkAY5CvIfXOLrpr/8JRvWZX/zU0W7ZR0CxpOMTUbsTMT/4dMmmSswOWCbL2RlonGLWCe/Vkc2ZVsJSO6jG/LZjwy754/HTvC/soS2adK9KH+1RVnzaAxZ+539VRc9NFiMklpKFZPhVIP3KUruyknuQFSaBXBBF5q5tU6pptwIORq7+7Mq2Tri5brxqINnu5svi2WTMjTjSEu17++v6VJduTuwJYvDFlUIn+uzQ6+tNL2kCZmby4ldD1M98EVijoh1CjEQtry81wgfsFKrCmnY9su7pylZPC5ABXBmW1NwBFR+DAMG/9iF3X89ww=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(56012099006)(261026121527099003)(261022113327099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZuItjaTuuVKGozOqCH3+NGkBSRXQrjbEpViDRomUU5CcQn7+G366kfkDQsSj?=
 =?us-ascii?Q?opA6aV35lMRUBhflDXlOUfWEKS1UAeFbNH/2D2aQxkBLV1vQMZOXtXPVKPMU?=
 =?us-ascii?Q?8nW4rbAdmvawtF2bKWexy1NcMaFJTmyMd22tBOlnLm5rIst0m9KMDUCXn22z?=
 =?us-ascii?Q?vkrer2VDp772CYn7emGDo8RnkDAs12dZpR31T1dLaz/cHTjop6mL7x4JgA4S?=
 =?us-ascii?Q?x7+D7S6K+cBDBvSXuEEpa/YOfpcQPKxHCZ8/XmhZf0h3L+qgGtjLIrZy1FUz?=
 =?us-ascii?Q?tqpg9gG33SExH95hPWQXMpyRRCKTNbOSDu/myinBjVZ6eBf9d5cshm/1g5VP?=
 =?us-ascii?Q?PihC1+0Nlnw7OUMev0dSpJMw6hWNgItIh/nPEViZPXrDc2h2QaWF52laGIT5?=
 =?us-ascii?Q?/31lPNvFgINvzieD6YDJzaOPmUMcssX/VZRjQVPWeYGQvimiZA6v/B7W1mT6?=
 =?us-ascii?Q?0fGZqLLBD69LTfujjtrE8Rl6iFxs0Zq1ocbG+t2QsrESjY7TezbIB20d0tl7?=
 =?us-ascii?Q?+Kw0eGgvedCvAGGlkEvTXgRg26xogofcAuBQmWpOTLZgKhUYAc3TullwbwMC?=
 =?us-ascii?Q?QXV9eycRyNOz75lJmCJigFw10AGN4v6oj35AObVOsygONlFMiQ8w4jx/HrAl?=
 =?us-ascii?Q?w7fnfPGo1kdZXssuhI1m9HupW49rwfNHlQjjJ2jkUaNcnLFLnrZjzeNvQoJq?=
 =?us-ascii?Q?aVe42HuFjdj8xeKFSWzW0nudlsrGFzTJJnWfViQ6JiDvrCWatdrQsPBjfq2H?=
 =?us-ascii?Q?41Ax1CvcqOG40O4Ss3QXIpzTYws09LcQOsXtRa3rSSMw7i5p93p+3vfUQtRd?=
 =?us-ascii?Q?+dNxrMU2COpttmZY4tfk3hMSxLcZpYG+wR/Lyn1xhroiHFOFeUxSKJ8uP+ah?=
 =?us-ascii?Q?pLrTaKLqrXfKJ0rerEmhuZnEz3EJrpZ3W/83mRgyKEFf+MFBg/RzAzq6s0Z/?=
 =?us-ascii?Q?1dv54ef93ZLPTvGELCO1T87AMqJhtz7kZkehdxz8TUvJ9eDhQYsccmhLr1yB?=
 =?us-ascii?Q?r8qabZyakz5BO9wvKwHu789135a0ZcyHbwdPq4V1RVabqIN8UCRzWubizFM/?=
 =?us-ascii?Q?I8r+6gC2y6mg9VzQMHexuCeJmyu+MfrX0B1G6p6G77kgyeq3+rO/xuZlRaO/?=
 =?us-ascii?Q?nYSGT1d072l9dLo/Y4QeciBLv56p8C2vxhND+p2vQBpT0zV4b+QzBx2G8U2d?=
 =?us-ascii?Q?5Qoe9VgzGbTp9juBpsVMb/+jryNWJSbEKCyiozuEDYji92Lb52FToWH3HcLL?=
 =?us-ascii?Q?klL7MiUjzljRLXjRruEj+gj2p/NzSiHbRQYkCr7KigURFT35tJDZ7AsxE+xs?=
 =?us-ascii?Q?qPg0WeWuPlu3ca2rz1NQx2RY27seDQfLjQU8MjtYs1pnLfL7Va/ZV+Mfe8Ch?=
 =?us-ascii?Q?VNn3QLwsQnx5v33qWoMypgDf7PlWOnGQ8b+2NyZ7MTPhgJnrftSRf7v5bsIM?=
 =?us-ascii?Q?0yHPQ+YQsOkiO8tGTfti6iAp8zp/uVLty4yv2DHImei2hDIFzPiwnjaq916H?=
 =?us-ascii?Q?kRrGXut6X8QDpBIAHZDA1TqjuTTNbdPsQybWMrclrMYsR7ICzfmadzgZ++Bq?=
 =?us-ascii?Q?LA0KFcYEFLY2R1sadNFaQIMfALoHxUit5fHDTu46YSM26K6xPfbo2I03Ev/7?=
 =?us-ascii?Q?oSACVoYyl9lULhPopblXCgX7y/rjz2QdoPdfz6ZJcZzCKN51XCS4IcRM8FAa?=
 =?us-ascii?Q?f7vyorT+PlsGjVsHW+Pdye6+92o+tznj6i67qxOebdg1iHJ3+b7atMY5Hew+?=
 =?us-ascii?Q?IwR40LHtxjrPLG2LZx4wZC6IXlJEhKM=3D?=
X-Exchange-RoutingPolicyChecked: FDyfQuOttBQFTxebSzViXVyqRRHOuGgnursDONEBy5k0Jo5syJxrBDowd6zx/+hFwzLQ3cuphvj9KLYJQ0HIlkVcHszZe/pfwTp+Jb/XMlSud39jWH6Pb3N9uhppUz5QRK1aOdEiIBqIV1WNj/dP6hZJ4YCqEu9EOIYjvu8guKbY78Pvi+OaFqTxNmvWwCJL3Oa/DH6bXLHjPnuQ9aA+tvI8zz0e0rVqld+j/7IHy731otCpJbMmgmCKotMwtvuHyt+A+7AaBAD55QwkNoQFPh+Q9POVpGsG2R342i8OPKvIgRWwC2hqqIF2/dXCk8NTep84PeRi9u0T2NO7iBexcw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 785929ae-67f1-459b-e19b-08df5243f9a0
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:20:01.6201 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y/LqqJx72B8MTsEnGnQ+20pA3nwtmuTf+kVDkHIxrCfC6uGrDGaCPch6WgIFIFUZSIl7BqUWbNbYGrtpZ39y7RzY1QpSZfjdOycR2TZI5GM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4566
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
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 02:01:31PM -0500, Rodrigo Vivi wrote:
> Video decode engines share some units in pairs (VCS0/VCS1, VCS2/VCS3,
> ...), and only engines from different pairs can decode the same frame
> together. GuC requires the engines of a parallel exec queue to be
> logically contiguous, but logical instances are assigned in physical
> order. So on a part with VCS0, VCS1 and VCS2, the valid pair VCS0+VCS2
> can't be used, and the logically contiguous VCS0+VCS1 is not useful.

What is the basis for this requirement statement?  Is there a bspec
reference?

Is this actually talking about SCMIs (aka media slices) and saying that
multi_lrc execution requires that each engine involved in parallel
execution be from a different SCMI?  If so, then I don't think this
patch using "pairs" is going to be correct as general logic; some
platforms/sku's have 1 potential engine per SCMI (so we really should go
0, 1, 2, ...), others have 2 potential engines per SCMI, etc. so
assuming "pairs" would only be correct for some platforms and not
others.  Also, this patch doesn't seem to be doing anything with the
VECS engines which also have different 1-per-SCMI, 2-per-SCMI, etc.
grouping configurations depending on platform/SKU (but not necessarily
the same group sizes as the VCS).

Assuming my guess is correct that what we're really worried about are
SCMIs, it seems like what we should really be doing is tracking
"max_vd_per_scmi" and "max_ve_per_scmi" in the media IP descriptor, and
then using those values to figure out the proper ordering of logical
IDs.  E.g., if a future platform potentially has 3 VDs per SCMI, then
you'd presumably want your order to go 0, 3, 1, 4, 2, 5 instead, right?
There are several other places in the code where we need to switch over
to such SCMI-based grouping anyway, so it would be good to confirm
whether this is just another instance of the same thing.


Matt

> 
> Number the even physical instances first, then the odd ones, like i915
> does (setup_logical_ids()) and like Windows. With VCS0/1/2, logical
> 0/1/2 map to physical 0/2/1, so both logical pairs are on different
> units.
> 
> This changes the logical numbering of video decode engines on some parts,
> but the logical order was never part of the uAPI and already changes with
> fusing. On DG2 it also restores the order i915 always used there.
> 
> Cc: Carl Zhang <carl.zhang@intel.com>
> Cc: Tony Ye <tony.ye@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Matt Roper <matthew.d.roper@intel.com>
> Cc: Gustavo Sousa <gustavo.sousa@intel.com>
> Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_hw_engine.c | 26 ++++++++++++++++++++++++++
>  1 file changed, 26 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
> index 959661ecb1a2..010e87cf5f4d 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
> @@ -742,6 +742,27 @@ static int hw_engine_init(struct xe_gt *gt, struct xe_hw_engine *hwe,
>  	return err;
>  }
>  
> +/*
> + * Video decode engines share some units in pairs (VCS0/VCS1, VCS2/VCS3, ...),
> + * and only engines from different pairs can work together on the same frame.
> + * GuC requires the engines of a parallel exec queue to be logically
> + * contiguous, so number the even physical instances first, then the odd ones.
> + * This way logically adjacent engines are on different pairs.
> + */
> +static void hw_engine_setup_vcs_logical_order(struct xe_gt *gt)
> +{
> +	static const u8 order[] = { 0, 2, 4, 6, 1, 3, 5, 7 };
> +	int logical_instance = 0;
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(order); i++) {
> +		struct xe_hw_engine *hwe = &gt->hw_engines[XE_HW_ENGINE_VCS0 + order[i]];
> +
> +		if (xe_hw_engine_is_valid(hwe))
> +			hwe->logical_instance = logical_instance++;
> +	}
> +}
> +
>  static int hw_engine_setup_logical_and_paging_mapping(struct xe_gt *gt)
>  {
>  	struct xe_device *xe = gt_to_xe(gt);
> @@ -799,6 +820,11 @@ static int hw_engine_setup_logical_and_paging_mapping(struct xe_gt *gt)
>  	for (class = 0; class < XE_ENGINE_CLASS_MAX; ++class) {
>  		int logical_instance = 0;
>  
> +		if (class == XE_ENGINE_CLASS_VIDEO_DECODE) {
> +			hw_engine_setup_vcs_logical_order(gt);
> +			continue;
> +		}
> +
>  		for_each_hw_engine(hwe, gt, id) {
>  			if (hwe->class == class) {
>  				hwe->logical_instance = logical_instance++;
> -- 
> 2.56.0
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
