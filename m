Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E220606A321
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 11:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e+W0v9Ks
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7F0E1127CB;
	Wed, 16 Dec 2026 11:50:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8344E1127DA
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 11:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797421834; x=1828957834;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=INyvBRuRajjF733AKuY60i2VJbEayiqxjghzpbIQs6Y=;
 b=e+W0v9KsnFKcedT/kMHRV87IqUCVwE0IN8DMleuTIYlaxNFk6hWlIAIT
 iN8KwlUDg6+CXjfUQTiInsWJ7FSoVq0sJpdritvniMQIPhksI8HdVWJSp
 Am9Q3sjTprskvtBh/3ThgI8+s7EiKkgJJ7PpOGTbQjsArLqD/haANDQjC
 clquax5q701HkbUFxKaq48m0Ba8sRrP2gejEv6pFmnmjy7KFav8FwHsm9
 LzjYcoXmC0WPrf4/uDQiC1+ZZeli5huRAKM17heBaQ2ONt2HYzdXlvF+a
 hXGi4MgddGrNF4GH3cjXPdr5hz9TbusEeqC56qWhM7JLy9uu/Asp3u0I0 g==;
X-CSE-ConnectionGUID: ZZR8hDlOSz6Ht9dltT5SOA==
X-CSE-MsgGUID: fWVIKijkQyK9fzHuSguNtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6383955"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6383955"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:50:34 -0800
X-CSE-ConnectionGUID: r9l3ZIjIRiCP4tTTWz5QWg==
X-CSE-MsgGUID: P9zQBF/pSKGnHXOvcHsGrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17090682"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:50:34 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:50:33 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 03:50:33 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.23) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:50:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WFXOu2ytsdmo2zv4mYaPDoJcW7STL415aavlGdh+HYLeVqI1CV+g0c5Ujv84uJgwX4GsVIaNoJstXdZgLSp+cXsRfVTieZsc3+2P+N0QwlNV86/j9+LNwY6+stjBRFEZP1r3forQ94Pw1/jaGw7REvP6V1hq5RDjXT/xc3032ApV5sQi0k6i9lIa6t0TdxXgeXThBAaHNKHztriGmOP2WI9wiyQdxdAAejG3YCtFmN+IrUacpZ4PsrWaIGqGhTRlpC+3tWp1OKKZSvRoUuBC0QhwOK+MxdH82gXn8nYL0TbiHWTWdxKJI3DNRrA4k5qYFcHAQGNe+nF41l5vBTh/jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=INyvBRuRajjF733AKuY60i2VJbEayiqxjghzpbIQs6Y=;
 b=rwiSNBNBMv5Q5XifVoo+YbE8kAeegCzyuA604vULok5wqOLF+0OTH6ea6Sd3dUfR9/g7PL0dfK8HuiOz9gIuNoLVdItLcXMr23AghMVBS6/StuAaVD/zgON89pBgE04Hx5/aRpoMh4qytWKI3Gx+vR4tf+5r57o1BNjbLrTF4E6omye4a0E7qv9EaLTqH3PMAepHt2qI8RcFQZj0qZN7PZl1MxSw0oCkrRNlHD18ekoNzByTrYEa+0ERAle2Fb9+YWw9ebDD0MerxpJdiCQB9kL5E/5I42I9l3QCsUEZ7JMnG053acX3tDVAiyApeOgNSTOBhSABj1iWq5DjhWDdcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 PH8PR11MB6756.namprd11.prod.outlook.com (2603:10b6:510:1cb::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Wed, 16 Dec 2026 11:50:24 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 11:50:24 +0000
Message-ID: <18a70e31-2000-493d-8d1a-be46612f321a@intel.com>
Date: Wed, 16 Dec 2026 17:20:14 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 3/3] drm/xe/ras: Fail probe if page offline list is
 full
To: Soham Purkait <soham.purkait@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261216063732.922450-5-soham.purkait@intel.com>
 <20261216063732.922450-8-soham.purkait@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261216063732.922450-8-soham.purkait@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0263.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21c::10) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|PH8PR11MB6756:EE_
X-MS-Office365-Filtering-Correlation-Id: 43a7d76a-6ec9-4a2a-2e80-08df5b6ac4f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|4143699003|56012099006|22082099003|18002099003|10067099003|261026140227099003|261021121427099003|261028144727099003|261022105027099003|261009223027099003|261021123027099003|261102123227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: i1R9yIYVgoWRX/xtEComPns4R+fePDaOUFcEQRkGzBYiM/eBZcLf4t/aeISr9EeNXzV9E+QjHc5tQlK8zqsMtBHmCtpxkGLOl4dj0YHEWXYd+APPXBqWSdFP32t+AUmDZFUayDHjMsqCmED89Gbmbb8O0wQFZOskMyG9vvVBLGiYlc5nNi1uB1jDVyed1kv25MYTNAVzm+hwMRnZLHVrosa2f7dAxuNObUEfkj/QpV4+PTuD9dIrAPO4xjb4ziQkn2QtejFs2dIBzT6GVBUTfWFb3cSU7gh+V5lnaH/wOdz68jSKbq1xEeiZzn0sBKyedfLk5lldIFDcGbxW2Cs6FadxTsL0R7DNzwlyuamwqAH6tb9CoUBNpRGonflgJVOuVzHFKVt6jNVFH1yrw9AeX23J1eMvu0loZQ+1R7eDjeztYg43LnxQ8BPS1HSRy2Qx6yV3h81R57rA6fVYKkeXLHA/4MMjJY1JftJLFWRSSb1AnjAdMfBKHz7ooweu7VBi7Pw4NNLRGKWaPezYnud+GZoPBwO/I+0d/IiYU+9UukAE8dQbio2BHoGRqdnt3opvnzoelqE0Vm4TwC/hstSjVu5YTPoOYr8TYGdu+VktwDe7xNjZ5dQvTgmhwKROD5qDENJhS1iKhyhOAN2XuEDV+Lp2GKOa1+TtXpDNYtvFKGQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aCt6K0RjUGIxZkwxaDcyOTdqcHEzZzcwek5MTzRRc0FUVFpBdFBLRDVPaFpO?=
 =?utf-8?B?alNEY1ZKNVJrelpuSy9kRm9PL2RJRTVOdWRSNnFTOVBkRmgxTDh6SG5Yb0dn?=
 =?utf-8?B?MHRFL1Q5elpNa25PSWFIQVY4MFdjVThnbXd0THVNSVU3Y0hnYzEyR0UvN281?=
 =?utf-8?B?SnZIYmw1OHZCL1FtblUvMmtsaXFvMXIwQ3ByRE9haVBrV2p3b3FlQkt6d2xX?=
 =?utf-8?B?MlozMkpYQUxOMmE5SWxEZEE1WDhrQkRjWFh1SUxTMHdtU3ROZlFPNGZRM1F5?=
 =?utf-8?B?M0dXOWZVRmtINW9qOUhKanpoNjRmbUlHL0E5eHJyQW9rS3MrUWdlR0oxSGhm?=
 =?utf-8?B?czVVaDJwaTRITEFqbXdVaVhvM25ERU1GTEw5Y1BLNmtkZDB1dlAyVVM2Ni85?=
 =?utf-8?B?REpjMkdOeUg2U0lmMzJpZDVzTzMvcmZGT2MyZnRPRG5vWWoxKzhPamZNdW9t?=
 =?utf-8?B?Vkp5dWFBMDNtVmh6NHRXRjYxcW84eGtWN21IR2lwa3ljc0pRNWhmc0xzOUQx?=
 =?utf-8?B?ZWZXaUZZSEVTOWtFQVJPanpJdXlzbGc2MlFndUcyTEFkcVR3eXBYclY1Ym0r?=
 =?utf-8?B?blo0Mml4cDNHdE1vbHplSHoyNkhGQlplMDViUXYzZzdaZDV4WUhmZGQ4cTMw?=
 =?utf-8?B?ZlZpek5RdXRIYXN3M0VlaURseGt2Z2UwR1RqcnRxSWpVemtkYk83SHltb1ht?=
 =?utf-8?B?d2ppS3U1WjNrUEk2NXJqRTBUVkdHUzJQT3FmbklXKzhoaUdLQ1BMemlHcnZZ?=
 =?utf-8?B?MTBMajh4RVJwNkJGTS8vL09SOFRnTTM3cnFMTVhOS2M2QzNRcDU4cmhjMkNt?=
 =?utf-8?B?VXRYM21McjEySkRaL1dFd2h5YUhiZzY4MHpRUWhGNFkvTVRTS2Jxd294bmJl?=
 =?utf-8?B?VStqd0VHVktwV3BhOUd0c1NucGlCa2Y1cG9pUGdDQ09wS2JELzNJSG5xYkVO?=
 =?utf-8?B?bXkxSzRIY2ZkRzU5UTA5eVB5dkRCU3NzUGEzMkN0bllYdG5PUHBGcjdmemhW?=
 =?utf-8?B?SVBGQ3dFQVJSU0VLZjlPaFU2UjFiMGU3TFhPZU1LSjRoOGlMQUxFSm5vbmE2?=
 =?utf-8?B?UFNYYzk3MDV4THFueDB0MWdHMWVqWHk5QklJQllWaTZUZWljOTYwRW1vTHkx?=
 =?utf-8?B?N0h2S1pJYVBlUmwwbklRWXArMWxRWVNLcTNOS3NScUlVMVh1N0IrSnh1Z2Fv?=
 =?utf-8?B?SVBjaXdCQm0ydWcvYkJSMmxVelpYNjBYNkFYSHhKRk1lL0RvR3BmWlZxcEk0?=
 =?utf-8?B?Q0xzTUxLUk5NSVlRbXdOK2FRRXpRTWxIRjZid0VwRjVsKytkdFFTTGlLdWV0?=
 =?utf-8?B?ZlVOMldMekZrQW01aGticUJ4Q2xVMjFKSWs4NjF2WlJWMnhYdUovQ0FFRVdV?=
 =?utf-8?B?ZFJkaHltYkk1NU1oT0Vjc1IvMTFrcHZ3RkZWYUtPNCtZM3lDNFVxVjUrelNn?=
 =?utf-8?B?b3A2WDRwSDRSa2JqTXg4ZTlHRjFSMFZMOWNLU3BkWDRtcmllV2ZtMUNqM1JE?=
 =?utf-8?B?T0VqRWFZODcxSjU5d3VldlRhRkdYWVpHKzNVZWRLY3NaYzc5NUpMWjF6NGFI?=
 =?utf-8?B?WmQ1SDQxOGgzTUQ1ZDl6UVJsTGxZN2taSldjb25maGRDMlVRK0JER01kN01B?=
 =?utf-8?B?NldoZDJUa3VzenA3M0pxYWFNWm1TWjJVbGQxdFJiNXJKZ0g1RVlBRmRON0RJ?=
 =?utf-8?B?UkR2T0FCRHY5c0lFVUlSUVViSW5RRE9CUVI0M3Y5OXZ6S3pyQ2hseWF4Qmxq?=
 =?utf-8?B?dXR1YU45bWNpKzVkcEppZzMwd1djTWlzdFR6RER0dFNDT1VqU2ZrTG1RUXdB?=
 =?utf-8?B?UUNBWm9HS3NGK3RRQ2NEOHhsNnFXdVV0VTYySlEzR3h4czh0WExDWTJTdk1n?=
 =?utf-8?B?TzFrNDVjQTJoYnZsQmdsWUpjMTdvYVhFbU1UZytYbmsxMUJIZVdEUjlsMzhy?=
 =?utf-8?B?OGtxSXA5NGpGSkxWUHZCb21QaG9pK0RxZjRIaVNzNDV6SzY3N1cyNWFNTDNU?=
 =?utf-8?B?SElUVXVJcE1aNEFYVEx2eGNNNllPaXZIc2pPNEV1b0FBc3dTVE90MklWUkw2?=
 =?utf-8?B?RzZlL1M5d3NFTkpzSXVHenR3Z3lObWRpTHBnTkMvLzA4ZGdzVzVWWER2V3RK?=
 =?utf-8?B?ZlBuWlJaUEZweW1mZWhabjY2aUY5bTVLTHM5RHJmZVpqZXlVTHBWVUxsSXVv?=
 =?utf-8?B?VTJ3dnpRMjlhbUVMZU5wMWc1eERrOHcrTUFMZ3l2ZDNDSy9GbDhxS3ZwWkZS?=
 =?utf-8?B?a3Vya2xteHh2bUFQUGtxQXhwVUY1all2QmRjeWxFRU8wMFVTeXoxelZ1R3gw?=
 =?utf-8?B?dllRZHliekxQL09pcWpiMjQ3dnVIOHdtTXN0VTJxckN1MGVjbHFYUT09?=
X-Exchange-RoutingPolicyChecked: GwP7VM0UxJHl4+5p7VQqB4TXE7P3OhwfQ9valhxsOgnkCVEUQf4g1iVATO4As3MQIz8ukzJkc/pKJcgFNnwRs1DnM0W+1mOrDVJia0Oc2x6Sm1+rPaU8Kl9Kz0L9yrJa+56JXE0pCCa2tIR2YV/oLzg+ZRnZbDQNE+HKzU4W0W1iQreDiWstSCjGo5a1Cb5B5sR/3LYFJPBb/Rf5lBnRw24eFIP9IDrZkqCNlwxveATCsNcKnfJohPjWzvfjXoVPOpO3HJ7CcUBDIAE08Ve62Pba8S/bQx2BEQ9lXqDFiqX5a9P2YaVRWrSUjem+84jZU+2t2xNjJLrn9qCFf106YQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 43a7d76a-6ec9-4a2a-2e80-08df5b6ac4f5
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:50:24.0251 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5raKdUteC7squso/cYFjCbDLAox8VumOeTVxlG2uusO/Xhg30lCMWWx0uDgQb1Ex4e/v0sGQwZwKtOk11spvnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6756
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


On 16-12-2026 12:07, Soham Purkait wrote:
> During probe, the driver reads the permanently offlined pages from the
> firmware's offline list. If the list has reached its maximum number of
> entries, the firmware cannot offline any more pages, so further memory
> errors cannot be contained by page offlining.
>
> Fail probe in this case, as manual intervention is required.
>
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>

LGTM
Reviewed-by: Riana Tauro <riana.tauro@intel.com>

> ---
> v1:
>   - Add consistent dmesg. (Riana)
> v2:
>   - Fail probe if page offline list is full. (Aravind)
>   - Add CPER log. (Riana)
> v3:
>   - Check list full only if VRAM page offline is
>     enabled. (sashiko)
>   - Fail probe if page offline list is full while
>     processing offline queue. (sashiko)
>   - Use common exit path for list full error.
> v4:
>   - Use sw CPER SYSCTRL
> v5:
>   - Cosmetic changes. (Riana)
> v6:
>   - Rebased
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 55 ++++++++++++++++++++++++-------------
>   1 file changed, 36 insertions(+), 19 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 7760a0d77804..e4630b1b690b 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -411,9 +411,9 @@ static bool ras_counter_is_valid(struct xe_device *xe, struct xe_ras_error_class
>    * Fetch and process offline list and queue from firmware via mailbox. @notify_fw controls
>    * whether firmware is notified of the offline/remove action.
>    */
> -static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size_t req_size,
> -				  void *resp, size_t resp_size,
> -				  struct xe_ras_offline_common *common, bool notify_fw)
> +static int process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size_t req_size,
> +				 void *resp, size_t resp_size,
> +				 struct xe_ras_offline_common *common, bool notify_fw)
>   {
>   	struct xe_sysctrl_mailbox_command command = {0};
>   	struct xe_ras_offline_list_request *list_req;
> @@ -424,7 +424,7 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   	int ret, i;
>   
>   	if (!xe_ras_get_enable_vram_page_offline(xe))
> -		return;
> +		return 0;
>   
>   	list_req = req;
>   
> @@ -441,14 +441,14 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   		if (ret) {
>   			xe_err(xe, "sysctrl: failed to get page offline data %d, cmd=%#x\n", ret,
>   			       cmd);
> -			return;
> +			return 0;
>   		}
>   
>   		if (rlen != resp_size) {
>   			xe_err(xe,
>   			       "sysctrl: unexpected page offline response length %zu (expected %zu), cmd=%#x\n",
>   			       rlen, resp_size, cmd);
> -			return;
> +			return 0;
>   		}
>   
>   		/* Populate the maximum number of pages from offline list */
> @@ -456,8 +456,17 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   			state->max_pages =
>   				((struct xe_ras_offline_list_response *)resp)->max_entries;
>   
> +		if (!total_pages)
> +			total_pages = common->total_pages;
> +
> +		if (list_req && state->max_pages && total_pages >= state->max_pages)
> +			goto list_full;
> +
>   		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
> -			handle_page_offline(xe, common->page_addresses[i], notify_fw, NULL);
> +			ret = handle_page_offline(xe, common->page_addresses[i], notify_fw, NULL);
> +			if (ret == -ENOSPC)
> +				goto list_full;
> +
>   			/* The pages are already offlined by firmware */
>   			if (!notify_fw) {
>   				index = common->page_addresses[i] >> XE_PTE_SHIFT;
> @@ -473,40 +482,43 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   		if (!common->pages_returned)
>   			break;
>   
> -		if (!total_pages)
> -			total_pages = common->total_pages;
> -
>   		if (count > total_pages) {
>   			xe_err(xe, "sysctrl: pages returned %u exceed total pages %u, cmd=%#x\n",
>   			       count, total_pages, cmd);
> -			return;
> +			return 0;
>   		}
>   	} while (common->additional_data);
> +
> +	return 0;
> +
> +list_full:
> +	xe_log_err(xe, SYSCTRL, -ENOSPC, "page offline list is full\n");
> +	return -ENOSPC;
>   }
>   
>   /*
>    * Retrieve firmware queued pages from warm-retained SRAM during probe. Handle and soft-offline
>    * each page as required.
>    */
> -static void get_offline_queue(struct xe_device *xe)
> +static int get_offline_queue(struct xe_device *xe)
>   {
>   	struct xe_ras_offline_common response = {0};
>   
> -	process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_QUEUE, NULL, 0, &response,
> -			      sizeof(response), &response, true);
> +	return process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_QUEUE, NULL, 0, &response,
> +				     sizeof(response), &response, true);
>   }
>   
>   /*
>    * Retrieve permanently offlined pages from firmware's non-volatile storage during probe,
>    * allowing the driver to soft-offline them before kernel allocations begin.
>    */
> -static void get_offline_list(struct xe_device *xe)
> +static int get_offline_list(struct xe_device *xe)
>   {
>   	struct xe_ras_offline_list_response response = {0};
>   	struct xe_ras_offline_list_request request = {0};
>   
> -	process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_LIST, &request, sizeof(request),
> -			      &response, sizeof(response), &response.common, false);
> +	return process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_LIST, &request, sizeof(request),
> +				     &response, sizeof(response), &response.common, false);
>   }
>   
>   static void ras_usp_aer_init(struct xe_device *xe)
> @@ -1582,8 +1594,13 @@ int xe_ras_init(struct xe_device *xe)
>   		return ret;
>   
>   	/* Fetch the offline list before queue to avoid duplication */
> -	get_offline_list(xe);
> -	get_offline_queue(xe);
> +	ret = get_offline_list(xe);
> +	if (ret)
> +		return ret;
> +
> +	ret = get_offline_queue(xe);
> +	if (ret)
> +		return ret;
>   
>   	xe_drm_ras_register_retired_pages(xe);
>   
