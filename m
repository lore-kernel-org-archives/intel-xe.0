Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12F8606C019
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 06:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I8Rs/4Xm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 687F810E135;
	Wed, 16 Dec 2026 06:00:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5786B10E135
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 06:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797400839; x=1828936839;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=asLfFIHdwCwcEMVUY46+jqD66J/ofl9pdJiUIfAqTfc=;
 b=I8Rs/4XmzNpRS059rE+JCCWqVL8kgwvuwzGTqYd/nNlNVfvhnzaIlJC2
 FE1TdijliOucJbTXcJ+ySI60A363Oj7iO+g+da+oE553/24kJKszWaB8b
 envNXpOrttIm53elaRCBdLRcaWul5y4/2/gD/2UVZkCsvtedsClgB+Cgi
 zRgudghnDmT7qiHd7vLFBOSAtQvkqEDiZAi2Dkakj08FI6cQLjsBFcphW
 HLbp4dgjboOIrkUEXRi5iR+K90WD+88p/L7vjln2soH1b+ZWq2zhqSFrq
 6QqdzZwFAhtJnGjYE+R1XNN3w8Rfx+lyBXiVPPq6Z3YypEiNxPY4zSl3m A==;
X-CSE-ConnectionGUID: 0hZRc7CFRHCkTcJm9eL8Qw==
X-CSE-MsgGUID: mBdzzYeYRPerosUKgZK7gw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="148693"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="148693"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:00:39 -0800
X-CSE-ConnectionGUID: SDp6j944Sl2+gxN2JpAZ0w==
X-CSE-MsgGUID: bWqEwxwpTs6UC867pwkNxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17008070"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:00:38 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 22:00:37 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 22:00:37 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.42) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 22:00:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dOBe0QP01xQlMAGrIWBgyIHLnU6HEOH2pir5k/a6y8/B/2CckXaBKiNkgfdKUA6twj5cKIi83AM7fgS0hGe4azctuoBqfRRYvDsbg2asuW6I2h0QLrsBLXKD6evxByVrmEB22OODE2i1NaGfWi8GDrhZk01yBUPbqVzd0kTrI7NYUEs6RsVZ/mM9zrV4M06Qb1Uqb4Bfsi8kNeStIohBsW0LZIfVNSdvfSqAR2wbIpbBrJitdyYrZcDxnmmZNwN1wWr3eHyk8t4RU89VSvKIpTFq74BL3WSZO/PggEp2kUS3KcLeRvJ97lblHwyoDj1//kaJvoZ6pqVqFzxWoPKOcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dyH4PHLyCFPx3pUSlhp2q+QYsQYY62PEt+bWdNySDog=;
 b=kIt/xJbPpoksaurDBQqRzUGKPA1E7dWiCHp2ju4wO+LBHdPcZeg7ER7ORaaHpCCKpyB5oZYIATLDgZtZuUkEwqVT1F0yjtRIsMpkVEc9SsTcoPOzF2GDa+toe4TMNRJR1fKtBGjKtxiTs4JMlY6HGGBTbsmCdVdVGNPWgk3rzftSGPjqVbt5j7BufEQZ1JB/0iTqV64P/6m91n6cncIP5FYu28RemrEB9jIwfO1h6QirSKmpQFKZ50j/S6tTLRwPCPER5FKDWdXwnWvNQ+CaZn8wxSryRq686ngXlHAVLgmdZ5GfWErGzg1iAr2VYVNb1IlxUx/2LOjPjY4GaS5msA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by CO1PR11MB5043.namprd11.prod.outlook.com (2603:10b6:303:96::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 06:00:33 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 06:00:33 +0000
Date: Tue, 15 Dec 2026 22:00:31 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Ryan Neph <ryanneph@google.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Zhanjun Dong <zhanjun.dong@intel.com>, John Harrison
 <John.C.Harrison@intel.com>, Julia Filipchuk <julia.filipchuk@intel.com>,
 Ashutosh Dixit <ashutosh.dixit@intel.com>, <fnu.vishwanatha@intel.com>
Subject: Re: [PATCH 3/3] drm/xe/guc: Reduce GuC log snapshot chunk size to 16
 KiB
Message-ID: <ayIo/z3epJ6L8nhY@gsse-cloud1.jf.intel.com>
References: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
 <20261215-guc_log_chunk_size-v1-3-5e9ee67f0db0@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-guc_log_chunk_size-v1-3-5e9ee67f0db0@google.com>
X-ClientProxiedBy: MW4PR04CA0141.namprd04.prod.outlook.com
 (2603:10b6:303:84::26) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|CO1PR11MB5043:EE_
X-MS-Office365-Filtering-Correlation-Id: 78038ac3-e764-4873-7b6a-08df5b39e552
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|4143699003|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|56012099006|261022075727099003|261102123227099003|261022115727099003|261028144727099003|261026140227099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: FOYwv+pBqJdpQuGsvwKA98j7Rr5iipVwYH60OSYp/S3aw3tfej4GRmtEwSDPc6KeqlHkYTBLc5Kt2g96FHLq8g9TC+AmxWMiZJgU28fDVgUtjpFp6Y4uUVrUKDj7D5quDjP4mrfVSa5Cfd6dTh3v2DrQg6v4Sn/8YnHCDZwXuxmOj2gaem1XCU6b3IQBPKcBXc8XMzIAyLa/ZhzG7SX7dab9fvDjDeX/a2/XBAmX7RoZy4rp8f1xuG782cwo/EBORDFatr1LFT7H4KNEUoVp24UOUVsuKOGZBjZE9TFWKO43CbSWuoXLTp6RsWf7lwcToQk0hxZUR9PtJP9uDNsZKALOjAvPLD3Km//+pSCtE2XM5ya1Ltrm0kj223MQqbwfWCq6lpmG+vXhFRg11UguA7ipcKPXxpmXnFJUiRt8FrIYDHBFD0gOXlFFpqAx7D2OGFKKd2BuUFKLO2GoWpphNfp3YaT0gYFXUaEghG3XKGeVDi1oaggqTn4r0D+ceLu2fkE9RmjnCjoFS4/nEzRf0946JPsbTJ9HIUGEQ4C06kHxQ0ff4XW6ikjhZ+mCDHH/F9b2Igwh8WmPbhGgjSWGRh1PND+qjTsPVy/sxdPi2WUh8AD09jq0pkd+cmXA8kaNxb8Ye2LjK5L7LIRy2vzbEE+aWBlI1d468AQ0ndOQq+s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(4143699003)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261022075727099003)(261102123227099003)(261022115727099003)(261028144727099003)(261026140227099003)(10067099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xQSpzGeyh0nOctmcWdcL/Fzv7LE3+j8Yktf6HoqBn2DZy1JDo5c4CwIqWpWh?=
 =?us-ascii?Q?DwYJEtyO9m4PrC/+OMReyfmHg+q3SiDhD8LrFgUfOrG67KKdyMUu0eusbpWS?=
 =?us-ascii?Q?3ITSfikii1fx9TVxknSaOt6braZKoox27gE0kxT3rsu1oTjn3dV5X3SRDL2H?=
 =?us-ascii?Q?jcdZJdo8sRjy5CJlMDHIn3inaMEQoiyDLyEzJLKE2zSqB1n3ZbLwGnY+BGfk?=
 =?us-ascii?Q?DT2zQJoBUqv8lHjjPY5LfPBU5iouZxUGvvKg7Q7H4Mn0wqGKNzocxJUP9dxl?=
 =?us-ascii?Q?1a4dk3QvtLYI+S8+AJH88ZAF3lldY4IKjrYHAURZr00WUG15zOjZBBC3RQIm?=
 =?us-ascii?Q?G4FOSuU1sofw2+bzR9CS5mUngyER3TE0JZIo8/ceCegpLsb9UyC08LOksmc5?=
 =?us-ascii?Q?9cwbDIwfVQ1+5KjU/da1KDdd+36EnPt7BAn/gN79fCi5RnSxUZrilWE//nDe?=
 =?us-ascii?Q?ym6YpcnCg2w9aYPo6aOB3Q46VH3jt/QK0s/BcayiNZaRuC2fRLgoY2/7DwRX?=
 =?us-ascii?Q?vQ0bUKAqMyWn0cRFayYQ6hMGH2TDXU9Q/r87NsiDotDKwmOQGCqW/KuU0yQ4?=
 =?us-ascii?Q?cywjDsVOFwb9JQ0TTy4iruvg/oB/6glHZNw+EbtKbAeL9Jx7tBeoq4fjhiQh?=
 =?us-ascii?Q?ge9bHzzCFAwAEm7+ZfSeTjMSic/cCu9fiNSEZ8bnkMxGwTjWBF0D0CC1H2xF?=
 =?us-ascii?Q?3G8TqLKzhvzzfG4igtyJYYQw3YOeevl3sJfjt+JqaOPtO1EqkmDLUL//1PDM?=
 =?us-ascii?Q?raOYseVj188OdZNeKJLJGFyVaIX/ibqK7Y0WUYkxq76FLHnmwbYqE8d/aBbB?=
 =?us-ascii?Q?pib0KUXIlsTPHRA2XUUveQxgZ9qkEUwYfboChw4nsGxtlRGNMj72053vDi/2?=
 =?us-ascii?Q?g5Vehv9V1UFgjQnrCXhmnZH2Pcb0YEZAunD98ntiabGYZP+0FDvGV3IuIkqT?=
 =?us-ascii?Q?tBIeOkKQClXQFBuhID5SXszxVA+pxa57AQo/SscbAVPQ7SMORVl0XHtXpsKN?=
 =?us-ascii?Q?ZcnFnrjBRW0FwBXBKYIbwzB7eummMUTMSeBnOyM++Y8dft1jrbPP8VrmjsPA?=
 =?us-ascii?Q?6HhXab2/8ifCVOpptNGD2k4TeeHRcrGf1NV06wbeQpaTLmQB8Sh2cHaLPPre?=
 =?us-ascii?Q?82IbPAi84+OUf7rQyZEogsBOdcPAZNIsDlBTDGPVtYRxnZB9UMypc5gQf6Kb?=
 =?us-ascii?Q?a/nFXI0bxlxDuAaUHBX55fCJoONY5QILJ5gc5iMIFzM0T9kRVrzOoKqzaXgL?=
 =?us-ascii?Q?ztltBMbXIqVaX+j/4exMCxaVeYc6ejmvMv2T2EKXKxYgtUhpRXYOzqweB8YH?=
 =?us-ascii?Q?XrD8B1p/Ymoh/Ayyl1YF5DI82SfF5BUpY3TTSCdIsE/5wdMnPn1K+YXC0pm8?=
 =?us-ascii?Q?o1zL4xIoM4F7iMubAgW58cluvTV00EB0ilpH4VKdO0es6+npaARbM7C+Gays?=
 =?us-ascii?Q?4BnKuSpHeNGTaM6/vpfOuRuSw67Ao0aVYm1pmW1gNIlB6iTVIZ0a8Epejl4g?=
 =?us-ascii?Q?udfIAVSM1tGYBB0G75Gr5ROItfxYcofmxhZRcMbSGEWsCfT5aRuoE/VtuCkl?=
 =?us-ascii?Q?XB5/tjoCZArGMEbYArd3rYDhIyns4YRZux9BUD3Q1NDCbMavqgjinbyBTf7+?=
 =?us-ascii?Q?WA51ty/Pso6ZxzToxx/+eri1cJZ7Z3EA0Hy3hhpTGnscTgZvW9qGcXy70Wvw?=
 =?us-ascii?Q?if/pXXoJWnz8M5zYGyHMqluCsWJz9hpPD4QXTKUBpAzaIDeYEVpAivDFPxAV?=
 =?us-ascii?Q?r3RI8N4vgadNnig/q1knIu+vmzsUzZ4=3D?=
X-Exchange-RoutingPolicyChecked: CFKQW8qtUdk0OPPAmwLDGXMjcSTJ6w95ECwVeQTmX1+pMfagXQymoPbxmbDS/mDLR4S4HOaajMvv/WYGEsS3/s2a+uEoy0hR/daZ64y2EvmSLU0WI8if/xC3JJcmTphvvpMNh4YsBqiasrDX9hX1ZSAvbgmPJLqGlcmZg2bJdx3l33SaoXbehwD1d43x2hHZatFMYSn8Bt+mRhaTSVXbHHVHk16Swe7n/uNNp82/KGHoHxY/XaPXlUT2HJt8aJ3mi93+IXyTUwG3wCKk2Tp4Sb7IKGVTxKvvsya/voPg/WPATBenhOr4m5RvHoGINOWKzLC4ftWEEkXDtIp3iH4tng==
X-MS-Exchange-CrossTenant-Network-Message-Id: 78038ac3-e764-4873-7b6a-08df5b39e552
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:00:33.0013 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D0IV0GXA0PKO9wPVpgSPTnu6cHc/QYm2CvtREg4+ACYgx7EzIUmnWwoad14xPRxP+NTlkmP/5Ko0uhBC4dcnRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5043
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:56:12PM -0800, Ryan Neph wrote:
> xe_guc_log_snapshot_alloc() allocates GuC log snapshot buffers in
> GUC_LOG_CHUNK_SIZE (SZ_2M) chunks. During GPU hang devcoredump capture,
> this runs in atomic context (GFP_ATOMIC), where order-9 (2 MiB)
> contiguous allocations frequently fail under memory fragmentation
> because direct reclaim and compaction cannot run, resulting in lost GuC
> logs in devcoredumps.
> 
> Reduce GUC_LOG_CHUNK_SIZE to SZ_16K, keeping each chunk buffer and the
> snapshot->copy pointer array below PAGE_ALLOC_COSTLY_ORDER (order-3).
> 
> Add compile-time assertions ensuring GUC_LOG_CHUNK_SIZE remains large
> enough for the 4 KiB GuC log state header read from snapshot->copy[0]
> and stays below PAGE_ALLOC_COSTLY_ORDER. Also pass __GFP_RETRY_MAYFAIL
> for non-atomic GFP_KERNEL snapshot allocations so diagnostic log
> capture avoids invoking the OOM killer under severe memory pressure.
> 
> Fixes: d8ce1a977226 ("drm/xe/guc: Use a two stage dump for GuC logs and add more info")
> Assisted-by: Gemini
> Signed-off-by: Ryan Neph <ryanneph@google.com>

Reviewed-by: Mattthew Brost <matthew.brost@inte.com>

> ---
>  drivers/gpu/drm/xe/xe_guc_log.c | 17 ++++++++++++-----
>  1 file changed, 12 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
> index 78d291ff2cbc..550b16f7cfa2 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
> @@ -10,6 +10,7 @@
>  #include <linux/zstd.h>
>  #endif
>  
> +#include <linux/mmzone.h>
>  #include <linux/string.h>
>  #include <linux/utsname.h>
>  #include <drm/drm_managed.h>
> @@ -26,8 +27,6 @@
>  #include "xe_mmio.h"
>  #include "xe_module.h"
>  
> -#define GUC_LOG_CHUNK_SIZE			SZ_2M
> -
>  /* Magic keys define */
>  #define GUC_LFD_DRIVER_KEY_STREAMING		0x8086AAAA474C5346
>  #define GUC_LFD_LOG_BUFFER_MARKER_2		0xDEADFEED
> @@ -46,6 +45,13 @@
>  #define GUC_LOG_BUFFER_STATE_HEADER_LENGTH	4096
>  #define GUC_LOG_BUFFER_INIT_CONFIG		3
>  
> +/* Keep under PAGE_ALLOC_COSTLY_ORDER to improve reliability of guc log capture
> + * under memory fragmentation and near-OOM.
> + */
> +#define GUC_LOG_CHUNK_SIZE			SZ_16K
> +static_assert(GUC_LOG_CHUNK_SIZE >= GUC_LOG_BUFFER_STATE_HEADER_LENGTH);
> +static_assert(GUC_LOG_CHUNK_SIZE < (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER));
> +
>  struct guc_log_buffer_entry_list {
>  	u32 offset;
>  	u32 rd_ptr;
> @@ -117,11 +123,12 @@ log_to_xe(struct xe_guc_log *log)
>  
>  static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *log, bool atomic)
>  {
> +	gfp_t gfp = atomic ? GFP_ATOMIC : (GFP_KERNEL | __GFP_RETRY_MAYFAIL);
>  	struct xe_guc_log_snapshot *snapshot;
>  	size_t remain;
>  	int i;
>  
> -	snapshot = kzalloc_obj(*snapshot, atomic ? GFP_ATOMIC : GFP_KERNEL);
> +	snapshot = kzalloc_obj(*snapshot, gfp);
>  	if (!snapshot)
>  		return NULL;
>  
> @@ -134,7 +141,7 @@ static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *
>  	snapshot->num_chunks = DIV_ROUND_UP(snapshot->size, GUC_LOG_CHUNK_SIZE);
>  
>  	snapshot->copy = kzalloc_objs(*snapshot->copy, snapshot->num_chunks,
> -				      atomic ? GFP_ATOMIC : GFP_KERNEL);
> +				      gfp);
>  	if (!snapshot->copy)
>  		goto fail_snap;
>  
> @@ -142,7 +149,7 @@ static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *
>  	for (i = 0; i < snapshot->num_chunks; i++) {
>  		size_t size = min(GUC_LOG_CHUNK_SIZE, remain);
>  
> -		snapshot->copy[i] = kmalloc(size, atomic ? GFP_ATOMIC : GFP_KERNEL);
> +		snapshot->copy[i] = kmalloc(size, gfp);
>  		if (!snapshot->copy[i])
>  			goto fail_copy;
>  		remain -= size;
> 
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 
