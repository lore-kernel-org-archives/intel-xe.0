Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB4F606A32A
	for <intel-xe@archiver.kernel.org>; Sun, 27 Dec 2026 15:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q7eC+FkB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 734BE10E50C;
	Sun, 27 Dec 2026 15:08:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FCF610E50C
 for <intel-xe@lists.freedesktop.org>; Sun, 27 Dec 2026 15:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798384126; x=1829920126;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=GCs0Hp4V1lIu32R0LZ2ABGipsDCHCOvwq9bmGgkZTO8=;
 b=Q7eC+FkBWOAf3H8JNJTu/KbYITDZcpJZz7WFqCpPYSD5i33rE4YfCkWI
 H/rvwl9mlFZNYocBNZB0BScVLZ87809Casv0a5fNFKMchmT6bR9ynSU5q
 6zBc+ZwUojHxzfP3D1AxQ1qZYSOHLpiu5d40i8pFM1b/BhvpZkA5AYRCi
 a+zvhRRz18Lfw2qrPwnEFI1Vw0tCoLHd6BFPQ7Z+thXvUO4ORJbj7Lb/m
 1l906SgCuMJgMqANBTBO46b7tZvQQXEq89AC/Qlinf/cwAoJf87r/eFHP
 ZcKXgL6W8WVQedevf1RAio4LctNzwGK8mwRYgirjB1dE0tZm5Cnii9/vv g==;
X-CSE-ConnectionGUID: Hxenw99NS4y+JRXs2IWB4A==
X-CSE-MsgGUID: fYcOixTrR52JOdX25jtYqA==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7364577"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7364577"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 27 Dec 2026 07:08:45 -0800
X-CSE-ConnectionGUID: ozFiT0v1QVGYj3SirQkO/A==
X-CSE-MsgGUID: YOuiWAfRTviAT8TBs07uBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; d="scan'208";a="20337281"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 27 Dec 2026 07:08:43 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 27 Dec 2026 07:08:43 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 27 Dec 2026 07:08:43 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.65) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 27 Dec 2026 07:08:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eA6B7za2kvO7c/gOtnB3oW7jG9BsddtrW7uDS7gbyOwHcxLbmjyN9sToHNz/HKT6weM2OIkGqmLcbs9L2UyRaiqfBiNYoWGDtCEMtJoxuOpCr+0wRSspWLT9DHpOQzIRAtobaiCkSGj8CRnvkbSaP/qGu3sgv5OKOTSAs/t7OA4egRgWM5jk2IE9lk9TuJjamy8Z0wnnq5RI0h4YJrJb7qlicH9PmGbQi18eqUbsNzUVA5D6Rg2MByt1qv5TXPoffMaObHpJ3YG6ErAiY4Bap9f037TmIGPU/xMTJEKueKGwNft44WC8LC2cfitIq8i1bksYpuPBl2RdHEWQOxJM9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GCs0Hp4V1lIu32R0LZ2ABGipsDCHCOvwq9bmGgkZTO8=;
 b=zBMSzfH9N2CP4rzOX44veXfrdG3OtOqPkmcyQRwbD6t/uR5BXxnndXB+iiWaLJySGK9CIzI+JDnIyI/GuZkcfFTElt9E6KH2iRcj2B+frU8VqKIRoSO7Hu3rWz62kCnZLjoQB+T7JWQUNM8ArdCTyndp/rtgBwYlCqcYqYa87MJtyYgzn1pKz7EHt+l4p+hw+afQNgHFuQFjU89TXwpk71bWJdAanezq9SBsJHz6Hq0Q8fasnn5KwuTGtYxY7J33U+n4N81HzN+Agb3KkxDr+XplqdGRawG8SBz8kUa74eEqkX38R9nWRNuMkYThT9158x2CdRZPkZyFyfoDq7Z14g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by SA1PR11MB6872.namprd11.prod.outlook.com (2603:10b6:806:2b2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Sun, 27 Dec
 2026 15:08:37 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 15:08:37 +0000
Date: Sun, 27 Dec 2026 07:08:35 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: Re: =?utf-8?B?4pyXIFhlLkNJLkZVTEw6IGZhaWx1?=
 =?utf-8?Q?re_for_drm=2Fxe=3A_Generi?= =?utf-8?Q?c?= compute preempt timeout
 with robust TDR handling (rev6)
Message-ID: <20261227150835.GC6083@mdroper-desk1>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
 <179797795365.51129.630818491218920979@4e37c511c3a2>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179797795365.51129.630818491218920979@4e37c511c3a2>
X-ClientProxiedBy: SJ0PR03CA0183.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::8) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|SA1PR11MB6872:EE_
X-MS-Office365-Filtering-Correlation-Id: 70652c17-e7ee-41b7-5648-08df642b4848
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|261223233116899003|18002099003|22082099003|10067099003|261021133027099003|261021135927099003|261021123027099003|261021130227099003|261021121427099003|261022113327099003|261022075727099003|261009223327099003|261026121527099003|261022115727099003|261022105027099003|261009221227099003|261009221727099003|261026135527099003|261026130827099003|261009223027099003|261009220027099003|261026140227099003|261028144727099003|261102123227099003|4143699003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: 8WOpAZPKh31F2g5OpL/YtgdCzUnbRgx7VfiAXMCLEdt4AhikoHYMVUel7ElG7vOIAPqGyoLBnf8kLueZeZVqipwFmwEOLPR8pE+df61mQMfpSVFeevgxFDKDpCf/KgoHBmQfdRU2IH8GjkOj8dky32DpLBiJnrWjTGLaGU9ZA2CI5HCi3PknUt9A/GWk4/8U5FDgM5+uXStnc6aY5Gas0LQil5bdh/YG4Tg/AS7nYYQkPPJcINegN/dNrgs2nxt19SQveWWIbRYgVHyrnf6XhqROQFWPcIy7rADdVnWXIRwbSEJGoUuDqeoWTWU/CrThrxH08fV1jTM8G08GrG/aDgiafPA3EpKzUCzgph5Wr/ExSXvCPGjmcbk6Bg6IJB99B1eIi4KcOanNeJZeoDtgyEIW2ZwysFBjA9oNgzgIELBf8OAJD78Lx5MNbZgH+4WRkjS7a2t8W+XJzPKxLkWDjmW3Tvvjc3Y3RkRNDrrY6bWtES1/KLDvR61T0TJEyucuui82ZYjq/BE+xY0p/DVuxy1hsaKjzqhdigQe+NWxOjngdOUrq0rDbVzjh3CNsyDQu+1Oa90cVFmGQtJIqpwdYpvZkBL1Vp6y73qoezqriTU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:vi; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021133027099003)(261021135927099003)(261021123027099003)(261021130227099003)(261021121427099003)(261022113327099003)(261022075727099003)(261009223327099003)(261026121527099003)(261022115727099003)(261022105027099003)(261009221227099003)(261009221727099003)(261026135527099003)(261026130827099003)(261009223027099003)(261009220027099003)(261026140227099003)(261028144727099003)(261102123227099003)(4143699003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BndTSOQIJlriDOWjBJ5MygfqqgayBevN9Py3XscqxygV+RelIjWBCiEpsuJ6?=
 =?us-ascii?Q?yBH2pzuhttGXO+tQl5S2FQR8Du8ERtdMAr9wbMUoRAirhfKhtbnAGj5To2OU?=
 =?us-ascii?Q?rqZyEpuuH5smHyC/w+dDYtO7gip5mRVFsLI0+NKDzeBSu1JzIiI21+XZP/Pg?=
 =?us-ascii?Q?dC8cuTJpJXvwfDvtdVVjO32iMmeEXynzLrgAKcvKVy8U8dMrS76AVwlo1Qjq?=
 =?us-ascii?Q?lABD4LEUksHAJ3f/9nkrZoOKQBQLa2MFp6oH7S1bE7SO9Ry5xlJTCr7zmuDE?=
 =?us-ascii?Q?G7XXqtRQjmiFT7qSOSfjJl79lMgtgkr4YzNrgBJ3N0fNIIQ9Lefj4oIgl8j3?=
 =?us-ascii?Q?YaNtBiKfMYxZrp2jmAgPnwCyy/DAeG1LVyKsmo2Ax9KXzDbUcQ8B7Q/0a0/K?=
 =?us-ascii?Q?nMk7p8wcCvC1/gqzzPZElYD2LbV8fmq5vryQZof2wnqvBRE5jhk5hbdg0HPn?=
 =?us-ascii?Q?9gWLzusWUvZqEeWvCrXOPtAfGNsKSFyyRvJiaMuWMSc/w1Ai2e/1so1RYEJA?=
 =?us-ascii?Q?7ldvzh7uMZkSgVAG+qwcXK/UNBx0zmFPwwBavDUAXvSEZPToi5BTA7XFo6iM?=
 =?us-ascii?Q?+aBmJhjJFHSHT2v0pC+TRTrpNU1yzXU9J5Lzwo+QSma6yx74knkOxnb2qcGU?=
 =?us-ascii?Q?kJvvgX5YAHDtD3Saj8G+a5xmZ2/BrVGd++dcTTgqtsX5ho6si51ZgM2kA9Jl?=
 =?us-ascii?Q?hgdWzehdvLVVaD0YDrXYoD5PAKfsh9B7kSQsBrNqU5VrkX1Efx9JClK+BwGH?=
 =?us-ascii?Q?A75Dy/cgSkn1l5rtgq0DyqNmty2jVA7mqZqcwXVHzYffD094JSxdqusbJpda?=
 =?us-ascii?Q?zkaTbIH4hYUAhyEnYSK1R6yjSs6hNe+P4dln+30qnPTYvjvIlKPIRLxSWlsq?=
 =?us-ascii?Q?rkDZTfpSbLU9txGRx9GekZtb73Y66knT8snFtj2/5DmcKBQ6s3cORru5ORbN?=
 =?us-ascii?Q?yKEn2DXvDWgTysorJAyPclYuZtQZSwyjwuN2DkksJDDUGGhGbrbKWrVdx+zw?=
 =?us-ascii?Q?s8HnhETUl089/OCs1hmtJ59Z2eUCrBpLca5g6LIovZ+FAZ3vCCHrrZMUPMk2?=
 =?us-ascii?Q?P10vucc7bNv3Kfnv0bmYBWbwqNng5IPCXoSG+Peo4CHWHF9ThldYivu0zPfP?=
 =?us-ascii?Q?jSTAXGd8n/uuJP1cak2jQoEIps+43FvP48iubvPjJS/gQlSYf8Imq7/BDGpL?=
 =?us-ascii?Q?LWQJWWmd0rw5PBDoPLj4eXZBRbkcbQpIby0dTNX7cjQx38EgRvPzRyD7pvrh?=
 =?us-ascii?Q?EtmbrSEK70BMwf48FZNpfzuBRQsc4NisjsFEP0XrimVGMn2SHXvRpRGpUivy?=
 =?us-ascii?Q?BF9y82ybRMp0SyJCG99k1H5VkXR/e5YSwi8TO5RQszi+LETHqfr8YhQg+lNi?=
 =?us-ascii?Q?zdI1ynDwQRTRXnB2A5gg2um/Iz4iu/o4HMsAHr+CNd3+Hf1Fx0r9xBgWky8c?=
 =?us-ascii?Q?Xcql4tskFE7pszMJLvwvoHMLkDP/NcBK0vRmJmDFCAX/jJfSwEGidZQciHmh?=
 =?us-ascii?Q?4GG+/X+8zwi78ItP6NWGrf3phz7+q/yGp5GhonpSueQH/SM2PKPp9q/uTvkX?=
 =?us-ascii?Q?O1nTJS6K8vWE1ZPWMxvmVP28E1Rogxmn5Z7MDTb3F7KOIBFYNhY+MPtpaIiS?=
 =?us-ascii?Q?LQq0e/9o0toR8DIZ7WcYBtJGY0SW9GczKZSEveO7a9scevsIQGBVTmJ8K8Gx?=
 =?us-ascii?Q?nod8tarSbuntkRQXRa7DKRywPitLtQ/s7K0ddaRPXOdDGNQK7uIGLIKDXV71?=
 =?us-ascii?Q?JOxudG3e4tfTtTZpv/FeiHRfn6Quhig=3D?=
X-Exchange-RoutingPolicyChecked: UJbfTsPqmPAdfWnOv3zII3D0Ze0bLRveYZl7lmNAd9cNV9jFS/xjhryUoMeDhqAdDsPlDYe165ry9lg2v/vA5g63X6gPBuSvRidKcB/cp2fPxjsd3sT7nBSQml/q9WGUTuA+gjREa2zK1UO8QpikGJqWPyR7+EVOKAKVIYMvcqIstGtEa0XjAIROK5j8DwesNHH11kjghQxjAvN399EfbO8XMrVF4I1/DycdF93d194Ov7ZG0wecIsQ7qx7YeRduqUTAMUjCV+1g2N4mJX5VXV2n+Ka0DWIIOq1tXqqeewJ+bXNQyj0yNzooZb6YWfvNyx/wOL9rX7c1tA+Vid/MXQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 70652c17-e7ee-41b7-5648-08df642b4848
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 15:08:37.1204 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5HnQ8zm8l7lxg9FFo3ML08gfMGa1b14ZgeOf3+ERZvSGxeQInJDwEbZ+/GNHyUXDPY8183iQgc7XvHUc3kUfNGYZbztxxunP6Z991ELjQCE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6872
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:19:13PM -0000, Patchwork wrote:
> == Series Details ==
> 
> Series: drm/xe: Generic compute preempt timeout with robust TDR handling (rev6)
> URL   : https://patchwork.freedesktop.org/series/180973/
> State : failure
> 
> == Summary ==
> 
> CI Bug Log - changes from xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df_FULL -> xe-pw-180973v6_FULL
> ====================================================
> 
> Summary
> -------
> 
>   **FAILURE**
> 
>   Serious unknown changes coming with xe-pw-180973v6_FULL absolutely need to be
>   verified manually.
>   
>   If you think the reported changes have nothing to do with the changes
>   introduced in xe-pw-180973v6_FULL, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
>   to document this new failure mode, which will reduce false positives in CI.
> 
>   
> 
> Participating hosts (3 -> 3)
> ------------------------------
> 
>   No changes in participating hosts
> 
> Possible new issues
> -------------------
> 
>   Here are the unknown changes that may have been introduced in xe-pw-180973v6_FULL:
> 
> ### IGT changes ###
> 
> #### Possible regressions ####
> 
>   * igt@xe_exec_system_allocator@threads-many-stride-free:
>     - shard-lnl:          [PASS][1] -> [FAIL][2]
>    [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df/shard-lnl-5/igt@xe_exec_system_allocator@threads-many-stride-free.html
>    [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-lnl-7/igt@xe_exec_system_allocator@threads-many-stride-free.html
>     - shard-ptl:          [PASS][3] -> [FAIL][4]
>    [3]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df/shard-ptl-3/igt@xe_exec_system_allocator@threads-many-stride-free.html
>    [4]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_exec_system_allocator@threads-many-stride-free.html

https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/10007

Applied to drm-xe-next.  Thanks for the patches and reviews.


Matt

> 
>   
> Known issues
> ------------
> 
>   Here are the changes found in xe-pw-180973v6_FULL that come from known issues:
> 
> ### IGT changes ###
> 
> #### Issues hit ####
> 
>   * igt@kms_big_fb@x-tiled-8bpp-rotate-180:
>     - shard-ptl:          NOTRUN -> [SKIP][5] ([Intel XE#5808]) +4 other tests skip
>    [5]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-2/igt@kms_big_fb@x-tiled-8bpp-rotate-180.html
> 
>   * igt@kms_bw@linear-tiling-1-displays-target-3840x2160p:
>     - shard-bmg:          [PASS][6] -> [SKIP][7] ([Intel XE#367])
>    [6]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df/shard-bmg-7/igt@kms_bw@linear-tiling-1-displays-target-3840x2160p.html
>    [7]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-bmg-8/igt@kms_bw@linear-tiling-1-displays-target-3840x2160p.html
> 
>   * igt@kms_ccs@bad-aux-stride-y-tiled-gen12-mc-ccs:
>     - shard-ptl:          NOTRUN -> [SKIP][8] ([Intel XE#5822]) +2 other tests skip
>    [8]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_ccs@bad-aux-stride-y-tiled-gen12-mc-ccs.html
> 
>   * igt@kms_ccs@bad-rotation-90-4-tiled-lnl-ccs@pipe-c-dp-2:
>     - shard-bmg:          NOTRUN -> [SKIP][9] ([Intel XE#2652]) +7 other tests skip
>    [9]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-bmg-8/igt@kms_ccs@bad-rotation-90-4-tiled-lnl-ccs@pipe-c-dp-2.html
> 
>   * igt@kms_cdclk@mode-transition:
>     - shard-ptl:          NOTRUN -> [SKIP][10] ([Intel XE#9205]) +4 other tests skip
>    [10]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_cdclk@mode-transition.html
> 
>   * igt@kms_content_protection@atomic-hdcp14:
>     - shard-ptl:          NOTRUN -> [SKIP][11] ([Intel XE#7642])
>    [11]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_content_protection@atomic-hdcp14.html
> 
>   * igt@kms_content_protection@dp-mst-type-0:
>     - shard-ptl:          NOTRUN -> [SKIP][12] ([Intel XE#5832] / [Intel XE#6974])
>    [12]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-2/igt@kms_content_protection@dp-mst-type-0.html
> 
>   * igt@kms_content_protection@suspend-resume@pipe-a-dp-1:
>     - shard-bmg:          NOTRUN -> [FAIL][13] ([Intel XE#3304])
>    [13]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-bmg-7/igt@kms_content_protection@suspend-resume@pipe-a-dp-1.html
> 
>   * igt@kms_cursor_crc@cursor-random-512x170:
>     - shard-ptl:          NOTRUN -> [SKIP][14] ([Intel XE#5846])
>    [14]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_cursor_crc@cursor-random-512x170.html
> 
>   * igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train:
>     - shard-ptl:          NOTRUN -> [SKIP][15] ([Intel XE#9528])
>    [15]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train.html
> 
>   * igt@kms_flip@2x-flip-vs-absolute-wf_vblank-interruptible:
>     - shard-ptl:          NOTRUN -> [SKIP][16] ([Intel XE#2316])
>    [16]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_flip@2x-flip-vs-absolute-wf_vblank-interruptible.html
> 
>   * igt@kms_flip@2x-flip-vs-suspend-interruptible@ad-dp2-hdmi-a3:
>     - shard-bmg:          NOTRUN -> [DMESG-WARN][17] ([Intel XE#9906]) +1 other test dmesg-warn
>    [17]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-bmg-8/igt@kms_flip@2x-flip-vs-suspend-interruptible@ad-dp2-hdmi-a3.html
> 
>   * igt@kms_flip_scaled_crc@flip-32bpp-yftile-to-64bpp-yftile-downscaling:
>     - shard-ptl:          NOTRUN -> [SKIP][18] ([Intel XE#7178])
>    [18]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_flip_scaled_crc@flip-32bpp-yftile-to-64bpp-yftile-downscaling.html
> 
>   * igt@kms_frontbuffer_tracking@drrs-slowdraw:
>     - shard-ptl:          NOTRUN -> [SKIP][19] ([Intel XE#5800] / [Intel XE#6312]) +3 other tests skip
>    [19]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_frontbuffer_tracking@drrs-slowdraw.html
> 
>   * igt@kms_frontbuffer_tracking@fbcdrrs-2p-scndscrn-shrfb-plflip-blt:
>     - shard-ptl:          NOTRUN -> [SKIP][20] ([Intel XE#5812]) +15 other tests skip
>    [20]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_frontbuffer_tracking@fbcdrrs-2p-scndscrn-shrfb-plflip-blt.html
> 
>   * igt@kms_frontbuffer_tracking@fbcdrrshdr-1p-primscrn-indfb-plflip-blt:
>     - shard-ptl:          NOTRUN -> [SKIP][21] ([Intel XE#6312]) +3 other tests skip
>    [21]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_frontbuffer_tracking@fbcdrrshdr-1p-primscrn-indfb-plflip-blt.html
> 
>   * igt@kms_frontbuffer_tracking@hdr-rgb101010-draw-render:
>     - shard-ptl:          NOTRUN -> [SKIP][22] ([Intel XE#7865]) +6 other tests skip
>    [22]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_frontbuffer_tracking@hdr-rgb101010-draw-render.html
> 
>   * igt@kms_frontbuffer_tracking@psr-argb161616f-draw-mmap-wc:
>     - shard-ptl:          NOTRUN -> [SKIP][23] ([Intel XE#7061] / [Intel XE#7356])
>    [23]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_frontbuffer_tracking@psr-argb161616f-draw-mmap-wc.html
> 
>   * igt@kms_plane@pixel-format-4-tiled-mtl-mc-ccs-modifier-source-clamping:
>     - shard-ptl:          NOTRUN -> [SKIP][24] ([Intel XE#7283]) +1 other test skip
>    [24]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-2/igt@kms_plane@pixel-format-4-tiled-mtl-mc-ccs-modifier-source-clamping.html
> 
>   * igt@kms_psr2_sf@fbc-pr-plane-move-sf-dmg-area:
>     - shard-ptl:          NOTRUN -> [SKIP][25] ([Intel XE#7304])
>    [25]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_psr2_sf@fbc-pr-plane-move-sf-dmg-area.html
> 
>   * igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area@pipe-a-edp-1:
>     - shard-ptl:          NOTRUN -> [SKIP][26] ([Intel XE#5858]) +1 other test skip
>    [26]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area@pipe-a-edp-1.html
> 
>   * igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area@pipe-b-edp-1:
>     - shard-ptl:          NOTRUN -> [SKIP][27] ([Intel XE#5858] / [Intel XE#7304]) +3 other tests skip
>    [27]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area@pipe-b-edp-1.html
> 
>   * igt@kms_psr@fbc-psr2-cursor-plane-onoff@edp-1:
>     - shard-ptl:          NOTRUN -> [SKIP][28] ([Intel XE#1406] / [Intel XE#5835]) +1 other test skip
>    [28]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_psr@fbc-psr2-cursor-plane-onoff@edp-1.html
> 
>   * igt@kms_setmode@invalid-clone-single-crtc:
>     - shard-ptl:          NOTRUN -> [SKIP][29] ([Intel XE#5910])
>    [29]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@kms_setmode@invalid-clone-single-crtc.html
> 
>   * igt@xe_bo_alloc@rand-sizes-evict:
>     - shard-ptl:          NOTRUN -> [SKIP][30] ([Intel XE#9998])
>    [30]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_bo_alloc@rand-sizes-evict.html
> 
>   * igt@xe_configfs@survivability-mode:
>     - shard-ptl:          NOTRUN -> [SKIP][31] ([Intel XE#8428])
>    [31]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-2/igt@xe_configfs@survivability-mode.html
> 
>   * igt@xe_err_injection@inject_core_compute_uncorr_error:
>     - shard-ptl:          NOTRUN -> [SKIP][32] ([Intel XE#9769])
>    [32]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_err_injection@inject_core_compute_uncorr_error.html
> 
>   * igt@xe_evict@evict-beng-mixed-many-threads-small:
>     - shard-ptl:          NOTRUN -> [SKIP][33] ([Intel XE#5764]) +2 other tests skip
>    [33]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_evict@evict-beng-mixed-many-threads-small.html
> 
>   * igt@xe_exec_balancer@twice-cm-virtual-basic:
>     - shard-ptl:          NOTRUN -> [SKIP][34] ([Intel XE#7482]) +2 other tests skip
>    [34]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_exec_balancer@twice-cm-virtual-basic.html
> 
>   * igt@xe_exec_basic@multigpu-no-exec-basic-defer-bind:
>     - shard-ptl:          NOTRUN -> [SKIP][35] ([Intel XE#5575] / [Intel XE#7484]) +2 other tests skip
>    [35]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_exec_basic@multigpu-no-exec-basic-defer-bind.html
> 
>   * igt@xe_exec_fault_mode@twice-multi-queue-userptr-rebind:
>     - shard-ptl:          NOTRUN -> [SKIP][36] ([Intel XE#8374])
>    [36]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_exec_fault_mode@twice-multi-queue-userptr-rebind.html
> 
>   * igt@xe_exec_multi_queue@exec-sanity:
>     - shard-ptl:          NOTRUN -> [SKIP][37] ([Intel XE#8364]) +7 other tests skip
>    [37]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_exec_multi_queue@exec-sanity.html
> 
>   * igt@xe_exec_system_allocator@processes-evict-malloc:
>     - shard-ptl:          NOTRUN -> [SKIP][38] ([Intel XE#9989]) +1 other test skip
>    [38]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_exec_system_allocator@processes-evict-malloc.html
> 
>   * igt@xe_exec_threads@threads-multi-queue-rebind-err:
>     - shard-ptl:          NOTRUN -> [SKIP][39] ([Intel XE#8378]) +1 other test skip
>    [39]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_exec_threads@threads-multi-queue-rebind-err.html
> 
>   * igt@xe_multigpu_svm@mgpu-pagefault-prefetch:
>     - shard-ptl:          NOTRUN -> [SKIP][40] ([Intel XE#6964])
>    [40]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_multigpu_svm@mgpu-pagefault-prefetch.html
> 
>   * igt@xe_page_reclaim@prl-invalidate-full:
>     - shard-ptl:          NOTRUN -> [SKIP][41] ([Intel XE#7793])
>    [41]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-2/igt@xe_page_reclaim@prl-invalidate-full.html
> 
>   * igt@xe_pm@d3cold-mocs:
>     - shard-ptl:          NOTRUN -> [SKIP][42] ([Intel XE#5741])
>    [42]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_pm@d3cold-mocs.html
> 
>   * igt@xe_pm@s2idle-vm-bind-unbind-all:
>     - shard-ptl:          [PASS][43] -> [ABORT][44] ([Intel XE#9362]) +1 other test abort
>    [43]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df/shard-ptl-5/igt@xe_pm@s2idle-vm-bind-unbind-all.html
>    [44]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-5/igt@xe_pm@s2idle-vm-bind-unbind-all.html
> 
>   * igt@xe_ras@gpu-health:
>     - shard-ptl:          NOTRUN -> [SKIP][45] ([Intel XE#9588])
>    [45]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-1/igt@xe_ras@gpu-health.html
> 
>   * igt@xe_survivability@runtime-survivability:
>     - shard-ptl:          NOTRUN -> [SKIP][46] ([Intel XE#8415] / [Intel XE#8432])
>    [46]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-2/igt@xe_survivability@runtime-survivability.html
> 
>   
> #### Possible fixes ####
> 
>   * igt@kms_flip@flip-vs-expired-vblank-interruptible@c-edp1:
>     - shard-lnl:          [FAIL][47] ([Intel XE#301] / [Intel XE#3149]) -> [PASS][48] +1 other test pass
>    [47]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df/shard-lnl-6/igt@kms_flip@flip-vs-expired-vblank-interruptible@c-edp1.html
>    [48]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-lnl-6/igt@kms_flip@flip-vs-expired-vblank-interruptible@c-edp1.html
> 
>   * igt@kms_vrr@flip-basic-fastset:
>     - shard-ptl:          [FAIL][49] ([Intel XE#4227] / [Intel XE#7397]) -> [PASS][50]
>    [49]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df/shard-ptl-1/igt@kms_vrr@flip-basic-fastset.html
>    [50]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-4/igt@kms_vrr@flip-basic-fastset.html
> 
>   * igt@kms_vrr@flip-basic-fastset@pipe-a-edp-1:
>     - shard-ptl:          [FAIL][51] ([Intel XE#6293] / [Intel XE#7397]) -> [PASS][52]
>    [51]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df/shard-ptl-1/igt@kms_vrr@flip-basic-fastset@pipe-a-edp-1.html
>    [52]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-4/igt@kms_vrr@flip-basic-fastset@pipe-a-edp-1.html
> 
>   * igt@xe_pm@s4-vm-bind-prefetch:
>     - shard-ptl:          [ABORT][53] ([Intel XE#9362]) -> [PASS][54] +1 other test pass
>    [53]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df/shard-ptl-7/igt@xe_pm@s4-vm-bind-prefetch.html
>    [54]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-ptl-2/igt@xe_pm@s4-vm-bind-prefetch.html
> 
>   
> #### Warnings ####
> 
>   * igt@kms_hdr@brightness-with-hdr:
>     - shard-bmg:          [SKIP][55] ([Intel XE#3374] / [Intel XE#3544]) -> [SKIP][56] ([Intel XE#3544])
>    [55]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df/shard-bmg-2/igt@kms_hdr@brightness-with-hdr.html
>    [56]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-bmg-5/igt@kms_hdr@brightness-with-hdr.html
> 
>   * igt@kms_tiled_display@basic-test-pattern:
>     - shard-bmg:          [FAIL][57] ([Intel XE#1729] / [Intel XE#7424]) -> [SKIP][58] ([Intel XE#2426] / [Intel XE#5848])
>    [57]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df/shard-bmg-3/igt@kms_tiled_display@basic-test-pattern.html
>    [58]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-bmg-9/igt@kms_tiled_display@basic-test-pattern.html
> 
>   * igt@kms_tiled_display@basic-test-pattern-with-chamelium:
>     - shard-bmg:          [SKIP][59] ([Intel XE#2509] / [Intel XE#7437]) -> [SKIP][60] ([Intel XE#2426] / [Intel XE#5848])
>    [59]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df/shard-bmg-3/igt@kms_tiled_display@basic-test-pattern-with-chamelium.html
>    [60]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/shard-bmg-9/igt@kms_tiled_display@basic-test-pattern-with-chamelium.html
> 
>   
>   [Intel XE#1406]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1406
>   [Intel XE#1729]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1729
>   [Intel XE#2316]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2316
>   [Intel XE#2426]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2426
>   [Intel XE#2509]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2509
>   [Intel XE#2652]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2652
>   [Intel XE#301]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/301
>   [Intel XE#3149]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3149
>   [Intel XE#3304]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3304
>   [Intel XE#3374]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3374
>   [Intel XE#3544]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3544
>   [Intel XE#367]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/367
>   [Intel XE#4227]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4227
>   [Intel XE#5575]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5575
>   [Intel XE#5741]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5741
>   [Intel XE#5764]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5764
>   [Intel XE#5800]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5800
>   [Intel XE#5808]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5808
>   [Intel XE#5812]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5812
>   [Intel XE#5822]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5822
>   [Intel XE#5832]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5832
>   [Intel XE#5835]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5835
>   [Intel XE#5846]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5846
>   [Intel XE#5848]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5848
>   [Intel XE#5858]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5858
>   [Intel XE#5910]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5910
>   [Intel XE#6293]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6293
>   [Intel XE#6312]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6312
>   [Intel XE#6964]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6964
>   [Intel XE#6974]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6974
>   [Intel XE#7061]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7061
>   [Intel XE#7178]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7178
>   [Intel XE#7283]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7283
>   [Intel XE#7304]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7304
>   [Intel XE#7356]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7356
>   [Intel XE#7397]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7397
>   [Intel XE#7424]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7424
>   [Intel XE#7437]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7437
>   [Intel XE#7482]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7482
>   [Intel XE#7484]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7484
>   [Intel XE#7642]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7642
>   [Intel XE#7793]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7793
>   [Intel XE#7865]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7865
>   [Intel XE#8364]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364
>   [Intel XE#8374]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8374
>   [Intel XE#8378]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8378
>   [Intel XE#8415]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8415
>   [Intel XE#8428]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8428
>   [Intel XE#8432]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8432
>   [Intel XE#9205]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9205
>   [Intel XE#9362]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9362
>   [Intel XE#9528]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9528
>   [Intel XE#9588]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9588
>   [Intel XE#9769]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9769
>   [Intel XE#9906]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9906
>   [Intel XE#9989]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9989
>   [Intel XE#9998]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9998
> 
> 
> Build changes
> -------------
> 
>   * Linux: xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df -> xe-pw-180973v6
> 
>   IGT_9260: 9260
>   xe-6438-04fe7e13e4a989e268e4c5d590bfff9cca9e64df: 04fe7e13e4a989e268e4c5d590bfff9cca9e64df
>   xe-pw-180973v6: 180973v6
> 
> == Logs ==
> 
> For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180973v6/index.html

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
