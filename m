Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2814B606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 10:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CTVK6k9z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD5CF10EB70;
	Tue, 22 Dec 2026 10:36:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B97110EB70
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 10:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797935773; x=1829471773;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=yK4YoRe16i4UnPGfNQ9FOmXM8JgVNc3S//Ua4+ZmjYI=;
 b=CTVK6k9za2zYLqcK1jegNrC7IFL7uIOWsnS+BgS2Q+Hdau12fGPYsD9H
 KJsDQ1d+UzNneGw6oja+0oZe3nwepeSo/qyNPM3XMaZeqUdWbszUyoHPE
 j5gLj9biT2Q/2eDMXi8o4k0PsxKCINF3isJzA0g6euanLlG937mYQzqv4
 99ZguD9EvulKspUSKQOoguTzohWrdfCjzA1YrnfwAQaTM7S1IWhBhJVx+
 e9A5CxC9n8Y1Z1h7jRXCToPBjWV7eztKQHpRcjixQB5U2MH2q4K1k618P
 kTLWnSsfATOi2GurjYgvDmJFAQBYpUQ8vejDs2i16eQRldLxKcdFBkmqa A==;
X-CSE-ConnectionGUID: JmZBdrgXRoS3CkqOfXOu9Q==
X-CSE-MsgGUID: JA5xlgrYTWmyTJGC2LtJTg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6901412"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6901412"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:36:13 -0800
X-CSE-ConnectionGUID: 77qagNtHSLWHodnb//xLFQ==
X-CSE-MsgGUID: ojeYcQ/HS4q4zN3V15sDPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18788577"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:36:12 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:36:12 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 02:36:12 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.62) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:36:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UtWIwvetIGUZ+f6XZDeh0kos2o3Q7eDpTo8wd56k/KzVxMrPTSeeYhUWKCxCvQpR0gtBU528fDPcfw+qu8R6HcvQZ/OQoKHEbjsHmkKWMWGlNLS/R1VlQu68xzQIt3QF4buiWJHETCuXlk1NczpTC4j08G8f+O8JJJcHB2OWqweFpBk3oR8rkdJ4UDA6jQWyQYJSAO3AkTcGfrntCGv19IlftiJqILC75F4meJMdXjuC5X3xFi8icZueN9DajrXxctEZ8ibiSjV39plfYZ2WLJZ5bXKkncc/dlNShw4uOsPV84rEbAdsPHzZPjTv2ztGUyKiyRY6SefbFdjbvR2/JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yK4YoRe16i4UnPGfNQ9FOmXM8JgVNc3S//Ua4+ZmjYI=;
 b=mI8w2FVwrcG0Km8cfPaCRzo2Pync2vON2nsJXsWA56Cmm1sOxS4XiNflDX/92Yu96fx+/21kKrVPbz47pU8MH8fYuRCj2j+yrU1hLiW+QfqN+y8+audWVJf/924XI5jL5300QgbwbqQLih9SB7bi9AsewKwnICHb6I6hMqcNG7Cwuf0qJESgxn1+4Hk5ZADbmAM2pQvXVo49NEwJ4OuvfCPUpNShvEQvvnSZ4/DuRcRbeYyARI3TQgeeb+/PrYkBkDdCSkfpJV1/KsYKW8BuyZcj3EEHW1xyJie7uOzG7ZhnRAEhPjHxMdFFkZqH112vdlNayTotdrYljeKFaWFKXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB6195.namprd11.prod.outlook.com (2603:10b6:208:3e9::8)
 by CY5PR11MB6258.namprd11.prod.outlook.com (2603:10b6:930:25::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 10:36:09 +0000
Received: from IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391]) by IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 10:36:08 +0000
Message-ID: <62fe1fde-7540-48c3-bdd4-efb477a92eff@intel.com>
Date: Tue, 22 Dec 2026 11:36:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 04/13] drm/xe/vf: Query and reserve bad LMEM pages at
 init
To: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-5-lukasz.laguna@intel.com>
 <SJ5PPF33E90C8BEEFBBF17F5FD9F0D228DD8158A@SJ5PPF33E90C8BE.namprd11.prod.outlook.com>
From: "Laguna, Lukasz" <lukasz.laguna@intel.com>
Content-Language: en-US
In-Reply-To: <SJ5PPF33E90C8BEEFBBF17F5FD9F0D228DD8158A@SJ5PPF33E90C8BE.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1PR04CA0061.eurprd04.prod.outlook.com
 (2603:10a6:802:2::32) To IA1PR11MB6195.namprd11.prod.outlook.com
 (2603:10b6:208:3e9::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB6195:EE_|CY5PR11MB6258:EE_
X-MS-Office365-Filtering-Correlation-Id: 38d911b2-a877-4b96-77de-08df601763af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|56012099006|11063799006|4143699003|6133799003|18002099003|22082099003|261028144727099003|261026121527099003|261009221227099003|261021121427099003|261026140227099003|261009223027099003|261022105027099003|261022113327099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: T9JTGB2wO3Y4EnMY2cUmPqZpquGtbkwQYuzpp0MQhh/32uMtQKy3bucpRKu3Z1qp8GWu18coUrb9ExaIRetnxMGXvKDdJ51xnu11J6AGaYKMp46fVUKS4AUzIpbGGfT5JcaFdxSQuiXMloAL9n0TVLMZYgP6GAlm/cNysP/1XqRc7sPHnxlfioXeUPoNXdj6ArwHpvbCSrRCHggY3Z9ALQskQ9YAIezjUJtT1sAzCHrtV2KJy0htDeNFc3zcfCDW527MpZqJHab40f8li+o9UKF4VBX/p8zVa3AuLcEa79GMwU4LlCqb5UxkTLa/ViLw8zLMscr+GOayAYtPisnzOBTCsKpec5VmRVJ3Otn3H8l9JLW3D9o6Gj9PoLDrGccYMAMpxiMOmMdtJMmz1vX6OJOM3ckVx6fJvo14y+9Xqh8XSeRQmhICyR8CrBhXsPmBjUbIqmRNyKepx/Blw/N7zuAw5W9BnKQXn1i7O91vFZEhG5eAIp3IP63jWJr1wKdy9QbnohJzdgsoRqxWdM+AI6pOyf11M5lwUCWQ2MXzBTFTQ6eOu3JePJ9b5ORQ4GCJbjEGNyytbf2bx1ootvcParV+PYD2ltKQ22cQSQWqdS7FXundA1ZjDl59bPVwu6mEOw1hTWK4tS5tWfMBf3y3ONYVIqrDaH4T/MNY6ymQT+A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB6195.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261009221227099003)(261021121427099003)(261026140227099003)(261009223027099003)(261022105027099003)(261022113327099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YVI1a2UxNWp6NjRDanpLTERwSnBsUk1zWlMzVTNMM09yN29qWm5kYTRSZEpz?=
 =?utf-8?B?ODRlVjdoTjVWWWpoN25OZnUxV3VNRnJFcVd4NFhvUWJFdVFLVm82cGJoM0dh?=
 =?utf-8?B?bk9ma1pPc0tPcXFrR1pyRU92Q1g3YVFXNVVFWkFuUmNqRGhjVUpmN3VzNlpm?=
 =?utf-8?B?UWNIQTdFS0E1TUxJdFB1aE9NVGQxR2F3RGx0T3B0ZWl1OVlKMzhSOXdycTli?=
 =?utf-8?B?TTJBaTlaV09XRnEyak5Tdm9VSnlVVlpnNkJkZUJpZTNoSEpUMFg2aTNqcS9T?=
 =?utf-8?B?NDdzV1dnR20yajdTbmpMbjZjU1VWektRa0JsTm5xbmR0aVhrYmtpM2JoV0NX?=
 =?utf-8?B?ZHlmUXVyOG5Xb2huZ3VadTUrV3k5MWR1bFZwNy9uTDFVOVJIc201Tm5Cdzhy?=
 =?utf-8?B?T2ZzUjl1N2Fya3JCdmtUWkgxZE90MnB6cjZIUVNuMUREYnUxQ1MxZERsbjBr?=
 =?utf-8?B?a2d4Z25pK0hsSDl2OHJvVGJQTnRqV3Y3SHUyeExOODhyMUxvSndLWEdScWVr?=
 =?utf-8?B?b2V4elNSb0tqUmRFL0U1UzA1bVdLZG1PaEZpMkFmemRwRlZCemZvaFVlOGJO?=
 =?utf-8?B?ZExkSlBWRjk3TWlEaVRjZWQ3ZU1pRzlKcThTbXluNDhpdUtnTUVrd3VhcHlh?=
 =?utf-8?B?bUZrVzZ5d1RVdTdMVHFVeFNjSDFKdGN1ZXB4Smo5SVora1Ewdzk4SXRWeXZx?=
 =?utf-8?B?bUhTUDI4RFJDZGE3WEJjVXltMHJkRkRZZ0ZLV0pYMlkxWXlMa0VaQUFjVjg5?=
 =?utf-8?B?T0k2ckJNNFpKMjBNelVtWEFWYWttcG9TUU02ZWpLRzNmSE5rclpncXpIZERj?=
 =?utf-8?B?QXBaZzFuMGtjVEVoOCszWmN1RDlSMjlMQXcwcVpJYVhRQlgvYU1wNVFEaHll?=
 =?utf-8?B?U3c2dWw4TGxvK3dOajZtenQ0UWFRcGE2MGpkbG5iaDNNQzBEWDg3eHRHMmlx?=
 =?utf-8?B?d0k5SnVSSlFQYy9uWldTV2FEWTZHdHFVUkxzMlZaajJPVWxTSnI2d244V0Jm?=
 =?utf-8?B?S29XYklJcndkOHpQdFVsNlZQSVpnRmVna0QzeWdXNDBORVc2WHBjVS9qT2Rq?=
 =?utf-8?B?WUNCNXdtMnJMSEg5SjNJdmp4UE9PN09PaHk3K0VybEcrTDRiZ1oyRkx5QkxC?=
 =?utf-8?B?bHkwYVpTaEVCTDhGZG1pRFh4K2x1R0VuRm1EaGd2aU5iNXgzanZ1UER4VWJa?=
 =?utf-8?B?c0Vzby9PUEp6a2w5MHVKaHNzZy9QUTlnNW1vamVPS1VHS09GenZnejBiWGZv?=
 =?utf-8?B?aUpNMkgveDdnQ3BUL0FQS3gvK1JBeElLOE9wSGFTVi9jdm03MHJCdk9yNkxp?=
 =?utf-8?B?d2ZFZVlqZklzN0pTQURyNEdibEhhVU9jbFMxK1ZpR1RiL0ZrQ0VyYkZkMWpM?=
 =?utf-8?B?Rm10c0tKV21yb2FZZ0o0SStWWUU2Vm1SSHlVTHk3dThpMTh6T2RQZ29abDQy?=
 =?utf-8?B?Z0o5Vk1pNHRGUENkaGcvYVY1czg3a3JXcVMrdkhabXhsdkNUQ1Z3SGgwejNq?=
 =?utf-8?B?MGxSaGtmK3VldmdDTFBjcUdvN3BRanF3b0VFNklRdUg4T3NBMTdqenlSZVhp?=
 =?utf-8?B?VlRMeDNTUStlMC9JZ2lhc2JIQTgvV3kweURRKzJrTEJQVFJucCs1WVRDT0Jv?=
 =?utf-8?B?L2xpelNCS1VUZjlITDlKb2k3UW1EQlJOWC96TUlrZFZFajVqYkJRSUtuL2lq?=
 =?utf-8?B?a001YkI2TkVjYWRpWFhFN0NVOVU5dGU3ckk0SXdsZDFQazN4N3JCTkxqU1JC?=
 =?utf-8?B?anhoQ2NGczh1T29rVE9CZWNqeDZUYVpBeHZMK09aRjhuZE8wK2ZpSlBtdXEv?=
 =?utf-8?B?N2hidHNSTFFYTjZJb3BFZjlzZWs1VGwrdU52RlNiMDMxZW5TNFMvQU1aUGV4?=
 =?utf-8?B?Q2tWM0RIdk5oWXV5Z3RtNXpMbThxbCt2YTlrYjY5V2RKNGlZbS9NbXlPbUVG?=
 =?utf-8?B?c3Q3eUlFbG9kNU5uVkRsTEdZWDdaZ2J3L3ROQnpHWjBMS3RFYXM5ZVhVcjJy?=
 =?utf-8?B?cllreC9GSjVRV3BReGhOdEFSVDEyRUN5TW9YRENDVmVLSnlBWGluY2tpN2Vl?=
 =?utf-8?B?NWxKakNpR3U5VVFZa1JLVGNhNkw5SmgvOVE4U2F4c05DVnhTdmZ6Q2d0VHVY?=
 =?utf-8?B?WEdzM0xTMXIyK2tKYWp0S3dTRC9JdnRXWnVsbEovOW14dlJhUVZaL0MwSFVl?=
 =?utf-8?B?a0ZMMTJ0T1laejRPUlo0ZDVnMzAyNUxpTkZ4TFBDUlROUlJuRkNqZTllb2Vm?=
 =?utf-8?B?Z3NLdkorQ0Y2eUFpY1Zjb2V3QWhCNTQ3c1lGM1doemVMMWZBdnU0bW9vS1Fn?=
 =?utf-8?B?aFhkZ0NyOG00cXRGOGp4QkZ5Rml6dGl1NzhBczN5QWI2dGxSVlFTUT09?=
X-Exchange-RoutingPolicyChecked: RR4RhoMCtl4ur9VWRThKd58p7Rb9vnwixgvLH4CrABCUaN5nzilc8AprOpNYT1gFhAsh1Iumg7ZTNBnchTolTg71nczzSY52Mub80jC86lqFrmRoNKwpp9UOsOAUilknnsojGTQopGMQeqozFT5D+Xx4gsFT4fQ3Rg402sFBL2q7FHNEsxj2ZKbe8tsLvJeSEDUe9NmzOw0mGTXw8iM2cZpzqPu7SE1Ll5yioNL7/LHlz7M5zzmJ2xRmRdKAxrJfCzUr2nGGvN7Y46bcRvzj9retfKZcxZ+a+Gzu3Hs4AAN/QEIoIXV8g4oCS/eNb6PzmJmc1SAG7DZVDcJuo3UXAQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 38d911b2-a877-4b96-77de-08df601763af
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6195.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 10:36:08.5395 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wW7LSl6XzxG7ewGANj7fAMJ/JnBfuL3UjoFlJumvC5jxcedUHNzPLMxCgsbWxxqCk4vmberDNSr1PLzGmf8rrQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6258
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/22/2026 06:10, Upadhyay, Tejas wrote:
>
>> -----Original Message-----
>> From: Laguna, Lukasz <lukasz.laguna@intel.com>
>> Sent: 22 December 2026 01:45
>> To: intel-xe@lists.freedesktop.org
>> Cc: Piorkowski, Piotr <piotr.piorkowski@intel.com>; Upadhyay, Tejas
>> <tejas.upadhyay@intel.com>; Laguna, Lukasz <lukasz.laguna@intel.com>
>> Subject: [PATCH v4 04/13] drm/xe/vf: Query and reserve bad LMEM pages at
>> init
>>
>> Use the VF2PF_QUERY_BAD_PAGES relay action to fetch the bad LMEM pages
>> from the PF and reserve them in the VRAM manager, so they are excluded
>> from further allocations.
>>
>> Retiring the bad pages is best effort. The query is only possible once the VF/PF
>> relay is available, so a bad page may already be used by a pinned kernel BO and
>> can't be reserved. A failure to query or reserve them does not prevent the VF
>> from initializing.
>>
>> Re-querying the bad pages after a GT reset, VF FLR or VF migration will be
>> added in a follow-up series.
>>
>> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
>> Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
>> ---
>> v2: Make vf_reserve_bad_page() take xe_tile instead of xe_gt (Piotr)
>>      Protect against buggy PF (Piotr, Sashiko)
>> v3: Treat wrong PFN as a malformed reply
>>      Mention re-querying after migration as follow-up in commit message (Piotr)
>> ---
>>   drivers/gpu/drm/xe/Makefile                   |   1 +
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 145
>> ++++++++++++++++++  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |
>> 13 ++
>>   drivers/gpu/drm/xe/xe_guc.c                   |   3 +
>>   4 files changed, 162 insertions(+)
>>   create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>>   create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>>
>> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile index
>> 13bb3610cffa..01dcdb087609 100644
>> --- a/drivers/gpu/drm/xe/Makefile
>> +++ b/drivers/gpu/drm/xe/Makefile
>> @@ -175,6 +175,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \  # graphics
>> virtualization (SR-IOV) support  xe-y += \
>>   	xe_gt_sriov_vf.o \
>> +	xe_gt_sriov_vf_bad_pages.o \
>>   	xe_guc_relay.o \
>>   	xe_memirq.o \
>>   	xe_sriov.o \
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> new file mode 100644
>> index 000000000000..fadde0fa1eca
>> --- /dev/null
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> @@ -0,0 +1,145 @@
>> +// SPDX-License-Identifier: MIT
>> +/*
>> + * Copyright © 2026 Intel Corporation
>> + */
>> +
>> +#include <linux/bitfield.h>
>> +
>> +#include "abi/guc_relay_actions_abi.h"
>> +
>> +#include "xe_assert.h"
>> +#include "xe_bo.h"
> Xe_bo.h not needed may be


Needed for XE_PTE_SHIFT


> Tejas
>
>> +#include "xe_device.h"
>> +#include "xe_gt.h"
>> +#include "xe_gt_sriov_printk.h"
>> +#include "xe_gt_sriov_vf.h"
>> +#include "xe_gt_sriov_vf_bad_pages.h"
>> +#include "xe_guc_relay.h"
>> +#include "xe_sriov.h"
>> +#include "xe_sriov_vf.h"
>> +#include "xe_tile_sriov_printk.h"
>> +#include "xe_ttm_vram_mgr.h"
>> +#include "xe_vram_types.h"
>> +
>> +static bool vf_is_valid_pfn(struct xe_tile *tile, u32 pfn) {
>> +	return ((u64)pfn << XE_PTE_SHIFT) < tile->mem.vram->usable_size; }
>> +
>> +/* Return: 0 on success, also if the page was already reserved, or a
>> +negative error code. */ static int vf_reserve_bad_page(struct xe_tile
>> +*tile, u32 pfn) {
>> +	struct xe_vram_region *vram = tile->mem.vram;
>> +	u64 offset = (u64)pfn << XE_PTE_SHIFT;
>> +	int err;
>> +
>> +	xe_tile_assert(tile, vf_is_valid_pfn(tile, pfn));
>> +	xe_tile_sriov_dbg_verbose(tile, "Reserving bad page %#x\n", pfn);
>> +
>> +	err = xe_ttm_vram_handle_addr_fault(tile_to_xe(tile),
>> +					    vram->dpa_base +
>> ALIGN_DOWN(offset, PAGE_SIZE), true);
>> +	if (!err || err == -EEXIST)
>> +		return 0;
>> +
>> +	/*
>> +	 * TODO: on -EIO or -ENOMEM trigger VF reset and reserve the known
>> +	 * bad pages on reinit, before any allocation
>> +	 */
>> +	xe_tile_sriov_notice(tile, "Failed to reserve bad page %#x (%pe)\n",
>> +			     pfn, ERR_PTR(err));
>> +	return err;
>> +}
>> +
>> +/* Return: 0 on success or a negative error code on failure. */ static
>> +int vf_query_and_reserve_bad_pages(struct xe_gt *gt) {
>> +	struct xe_tile *tile = gt_to_tile(gt);
>> +	u64 max_pages = tile->mem.vram->usable_size >> XE_PTE_SHIFT;
>> +	u32 request[VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN];
>> +	u32
>> response[VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + 32];
>> +	u32 limit = ARRAY_SIZE(response) -
>> VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
>> +	u32 *pfns = response +
>> VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
>> +	u32 count, remaining, num, i;
>> +	u32 start = 0;
>> +	int ret;
>> +
>> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>> +	xe_gt_assert(gt, limit);
>> +
>> +	/* this is part of the 1.1 PF/VF ABI */
>> +	if (!xe_sriov_vf_is_negotiated(gt_to_xe(gt), 1, 1))
>> +		return -ENOPKG;
>> +
>> +	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN,
>> GUC_HXG_ORIGIN_HOST) |
>> +		     FIELD_PREP(GUC_HXG_MSG_0_TYPE,
>> GUC_HXG_TYPE_REQUEST) |
>> +		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
>> +
>> 	GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES) |
>> +
>> FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT, limit);
>> +
>> +repeat:
>> +	request[1] =
>> FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, start);
>> +	ret = xe_guc_relay_send_to_pf(&gt->uc.guc.relay,
>> +				      request, ARRAY_SIZE(request),
>> +				      response, ARRAY_SIZE(response));
>> +	if (unlikely(ret < 0))
>> +		return ret;
>> +
>> +	if (unlikely(ret <
>> VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN))
>> +		return -EPROTO;
>> +
>> +	num = ret - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
>> +	count =
>> FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT,
>> response[0]);
>> +	remaining =
>> FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING,
>> +response[1]);
>> +
>> +	xe_gt_sriov_dbg_verbose(gt, "bad pages count=%u start=%u
>> remaining=%u\n",
>> +				count, start, remaining);
>> +
>> +	if (unlikely(count != num))
>> +		return -EPROTO;
>> +
>> +	if (unlikely((u64)start + num + remaining > max_pages))
>> +		return -EPROTO;
>> +
>> +	for (i = 0; i < num; i++)
>> +		if (unlikely(!vf_is_valid_pfn(tile, pfns[i])))
>> +			return -ERANGE;
>> +
>> +	for (i = 0; i < num; i++)
>> +		vf_reserve_bad_page(tile, pfns[i]);
>> +
>> +	if (remaining) {
>> +		/* PF must make progress, otherwise we would loop forever
>> */
>> +		if (unlikely(!num))
>> +			return -EPROTO;
>> +		start += num;
>> +		goto repeat;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +/**
>> + * xe_gt_sriov_vf_bad_pages_query_and_reserve() - Query and reserve bad
>> LMEM pages.
>> + * @gt: the &xe_gt
>> + *
>> + * Query the PF for the bad pages of the VF's LMEM on the tile
>> +associated with
>> + * the @gt and reserve them in the VRAM manager to prevent the VF from
>> + * allocating them. This is best effort, any failure is only logged.
>> + *
>> + * This function is for VF use only.
>> + */
>> +void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt) {
>> +	struct xe_device *xe = gt_to_xe(gt);
>> +	int err;
>> +
>> +	if (!IS_DGFX(xe) || !xe_gt_is_main_type(gt))
>> +		return;
>> +
>> +	err = vf_query_and_reserve_bad_pages(gt);
>> +	if (err == -ENOPKG)
>> +		xe_gt_sriov_dbg(gt, "Bad pages query not supported by
>> negotiated VF/PF ABI\n");
>> +	else if (unlikely(err))
>> +		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe),
>> continuing without it\n",
>> +				ERR_PTR(err));
>> +}
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> new file mode 100644
>> index 000000000000..c62ab3e880ad
>> --- /dev/null
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> @@ -0,0 +1,13 @@
>> +/* SPDX-License-Identifier: MIT */
>> +/*
>> + * Copyright © 2026 Intel Corporation
>> + */
>> +
>> +#ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
>> +#define _XE_GT_SRIOV_VF_BAD_PAGES_H_
>> +
>> +struct xe_gt;
>> +
>> +void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
>> +
>> +#endif
>> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c index
>> 0e7c78092339..f61b78802d28 100644
>> --- a/drivers/gpu/drm/xe/xe_guc.c
>> +++ b/drivers/gpu/drm/xe/xe_guc.c
>> @@ -25,6 +25,7 @@
>>   #include "xe_gt.h"
>>   #include "xe_gt_printk.h"
>>   #include "xe_gt_sriov_vf.h"
>> +#include "xe_gt_sriov_vf_bad_pages.h"
>>   #include "xe_gt_throttle.h"
>>   #include "xe_gt_sriov_pf_migration.h"
>>   #include "xe_guc_ads.h"
>> @@ -1356,6 +1357,8 @@ static int vf_guc_min_load_for_hwconfig(struct
>> xe_guc *guc)
>>   	if (ret)
>>   		goto err_out;
>>
>> +	xe_gt_sriov_vf_bad_pages_query_and_reserve(gt);
>> +
>>   	return 0;
>>
>>   err_out:
>> --
>> 2.43.0
