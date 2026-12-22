Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E879A606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 00:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XR2RwRQ0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7C1A10E3D5;
	Tue, 22 Dec 2026 00:40:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11CA410E3D5
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 00:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797900033; x=1829436033;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=1U+MOo/YlAZUD+eIR6mmfdqJaqYUiUM80Qff7tz72PE=;
 b=XR2RwRQ0sBQbNp1gq0J53h5bVGu6HUoBZURAVw4umkusZutQRy/8eAUo
 NOUwHIOggVyV6vhMVy6OV3gEdwB2EbblFuQt6Pstf8u/FVeYK6yUkkIIi
 TUgJcCQkw+ItP0MGhEKMK4pr6qBb0wsUzpUVxWbyvOOGokpVnozgW0T2p
 hCg2irBQzQhbUR3BZw0Aosc/eV8IYdlS2SBRUnx7SMumDvn3cK/nkh020
 unNKhCwYNx36Y5+RcxwfAqxC4mu4fG9hOIIkalQlGl0zYpsdfIH5YpoaQ
 LGSfyM2F63XI2LGU9cquyV78paXx6AvoV3jXJwrq7cTlVLZMQcGSTz8xI w==;
X-CSE-ConnectionGUID: fKiAT91UTlGTzB1DsGSojA==
X-CSE-MsgGUID: IV9rVmZARritDlK5BS70iw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7001948"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7001948"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:40:32 -0800
X-CSE-ConnectionGUID: YhTW4IxAQsqQxL2sepOGtw==
X-CSE-MsgGUID: l734ooBwR7OtDwj1sJzBYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18804139"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:40:33 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 16:40:32 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 16:40:32 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.69)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 16:40:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gPWYwhXziIwsavrNOgOfP7p5os5bPDMVW7phoqlzHzE4ok0KUVJyv4KDs2iXwJ01dR1k2ewc6dfD4X/0aCVupHs7X8e5sJ+qtzSzUX9596Po5iZwh7v+54FHD9aSQynU9GJJH+cK8arX0swog/1CHrKqRliMSdt4y5Oqcp/9w4k/cCrSJZYTNnMw6qetIsfPnTGkaAFmHFl+h4WyHr1YFg+fhcsdUWKhZwV7X55FePIwr1RAzOnEhsc/8Gf5nWotyL42yG8TdJ6GxmSZdquHZDw8xLumhtd6flZZptTbw3V6Tw1pk1jc7Tthm4Qmt7H+k4WmoNbiP2DXjmhe3nsK+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1U+MOo/YlAZUD+eIR6mmfdqJaqYUiUM80Qff7tz72PE=;
 b=ReLd8nn9CUqXsD2Bo4SIMPdDa/1/xAdqfHxo+vEZwGCLstVfOEOYQaxNg9157aOxmDmQMF37QQaGGQEtspT5UVVG8ODG0v86aszPlccg/5PFsGGbeuZS7EZlP9bM1avjSDA+AilzSISjtYnJGcsSeQHpdrHaNiAdfr8uh/89TPbZk02FGzAX4dMCMa5NMhUrcNAf2lbbnAyeQqu5QcdkyAdTyyL1Hjf3ELB27ymhOssAOFT7WPbV7qC6U7ibkgvuuy0ty5WiJROEuUU89rYwpj/MQqT3yzQmWDVinCPv6GGOhqTBTO/S3FZVhdObkIGH57TA08JT3i19JndBnYj6ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by IA1PR11MB8199.namprd11.prod.outlook.com (2603:10b6:208:455::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 00:40:28 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 00:40:28 +0000
Date: Mon, 21 Dec 2026 16:40:26 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 6/6] drm/xe/pagefault: track tile in local pagefault cache
Message-ID: <aynG+idPMy7lw5rB@gsse-cloud1.jf.intel.com>
References: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
 <20261221-numa-userptr-fault-mode-v1-6-643450ccc271@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-numa-userptr-fault-mode-v1-6-643450ccc271@intel.com>
X-ClientProxiedBy: BY5PR13CA0006.namprd13.prod.outlook.com
 (2603:10b6:a03:180::29) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|IA1PR11MB8199:EE_
X-MS-Office365-Filtering-Correlation-Id: 958481d7-f1ae-4dbd-b813-08df5fc42d21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|22082099003|18002099003|261021121427099003|10067099003|261009223027099003|261021123027099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|261028144727099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: r1nXIiYUfGKfI3iITH8lZhD9yenn+DbNLafJBlARSigRruLOYcrapYGvimbgtb1+7HVMfToEEiIUrLQDw/VIj6L0e88xS7fUqsrSM2wFCAiUlZ6EgaBQ8BXJe9ICOQOlH2eviEJyCf5fD4YIq5NorB9EhE+HMMdhsWP9BdzBxFiBp4Nnp+WnTUA7o/rbI+xG/mQtMRnvsPxWP58KcteFdXmpnt1kv18k4J1GrvtLGy2lI0DcnSkmIr/sPl7o+L4gHqpchsx/SkWiGgn2hvIpoXbsczs+Rk6tZCaKGEBR0nGhLtWoUgkqxb5n2v+ZAbvlXXzMvqJWpb95MmufnldcIl/2hGhXIn4Qs3PvyphABiQGNztHRpNY5FoYnW55OHVZgSSE1m84d2B4JNL3AJx9KXm5s3zW9Yq+ZgFRYGfedmYEZ0ush3ULEoaon0hTWhCel/8Vcv7XMU8l/uhEamizprn4CZrzPzaA8TkA2mReXn5LZ3nQMNtln3iwbA80TriIHWNu0Mguju1mJterO02hbZkoBzyznoXmatapJunaQrDjLULVwmitg1BgrLLtqIfsx7IdOPPd7yVXh3upSdZnez8ZTrvsykHD3JGVCvpel8LzzbGbFGjPffJCk9d+oU3YhmxU2eR9By0F1l8vAdgMHT+41lm7efCFvpys+a1uWo4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(22082099003)(18002099003)(261021121427099003)(10067099003)(261009223027099003)(261021123027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(261028144727099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NzTaT4JCvqrZTrwlHy4IfuILpaNlELUb2Xm4RocT0lH3aiAMwgU1Z0axfH6C?=
 =?us-ascii?Q?omVyk/2hJFLasYKhoPvwqnZTftqptG2nIJAUJ07oaOcIU8aK7ByeXeX/4Fi8?=
 =?us-ascii?Q?OgrU7SRmFr/Y3ba2ee7TTkv1GUzGkCz6DqJ4lDiovQ9amHjj1H+JMvwpK/Z/?=
 =?us-ascii?Q?JYnHzivtfx7T1TDO5zz3Jsh4SZqz11KIdwrxJdjSx0TCG/FAggbXPkWlXoQ1?=
 =?us-ascii?Q?aLqnfeRxXSeyboiWOehJ/YfBMcOq41Zepy4JCRKw5RTGbOX7cYS3HshA3T+y?=
 =?us-ascii?Q?6EPd/guYo+VEm51b44m7gSrcGFgTILzzTNMdrs1jGNzJubg3ougrAcwpbacl?=
 =?us-ascii?Q?oy5bJs4INaqqHUqXLZfUNhKSJCZMnc4b4zXLiqkLO+lcX9rQGFRchcIOzewz?=
 =?us-ascii?Q?+NR/gjXFtu+mzz8DU6OvlSBWKKKtEFd8H4d/aJBQfdu8LkuuEIcBsPRW6aDq?=
 =?us-ascii?Q?EimKhgaiAEXf4AJCRHTEf5zDoyZ4QyENXKGTd74k79DkEJGtMJpoPYD8dOKl?=
 =?us-ascii?Q?9h5tW6XIhuAhc/0MAykM6MPglpybr5A1hb/jRV4cV55HTR7DI96GQr5VNNT1?=
 =?us-ascii?Q?M1RMbQ6jiwPY3lFgPWJEoPneA7boeEETrtDS8c/tULsoqZOOKOs4AkC8oLFB?=
 =?us-ascii?Q?QyRb9rMO6PNOmC/BjQKgHLq6I8Eu2VHPlIuuvGaInhdqXXPtJqWZGaybtJI+?=
 =?us-ascii?Q?1/SwV822e8McWAUadoFq9G4h5Z+Jnc7HyhGgxHDgHxUK4tkndg/64qqxWAuy?=
 =?us-ascii?Q?xFxOnlgKEt5M+i1D7rG/kuWJO/HBKkVBUG+vhJ05bUPzEgIW7iYzEekcHgPo?=
 =?us-ascii?Q?/akyXMc/sfTsC5ETsbmPiNWnHclaVrQ6QsjXTYFg1u0Q9UwEHElKYVHeR1qG?=
 =?us-ascii?Q?qWs2pjA3E36U1j9dz1nbTirf8H2ppLIvwtr45FGq+bb0jwl9YlMtrw7g2iW9?=
 =?us-ascii?Q?/3qbBLfwTvqD5UOWRkbYXi50U3Qs1GK6mQ3fd9U1wNEjnH6OtXeAcw/Kpm1c?=
 =?us-ascii?Q?iueeexI9Dgr754bGMD2+0CJpkkw5vVIw7fgY5eSuDrESc9Emrp8gV0nszwPO?=
 =?us-ascii?Q?26seRfD2fn8jbRJ+F5ii/YbpoAcOblr6AsHlSArBp5Li6L/80k7TyCEU4mAN?=
 =?us-ascii?Q?1SU55Nu79ZT17kcGW2xF50rW62s8eFqPvTAIk9rczCJ59YMpj2eZx319Bgkp?=
 =?us-ascii?Q?MoFiHYfCpac5Ce+IpE8/jhy9DQIAOBPlo69go2kcSvJdqtXxXlUR52LO/xMB?=
 =?us-ascii?Q?ynJM5C18o0pbtP3AtcBkYMz5VqLaP014GxVjBIMCsH2ydEYxNdtzsWTOd2c8?=
 =?us-ascii?Q?Tq2CTAsxYNO3jdA+BUPS2HUFqMjirkUkrkuXyXmv/w0jY+RAGb8gr3OZa0zX?=
 =?us-ascii?Q?jVdvx98d2g7BQ+ecc2fxUP5vgA+jaR9Wt5Avih5Gf6/WIeBNUgTxJ5Tk/KGC?=
 =?us-ascii?Q?uPZGyyxsKaFdZOJepUYDVAiz4LZuMvQ48Jr1r5ebbM4YPbD6MJAGIyJ3F5CE?=
 =?us-ascii?Q?ojpaIlLOiUa8f6PZy+AwqWyns12wcvgwLzbTptsuHRwuHNCn/He5RVPLmaph?=
 =?us-ascii?Q?Zqdawgr8I66PuZJc3jSbc/10loXn/vlVDMSDJs8Rxk9ELMtwDRW8XGlH4i7I?=
 =?us-ascii?Q?VhCUv2G6p7kX2JBFRjuEB8hIo6/ZIjVhPKpw7MvzFaH33lwDYyNKpnfgQSy2?=
 =?us-ascii?Q?xkzRuXE5FJpvXh7ltrPctu20xLhj05kScFVtGkpFsg4TQyilr+EQpwcMbV8M?=
 =?us-ascii?Q?n7fSks0h0nqG6ogCdU800lPdZHcSWzE=3D?=
X-Exchange-RoutingPolicyChecked: NdUEzALF5iDswRc8jYnmAZaKLc93bRXS9R9AUwaTvGRj9BemvOJNZmlWZrXZ22Q+kHW4UeI7N0e3Fv7rycNq+ehXsgjX6l5CJcv4EA+kUY2p7zJojinrRiD+3sxxq0p/SpOw+2lRCmpstysvVlDAsjodjVaWny5NaJHtVA3mJ0rKh2uOq7Y6AWG/euB5/KPrvu5G/u+6s5XmYOW4esicuBbBsBZeD+cxqCyFCWcn5ji24gfIf3q05IOf177Yx1bRw54kuB7J429lZ5DJWPFgaOgUjCeM2FV4AH7qLN4OUBckl7IU+kjdc4rv2dNUsHzGdSlZqHHem+jRfI0LN+DhcA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 958481d7-f1ae-4dbd-b813-08df5fc42d21
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 00:40:28.6747 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /yNwzjVWZmRQiTC43aRIFVPH+32VzaSAu5pTRd1hY2eIfDlJfyitgqipYn30ABuFb5iuvTmkR0GSQl9c/NE+ew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8199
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 03:49:33PM +0000, Matthew Auld wrote:
> xe_pagefault_queue_work() caches only (cache_start, cache_end, cache_asid)
> across faults popped from the device-wide pagefault queue. On multi-tile
> devices with per-tile page tables (has_pt_mirror), xe_vma_rebind() and
> xe_vm_range_rebind() bind only the faulting tile, and SVM atomic/preferred
> placement is also tile-dependent. A subsequent fault for the same ASID and
> range on another tile can hit the local cache and be acknowledged with
> err = 0 without binding that tile's page tables.
> 
> Record cache_tile = gt_to_tile(gt) alongside the cached range and require
> gt_to_tile(gt) == cache_tile for a local cache hit.
> 
> Fixes: f2b4b3f81466 ("drm/xe: Chain page faults via queue-resident cache to avoid fault storms")
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_pagefault.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
> index 516370ad38c6..2c572885c922 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -687,6 +687,7 @@ static void xe_pagefault_queue_work(struct work_struct *w)
>  	unsigned long threshold;
>  	u64 cache_start = XE_PAGEFAULT_CACHE_START_INVALID, cache_end = 0;
>  	u32 cache_asid = 0;
> +	struct xe_tile *cache_tile = NULL;
>  
>  	/*
>  	 * A live VM holds a PM reference, but a torn-down VM does not.
> @@ -707,7 +708,8 @@ static void xe_pagefault_queue_work(struct work_struct *w)
>  		bool invalidated = false;
>  
>  		/* Last fault same address, ack immediately */
> -		if (xe_pagefault_match(pf, cache_start, cache_end, cache_asid)) {
> +		if (gt_to_tile(gt) == cache_tile &&
> +		    xe_pagefault_match(pf, cache_start, cache_end, cache_asid)) {
>  			xe_gt_stats_incr(gt, XE_GT_STATS_ID_LAST_PAGEFAULT_COUNT, 1);
>  			goto ack_fault;
>  		}
> @@ -731,6 +733,7 @@ static void xe_pagefault_queue_work(struct work_struct *w)
>  			cache_start = xe_pagefault_start_addr(pf);
>  			cache_end = xe_pagefault_end_addr(pf);
>  			cache_asid = asid;
> +			cache_tile = gt_to_tile(gt);
>  		}
>  
>  ack_fault:
> 
> -- 
> 2.56.1
> 
