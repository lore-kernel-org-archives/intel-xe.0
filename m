Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD4F606A33F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 13:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J80wLLb/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 459A110F35E;
	Mon,  7 Dec 2026 13:40:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A5B210EA1A;
 Mon,  7 Dec 2026 13:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796650829; x=1828186829;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=a5pTt4C/3psEQZpcW1pLvWHphTTQPmmSJRGm/yL06F8=;
 b=J80wLLb/LAZ32Olh9+o/wZLxfIiMLD4DDKqZep19b6KlE4jfB+vsqJuu
 6XKOWEmolgFur+Sm14PspI5OHx/y8q2q2vitmqGDhZ6BPZIPUfO1KB1Pa
 tFYWUFJ0YZ6xekJGjkRGFy43xKmE0K+HwaITwwVVjmgrkJcGw7F1Dvlf8
 9XrxFlidUyszH86p1soPzFVlZbG+cfkeY+TjjJYjZhjMWzHfmFAdIMnr9
 FqRnUe1l/Zo0ffpdu436d++v7iwkTB6PKQMJLrQHNS1ZaHQ7BP+xTktWP
 7qeFkO2q0Z0DJ7BnNR2V40b0WbFzpwqxmEibF4F5f241yjJHqqHOWFPjM A==;
X-CSE-ConnectionGUID: Xf3DC2QBQHCpi3e14y4dsQ==
X-CSE-MsgGUID: y4U6CdWjSM+x8+Akg0NyMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5636809"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5636809"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 05:40:28 -0800
X-CSE-ConnectionGUID: OsOTxMTARNiBb5YN2R+1Dw==
X-CSE-MsgGUID: V7N4HZryRme4vKgQzF0bew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14970343"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 05:40:29 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 05:40:28 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 05:40:28 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 05:40:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YEvgnFWl1IvNoPt8bGG7YiZVQxXWQZLNctncMipkltN10wkSH4l2i2wWeVYcdbNw2j+9kEHbXfN4FmG3aKbiWPPheaTDSY5NpjcDkhyB88lglf7sUo+nnl2IoCgjg03Azk9CsGmftjemR4CXe0XI6N/br2qNhMW8Jr+Fyntux5uie7gOTQUqdMQ5toF4JesuioyHWxPjWs4qlJaq7goI9pi0dCS8iRtZ00stA5KPBv34PJKOPJRisgJ4i/u07QBAvXxm0C9fvicofSFgMqBBES59bWrcOSvZXX1yye4PuEw6h1XJfxHRwVAOQKPB2vLF+DlsXmuOd3Isiz9S9WB9Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a5pTt4C/3psEQZpcW1pLvWHphTTQPmmSJRGm/yL06F8=;
 b=N+eut+wNYDaqD6nttdYycz8OjZpgaJWqKABksC6GrHs1pERDsdBGsgPQv7YqdNJkrlPfcoZYwmIjiMQLMeUmEh0GAQT9QdH7dFX6SufbhYSiOOwnA/5GSi9qHKdQOt0xCrrrqDHzuMvc2g9PpDAp+o+zO/PJ8PdaUnuULVP+iKqmq1XqnREXgetAMTngb2d7Bwarxbs8zO2bFz7S6DZ5aQNEzIRs7myQYnyon8gG5m96Gy92bgoV8X6nitej3DUs7ik466z0vXY5mJG2ak7l9dahtQTyN/0/RzfWRAAL7gSQoP0V9QMxizhofKue6IPU1srMiDuNP2GoXu8MurF9Dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by DS7PR11MB8781.namprd11.prod.outlook.com
 (2603:10b6:8:256::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:40:25 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:40:24 +0000
Message-ID: <68c3f6d5-4ef9-42a6-9fb1-c6ee13bdfed0@intel.com>
Date: Mon, 7 Dec 2026 19:10:17 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/5] drm/i915/color: load the 3D LUT in the order the
 hardware indexes it
To: Jani Nikula <jani.nikula@linux.intel.com>,
 <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>
CC: Matthew Schwartz <matthew.schwartz@linux.dev>
References: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
 <20261202143225.3049308-3-chaitanya.kumar.borah@intel.com>
 <43e532b1f53ef3bdfca5b7a2438cd877c023cbf3@intel.com>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <43e532b1f53ef3bdfca5b7a2438cd877c023cbf3@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0078.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::20) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|DS7PR11MB8781:EE_
X-MS-Office365-Filtering-Correlation-Id: a81493e2-b533-4271-b2f3-08df5467a58b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: RSeCZyuOCVuTAefvrWXY2sOXM6me0wfwppdzyNS8pNO5Gqlk16zmk3k6OLIzYrC6rZ8CMm8beH6kRuFK3SHVY/44j7Gm/KHvPwLXBspOmRQrUm5ZTDHhHK9SA/jLVC2qMxySEXAuKsBZiC9JpYmsP2j4jSB/pzv1au9BEcd8ZOaVLxpMGhqxrFzocXiTB/67Uvfub6fRKth4yrY2CBXBD2ITumqeA+8CNEQOCV4AQ/2SuijN/mlnLL+jf2jeAjHHmRzmLuyO/ZUQCI4TRN1iHyjO2+5vsAp+Be0PpbaWB3PLc6kKPAKm/53+xB+Iintt70lE3p+ypLf9SlnQ6zMNkKsTUk/q/ljDS5ginsHysMHBHYLLSpPhHCCHCGbxyleuFEOaDas9Hly/5tHUWSM7q2EAQl+goM77Qm6e1M4nbHA24PxdLNw3+XAgM5ve2ZBL7hsnTLIqf2R/j8JKdXkKJrrL6hdixFw54s+tVIvI52wkgTp2lxvHVJsvVv5W8qHUH8avG8KdFBWSW2DDG2f9SQhO/cEKXRSTkPQRmrUyW+0xUPNSuIcKpvf5tX6Ljz2xyaPJIbBEvq5ux4/Xk3KeMkWRcTJNEbh1oHBGNu74SgcavxCm9toxCVUpSJdyeuKqTjRbF1J6uanXef6MHKqviibCBBjrvIn4uVirY2lXIKs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TytQSDFZZ01pQ1V3ZnVydTNDcHB6dlYxYzlCNzVmYUY2YUZtc2dKVVk4MUVp?=
 =?utf-8?B?VTdJZjlqbzZ2VGFIN2pwbFRTY3BSbDhkUWVUUXlZNkNGT0VZTHpmQmZxTmdU?=
 =?utf-8?B?V0RYWm8rSnlOR2RHL0hXVkpLZnV3bjZoVDdIRGh4cFJPZTJUNDBEUDhWRXRM?=
 =?utf-8?B?VTdMQVNEMlgxa2pmbFllaXlHKzZIT3ZneDkrbUNaajEva1ZEczZmdmtHWGor?=
 =?utf-8?B?SXlaT2NrSkorSE53TEVwZDBid25mYk0rR05qKytRbTBkQjRXZ1hDTTNEMVov?=
 =?utf-8?B?R3FDYkM4VFRWNmZwa2ZmemdJVXhZdG9UZURQT3VucjBUNTRhNjVnR2JIcEFk?=
 =?utf-8?B?cjAxTVNybFFodE5sUTZkZkJxV1lKUEpLV0dyN2E1aEtsYm5JYWt2WU5HbUMr?=
 =?utf-8?B?U1l0aXBrRmZjZFZSVjczaElSRnRsUkRCeXI2c05jdEx3SWNhWHlkY0VXOFFB?=
 =?utf-8?B?YXBTeElzTjhzc2ZsYUNYanVkYi9ZQ0l4N05aT0ZkNzhJYWN0aUJyUkF1bVZI?=
 =?utf-8?B?YzV5WVpoV3lTRVNNaW9VbDRhckZVdWw2S3F6NXIzL1NtTXVhZ1hibk9MeXpo?=
 =?utf-8?B?a2xRUXR0UmhUekF5ZHUyaWl5dS8yUHp5NjJ3SitFRUg2dENMV3JQemZPVnRC?=
 =?utf-8?B?elErN1ljRFFNNWNnUWR2VHlEWFFDblQrWFBsSGJvUGhITkMyQlNvK0R6NElW?=
 =?utf-8?B?RzNQbmtZb2pkUFBJdDBwdWx3RVJ4L0xhRWQzWUxqU0gwdFRvbUtZR3dCQWZZ?=
 =?utf-8?B?WUZTUVo4Mk5Vazg4YXJiQUtLVk9DMmY4dkluL3VRajRZbkcweEhvVWcyZjJk?=
 =?utf-8?B?U25vUFFQVU10S2pLc2R3bXV6QkYxQjhiT1VOWVRmUHdZNUIxQzFrWWppc3pW?=
 =?utf-8?B?WE5sRjQ0ZXNncXpTNVd2OGJEa29UM01CdlJIZ1h2VWR1dmlPUjY5TDJWV1Vl?=
 =?utf-8?B?YW1KQ00yL2tTbVJRUUk4b3RscDhjbHFmVFFURC9NNXlYcDBLaXVjNFc3RkE2?=
 =?utf-8?B?OExIVzQwWHVFQkNCNzA1dWFXalUwNmk4Ymg3ekpGdUE2N1BPZVpCai95ZG1D?=
 =?utf-8?B?YkRDN0Ezbm95OXJ6bFRJVXNBVXlGZHlMYXNJbG5mUEFYNU9qMXlGeC9xSndT?=
 =?utf-8?B?UXdnVG5MY0dSKzU4c3htWll5a1pIcDVoYWxEaVN6MVJRQmI3UnFiVHE1eE16?=
 =?utf-8?B?SWRNNzRiY1djWXdzb00zeElxbjJkZmhzMWpQTFEvVVZndW1XU3duT1UyZmV3?=
 =?utf-8?B?ZUNRS2FRb0xMSkhUZ2NDbHlmbGtYQTczOTllUEVaRkNwQzFVYk84YzFtUmtC?=
 =?utf-8?B?S0ZrOFVscEJ3cHlMalV2Nlk2ZTFhT043aEVpeHZ0Q2RYeHpoOFluRStMUUI0?=
 =?utf-8?B?R3NVY25aNDVMMkVJRHM1Tm8xM3M2NVJvdDFLenJWcFNSRXBtaXh2Z293czFY?=
 =?utf-8?B?TE1BRnVYd0lKT0pBVk14QjhUR0tVWVNqb1Y1bEJnbGQzK3N0Qk1aam5KY09L?=
 =?utf-8?B?TGJTS0EySVdpSzVNa3JScHR3VVdyRk5NaUxLaFlrK3BKcGlKOG9mZm1LYmho?=
 =?utf-8?B?K2VrY0pFNC9WV1dKcUtPMDJwb2pxT29GUlVYZTYzWFZ2MEVHQVZKMTB0SXRX?=
 =?utf-8?B?bnF3bG4xN0VNU1cwUVpHMFdWMDFKa09hM3dOcWFvdlN6czNRVXAzVGNQWU5H?=
 =?utf-8?B?OHF5c3RNWW5NRGN6Y2xIck1ZcFVmZ2s2TSswRkxyNTIwRGZvQTBVYnB5ckhv?=
 =?utf-8?B?MmlpdG9rTWtlQjNqeVlDYlFCQ2pBQzZmazJERGtlN1dqR1BXaTdHVi9IMEtV?=
 =?utf-8?B?QVJZS255cnBJT0RHUWs2QThSVlcwVFVPaEpBd2ZrcVVHSkNtTnh6TUpXd3I4?=
 =?utf-8?B?NGtjNG11NTkrN2oxU0NBeDBsR0ozUFJmUWRsTUtzQXh1QjZIVmZNdmxGOGJj?=
 =?utf-8?B?ZDNyV05NU0JtbVI4UFpaR29CclQ3NWJRRDVFcVk4YXFiS1JWbitJTC9KYnpj?=
 =?utf-8?B?dDdlK2ZzU1lNaTFEN0RQOFVOcnRPRkFCZjNwbmdXb3dRTkFZVGtHNkd2L1k4?=
 =?utf-8?B?TGhLQzVWaXNnWWYySlk2bzhOREtrWHBWK3FIampPQjNwMmRNL3Q3VXdpUEV4?=
 =?utf-8?B?SUZ3Q1NNakFPLzg4NVpkWTVSRWttUGpoQzZKUnprLzIwUGdPMzdJOEFyT2tM?=
 =?utf-8?B?ZzY4VUVodDZFSW42Vzc3Vzl3V3RaeDBNZ2hKOVdra0Q2WFZJVnZqYVNrNWpm?=
 =?utf-8?B?SjhobllsWmxJZm4xRkwzUURnei9Rb0tiK2plcVF6YkY2Y044RnBSanRGek8r?=
 =?utf-8?B?V0xqaHhKTVR5UkdkekI5ZGtyc0ZCTkhMRVV3QWJObmZlZTdxU0Yxb216dEQ3?=
 =?utf-8?Q?Zem/n1wzlhUC9g+A=3D?=
X-Exchange-RoutingPolicyChecked: nHFx/DmpE6gecA9S4o9VKfRY0Ar/h7Tjflh/rb4tM8UsEwcmCWU6oZRL4Z32flBShvtKAE3TzB7iAN7e8tCpPYDE9rJ4JGsxtie/5C0QAfx9GMxflMkuPIVi+jiQoiZxn7SLk8jGClMdHO6W0v7K1Fx/GRxRGBagT/oy1breHuA75m+hkyjBSOAwczzgfBqkgHvHmrqtQxeu2vPnxs7G9OBA63SPvlGgOlzbHM8HmW93D5wWQWWqNKWOr0iC1sd/3Z5nrUPRkC2bbrsaarovFBgZcfcDQ0JTTDrtxlu+B+7vdAWYE8VEL6dB6tjoWykbEqeHt2udvJhLoNy0ZcSqSw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a81493e2-b533-4271-b2f3-08df5467a58b
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:40:24.8990 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XJHQObPx+LF7hfW2coYA/a6mR/9EFO/oYAQlJre2ZBGdCmRbzNUReGZxBWr9WFz4T9PqSAWPdgTsuQsbhAicJ6EuJfohYm6lArtJOwR/gsQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB8781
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/2026 3:28 PM, Jani Nikula wrote:
> On Wed, 02 Dec 2026, Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com> wrote:
>> From: Matthew Schwartz <matthew.schwartz@linux.dev>
>>
>> The 3D LUT colorop blob is laid out with red as the fastest axis,
>> index = R + n * (G + n * B). glk_load_lut_3d() writes the blob to
>> LUT_3D_DATA front to back, but the hardware walks its table with blue as
>> the fastest axis and red as the slowest. Every entry whose red and blue
>> coordinates differ lands at the node with the two exchanged.
>>
>> Measured on Lunar Lake by programming the pipe-bound LUT through
>> LUT_3D_INDEX and LUT_3D_DATA directly and decoding the pipe CRC of solid
>> color frames. A table holding each node's own stream position reads back
>> position B + 17 * G + 289 * R, and an identity table written in that
>> order reproduces all of 70 sampled colors exactly.
>>
>> Write the table in hardware order.
>>
>> Bspec: 68894
>> Fixes: 65db7a1f9cf7 ("drm/i915/color: Add 3D LUT to color pipeline")
>> Signed-off-by: Matthew Schwartz <matthew.schwartz@linux.dev>
>> Reviewed-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
>> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
>> ---
>>   drivers/gpu/drm/i915/display/intel_color.c     | 18 +++++++++++++++---
>>   drivers/gpu/drm/i915/display/intel_color.h     |  2 ++
>>   .../drm/i915/display/intel_color_pipeline.c    |  2 +-
>>   3 files changed, 18 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
>> index 742ae471540d..ea4e6c9f0309 100644
>> --- a/drivers/gpu/drm/i915/display/intel_color.c
>> +++ b/drivers/gpu/drm/i915/display/intel_color.c
>> @@ -4112,8 +4112,8 @@ static void glk_load_lut_3d(struct intel_dsb *dsb,
>>   {
>>   	struct intel_display *display = to_intel_display(crtc->base.dev);
>>   	const struct drm_color_lut32 *lut = blob->data;
>> -	int i, lut_size = drm_color_lut32_size(blob);
>>   	enum pipe pipe = crtc->pipe;
>> +	int r, g, b;
>>   
>>   	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY) {
>>   		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, not loading LUTs\n",
>> @@ -4121,9 +4121,21 @@ static void glk_load_lut_3d(struct intel_dsb *dsb,
>>   		return;
>>   	}
>>   
>> +	/*
>> +	 * The hardware walks the table with blue as the fastest axis, the
>> +	 * colorop blob with red.
>> +	 */
>>   	intel_de_write_dsb(display, dsb, LUT_3D_INDEX(pipe), LUT_3D_AUTO_INCREMENT);
>> -	for (i = 0; i < lut_size; i++)
>> -		intel_de_write_dsb(display, dsb, LUT_3D_DATA(pipe), glk_3dlut_10(&lut[i]));
>> +	for (r = 0; r < LUT_3D_SIZE; r++) {
>> +		for (g = 0; g < LUT_3D_SIZE; g++) {
>> +			for (b = 0; b < LUT_3D_SIZE; b++) {
>> +				int i = r + LUT_3D_SIZE * (g + LUT_3D_SIZE * b);
>> +
>> +				intel_de_write_dsb(display, dsb, LUT_3D_DATA(pipe),
>> +						   glk_3dlut_10(&lut[i]));
> 
> The bounds checks on the property blob are lost.
> 

I intentionally did not flag it because 
drm_atomic_color_set_data_property() already does that through 
drm_property_replace_blob_from_id().

Do you think it is still worth re-checking in glk_load_lut_3d(), or is 
relying on the core enough here?

Regards
Chaitanya

> BR,
> Jani.
> 
>> +			}
>> +		}
>> +	}
>>   	intel_de_write_dsb(display, dsb, LUT_3D_INDEX(pipe), 0);
>>   }
>>   
>> diff --git a/drivers/gpu/drm/i915/display/intel_color.h b/drivers/gpu/drm/i915/display/intel_color.h
>> index 9d11741423ef..02ef30390558 100644
>> --- a/drivers/gpu/drm/i915/display/intel_color.h
>> +++ b/drivers/gpu/drm/i915/display/intel_color.h
>> @@ -18,6 +18,8 @@ struct drm_property_blob;
>>   enum pipe;
>>   enum plane_id;
>>   
>> +#define LUT_3D_SIZE 17
>> +
>>   void intel_color_init_hooks(struct intel_display *display);
>>   int intel_color_init(struct intel_display *display);
>>   void intel_color_crtc_init(struct intel_crtc *crtc);
>> diff --git a/drivers/gpu/drm/i915/display/intel_color_pipeline.c b/drivers/gpu/drm/i915/display/intel_color_pipeline.c
>> index 77f65182e3e3..0c73072819fb 100644
>> --- a/drivers/gpu/drm/i915/display/intel_color_pipeline.c
>> +++ b/drivers/gpu/drm/i915/display/intel_color_pipeline.c
>> @@ -88,7 +88,7 @@ struct intel_colorop *intel_color_pipeline_plane_add_colorop(struct drm_plane *p
>>   		break;
>>   	case INTEL_PLANE_CB_3DLUT:
>>   		ret = drm_plane_colorop_3dlut_init(dev, &colorop->base, plane,
>> -						   &intel_colorop_funcs, 17,
>> +						   &intel_colorop_funcs, LUT_3D_SIZE,
>>   						   DRM_COLOROP_LUT3D_INTERPOLATION_TETRAHEDRAL,
>>   						   true);
>>   		break;
> 

