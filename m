Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B15B606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 06:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=euWr/3SO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55D0010F70C;
	Wed, 16 Dec 2026 06:05:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27F6810F70C
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 06:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797401095; x=1828937095;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=W3IHRVae1k5v3JPQo+ynvxa8asN5gnAM5EZQs2EN09o=;
 b=euWr/3SOV6eAsELrR8nCb/bjUKny5C/0ZBWQcm7aQjourY+KTYkseeMH
 j/zynr34TNYm5lKspMslUxHdl7ynbLmgSwZj7/dxSY1w/xctWg6lT0nuo
 hw6Z9nw3kcaEktXRBni9G5u1Y37v9oMDX64fVi+6NHPDVy70N/1FpjuAp
 UT06Tv9/77z8UvEJM7mh+hvaw7MkoJqXcow5YEh8rliXFhuOk93tTYhs4
 Ox79eD2ABEHHJ699aUsp6e0f5C0SmNXCNPRfeS6kWj9GsBiE4euswo0VR
 OL+1mForsq+BatxZbwX0xZMJ4mu3FWTfBQhBPJgK50OIcBk5x+SbXni8w g==;
X-CSE-ConnectionGUID: R4Lqk3JPTMegH9qf86F2pw==
X-CSE-MsgGUID: bRkcWBRAQxm5FLFvJKYQrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="148970"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="148970"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:04:54 -0800
X-CSE-ConnectionGUID: tQZ9nlv7R8CPhEIdb0FORg==
X-CSE-MsgGUID: KpSfrQNTQJa6qGUvLkkoqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17039963"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:04:53 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 22:04:53 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 22:04:53 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.10) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 22:04:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=spT0HM3oQt0sTwFSUXKFSUlrUAl9O7m8jtj8x2keNFc2VMGZvYy+OoYCp5hs3rCQ3AVYLPMMuvxiPr5knG4cyYh4UDNDTiUts0E8eUR5a3D0VaZp+86/gh1OzP7BuYy/6u+x1qaxiR11MqPVKVwfD8VLb8gGLh5Zb0FW8/WB4zO+fDdEcKISpbcRuCUWg5xa/aqaqUD1rsqekE5O6/qs3AB2vq6mrwbtXJTx5o4WAAGQ588r8XFRb1kRiZz+FcsrOrY03M2XMoGPiCL1g1hTMUUEz6qknqmJWV+US5yzcNHbBXa5c2TPqM0J6TQS0G4ZYdzd50EnCP+vAJrKhcyvLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G2XSjE4jaOHDqVR2ZrDqHYdtMGolIk5GbMvH9AHKCW8=;
 b=bgs0MxEa3QSOHi8eEhyPaV1zq7idg22CVuIL0RFX0oQX5IH1aNGl5ot6Nbec+nAMDgXA8tKJ9V340WxCSOOuvJUNpUqlYEmmJD5TNl428ECSdctt8169oO65zyrMPg412W/rruJFh2PzpURxarnfKYlSkJ/GlreMfe9pDwmVhO6gqtsu0NiIMy4ZAAjQlJfdBh/3DdHA8iOWdRZeryr799gBkViC8+o2XB0aN/ZORiFdNfGtiT+7WetT7iJgADluaSuvNSv+fQCZ3C8ivZ3lznyJifTsvcpftTAvC9MJFK8CTOb6b42GHixicR1z9iGtSC92LFgjn/6vWyyKBto3Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV0PR11MB9792.namprd11.prod.outlook.com (2603:10b6:408:385::5)
 by CYXPR11MB8730.namprd11.prod.outlook.com (2603:10b6:930:e3::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 06:04:38 +0000
Received: from LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8]) by LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8%6]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 06:04:37 +0000
Message-ID: <6946e09a-5a3a-45eb-97d8-3b4bbd5210cb@intel.com>
Date: Wed, 16 Dec 2026 11:34:29 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/xe/ras: Improve error log messages
To: "Tauro, Riana" <riana.tauro@intel.com>, Mallesh Koujalagi
 <mallesh.koujalagi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <karthik.poosa@intel.com>, <sk.anirban@intel.com>, <raag.jadav@intel.com>
References: <20261215122230.2580833-2-mallesh.koujalagi@intel.com>
 <2fa7cdfe-02c8-4157-85b1-1b1341de26a6@intel.com>
Content-Language: en-US
From: "Nilawar, Badal" <badal.nilawar@intel.com>
In-Reply-To: <2fa7cdfe-02c8-4157-85b1-1b1341de26a6@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0284.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21b::9) To LV0PR11MB9792.namprd11.prod.outlook.com
 (2603:10b6:408:385::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV0PR11MB9792:EE_|CYXPR11MB8730:EE_
X-MS-Office365-Filtering-Correlation-Id: 3433617b-4f50-47a3-b813-08df5b3a7721
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|22082099003|18002099003|261021130227099003|261022115727099003|261021135927099003|261021123027099003|10067099003|261026130827099003|261026135527099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261021133027099003|261022113327099003|261022075727099003|261026121527099003|261022105027099003|261009223027099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 6PEHsKVwdHBCXan7W0NvjaCGWslUY0ZCOdasSFVEb32jGh6XOAq1IonekUn527bVJGstvCpQfQv9H7eg886f7FypK9Vx38HNAsBkmIRV0JmclUZEL0wrR8bRG+qPa0h0qtmuiAltOoBMKdSoOdBQIXhdfk+FYa77sdh8rwsi36SIj/8HWxq4Ci8ClrodsDsaSWIu/jH//i4DhCmFhohx8UTFgwVZNMRjQ9RU4KCuvGwOTlPTfDkB5DYFjjGkpJxCwpSsW+uyZGPOI2TFqnuQW/6HQHrLMK8maRjCV6jKEmpAdj69MRxCm5VLBsiPdy+RvulTKtkiYfIz/n/i+jQA0pS1X+OUtKxdPmk4FbI2QZBx8Ujl0DD32hjbj6Yte8CTQITQiDhPTSZ1cUeaDlbzih7cwiTaeF7d0IBC25BBccoO0AcbV0znHPbe6Dz7PLDCX9vw2sZmxp5Uws5woYncqwgQ4Ub7MOp8ufD0YN+hS8S7gFI0L7OJoA6vSU3UAfPQTfx4UBvjWDyWaly5pqNI/uXN5fxeFRQ3r05CW/48eaEHYiEhr+VV5i/7DHR/QgbyUsyNSIgOq2s1tJagQfTQKQ2ot6xRBVsbb6RhUzSmMJ0NgvpVkB5dHEnHyNCuWI5S5HGwR3ucc0OmMrYYYqy8ipksxkDChsJ67AQ+yJPpP1A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV0PR11MB9792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(261021130227099003)(261022115727099003)(261021135927099003)(261021123027099003)(10067099003)(261026130827099003)(261026135527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021133027099003)(261022113327099003)(261022075727099003)(261026121527099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Vkk4U3hyV2FDS1hXRUg1NmJNVlNvWlFXYTlaZmVUY0I0bGZ3VE42WHY0SzQ0?=
 =?utf-8?B?Vm1kL2ZZc3FtT3h0dEVvMjY5S0kxRGNPSVJJRWw3eTBrTGRLUGc2K2FDaEtL?=
 =?utf-8?B?SjhaMFVXaVJKZHhSZnUrYzllRVRVVk5DZnZKeU0wc2VMeDNSQzVPbTMrRis1?=
 =?utf-8?B?cXlKSllTd1BzQ0g5SWN4UzFwckhuWmdzQ3Y4eVFOK1VPcEpOUHFaTTMyeVYy?=
 =?utf-8?B?ekszTlp6Yk9GQ0lOK1cxMDBjR01ZR3NENnlUWGZQL3lMZFhvL3pvMEtWMkxq?=
 =?utf-8?B?ODFWeU4rNmZwQ1ppbThHaUNVMkZ4ZEloMDgyVDBPcUlBdXVOUGZwT1JCL1pj?=
 =?utf-8?B?VTBsUUtTcnBIUyttTkhDanJ3d3A4VUczbnVvOFo5UnJvRHFSbnJ1WGxJcWlQ?=
 =?utf-8?B?K1d4b1FzYXZEbFIzU0NONjUxMUYwU01WUW4wTlFtSmNSWUFuakwxY2czaUJv?=
 =?utf-8?B?Yytmb3JqbGV3MkdGMnVYcU8rRzFDVmtnRm42blFCZU1XRlNHY1hraEErNXdU?=
 =?utf-8?B?Q2VLRm81Y0laSE9zTzkzdW5KM2pEdzNDMUhTU2ZaeWthOTdzT0c5eXVZa2xi?=
 =?utf-8?B?Y01rZm8yWWplbnFCLzRXd1A3cGV2d0wxemJlRFloWGJJejMwWlMvdnpheTNJ?=
 =?utf-8?B?eVdUbWJUdm8xQ25ZNEhsYThOcTF0Vk5pY01QL3ZoWUJ6a1ZBam9seGNIN3Bj?=
 =?utf-8?B?a1pyTVlwbFdUY21aTkwwWXk5UjY3azZPUHFPV2VJUEhERmYzZUcrdE1RWUx3?=
 =?utf-8?B?dlFnbG9DQ1ZDVS9uM1JSM2ZEc0R5S3lCR0FNTllVK3g2SUFnQjBacEI4dlVQ?=
 =?utf-8?B?UDBQN29xOW03T1pEN1Z5MnMybFF0S1ZGb2dNNXVhcVpHZjBidVhtSEsyOGJr?=
 =?utf-8?B?VkpSeTlySnArUnVybmFBRkl0L1BFclNBOHlmdklMcVVLMVhMZGoyeTE1R0ZL?=
 =?utf-8?B?UXhtbnJObFV5Y2lJNGk4Q3NhS0tCM0dwbXRTWFJPQmljanQwcm1hM1JEbUh0?=
 =?utf-8?B?dERDUUEwZTMwbCt1RHJ5NjVteEdMc2JXK05WTy85S1BiOGIrMXo2WXdhdXVm?=
 =?utf-8?B?c0tDN3huTEthckN6MVNucnB2WndPd28xV3lCUEJ6TGZBcHBUc3VkVUNUV2ZH?=
 =?utf-8?B?R05aSHpUK0FsUWVVeE9zYTM3YzAwM0VJdWFKcllQOEt4bkhIcXFiOTRaUDZJ?=
 =?utf-8?B?VStPSWJwL2dpNnY2aXBHNkFzMisvbFo3Z0M3N1AzRlVkZndYbGVrRHRmWVFW?=
 =?utf-8?B?dVA3S016RGRyYy9DSHJTa0tEaFI5aXc3M1ZhY245bEpOQXRzcUlBY3ovMnEw?=
 =?utf-8?B?bWhlMzdYRWRHb1JFRHNLcG1LZDZxcUZsMXA2dkc4Q0lKU0RXN3VoNFdKZlNT?=
 =?utf-8?B?NUhvVkl0NUVub1FFN2FyaVJCN0lGVjFXZTJvTzR5YTZRWXV5bmdrZTcwQnM5?=
 =?utf-8?B?VHg1Nk5DZnhRY0lsU2JPUlNPem5hOWJVUWRFZUw1a2Y5M1BaZ2JJaDRPSkdk?=
 =?utf-8?B?SnBiN0JVZnBwQ1BkajNBTEUyTVI1dzdTanlGQ2VTNnpwWVJwQ3Z5TzFwMTdG?=
 =?utf-8?B?Q1BJa1FyTGQvMkpJeTk4M21wdHQ1eWY5dlAvdm5IS282ZmlibTA0VnVMTDcz?=
 =?utf-8?B?QlVxR2l0L1ZBRFp6MjhLcWFaR2daWUF5cjJlTUpSWXJWUXhRb3BDbm5Fa3I0?=
 =?utf-8?B?cjZHVjVNQXJxaVAwSmxWY1l4MzZnakVvVEF5UTFBaDhSNnBPV2wxdW5TSG9a?=
 =?utf-8?B?SzNCQVpEZktmQ3hSQkNyRHR0UnQyTFJJdkRHSkRSQVExcXFZSFR3azB4NTUx?=
 =?utf-8?B?am5ycEFrc0ZNVmhpMmRmRUxGSmZHTHVjeWoyVUNVTUpsZS81RDNSWHpWQ1ZX?=
 =?utf-8?B?UWM0ZldxdWordnl6bDhGZ3RmUWU3NFcyU25JM3VGNTZwVlhnNTFPREhOS3Fu?=
 =?utf-8?B?SEZSb0pIR28xdzcrRlYxaklJejlUcWJ3SGVKQlpEanYyOEdWajZjK2MrcWpD?=
 =?utf-8?B?aWh0bDBweFlsdWtWN1MvWmVkWkxKT1lnVkx0TTVKSmdudDhycjBRRno3U3lx?=
 =?utf-8?B?dU02SXdScG9iVXU1cWpFNVU4QzBhdHBjclladVBlNWJUNkRqb29EZ3pvL2x5?=
 =?utf-8?B?YWxiZWJLRjdkb1RCaUZ2S21Gd1BXcW9xOEdVSHlEMWdDOGo3dGUxQkYzSmth?=
 =?utf-8?B?c1ZtMXZST05jRlVlTkpsY3JraklscVRCWnBYVGVGVkk2ZjhvK0twZ2lBQ2U0?=
 =?utf-8?B?aFlNaC8yYStjZEwvSmMzeExmK0lmTUxZZWxZb1lFVVFrSElPWmpJVnpqdUZv?=
 =?utf-8?B?NFBmYjBxZkNSaVRvanAraXBoM1lxZmpiaVJqdXhqRkdiVjVCUi9iQT09?=
X-Exchange-RoutingPolicyChecked: Fa2lnoBBKW1ptIuxSgtvmGqdOkdfltOF2Yu0dfMFzLWUfDjitt7krcMysXex57/2Rui7cMgBWGRBa3UqVCcEXBQ/9YhR2a6dIPPhUy+kwiwymzQNoxkAuHi96Cv+8NfUppBnk3Phsetg3Xv7xD/r1aMtERW4vMkug4ftOUNFequ5iiv6eY8/sAWYsF5tKh6Ey0JYFltFNL6HU5dzjL4tLYUN14WWyGf/uMQjltxBjiuZHg6np5TMK2igCDnth+BaYCQ7gkeG81Y8yHasdHntl528369GuRUM2KuYY35Yn+tRok+BVjj1+b+G/QodtWNSJ13j6APLZHZEqZu+oiGrrA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3433617b-4f50-47a3-b813-08df5b3a7721
X-MS-Exchange-CrossTenant-AuthSource: LV0PR11MB9792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:04:37.7875 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: quc0JXcNv1s3EKgCr7Eu0Atwbp7acPoSC6NFb17IvTrvCvQ2bWfTW2sMAvHGZwWD0BU0pghhBpXJRE0IIeL7QQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR11MB8730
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 16-12-2026 10:55, Tauro, Riana wrote:
>
> On 15-12-2026 17:52, Mallesh Koujalagi wrote:
>> Currently, "Unknown" is logged for generic SoC internal and
>> device memory errors that do not require special handling, which is
>> misleading.
>>
>> Remove "Unknown" from these messages and include the error category
>> for device memory errors to help with debugging.
>>
>> Fixes: 2dd54f5f3745 ("drm/xe/xe_ras: Report device memory errors 
>> using SIGID")
>> Fixes: 896311319968 ("drm/xe/xe_ras: Report soc internal errors using 
>> SIGID")

Why fixes: tags here? Change is not fixing any issue, it is just logging 
improvement.

Thanks,
Badal

>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>
> LGTM
>
> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
>
>> ---
>> v2:
>> - Update commit message. (Sashiko, Riana)
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 4 ++--
>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index 4c0ac21a114a..f5249b4cd976 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -664,7 +664,7 @@ static u8 handle_soc_internal_errors(struct 
>> xe_device *xe, struct xe_ras_error_a
>>       memcpy(&raw_source, source, sizeof(raw_source));
>>       xe_log_comp(xe, 
>> ras_sev_to_cper_sev(arr->counter.common.severity), SOC_INTERNAL,
>>               &arr->counter, sizeof(arr->counter),
>> -            "Unknown error detected: 0x%08x\n", raw_source);
>> +            "error detected: 0x%08x\n", raw_source);
>>       return XE_RAS_RECOVERY_ACTION_RESET;
>>   }
>>   @@ -720,7 +720,7 @@ static u8 handle_device_memory_errors(struct 
>> xe_device *xe, struct xe_ras_error_
>>           break;
>>       default:
>>           xe_log_comp(xe, cper_sev, DEVICE_MEMORY, &arr->counter, 
>> sizeof(arr->counter),
>> -                "Unknown error detected\n");
>> +                "error detected: 0x%08x\n", info->category);
>>           return XE_RAS_RECOVERY_ACTION_RESET;
>>       }
