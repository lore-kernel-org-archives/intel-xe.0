Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B88606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 22:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OQfTuKnT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C6E610EB3D;
	Fri, 18 Dec 2026 22:21:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C46010E396;
 Fri, 18 Dec 2026 22:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797632498; x=1829168498;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Ocdoi5mkxiiQV01Tq/OS3xy9K5vPBvO9TudzObPq4Kc=;
 b=OQfTuKnTpeYwjJ8X5pITKUgua1Jwbgz/r/+C3TLX2ozUdNOsk2bUvBM1
 TWShzy3f47R6Oy2R9xDxOzIxlJDx425XNiNhNzY/JyLU8x/EHKVrYOJM6
 yTh672GqD4tpKXesvUD8MN/uQ3IHfmMazJSPdsq59o2Xfv4ncyl5WaZXh
 LhDiUSeZyOboWEetfSPAFOO9O//qE7BSWmZ9Xf4VE+9XCTc+RcBfFTVSj
 Rx719ZvHfByFHUHTnwqrHAf71imby4V4Iqy7u6myJuFZbnS28eBMhrV8d
 eYg/MFC14r5e0q0XSA6rlLF4HX0f4PqjqgseSMnLOiY+jrnABUlab9h/l w==;
X-CSE-ConnectionGUID: bcyOuIiwQQa5MjISD4kusw==
X-CSE-MsgGUID: vrLg/LiORX6IRLeHAD9pfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6724487"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6724487"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:21:38 -0800
X-CSE-ConnectionGUID: 9Q+4im02TAirPzK5DfY9PA==
X-CSE-MsgGUID: ETJeqiClScW7oBsxKYCrbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18417069"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:21:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:21:33 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 14:21:33 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.36) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:21:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uCVCyMA7rBWOBl1m3VKPJhRn2FvHHLjokvgHKgWGlE4XZSemGr8Cviz7ZIVKefT5t0oRv1IrgqAzO9U/p0oaRozvN5MXM93nhLaiEKQvM2BaW1Xr7c9UTWw95gxxXJpBBW2pATisQbgPNXT02+t8Zm4p/i2s9wGyhU6nMVO/RXbeUl1oF1l0IZxhZntfhnjBYYW2l5+GxtqUo90jzyPdrm+YmaMwPZoJTs60Uaqw/f7AUP6VKe4PvIXbcFIZNxMWxktTDh++Jw97b52R0/PNQc76IrwdeC/Ewspw9O6PZQS0hZ2AA+xseGqD1N1TX1HA+pZbJxM4axVGsRSdx5U4yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ocdoi5mkxiiQV01Tq/OS3xy9K5vPBvO9TudzObPq4Kc=;
 b=gzGcFoYQljFyWoRjKr+HMy7UcwFnbs/BRmGRZsk0quHjxjgs63BRw+uWwHoYYbNsC/Qb/8/sgbAmkTgWUFRsndiiQnTB24NJBixTbPSGCZ/qiLF0cIYeLgsLSA2e2/R8Kb2VHKGmfylPXGkMvfKFNr6pW0/V6IsGPU4GpxtKtOxtQntMxBT8DjNh3vRjamc/4t03iDIWsdY1rtb/VYA/6iyaqVbwxJyPXMyTAWKItFA4/QDULGxxzo10v7qcRwSqPf8GP0X22SCdvopHKS8/WAtCJd8z5cjgOcFJSCErJXjWlWva5Be5zvPPOa+3z14OYzNYPZ4XhncyOiCNg9dpzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SA0PR11MB4686.namprd11.prod.outlook.com (2603:10b6:806:97::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 22:21:30 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 22:21:29 +0000
Date: Fri, 18 Dec 2026 14:21:26 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>, "Arvind
 Yadav" <arvind.yadav@intel.com>, Nishit Sharma <nishit.sharma@intel.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
Subject: Re: [PATCH i-g-t] tests/intel/xe_madvise: Add tests for partial
 unbind of a DONTNEED VMA
Message-ID: <ayWx5gJE/vJFblxz@gsse-cloud1.jf.intel.com>
References: <20261218063317.109394-1-baoli.zhang@linux.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218063317.109394-1-baoli.zhang@linux.intel.com>
X-ClientProxiedBy: MW4PR04CA0278.namprd04.prod.outlook.com
 (2603:10b6:303:89::13) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SA0PR11MB4686:EE_
X-MS-Office365-Filtering-Correlation-Id: 4da41015-51af-4f83-42ec-08df5d554323
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|5023799004|56012099006|11063799006|18002099003|22082099003|261009220027099003|261028144727099003|261026121527099003|261009221727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|261009223327099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 5aLfGAu9czpyKRYhHheV00T3KPV+CRdTdnyRYWMNXLN055Sn/u8AnKZj60RoBkQxK3qeVK9hu5ajUxD+z1BTox+bggQzED6PhTfPj24YstsUJ6631ctb6MHxLj32XxjGMTrck7WGpOMOhZKejV6oKZDc+TUyVsh77hAs9WBfDYTjJDOlQJfJrKMaiKk1eSd+rCnUrMA+UwJZqN3uaA82i6bBAAsZVB3/FKsKOZMraJOxFRzkXs9Fdn0UWh7l2sj+sfgVGVKOSfeNxShuVQXSMdimIqBD+ODqGl4Zb14a4udWOb9hmqeTRQ2Tn509+fgkPCYBwUjVI8stXTcPz9RYuL95jGOAa5JHdoFmrTbOFbr1Yso34yfuW58TO/70HtqtGEkM1Pk+JLmmZR8FPItW8ix6oi1ooh+mWEip6Pc7lZg6GGyUQn6ECkP+MomGGsIH3BT4lxkprnD0P9AjUG+oNOHvJPA5uHyx1fTtkSEA0z++eY2iqrC09rm191ziT/pgoqQyk4mDoleC5ME6eKOCtsm6Wkcbgk03TW50iupNERZhhLzQmQWBThjaB66JL7rnLrlQyAwE6Wkq/jmum8r2tGwQzCGdwTyUYiT9+7+26PC6a8rB0wNPEVxCstyTuBFQNnpUDqPu1llYXfDlwBg7Offu2QzqnZ4/tMlHS0E7fcM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(56012099006)(11063799006)(18002099003)(22082099003)(261009220027099003)(261028144727099003)(261026121527099003)(261009221727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261009223327099003)(261009221227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Pk/6QcuUxCbqAmu+XESJGxqZZiBrnsGihnTLZdbXyjZvef48QemPfoECdf18?=
 =?us-ascii?Q?Rh5mTFklXriJCIF1tNYiVygExduzT8oVW2PQOF6ZAdbXoySElnRA8kV7dvPg?=
 =?us-ascii?Q?+oRGtokwK4G9srjUHsxZ5U0tQzq/tgXSbmcGFCdYVE5vbt9smZM3eeO1mdZQ?=
 =?us-ascii?Q?/nQTCuGwXCeeAE6KVg72/70OjBIZDFDywCsjh+EG99Z45IEsKMOgWDqkVFFY?=
 =?us-ascii?Q?CPsPZe0VSsF+LeSOBcxCN4AsAmDPbuhmzHs9W8NqCXPbURUpVt0qhKSO5XqP?=
 =?us-ascii?Q?yZjt2yFrIfmO8SDOlFgTSFmwJOmqy/TvKbYwo/SZYtwOqPXtJrs69hQLSPJw?=
 =?us-ascii?Q?lkd0s4cxCRcBBHK5rNRf3RDgLSwqESvd5AEKiu7SXk23bGbHFavTJslZfkWa?=
 =?us-ascii?Q?/nCFQSkoYOFQsWZW0Z9vZ/2pcB8/RYK95e43TKeoDUmz+sNJ5EZ6Se4oHM2v?=
 =?us-ascii?Q?2O4yUMMuz//c0PzvisblKsweIhKuVCAQSScuwB0J5MrEkvW2cjiafAQKxgGf?=
 =?us-ascii?Q?QzNGyTxaJ+YF4lczn8uUaP2CuePdGDJRomqdlA9s4xdvKLD9Kf1c05CGhqiy?=
 =?us-ascii?Q?poxbEvyvKYLQxiE63sn72Njkt1MzSp7IYGOWoVaMJ04LjyBlgSUlcTBI055H?=
 =?us-ascii?Q?4I43SWaBXjHO5M86p4VwUDx1HTmdlkjE5eU/XMdmHSLZ31GIzyo+ublrbyfV?=
 =?us-ascii?Q?DRrbpi36uvHZbmcNO/X7x8mV8fYChXyD0EdgLxOxZ4UvIbJ3iAQSPr97lmBb?=
 =?us-ascii?Q?XdUqoJMB/1v6ZBzDaQ3ZO6qfButE9JzbgIfgCDQ+Yv6OmptmMyrnwdp5UbGc?=
 =?us-ascii?Q?MSyQnos1phaw5E4b7MvYM1i3o7tvYlQ/kzoasBkAqUBKhgIlCKk9bw4ePpqg?=
 =?us-ascii?Q?Kihxgori4hfLAkF8mcMVzLGSMVwrD00yaIj043UUMnm6lWnJQmlwKZ/2kSJl?=
 =?us-ascii?Q?vFXRssGpL3wmmHQZvBVkfr8Hc78CRI/ly9OIDzfdf276fy/TebatCvux/XYy?=
 =?us-ascii?Q?LeEhHF53rq9qm+glkC9JPm5Bw8x6gQT2FV7NBEgruRNiset3zL283V0jja4Q?=
 =?us-ascii?Q?9esZkPDf2Ug5ONv7eorFO6nk2TRNZqkeNouPWpLOBTNKTjCEeowauA46qmuW?=
 =?us-ascii?Q?yfL+cWssFBeKaWqUnEdTvGDv2GrP8nIjx50VNGAXrw2HkpEUWgaEDFeIQTf9?=
 =?us-ascii?Q?A7CMy3n0UrFUPlgUOsHJ3x1tEv2ClWNjI7CNl3AApzLFUie3tap3OLplVw5N?=
 =?us-ascii?Q?P2iSr1wcR8ErH199WfaWw/C7JdLXG01qEfrmg12LfZGHnJQhWd8IdZmwV2Uu?=
 =?us-ascii?Q?2IIViczXbmXXi2SFx/WyXWtZFlENYj29IYdb+hKmlPlzWu6InCJ7DMADS/oJ?=
 =?us-ascii?Q?QmbohacP5cYeNWfKq/c4ciX2Zq7gB+ehGjk/SC5kJc1Dl+vCpOb+8aXQyOe9?=
 =?us-ascii?Q?76JnaO8xG9yf8yorcwHd2n47VBqzw1UR1o4oYhJbrobZx7YuIJ6LcEkkQRnq?=
 =?us-ascii?Q?A1FujOg7lfBqQxmt5pxn16rEKagqxW6QfdDCk0WWkedPb+UTM99LzT9vCOpQ?=
 =?us-ascii?Q?vCvNwGMGoQ6MER4DLpmcWt7I7GvhtUxiU8gnVge57Z6liHxmy139EXM/2abE?=
 =?us-ascii?Q?TrE80WG4wzihMomCN04MQT9yvrjlFguLXtMv2MRrVP5W+65GWTNuOxbtBN8o?=
 =?us-ascii?Q?m/07o1ZH+OB3T6nnNjc2t2bxSO/FiJpz7ULAFkPKlaF8NJsX/tGA8KVbX1nv?=
 =?us-ascii?Q?Snq8I+nCDqUntHAf5bp/L+r8Dm6NcJI=3D?=
X-Exchange-RoutingPolicyChecked: Spqm77yqqPS66bN3uNhO7rKB45dWhgmMXGzhybqaMC1R+UMl9jj0ZzlTjh3o6N5FahiXCz2Sz3jpwZFlCM5vUwM3lQK/3K9tlgePgxDej+HqzwZb/71DkBDIEVcpRE+P/X6H/oLGHpn3vBH5YON76BmdP0bmadFnOD8p5avh/P0p9aKgnTUK3miUgFTvOm4faedQA2hr7o9WRiOoXLzJtK2FohwHPIJWNjblA55guZnXKKNS6ooUfrB5AlXSqlgWpKvBwjBSC2S+ZkyyCIZI/0QpRF91kauhdCwA2bZKn/po+ITsotkJQ4fqWD9fC5ECPT+y+GrPR4elrKNxrtOiHA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4da41015-51af-4f83-42ec-08df5d554323
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 22:21:29.4089 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DprPCmX0O0mmL5FnYqUiGggDT0+S/XsF4nU68QXoKh8o91B+NQiOGEHer/ejTvFfZqIHwi/Vcx2Mw1VXgQefGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4686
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 02:33:17PM +0800, Baoli Zhang wrote:
> When part of a DONTNEED VMA is unbound, the kernel binds the parts left
> on both sides of the hole again, without validating the BO. If the
> shrinker has moved the BO out of TT before that, the BO has no sg table
> and xe_pt_stage_bind() hits a WARNING and a NULL pointer dereference.
> The kernel fix is "drm/xe: Fix NULL sg table dereference when binding a
> DONTNEED VMA".
> 
> Add subtests for this. Each one partially unbinds a DONTNEED BO, marks
> the remaining parts WILLNEED again and checks that GPU writes to them
> land at the right offsets in the BO:
> 
> - rebind: the BO is not shrunk, so its pages must stay mapped.
> - shrunk: the shrinker moves the BO out of TT first. This needs swap,
>   the subtests skip without it.
> - shrunk-mixed: the BO is also bound at a second address that stays
>   WILLNEED, so only the VMA is DONTNEED, not the BO.
> - rebind-scratch, shrunk-scratch: the same on a scratch VM.
> 
> Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  tests/intel/xe_madvise.c | 194 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 194 insertions(+)
> 
> diff --git a/tests/intel/xe_madvise.c b/tests/intel/xe_madvise.c
> index 383115a74..0020dca92 100644
> --- a/tests/intel/xe_madvise.c
> +++ b/tests/intel/xe_madvise.c
> @@ -1105,6 +1105,191 @@ static void test_partial_unbind_dontneed(int fd)
>  	xe_vm_destroy(fd, vm);
>  }
>  
> +#define REMNANT_SHRINK		(1 << 0)
> +#define REMNANT_MIXED		(1 << 1)
> +#define REMNANT_SCRATCH		(1 << 2)
> +
> +#define REMNANT_BO_SIZE		SZ_64K
> +#define REMNANT_HOLE		SZ_16K
> +
> +/**
> + * SUBTEST: partial-unbind-dontneed-rebind
> + * Description: Partially unbind a DONTNEED BO, mark the remaining parts
> + *              WILLNEED again and check that GPU writes to them land in
> + *              the BO.
> + * Test category: functionality test
> + *
> + * SUBTEST: partial-unbind-dontneed-rebind-scratch
> + * Description: Same as partial-unbind-dontneed-rebind, on a scratch VM.
> + * Test category: functionality test
> + *
> + * SUBTEST: partial-unbind-dontneed-shrunk
> + * Description: Same as partial-unbind-dontneed-rebind, but let the shrinker
> + *              move the BO out of TT first. Needs swap.
> + * Test category: functionality test
> + *
> + * SUBTEST: partial-unbind-dontneed-shrunk-mixed
> + * Description: Same as partial-unbind-dontneed-shrunk, with the BO also
> + *              bound at a second address that stays WILLNEED.
> + * Test category: functionality test
> + *
> + * SUBTEST: partial-unbind-dontneed-shrunk-scratch
> + * Description: Same as partial-unbind-dontneed-shrunk, on a scratch VM.
> + * Test category: functionality test
> + */
> +static void test_partial_unbind_dontneed_rebind(int fd,
> +						struct drm_xe_engine_class_instance *hwe,
> +						unsigned int flags)
> +{
> +	const uint64_t addr = PURGEABLE_ADDR;
> +	const uint64_t addr2 = PURGEABLE_ADDR2;
> +	const uint64_t batch_addr = PURGEABLE_BATCH_ADDR;
> +	const size_t size = REMNANT_BO_SIZE;
> +	const size_t batch_size = PURGEABLE_BO_SIZE;
> +	/* BO offset, GPU address and value of each write */
> +	const struct {
> +		uint64_t offset, addr;
> +		uint32_t value;
> +	} writes[] = {
> +		{ 0x10, addr + 0x10, 0xdeadbeef },	/* before the hole */
> +		{ 0x8020, addr + 0x8020, 0xcafef00d },	/* after the hole */
> +		{ 0xc030, addr2 + 0xc030, 0x600dcafe },	/* second binding */
> +	};
> +	int num_writes = flags & REMNANT_MIXED ? 3 : 2;
> +	struct drm_xe_sync sync = {
> +		.type = DRM_XE_SYNC_TYPE_USER_FENCE,
> +		.flags = DRM_XE_SYNC_FLAG_SIGNAL,
> +		.timeline_value = PURGEABLE_FENCE_VAL,
> +	};
> +	/* The exec user fence is written by the GPU, so use a syncobj */
> +	struct drm_xe_sync exec_sync = {
> +		.type = DRM_XE_SYNC_TYPE_SYNCOBJ,
> +		.flags = DRM_XE_SYNC_FLAG_SIGNAL,
> +	};
> +	struct drm_xe_exec exec = {
> +		.num_batch_buffer = 1,
> +		.num_syncs = 1,
> +		.syncs = to_user_pointer(&exec_sync),
> +		.address = batch_addr,
> +	};
> +	uint32_t vm, bo, batch_bo, exec_queue, retained;
> +	uint64_t sync_val = 0;
> +	uint32_t *data, *batch;
> +	int b = 0;
> +
> +	/* The shrinker only backs up non-purgeable BOs when there is swap. */
> +	if (flags & REMNANT_SHRINK)
> +		igt_require_f(igt_get_total_swap_mb() > 0, "No free swap\n");
> +
> +	vm = xe_vm_create(fd, flags & REMNANT_SCRATCH ?
> +			  DRM_XE_VM_CREATE_FLAG_SCRATCH_PAGE : 0, 0);
> +	sync.addr = to_user_pointer(&sync_val);
> +
> +	/* System memory, so that the shrinker can move it out of TT */
> +	bo = xe_bo_create(fd, 0, size, system_memory(fd), 0);
> +	data = xe_bo_map(fd, bo, size);
> +	memset(data, 0, size);
> +	munmap(data, size);
> +
> +	xe_vm_bind_async(fd, vm, 0, bo, 0, addr, size, &sync, 1);
> +	xe_wait_ufence(fd, &sync_val, PURGEABLE_FENCE_VAL, 0, NSEC_PER_SEC);
> +
> +	if (flags & REMNANT_MIXED) {
> +		sync_val = 0;
> +		xe_vm_bind_async(fd, vm, 0, bo, 0, addr2, size, &sync, 1);
> +		xe_wait_ufence(fd, &sync_val, PURGEABLE_FENCE_VAL, 0,
> +			       NSEC_PER_SEC);
> +	}
> +
> +	/* The BO is idle and WILLNEED, so this moves it to SYSTEM */
> +	if (flags & REMNANT_SHRINK)
> +		igt_purge_vm_caches(fd);
> +
> +	retained = xe_vm_madvise_purgeable(fd, vm, addr, size,
> +					   DRM_XE_VMA_PURGEABLE_STATE_DONTNEED);
> +	igt_assert_eq(retained, 1);
> +
> +	/*
> +	 * The parts left on both sides of the hole keep DONTNEED, and the
> +	 * kernel binds them without validating the BO.
> +	 */
> +	sync_val = 0;
> +	xe_vm_unbind_async(fd, vm, 0, 0, addr + REMNANT_HOLE, REMNANT_HOLE,
> +			   &sync, 1);
> +	xe_wait_ufence(fd, &sync_val, PURGEABLE_FENCE_VAL, 0, NSEC_PER_SEC);
> +
> +	/* Not purged, so both parts must still have their content */
> +	retained = xe_vm_madvise_purgeable(fd, vm, addr, REMNANT_HOLE,
> +					   DRM_XE_VMA_PURGEABLE_STATE_WILLNEED);
> +	igt_assert_eq(retained, 1);
> +	retained = xe_vm_madvise_purgeable(fd, vm, addr + 2 * REMNANT_HOLE,
> +					   size - 2 * REMNANT_HOLE,
> +					   DRM_XE_VMA_PURGEABLE_STATE_WILLNEED);
> +	igt_assert_eq(retained, 1);
> +
> +	batch_bo = xe_bo_create(fd, vm, batch_size, vram_if_possible(fd, 0),
> +				DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM);
> +	batch = xe_bo_map(fd, batch_bo, batch_size);
> +	for (int i = 0; i < num_writes; i++) {
> +		batch[b++] = MI_STORE_DWORD_IMM_GEN4;
> +		batch[b++] = writes[i].addr;
> +		batch[b++] = writes[i].addr >> 32;
> +		batch[b++] = writes[i].value;
> +	}
> +	batch[b++] = MI_BATCH_BUFFER_END;
> +	munmap(batch, batch_size);
> +
> +	sync_val = 0;
> +	xe_vm_bind_async(fd, vm, 0, batch_bo, 0, batch_addr, batch_size,
> +			 &sync, 1);
> +	xe_wait_ufence(fd, &sync_val, PURGEABLE_FENCE_VAL, 0, NSEC_PER_SEC);
> +
> +	/* The exec must map both parts to the BO's pages again */
> +	exec_queue = xe_exec_queue_create(fd, vm, hwe, 0);
> +	exec_sync.handle = syncobj_create(fd, 0);
> +	exec.exec_queue_id = exec_queue;
> +	xe_exec(fd, &exec);
> +	igt_assert(syncobj_wait(fd, &exec_sync.handle, 1, INT64_MAX, 0, NULL));
> +	syncobj_destroy(fd, exec_sync.handle);
> +
> +	data = xe_bo_map(fd, bo, size);
> +	for (int i = 0; i < num_writes; i++)
> +		igt_assert_f(data[writes[i].offset / 4] == writes[i].value,
> +			     "bo+0x%" PRIx64 ": 0x%08x, expected 0x%08x\n",
> +			     writes[i].offset, data[writes[i].offset / 4],
> +			     writes[i].value);
> +
> +	/* Nothing else in the BO may have changed */
> +	for (uint64_t offset = 0; offset < size; offset += 4) {
> +		bool written = false;
> +
> +		for (int i = 0; i < num_writes; i++)
> +			written |= offset == writes[i].offset;
> +		if (!written)
> +			igt_assert_f(!data[offset / 4],
> +				     "bo+0x%" PRIx64 ": stray write 0x%08x\n",
> +				     offset, data[offset / 4]);
> +	}
> +	munmap(data, size);
> +
> +	xe_exec_queue_destroy(fd, exec_queue);
> +	gem_close(fd, batch_bo);
> +	gem_close(fd, bo);
> +	xe_vm_destroy(fd, vm);
> +}
> +
> +static const struct section {
> +	const char *name;
> +	unsigned int flags;
> +} remnant_sections[] = {
> +	{ "rebind", 0 },
> +	{ "rebind-scratch", REMNANT_SCRATCH },
> +	{ "shrunk", REMNANT_SHRINK },
> +	{ "shrunk-mixed", REMNANT_SHRINK | REMNANT_MIXED },
> +	{ "shrunk-scratch", REMNANT_SHRINK | REMNANT_SCRATCH },
> +	{ NULL },
> +};
> +
>  int igt_main()
>  {
>  	struct drm_xe_engine_class_instance *hwe;
> @@ -1167,6 +1352,15 @@ int igt_main()
>  				test_partial_unbind_dontneed(fd);
>  				break;
>  			}
> +
> +		for (const struct section *s = remnant_sections; s->name; s++) {
> +			igt_subtest_f("partial-unbind-dontneed-%s", s->name)
> +				xe_for_each_engine(fd, hwe) {
> +					test_partial_unbind_dontneed_rebind(fd, hwe,
> +									    s->flags);
> +					break;
> +				}
> +		}
>  	}
>  
>  	igt_subtest_group() {
> -- 
> 2.43.0
> 
