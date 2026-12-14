Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807D2606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 07:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Aq9wHoBa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A0FF10EBE4;
	Mon, 14 Dec 2026 07:29:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 640D010E544;
 Mon, 14 Dec 2026 07:29:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797233385; x=1828769385;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=KgeH/PEOhl1ywe52TQUNNbaZOgbKbjs1qt3j7uIx5yo=;
 b=Aq9wHoBa3BHkC4mHFXI0UbrSss0wLS7KCW4Onf3YlPf6edk5mmZgDLWe
 PwtNAusasRj5wEPwN9jr6JYRwMpmSIMdzEDqfm0c69azau46UFN3fdqfr
 hgBiIdM6Oo6z0p/eVn52ydz3uKIbCLOR8gDkI6fOS+0QDKB7klxLmSJqM
 GlWgJv31NJb4p7UIEZNZkzGlo8yGenFF33S+6Rx9sCDRlwTkPPmP6aQBb
 bkruapT8hBbozR7EiQZ6ynsBgi0zMxgFndfLipD5N4YtXX84QxSODrvJh
 L8B/NXReD03NfjAqckZTZGQHFWkhviLS06GaMl0I3n6xTLVHKe/XLWdbx g==;
X-CSE-ConnectionGUID: kka8gwcFQrSsZlHTBeMDAA==
X-CSE-MsgGUID: eDpeD/PvSima9t7ropC9hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6100094"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6100094"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:29:44 -0800
X-CSE-ConnectionGUID: TE7TNUw6S9yasOoKo2U+Jg==
X-CSE-MsgGUID: BNITSk4STGSuT94GE0Ailw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17005664"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:29:44 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 23:29:43 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 23:29:43 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.65) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 23:29:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HxUkIzfdmbVX9QsX2ywmhNBKV5ztRXxLoXuR03HMxntmy5rv6rn78mMjFxSRDxqzKIEvnOzxpEftqpbTmfQmV7I5RBjGKQOM+LTR1MTPsFWD4ATQT9BRYRVQbVHSpn/37GXQzXsnKW3yr4h+dQWUSTUCcbrBpMWIRiZsQF3PjHm7wsLpl0c3vSyRp6pY2kh570Zr2y7g6RqpEaix7M8qRUCWlbRES9+xTe5pAo8Kd+qU2nLHZfReGz+GOyu97/e7iqs8nfb/3UFWmsExczGKLFLc94LD4lE2EcqOWxLA/INqINxE2CuPVAMwex0lDteOmemKTpbUKOlgM2Zjdbl6Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KgeH/PEOhl1ywe52TQUNNbaZOgbKbjs1qt3j7uIx5yo=;
 b=nD9T1H2qtXQd6pnK80RdoiAN/o1f0lI7HzdaGlK9F9zASL0gXG05B7RodgNd0z+11ZVGfJqJ5pHmsyY8Nlzsarvk5aOphNWZJ0ToA66WQYmt7ctNZ9mz8zBAbuJKxnKzQqyvb4a3gPPwlohp818nPPe0n0r+tXr0pfFrkGtrT+3XVW79FLZ+BrkGQWT4pqZTCpTu718nomnjPrWBThtwjKTFD6YeU0yF3Rhc+Zgon/d/uIVhT6WHCkb4yJ7AuQ8SLPP9MHY1KbBiNe4F0NlfYhEOz6k5/wbRoXVBddvLh2JuEV/VC7plo1uOMaILIQaqG7QYeireXXQGW23sb+lW9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by CO1PR11MB5156.namprd11.prod.outlook.com
 (2603:10b6:303:94::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 07:29:35 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 07:29:35 +0000
Message-ID: <bda2e891-259a-41b6-a0a4-ff7b2ab0c1ed@intel.com>
Date: Mon, 14 Dec 2026 12:59:27 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/14] drm/i915/audio: Program Hblank Early for the MSA WA
 shift left
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>,
 <intel-gfx@lists.freedesktop.org>
References: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
 <20261130043253.2165877-7-chaitanya.kumar.borah@intel.com>
 <sashiko-outbox-240392@kernel.org>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <sashiko-outbox-240392@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0289.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21b::11) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|CO1PR11MB5156:EE_
X-MS-Office365-Filtering-Correlation-Id: 90108efb-c229-4f66-90b8-08df59b400a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|3023799007|22082099003|18002099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4RR3H12sxpVK3NonQw4oUiBFHOVSRDTd9Kzm+vHRELcU7RuzAJUGDg4xVRQlveUtvSEem+6cjf4NmzR9S29rts9PeCGTuB80GaKGTsLcHuXz36HFfcWWmWEYa9jba1+PDczYrKnWh1PdjxZw+rSv2FY23KGbXXiYyb7r/n54fbpKuU2aDCsNWIdHBa9gtD4YGEqe2wFDtmCaULGh6DN//Ry1yAwWNWx0UJasOvkEapMKX086nuhPGJ0CZvSvFZu01GbDgaoxDip8avcW4nGomjdr5/nl2L8lQm7ok+wctVUFCJwjW+Twvf1gymp4FOphQ43dREBqprjdCWtsz4dLiwCgi6sJVrkSMxTvqeU+Bqk8hpOSXHEyxweQtFT/r5ALAjLpn6LZPxT79fvmh06X4hV4z0NoSi1UAk3U3djkQbmj5batYXRdJNKf236k69IQJ9afloDGZ0mG/TuD/CJ1KIDHrkVAAV7iS3YK14NmIY/tiWRLpZ/hjIJDcXX/zs0ASvVbs99Ve6AQeC0jusaIvOv7fgWdCFHrlPSmXhj2XcVw+RwWNl2bvWpviRA3nKO3Lbu9/ewj3onR8uVamNXyOIKroZ/+myhK7g/Ae9GV1+9WE/K2ptG1ZA3oaTal7MAq7yv13w6Z9k1X+5LiXWDHdl21DFYwJnTtVci1+oEWZw0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(3023799007)(22082099003)(18002099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b3NXOHUvbngrZkI5d1cyemxFZlFYNFl4Z1B0ZVIydnZod0plekNaSXI4QXVv?=
 =?utf-8?B?ejVZenZSMGlwNnJ2TElLZHQ3bENFUEd6N2VDcjdwVnBKVW45WlA1d1MvZ3NL?=
 =?utf-8?B?U2dndEZwUm5BNHp4S2RUL1YvSFh3QkVzdG5nOVR1S2JlWGFYNGRoZTNDekUv?=
 =?utf-8?B?czgwS0R2Z21jenFidGVqZzBKakF0WXhQOUpTSi9lWmRQRXljUFQxUWI4QkRZ?=
 =?utf-8?B?RkhVWU9oRFBCbVQ5STdXK2tmbTlzejdSUFBTVXcwemNUVnAvby9KYmpzNlo1?=
 =?utf-8?B?cXBiSzV4WndST2JSaEQvc29ISzFzOFYvRWRwdk5EZnd4empxK1YwUkV5WXlv?=
 =?utf-8?B?S1pHbmZEL1MvSGwwdDRVbTlLcTBaMFlkT1ZkY2lEZThqMS94dDJBWXh2VTY5?=
 =?utf-8?B?R3RKcEgvL0hXR3VKZ3lJaTl1Q2tGYVFjVnRBeStTbC81RlZMcmFVaWR2T0tG?=
 =?utf-8?B?N2JwZlRQMHYyZ0JTcDcvRmo2cFY3NitnT2FHQTdUVjF2QXhNc1FQbFBRclRX?=
 =?utf-8?B?QlJPeUxNMC8xcDBLenlFVHhTdFMybHZRdEZQdXhtY1V1Wk54SnhPNHcwYmg3?=
 =?utf-8?B?OUI0Q3c4TFBPVXlXWUF5eHlPY0ZBUWtqUWdScTBkc3NjemtuSjFsdDJtQmFV?=
 =?utf-8?B?dWJZRHNkZFQ4L0ttQ21LR0ZhbDlzZHA4TWtTTzFQajNtOFhrakdpc00wMHdq?=
 =?utf-8?B?aWtsZUt0bTRqS0d1S05jSWVOcjF6ak96K2hhaFlqc0k5cUdpL3MwSDlTNno2?=
 =?utf-8?B?anJSRE1JazV3d1BUV1dKNTcxblU5VGppRmtNcmNUeE1BeUwyRkVXMEdld21R?=
 =?utf-8?B?TERsdFprNTBRWFZzRDB2eE0vbTNTbTdTV2pxdkNhaFg5SnlkOXhHK0NYT3Bv?=
 =?utf-8?B?WkgwZ2lSUzNOY3FwUWVxOUtlUjdGOEpBNytTMmZQOTEvOFNYSnd6ZXcrRXhs?=
 =?utf-8?B?NVMyanppYzVBbWpTL2F5dDBsU21YbVZLRXdWQldERkVsMmduK1dqQ014ZGJm?=
 =?utf-8?B?Tkp0OEVrU0c3c0FjdVkrWVFTYnNhUk5KRUcyUm56b0JTOVJQekdCcjN3UHFP?=
 =?utf-8?B?QzhZRDVENTZVL3g1eTRta1c2dGZxU1hubEJjb1prbjRwVTh6UEhpVUZLam5Z?=
 =?utf-8?B?ZHRYZVZBSGowTGRtcVVYZ0NsTjZJcTl6ckZWRkptZlVlaiswR1ZjWW5Vc2Q4?=
 =?utf-8?B?aThhMW1zcWdBY1I1VE1rKytRS05DVG10cThERkVTbG13YWxqRldGRkl0YkdC?=
 =?utf-8?B?cmdrS0tzYUxxczd0bTVsUnp1Q2VGbnFGUW5SU1d3TGpuNEtKbXhMOXR3N0Ni?=
 =?utf-8?B?cDd1RzI5bjI2T2g3Tm9qeXpZZ0tlRW5ZNEtXMmVMTGRhNUp6TnlVZnhtMnRr?=
 =?utf-8?B?TERuaDZLZXZrRzZwOTJZVHpSYm0zRUpwckJzNm5Cd21haEJDY2s0Mm5PRTVs?=
 =?utf-8?B?NEh3aXFOYW5DVUV6YzFpYVBvOXNLdldpZEpTbmp0ZHFBWDRaOXRPb0NCdGN1?=
 =?utf-8?B?dExKTVBWc1RrTG1uZGJJaUUzeHZxUGRUYitrQ1lYRkw2UnNyK09TREhBTFVa?=
 =?utf-8?B?bGZjeXoyTFNzUlN5SDVEdndpby9rcmpTRDY4REdwNGxacnU4KzV5dDVTaUJD?=
 =?utf-8?B?UHlaSVhsRldVYTNuUVBqNHVKWjdCVktEejdPTFVWaXF5eXFPNWVZa2hkM0Iy?=
 =?utf-8?B?dXFBdE5ad1hWV1VjUmQybWhtYi9XNmsyVU1BSG13YThpVHkvYzJXNEtmc0Ni?=
 =?utf-8?B?dkNLdmtSRnc5NGdkajRmdElvQ2tiY2pyMnFVMkxqK2xCLzR3cGMraW1YcDAz?=
 =?utf-8?B?WHYxanZpY2lraDhiMnl4dEVLMHNtUzdhdXI4ZG8rdXNlK3pIMUlDd0dUZ1lQ?=
 =?utf-8?B?UXAzMHc2bTFCMFY2b084aitES2R5WEVJbW8xOFkxWkRsWnQ1cUQ5SUEvd0pz?=
 =?utf-8?B?N2UxNnZDNThGLzlEcnlDb2E3UXF3N2NpNmZIcEhnUUV4QzdIOHlubjJOeS9a?=
 =?utf-8?B?K3NDUVRqdDF4Y25JUG1WRjJleGhtWk9RSm5wdFlpeHpaa1A0cEE4VDJWbkRH?=
 =?utf-8?B?S3RpNW5VbExzdm9aTnVFR2pvSnBpbDVwU0c5ME94VUJnYlNnQ1NxcnE3cXZW?=
 =?utf-8?B?RTlqeEJ3QkFGUEZOVk42NGE3Y3hQQ3Z2ZWozc2Y4OUM0UFVacHRkcW5zOEdO?=
 =?utf-8?B?L3p3eXRVQ1ZtQi9IOG91NE04UUlNZmZiWlhoODhURXcvNGJLV2NKV3pYREJI?=
 =?utf-8?B?R3BkTkJVTHVyM1lQNGhpR3FlZDBGR1NGZWZabUFrY2k2c0JQVWZrZEtnL09z?=
 =?utf-8?B?Mnp0bFBYcFVHSG9Nbk03d0w0Um42SzFiYUQvend5S2pZZjJsdkpycE92YXhy?=
 =?utf-8?Q?i0SIZX7QWWjykLdM=3D?=
X-Exchange-RoutingPolicyChecked: jBGA3khNO/RWF6NYeuDeTbmxZZhhof0qjK8y1K7RlGTlQspWwXNG5/htkGf9zjZ4xWjbdF2f2CykqpXESzji5iCQSg2mQvKRze1gts1HASGVZpZqocTV4CfYS7SyR9jGAU4SftFXb3svDo4H/yyS2azGiJ7LBrnjIMZfwqzt74n7bdTTk2khGPnzHenYVFvk6jxtX8AQNI6sk2UF+wt8Gx8H0+QF/aZJlhtApV1YwX7oUCZUWRqtBH3sMzXDMsCUfoFIBOYwFKVqAoZtc2rf5Byz/AJ12fdu1HM9HofSK1pCzcxzoWjxsxcnb9NgDbUEa1ycs6E4Tamo8tUTns32Rw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 90108efb-c229-4f66-90b8-08df59b400a9
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:29:35.3260 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cYss3mUoLkV6yvnq/cJHelgWCaJ3hOy0QaU7WHpCOwfcnEVbwnn1+fkUb1Tj9+N5n/cYGrbSsz68ZjS3gQbhTpZ/1r9MXeyzLOk5fclKqfI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5156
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/2026 10:44 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/i915/audio: stale HBLANK_START_COUNT_128 in
>    enable_audio_hblank_early()
> --
> 
> commit 4f5298bec906485b8c1e0e09b9207132a3a80375
> Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> 
> drm/i915/audio: Program Hblank Early for the MSA WA shift left
> 
> This commit programs the audio Hblank Early start count to 128 pixels with
> 4x pixel count scaling in TRANS_CONF when the MSA placement workaround
> shifts the data end of line left.
> 
>> diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm/i915/display/intel_audio.c
>> index e656f7cfd49e6..6bde28d2627b4 100644
>> --- a/drivers/gpu/drm/i915/display/intel_audio.c
>> +++ b/drivers/gpu/drm/i915/display/intel_audio.c
>> @@ -548,6 +548,17 @@ static void enable_audio_hblank_early(struct intel_encoder *encoder,
>>   			val |= NUMBER_SAMPLES_PER_LINE(cpu_transcoder, 0x0);
>>   	}
>>   
>> +	/*
>> +	 * Wa_14027342164: With the MSA placement WA shifting the data end of
>> +	 * line left, the Hblank Early must be 128 pixels, scaled by 4 via
>> +	 * TRANS_CONF for a total of 512 pixels. With DSC this overrides only
>> +	 * the Hblank Early start count computed above.
>> +	 */
>> +	if (crtc_state->dp_m_n.msa_wa_shift_left) {
>> +		val &= ~HBLANK_START_COUNT_MASK(cpu_transcoder);
>> +		val |= HBLANK_START_COUNT(cpu_transcoder, HBLANK_START_COUNT_128);
>> +	}
>> +
>>   	intel_de_write(display, AUD_CONFIG_BE, val);
>>   }
> 
> [Severity: Medium]
> Does this leave HBLANK_START_COUNT_128 programmed in AUD_CONFIG_BE on later
> modesets where msa_wa_shift_left is false?
> 
> enable_audio_hblank_early() performs a read-modify-write on AUD_CONFIG_BE
> and only clears HBLANK_START_COUNT_MASK(cpu_transcoder) when
> msa_wa_shift_left is true or on 4K+ DSC modes, and
> hsw_audio_codec_disable() does not clear it either.  Unlike
> TRANSCONF_PIXEL_COUNT_SCALING_MASK, which intel_disable_transcoder() clears
> on disable, a subsequent modeset on the same transcoder with
> msa_wa_shift_left == false and without 4K+ DSC will retain the stale
> 128-pixel start count (and on DISPLAY_VER >= 13 sub-4K DSC modes,
> needs_audio_hblank_early_scaling() still enables 4x scaling, keeping the
> full 512-pixel Hblank Early count active).
> 

Ack, this seems to be an existing issue though. I will resort to 
clearing the fields at the start of the function so none of the modesets 
get any stale values.
