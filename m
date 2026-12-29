Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B707606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 06:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GzibeQSM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F3B410EB8D;
	Tue, 29 Dec 2026 06:35:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D60DE10E7DA;
 Tue, 29 Dec 2026 06:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798526125; x=1830062125;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=8aH0q15uvfkyQmEU4AIxeDg6zWmHjdykmqqj04L1dZQ=;
 b=GzibeQSMsCEVKXYY1S1be1Y73TI50tiFJK/AElL5LDPjLXJ95XO4WFBf
 QLedtHoRy/fzNYEuRjC8G1OtUcitcUTIv1x4EGDPVBqybj2m/uuTsGJOy
 M+n7uwva7GjSXWsnIRH41TXQb6BFcr2ZZh0Rj9GGpzCXudArgmY3K2BES
 ZOx4HqDeylnLq2S5tMu8wzN3a3uoFZ0Nvj4+bbiSK0nOh2oRwXVBcDeZZ
 EvZkp4uX8YoCL1meuMmVNo1fmbhwAN0Mcr3HccswsQzX1BfbuIiS/8HV+
 laaWXg8TVS1rEJ1EGRXa53Nbh1buJYK+C6AO/HEW+nJdWMjAJg3mYKh8f g==;
X-CSE-ConnectionGUID: o5BJ8vVQQ/yZOJ98x7E92g==
X-CSE-MsgGUID: 71L44fAzRnqvfw7m0HFkLA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="370552"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="370552"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:35:24 -0800
X-CSE-ConnectionGUID: ol5jNiNCSFuuhkyU1Nyj4A==
X-CSE-MsgGUID: Wy6s6XQ+S+6sSK0Co6SmcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="17212868"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:35:25 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:35:23 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:35:23 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.33) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:35:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OHsRhdDrAqlhdHv/61B1f584hFfAw4FjQ0He3yKKmPcMsIFP42MAQejcTyXxd4+Ie/DKql+d+OGkOtRKi3AVZA10rAHfLU6myJroDjU+DXi03HWzlxAaUSiV9pxOjBKz4K/+C0JJNQuqDKC+avFpvUow6q9FwtsgQ0z2T5MsjHvwEcc6Fu+AtnxryqHW6hMQGQFPWn6j5mm70FfSi/Otx5kxC7mFuhOB4NmyT3Hz6pqton/ivmnaUIC3BlzuIy8GbTi61zBL9viULSMMGQGxwpLBk3i5IDFmOVqKxlEC06aqDkji995uRwEV4XEWOQ1XsyFjzpm6ozZ41ghuv7a64w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tLGJqiiND69QRzOuUiQkK++O4x4DTaXRQ4H+6kRiGDI=;
 b=ov+UadXlje3Bo4yRYa1eTOsb5jkazJNJjfkODWDhka9z6egwDht4cmLhV2jVIySHlzkv7Tlm9EYK3CN4LRvtbkDUK/voRRIt2za9dAVNe5JF6Sku4f50sPi2fUxTYkOlitwMbfGdbCr0UlNCP4GwvdwBQQ+i0/ONQlVJJiNN+rQr16dg9Go3nxymArI9IRszTV62eYLUr33i0n/JDZcKGQbYBU6nHv+RBbxeI2dysDq0UDifWjMgFL+TTEK2/1oLrO8z+qurCduoZEz1pT4Znt3UsBDWW9dq0/9OwU9EATvyKQZ4cpdswRVem87UODu1eCqcdJZOgH2Z3KL8kCKT6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by CY8PR11MB6892.namprd11.prod.outlook.com
 (2603:10b6:930:5b::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 06:35:20 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:35:20 +0000
Message-ID: <086d9b52-014d-449c-b965-c436ff7e0e24@intel.com>
Date: Tue, 29 Dec 2026 12:05:13 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 16/16] drm/i915/dp: Add a debugfs knob to disable the
 MSA placement WA
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-17-chaitanya.kumar.borah@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214093829.2227331-17-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0153.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1ac::14) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|CY8PR11MB6892:EE_
X-MS-Office365-Filtering-Correlation-Id: ebb380a0-6385-4274-72a8-08df6575e900
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261026121527099003|261028144727099003|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 5M8kVKwSk8Dz7NdmQndTBX8WkyejvyBxXJMUw+FK7AVijeuw5A5rnQXywf8YVRlpEre4pOz3elEJKGCS6LjcjkrSNU08pIXzObnVGch6r2diqD7IbCRjHBMP8+ZR/zze7+YydVQS1IPB+SXjlJPx/cQE/qYRvibTEs2PvaraklPGhLqGz+OLSQFoYyxCBRjEKKv6QqEMwkfYvMJypv5l6k/RtBT5GCuLg4iFXJ+g05+zhi+TASwQ0jLsPUngr/qyPn1pvucV0YAU6wV4dnXObxQMQb3JPiprr3l40nr8QeEOPk1Ar+kNeIugXdnp4JYjkcd2R9RlpL6D3VDzobQq0wX8dDuzUkjvAm+f0zXrc3f2VRxoTlZcnBmLa0uF99kcBKhDn00CuAp0tdqVlUvoZ13ULG0oErC2KqR8jF32kI2GYlkPqJuO+C67HxjtNEAJC9tNOr0A2GBDKSEkBL2uf1tyScjGUGtRPvkGKWWk17AJw53IwtpUlH3UmkysFu7o7LrpxyDfKvOx+xsE219SsCq2ajFoiAs8s24IbIut05J49e8bVXrKVzOacqBnT1RKoGrwxCQALtlTQ54TGC5n/q6zFbFmcnRlVuf01wLKDEcm9LXWT05sYhxP3uUxToQXq7D7UrBhyAh+DBiUheGpChxgOEoKbr5pT8LVpBL/nkc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261026121527099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TjNtc1MrWEdaREd5dURWTXFDMmQyem5pcUYvSGN2Nnd1Q2h1ZjhOSklWN24z?=
 =?utf-8?B?bEV0THhiT2cvU0hWd0RDbjRFOHNHYUljSmx1aVBLU0NwYW5QQWpmMStiaU9j?=
 =?utf-8?B?UkFkdEUyeXROMGtORFF1c1p1TnQ4ZjY3VCtXRC96c3hwcmY1Vy9IYkdxSi9N?=
 =?utf-8?B?cStScWVDUXN0Nm5WZnNQZE1QT3BZWm9Da0hId2s3MmxtNnBNQUVIZll4MTdk?=
 =?utf-8?B?Rm9nRFFsMW9ZT3o3YWtLMERyWHQ3Rlp2azlVdGRIcXY0aDJWdnJQM2NWUzg0?=
 =?utf-8?B?MmFTdjlrL1JUakFNTHBmTjZZdVkzVG9XVkNBUmtBT042YnBuUGNHSUU0QzdP?=
 =?utf-8?B?YlpzNDBSNTV4NGNUeGJMVjM1bUl6Tk5WbTAzS0NLdWlMMTBBcjFmUFB1aTZl?=
 =?utf-8?B?VGl0RjN3VFF1NmJaUEdMczV4Z0ZyQStGQm1KMVZKblA1QzNjUTFzZ01yd1Bu?=
 =?utf-8?B?b2hxZkQrbEZRYTBVUVNSTFdzVUV0YXZLK0IwN1IycnJ4K1hKbWdlZjJEQjAr?=
 =?utf-8?B?aGIwbkowdHVENTdVL2J4cGlvUldoL2s3ZVk0Um1ydzdab0J5TFpPbHM2Q2VX?=
 =?utf-8?B?ZU5sZlZtSTE0ZjZOOWFGUE9FSFpKT3YzS0xDN2tNWVpKeENYeVdUTVA2aUhK?=
 =?utf-8?B?MkxUUUhoelJPdlBzVDlMampqQXRjS3hYa1Jsd3B3c2l3YkNTZ3BzMmxTbVFW?=
 =?utf-8?B?djlDd2lUSjM3Z1UrR2I4c1p1N0crUnJaS3N3SVB6RVlQZzNLZllkNGRmQXVn?=
 =?utf-8?B?c1ZtVmF1UXp4T1NSVjdqQ1FhdUQ3bHErZmxOR1hPWlk4Vml3RFZPcGtPc0Y2?=
 =?utf-8?B?a2lCWnlJSDRJVUtSdkF4UDJwK2tqVTFyWjgwb0k0aWY1enl2OTBiUE9lQlBx?=
 =?utf-8?B?U2pROXVmVnBCNzVwRS9WOUVLUXo4ckhXd2VGVWxqUFRKbXA3bkt1YjVGbWl3?=
 =?utf-8?B?a2pYRUcwTGZGSEJmWjN5M0VCd1JCa2lHeHljVFJvd3VYNldJeHpZYWJBZDJK?=
 =?utf-8?B?d1Y5Y2F3R25XMjFDdHNlM0tJQXpiQWJQV0crMit5VkpYOXVnS3ZpTFEzVWhw?=
 =?utf-8?B?S3o2NjBNczRyOTJzZWd6YlpCSWJ3Visxamg1UG9mUnVXNW5IbndnQWdhSHV3?=
 =?utf-8?B?eG55Nlg2Y01MNDREaHliVVRYSHJIZGZoa3pub2Ywbm04OWZHRnpTMEZ3YjBo?=
 =?utf-8?B?TnV6cmdldzFJekZzdGZqaElyRDI0YWt3THRXeUFMTFA2MWJEVER1SzM3UVFH?=
 =?utf-8?B?U1M1R0p1OUM0WFhoZEJmcVR3VVJ1NlB4NitmOG9VQ0tDYVpLNVgyNXRpR0Qw?=
 =?utf-8?B?S01FaDN1MjVMQkczY0VYRUkyVzUwL2xoL2lwQ2xyc1E4Tk5kZ1o2NTF6bDhx?=
 =?utf-8?B?czZOQ1ovcWlTVG1MMWc1dzdxM21HU1ZleDNYQmZmanNBYkNvMzRRZjgvOTMr?=
 =?utf-8?B?WVp3WWdZUjVyZFVUZmRjWUNPQWNQdnRzN0Y0VnovZHNNY3ZGQ0lwdi9yY1Nz?=
 =?utf-8?B?cXAvYTB0b1gyRnpEa1pVSmhXK2IrZGVZelZlSHRoUGVMTUR5RTA2WU1jY1Rr?=
 =?utf-8?B?YUhuL3o2c09LMjNYT3VXVXdyU0szWjI0b0JKclptbHMzb2hNZElyeVNnWmo3?=
 =?utf-8?B?ZWFybUR4WU9Gbm5ibmx6azh5NlF0VHd2Z2Z5QklmWTFsanByMmxMd2dod0Qw?=
 =?utf-8?B?K1VMZG5taEgrYURpSk85MFg4WFlRVjB3NHAwdUVFSjQ1ZlJxUG93RWFEWmpN?=
 =?utf-8?B?UnVDR2plbjROTXVHdU9hT00rdnlmelhGSEZiaXk0dzg0R1F3UytjWElIMUUy?=
 =?utf-8?B?UGJuSEZXNzdvRVlxVXdjNUZ6d1dZL1h0VDRvN1o4NDQzalJaanNSamNZbGtZ?=
 =?utf-8?B?YkdHZW5GaEtHVGgrWnlsUVNoUWxiVW9TNldzYXBYRmNKblBKZ3RGU0hGRTQ0?=
 =?utf-8?B?ODcyVUowdnBLemI4ZGtJVHlPbzFPRUpJckxwVHZ6aUtCSkJJcU9rTGo1OVZG?=
 =?utf-8?B?YTNFSDRWTTl1d29UVUdTR0RQT2hjTmJ1c1ZQc2g5M0pEU05UTUhGbzdPclNl?=
 =?utf-8?B?eHhGcENKVlYrM3FMSHdRK25xS0gyeXo2eE85UzFPK3BaTXNZQ1ZhdC9lRkNj?=
 =?utf-8?B?M1ArWTNRQzVKbzYrOXliY0I3K2M4Y1NpRUk0M1JGemJXcVltMFhpTnp4N1Vo?=
 =?utf-8?B?SXRWdXBRbzhHV1VjMzRwczFaV1drMHlRRHJwelY4SmtrdWg4T2NyWktQemsz?=
 =?utf-8?B?bUdtbU5JRUxGaFc0WXFkVExocUVMbndpUUttUEhnWE14V3Rnb0hucDZQWUJ3?=
 =?utf-8?B?Y2ZBM3hiRUtjRXRYUDFuUXBlemxTQURmaXBQS2tYZ1o4RzloR3FhSWhmVGpP?=
 =?utf-8?Q?lR2IonycANSUxYig=3D?=
X-Exchange-RoutingPolicyChecked: ORemQNOMXtIpPnk7YhSWWyC2Aho2q/KfdQiBNvk7Pwesz9x+eN17xXAJ/m6kBsdG9ZHnauU7q+gjEvgrxTppd6NfvPSCxQtDYXnDBy4RevclrZIDzBGDKofpWkyMSTeribrOS2BpcuogVgzyhVp+6Oe/H/9dcv+Lwgg5S3V21bWgZ+TXk4Fq1yciPbmXFfzme26aZmHhs6JwMrqCgJYgKdJm5ooCNxdfo0mohKiQfwIup12veyk2zrVzYfwK9+J2pHOxU50PGLYqj0DdhFOIAC5eCee0Y1/9oaWTYZ0+J/owJpk8wDT+xIHwA3YMFSd8gFYw09hEnKhE//nvLK/aKA==
X-MS-Exchange-CrossTenant-Network-Message-Id: ebb380a0-6385-4274-72a8-08df6575e900
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:35:20.7537 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RLyvRb5zJKWhAeo2Z2n/4Rp2T6pKpjjUnuSso+x141cQlCtGSi/PmTo89usD3qwSvEp2O2b4Uj8hso4y/jmzlCLRxtKODPKQrexf0w4HyNE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB6892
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
> Add a per-connector "intel_msa_wa_enable" debugfs file, set by default, to
> allow disabling Wa_14027342164 at runtime. This makes it possible to
> reproduce the issue the WA addresses, to verify the WA, and to debug in
> case a sink does not tolerate it.
>
> The WA is evaluated during the link configuration and mode validation, so
> the new setting takes effect on the next modeset of the connector.
>
> The file is created only for non-MST DP connectors, since the WA doesn't
> apply to eDP or MST.
>
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_display_debugfs.c | 5 +++++
>   drivers/gpu/drm/i915/display/intel_display_types.h   | 3 +++
>   drivers/gpu/drm/i915/display/intel_dp.c              | 4 +++-
>   3 files changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_display_debugfs.c b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> index 3289535650aa..70950ce8d6cf 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> @@ -1356,6 +1356,11 @@ void intel_connector_debugfs_add(struct intel_connector *connector)
>   				    connector, &i915_joiner_fops);
>   	}
>   
> +	if (connector_type == DRM_MODE_CONNECTOR_DisplayPort && !connector->mst.dp) {
> +		debugfs_create_bool("intel_msa_wa_enable", 0644, root,
> +				    &intel_attached_dp(connector)->msa_wa_enable);
> +	}
> +
>   	if (connector_type == DRM_MODE_CONNECTOR_DSI ||
>   	    connector_type == DRM_MODE_CONNECTOR_eDP ||
>   	    connector_type == DRM_MODE_CONNECTOR_DisplayPort ||
> diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
> index d1d775314d6d..c81600765d68 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_types.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_types.h
> @@ -1970,6 +1970,9 @@ struct intel_dp {
>   	bool force_dsc_fractional_bpp_en;
>   	int force_dsc_bpc;
>   
> +	/* Wa_14027342164 (MSA placement) enabled, can be cleared for testing */
> +	bool msa_wa_enable;
> +
>   	bool hobl_failed;
>   	bool hobl_active;
>   
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index 1a9a4dec0e95..7c51b1d24cad 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1868,7 +1868,8 @@ static bool intel_dp_msa_wa_needed(struct intel_dp *intel_dp, bool is_mst,
>   {
>   	struct intel_display *display = to_intel_display(intel_dp);
>   
> -	if (!intel_display_wa(display, INTEL_DISPLAY_WA_14027342164))
> +	if (!intel_dp->msa_wa_enable ||
> +	    !intel_display_wa(display, INTEL_DISPLAY_WA_14027342164))
>   		return false;
>   
>   	/*
> @@ -8152,6 +8153,7 @@ intel_dp_init_connector(struct intel_digital_port *dig_port,
>   		return false;
>   
>   	intel_dp->reset_link_params = true;
> +	intel_dp->msa_wa_enable = true;
>   
>   	/* Preserve the current hw state. */
>   	intel_dp->DP = intel_de_read(display, intel_dp->output_reg);
