Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04ECA606A325
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 16:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KaS2T9Ip
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9A7810E921;
	Mon, 30 Nov 2026 16:44:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55C4E10E921
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 16:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796057074; x=1827593074;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=PGOKNWu1bNJgk8h4qksb1rYK3rASQamTsJZxp4wsxpk=;
 b=KaS2T9IpVcGL0RMn8qhokDNyCoiEvLM2PtBzHd9zBlz37VNxNun2b9DL
 zn6HKoyYA7jXNUivh0AHnVh8PDNUQ+vqTiiAhYlb2GpLOB/vW5puWfnjS
 tIY7RVBi9YjBt5ou2ZEpY1pH2D9KLwkdupjbqqUwdO+t5yRZGhGfGNPbE
 NcVXlD+uFkgZrXyGzAdLJotY2zn4eYWuAvENpFjcz9i3khR6Og62BuFEU
 OJaw4t+1RdKOPpNI/0wish4nSkqeg3/+1iXBzlSeyrlW43RCJqSimTmi5
 5+ie3BiRX7U9nN5O5UPHeYGHWw/7QllArcDEmauQ0kWWjAZYPQeCG6h0o w==;
X-CSE-ConnectionGUID: MSBzoKeHR+mxdH+G0dr1KQ==
X-CSE-MsgGUID: 6GEUzhZtRiKh2BjNHKtN5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4741225"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4741225"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:44:33 -0800
X-CSE-ConnectionGUID: QRIoJ4lNSD6pGjXVZJj44A==
X-CSE-MsgGUID: H4oon69dSbWJumMIfeLjFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13115743"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:44:34 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:44:33 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 08:44:33 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.44) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:44:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LJ11ftYf2L2MCI9NV1I5rpN0ni2oilZE7NBNkmGsKrcxrB2/f4cVD4ZBB2JtUMLf37PUgooIKI6BZkA6IsOUsJAzNjlaTPhDEZZYwFX0NmXxAGV5OhD7yYK5GBvUym2buBjXxwjaJzF5igq1HZJyzMRmeNgzrI8rfM8r5FsSCfHg6qqs9RjYERHi3SUFehggyPtqIBGqg3b5B1qoQqbrmLfYlvqhqLnFETYtLBLVhjIcdpoHqvtDTb5OhKq1BROog4pkDncdDLn2vju43TH8Nt+y7g+AaFOu5ZU+Xyph/BgkUxc8yZx35FywCJH4iDhg+AVF0qi0hDCsSn9P23Objw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PGOKNWu1bNJgk8h4qksb1rYK3rASQamTsJZxp4wsxpk=;
 b=PafOus4Por1Mf926+sCV+eyb5UuXafXnh+r3Tt9jMAMc0iLZvcP8Dd6jDKywls9IGeSivgmuT8OQ/0oxN26VBPfUNH0w69Md3sz5mtkyvXkrGAR7e5Wma+mMgJpyoK0hTgLi6nvf5FhmoMkSl+RA5MLEmP+slxpoN/Z45XUtD+Kwymj1GrL7XSTRD/G1mxjgo5+lQDTKI1zv/MBeikpBAquUjCTYR9a5D88E8pmIEL1We2iROolhsfQYIWPL5sacXvBxW7Boj63xbaXdgvbno7/IYZSjyYH7+a09bH14r550cALKlJMT9xUX19Zxnqfi70B4f3WJ1Q7gdlojOu59Bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by CY8PR11MB7396.namprd11.prod.outlook.com (2603:10b6:930:87::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 16:44:27 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:44:27 +0000
Message-ID: <8fe0a3b8-9535-459e-8241-a4710c413ce6@intel.com>
Date: Mon, 30 Nov 2026 22:14:17 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 10/10] drm/xe/hwmon: Add kernel-doc for fan control
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261128055923.3316956-1-karthik.poosa@intel.com>
 <20261128055923.3316956-11-karthik.poosa@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261128055923.3316956-11-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0025.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:17a::15) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|CY8PR11MB7396:EE_
X-MS-Office365-Filtering-Correlation-Id: 2370fbd6-d4dd-4fed-0914-08df4f013270
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|5023799004|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: go/9yyANKppukk9HogJEHK8jJ3pJazXUo2VzDpKEMI7cGo68ikJyFXJWxk2qADx+0pMq2+WAg0Qp9PJo2saLtAHzjO4uFhIl9qMPa2LLSFrNBKBmvpoMrBdskZBdaapEekvshM51PMDCYmr50C/ho238oq+3hvClbLOzfT+7muycvGn9F/35IBy1p/196bwX327CALRzs0yv0oop4XHzsIpuBQY6ojXZYXEPnLyuJ92jGf5k8cAi/l1JrHN7YjfGTS0Hs7vB3u5wvSEsUaFCsJiwLmbn4gNIKt94SHpsOCky1TvMWr7+iQ/7yIDenndbTkzsVSNOzk8gJJPAcXBinVJAgksh3gO3pLPvBfhaWmvt+JAmSkNnzCEwbvlMGLRl3vG/NcV9Zl0FDP4YeYXzQIpOPyKKhLSbv3Ysbiz9NJIA609TZnGgaXMty+eOxBn/wq/9Hc5DBoDMsJ1siRcJvalnS2C7zAr6vubChVlVWnYZ/qD8loNARJjTpv5oc3oWAsJMTYWjNLi8HTChuGuyhgIJWwrxNWkD4oUg4Tzm5z1q6fUjWww79DoD1uqPM/jdanDtD848Qc6ZONumeixAIAHa/5liPJahB8EpjlMleHqGsaIox+eOIXAcUyWLcvlqbEJpN/eVcEa3hFxoRSUYnm0S4ZmX2VhvuuGlmMcaCN8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S3gwWmdqYWltaE8rZzVmNCsrSHliSUtpeVUybmY0YjhTSDN1OWZNblZhK0Zi?=
 =?utf-8?B?bGx3cGFkaUx5SndIRGpmUGtXUEN5aURXcXlLNzA0QWR0WlFoSE1mNDJOWG0y?=
 =?utf-8?B?bmMzYnlDV1FpeHNIRFE0dXF2VnMxb3NmZCtudjh0YnVpUWcwdENhZ29oYzJw?=
 =?utf-8?B?SG1DaWc3dkZvaUMvcG5Rb1dGelkwUEFaVmE5L0J4ckxacGpubmErTnJHTVpy?=
 =?utf-8?B?N3poT3JVYjg4UGd0Und4NlErSWx3VnRaRzM0SnRFbHpsb1h4bDZ3ZFUwN2xJ?=
 =?utf-8?B?aTNMU1FIaDFXSzl4UDlWelpUYUZMd0paVmxoN2d4b0E5NWdEekpWWmlzbEZ2?=
 =?utf-8?B?SXFKSjVQa3BvYTJNR29oQVl5b1E4b0VLTUlUQTVraTVSTEFycUZJZEtPbC84?=
 =?utf-8?B?clhYaHhuOURXSll0YW9veEZZcUpGSTVNNWJuSUIza3UrQUdsQTlmOTFkY1Z2?=
 =?utf-8?B?RFdZaHgrU0lMeUVMTitFQlNBd1pSMFAzbWoyR1BSN1I2N3AwZitySlFuMWho?=
 =?utf-8?B?N2tMY0txRzEzQkZYd2xNZ2E1WHh3QTdKbVd1SG1OcG5Id2tDeDFHK2xOSitG?=
 =?utf-8?B?RG9lR01wN3AyM3FPSWZIYnl2V1hrZ25xTlByL2hHcnpEZ2Y3Q2ZhdmNmUWMr?=
 =?utf-8?B?ZWg3VVU1aWlsQWg2Wm1HT2NhaUZyYk9uaGNpYjBuQXRPN0JEVnYzblN6amhX?=
 =?utf-8?B?RnZIK1ZQQjZteTJ2Smp5QXFjZ3RLdHowNWVqK2dhVjNIUnBnMEthbTUzbXVl?=
 =?utf-8?B?NC9wNll0R3FqVXlxRzRqTDIyNWI3SE92cXNKTzNVK3VCMG5YbWFKTHE3dkNU?=
 =?utf-8?B?TEFuMFljYTJJcE1hMnFpaHRFNFQvUmZSYlR6Q1Zsd2g4TUsydXRRZ2gyVDRS?=
 =?utf-8?B?VFBCQkw5cmZIanlNbzZmR3J3YS8vd1hzSEVyaWxoSDFtYWVFWVFtelNLdkNP?=
 =?utf-8?B?OHlHa3VVd0JwTFYzQkNGcjJVZUthTklsVXlUSVBCbU9KVkNCTlVUVG5NVW0z?=
 =?utf-8?B?RXcrODRYYTZxdERFT0k5by9LTlRJanFKK2llYWpIY25Sb3BMUENaNlRGWGVJ?=
 =?utf-8?B?SS9yUjRQRStxdFV3UGhrUmdaZk1TVjJodk9uMjNHUFF6LzhKa09RbFhlajBB?=
 =?utf-8?B?ODVKWTFlWHMrNnIrVk45YnV2VEN4dmRrYlJkMG14dUNlSFN2Rm8rejZvOVVW?=
 =?utf-8?B?dkw4SkkvWGhPOExLOWJvQS9EeXFObGZQNG42eEd6M3R1YzE0cDZ5WDFyZW1s?=
 =?utf-8?B?NzZLM0UxcHgvN3dYeUZFUzczaUl5K0ZsTkIwMUQ0dllwa1JUaUdkWXZQYVBD?=
 =?utf-8?B?MTc5STd2Nko0QzU3UzJYQ3huaHpKVElPSDFsSDVOMjRnUUVZblRzd2JNcW5h?=
 =?utf-8?B?cUx3UTlaREpSTUloNzk3MWUwblR6em5GWHhDM0gzUS96TTNuS2tMOHZ0V1B1?=
 =?utf-8?B?Y2tjak1QZGJ4ajFxNUlFcGhUdFo1NHVHN2pUYXFZWVdYZnpDZ1o4cnhoTDcx?=
 =?utf-8?B?VGRzWi9meWFqc21zVFJWU01hU1FiZUQvd002VEUxL3BmYVFpRUtqbTNtc0Ju?=
 =?utf-8?B?WkJtQURuRU1CNUFhMzEwYWdkYnRGK2JPdktJZC9pN2RuNm1Xb3E5NlFZUUtL?=
 =?utf-8?B?WWdQaitBeHR4UFpDYkxPQU84MWYvcTRrZFpTcnZNbVA3VTUyWVNkdXRPSUR6?=
 =?utf-8?B?WGtLbzlaOTFLQk9YbEpxcEsyVXI5VEN0WTR0RUV5UDlkRTZoZmJVaURvZVI4?=
 =?utf-8?B?dXpVbXVNSlJ3c0hRQmhFSmdRZXlTTytLRHRRVEl5aGdGMndBNDg3QStNNEFK?=
 =?utf-8?B?T2dKN25ZZWNTMW5ndmtUNTN6QksvSjUwdzYvL0pLMFR5eUZzcnQ4ejdPLzF0?=
 =?utf-8?B?MHVCdUNBNDBNSTExZWNXaFZ3aVZ0S1d3ZFhuOERkdURCTE5XRTR6a3pkb0oz?=
 =?utf-8?B?KzY0a0JkR0VLNGxmaVVHMnFFNGNlVGtFQytFMjhyNlNPSEc3ZGJCSXBGbWVw?=
 =?utf-8?B?THM3U0pKdmIwRlE2UnV6aW45YUtrTS9sTnhXMXFWSFVZbGx2ZXc3Uys1cUdR?=
 =?utf-8?B?Vmh4blBtSUtzQ1EwR3liekQrYW5UdmhnU250SlJhL2tFREFTWnF2OUkwSHRz?=
 =?utf-8?B?eWdtbGlhYXJBYzZsYUorSkFEY0kvNXlVdW5mVlVOVU5FVFh3cXljaGxBdkJL?=
 =?utf-8?B?ckl5THI5NDFTMWFlOHg1Wk5hZVhpYkpQUHRsRDJzRHlRYTlhODJKYmlwWmYr?=
 =?utf-8?B?UkQzRzRZdmFvUGUxZ1VSS2FDWHhMdDJpbEI2b0I3RG9OQWRuZHRGVXc5VkFi?=
 =?utf-8?B?ZSszOGN3NjdDMU5hZHpZZ3oxd0E4RUdBZ0Fkb3NUQ1dackxoQjhpbTQ1aTVI?=
 =?utf-8?Q?VALnqXEGAIvnrqGA=3D?=
X-Exchange-RoutingPolicyChecked: TQUpweDLT5gpMocdFwTeV12lmuIeMNJA7/8JxLtE2fUoeHVQYCW3TcG0zv7lInxLrFUnicLC7FboGefiYHQNw3iDb1T6qMvgcbXQrd06ClpS0am+gkwUMdOaYU3DhN7ijwVJmEjtub5MaDUEfE7Ij0kHW2FnsRQQM8BPGa/wD1jX1odGJyo9v9GhNybDv/zjJ0/DOQF5CEEGxFjHPKHZVMnoii5QIu+muSR2ape7u0yDUqfjHx/y/NBF0B7MXsSwQhflUyTsZETUyW6wGnZWf+lYtYv2hO0/f1dEjFdkonaLzqtIOHd4cDPFCGn//n1ix21++h7lqdjW3GqBqeK65Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2370fbd6-d4dd-4fed-0914-08df4f013270
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:44:27.0884 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8scvBcrM5mUBTIo72eCaWRKSxKYNg+5jNuHwFB0UCVP6naMyLkh4aitcxghwXLVdvIqyOdcoibUttapJ3gBmpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7396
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Karthik,

On 28-11-2026 11:29, Karthik Poosa wrote:
> Add kernel-doc for xe hwmon fan control and describe the fan control
> model built around firmware stock tables and driver-managed user tables.
>
> Document the exposed sysfs files for fan speed, maximum speed, pwm
> control, pwm mode selection, and per-point fan curve temperature/PWM
> programming.
>
> This makes the hwmon fan control userspace interface easier to discover
> and understand.
>
> v2:
>   - Clarify the registration-time visibility requirements.
>   - Document how late binding affects existing fan attributes.
>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_hwmon.c | 56 +++++++++++++++++++++++++++++++++++
>   1 file changed, 56 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 92eb0aba6d4a..f5235dd33c57 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -140,6 +140,62 @@ struct xe_hwmon_energy_info {
>   	long accum_energy;
>   };
>   
> +/**
> + * DOC: Xe fan control
> + *
> + * Xe fan control is exposed through the hwmon pwm and fan interfaces when the
> + * platform advertises PCODE-backed fan management support.
> + *
> + * Attribute visibility is determined during hwmon registration. ``fanN_max``
> + * requires maximum fan speed data, while ``pwmN`` and ``pwmN_enable`` require a
> + * readable stock fan table. Late binding refreshes cached data for existing
> + * fans but does not create attributes that were hidden at registration.
pwmN_auto_pointM_* stay visible without a stock table, but pwmN_enable 
is hidden, so writes always fail. Should they also be hidden?
> + *
> + * The implementation tracks two fan tables per fan:
> + *
> + * - A stock table read from firmware through PCODE.
> + * - A user table cached in the driver and programmed back through PCODE.
> + *
> + * The pwmN_enable sysfs value selects how those tables are used:
> + *
> + * - 0 (``XE_FAN_PWM_FULL_SPEED``) programs a two-point user table at 100
> + *   percent duty cycle as a full-speed override.
> + * - 1 (``XE_FAN_PWM_MANUAL_USER_TABLE``) enables the user table for manual
> + *   control.
> + * - 2 (``XE_FAN_PWM_AUTO_STOCK_TABLE``) restores automatic control using the
> + *   stock firmware table.
> + *
> + * The fan-control sysfs files are:
> + *
> + * - ``fanN_input`` reports the measured fan speed in RPM.
> + * - ``fanN_max`` reports the maximum supported fan speed in RPM.
> + * - ``pwmN`` reads or sets the manual PWM duty cycle in the hwmon 0..255
> + *   range.
> + * - ``pwmN_enable`` selects the mode described above.
> + * - ``pwmN_auto_pointM_temp`` exposes the temperature threshold for user-table
> + *   point ``M`` in millidegrees Celsius.
> + * - ``pwmN_auto_pointM_pwm`` exposes the PWM value for user-table point ``M``
> + *   in the hwmon 0..255 range.
In mode 2, reads return stock-table points. Should "user-table" be 
"active-table"?
> + *
> + * Writes to ``pwmN``, ``pwmN_auto_pointM_temp`` and ``pwmN_auto_pointM_pwm``
> + * are accepted only while ``pwmN_enable`` is 1; otherwise they fail with
> + * -EINVAL. Firmware stores duty cycle in percent, so PWM values read back
> + * rounded to the nearest percent step. Nonzero curve PWM writes are kept at
> + * least 1 percent so rounding cannot turn them into an end marker.
> + *
> + * Writes to ``pwmN_auto_pointM_temp`` and ``pwmN_auto_pointM_pwm`` are staged
> + * in the driver, so intermediate writes never reach firmware as a partial
> + * curve. The staged curve is committed once points 1..K all have both a
> + * temperature and a PWM value and either point K+1 is set to (0, 0) or K is
> + * the last supported point. The (0, 0) end marker is not part of the curve.
> + * A curve must have at least two points, and temperature and PWM must not
> + * decrease from one point to the next; otherwise the completing write fails
> + * with -EINVAL.
Could it be noted that a failed commit drops all staged points, and a 
firmware reject falls back to mode 2?

Regards,
Soham
> + *
> + * Writes to ``pwmN`` replace the user table with a two-point table at a
> + * constant duty cycle.
> + */
> +
>   /**
>    * enum xe_fan_pwm_enable_mode - fan PWM enable modes
>    */
