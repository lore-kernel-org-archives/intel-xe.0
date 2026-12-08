Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E502606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 16:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ir2DfEZM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A73510FB75;
	Tue,  8 Dec 2026 16:33:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 023BD10FD05
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 16:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796747607; x=1828283607;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=DWjFP1Wtuy0mmOnPBkK2a2cBE2yHsNp69tioy2pQyr8=;
 b=Ir2DfEZMTbtfIciSL48L2uMfcjlwmhbzlnFheZYe5aQnnZf36uIL++pX
 LhSGYXq9HvAwbxSlkPWEkn9vxD0ZHPxGIAPvcaE8drpsVWOleCPXyj/4W
 N3AKmPee+uL7OVy0c2j1ww8/P1PMu9Lp8JEePihnot+0aTOl9kXDMLfmG
 ba0mr+QqAb1QWfWX+1gbtLzLGRojbeTOePur7cqlYOd5T+HON32/EDuZH
 5wIE2xd33gWdBFebiw890m8mSUMagnqJbeVT3IGtTg1ZbNFUCuWTEEFBB
 sOQBZUzeGVSNhpWXka7mYV8p+EAqJ0uu07e4qzjiYUXxL+migNIo+/axh Q==;
X-CSE-ConnectionGUID: AnUw0ZwcQ6exBy8oRTXAZA==
X-CSE-MsgGUID: XQ8O8QJXQRqNtJwG/C0nbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5706801"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5706801"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:33:26 -0800
X-CSE-ConnectionGUID: d176oHuQTDKkFGGW0C/IXA==
X-CSE-MsgGUID: ng+S4YhgQFmGoVZmp6JVgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15419912"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:33:26 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:33:25 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 08:33:25 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.1) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:33:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gJHaKoP9q7cod4J3cuiQKw75Hin5xbXCeyqMbvE6fK6F3Boooa9r0YA1BvumyCU3JrvT9Kq9lZC6pmEnJ1Zp8jV9iQ52nfQ7r7FrDElBe8lZEVo4acroqWil5Ft31jQd/FDdRgcY8W+pxY70LBb/JCzNozBbeGMRamU4bjIxZiHOUkKJB4KXKkgwm9sstQ7Oa8jqykP7ixOtN3yJTbbyffYY8nZ7fXRJb01NukxlS/jhamtDQ9gWWln/Ci0i9kYTK5sWIohPjDDxcw9HtEyZidB0H4tFAdmLNsjDduOKIuTpOQgHo9HHfXQn5cCp9AXkkGhvYKJSKl+1fAcdx3GWZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DWjFP1Wtuy0mmOnPBkK2a2cBE2yHsNp69tioy2pQyr8=;
 b=V9w5RAVgaLNp3kLJHr8B1ElWnDDbfgn3tKlCPXJdmY5KF4ubQUDRfkDV9jUfurMV6xeeZHPtQU6EYhEDP3OhgOCa1yj0gnt5wnaNo19nsHNDCzTg5pM+up5hv6jkutsXM/DLoTYyew4Tk5snaJE6zWKlom1brRbB8MR7aH1geTGCfvPGZKq+2w+ei33qWopDDtJPJVJERn6Z7f5yIqTh2oyH0+/ByTm7xa3Qd93vV1V563iSoCQHQxYleqpfIxNBRuzqMxaR4tdRiI9Z6I8v00nrKGIoDmbnMwZdWBY6xR0FByVY3KKRIgJtODUS41Aj+/9W6EqCPx8BtIOeIxkuRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 DS6PR11MB641336.namprd11.prod.outlook.com (2603:10b6:8:468::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 8 Dec 2026 16:33:22 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:33:22 +0000
Message-ID: <1416e7e1-169e-4c49-92ec-21884eb33b18@intel.com>
Date: Tue, 8 Dec 2026 22:03:14 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/nvm: Re-Initialize nvm aux device across PCIe FLR
To: Raag Jadav <raag.jadav@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <aravind.iddamsetty@linux.intel.com>, <rodrigo.vivi@intel.com>,
 <badal.nilawar@intel.com>, Alexander Usyskin <alexander.usyskin@intel.com>
References: <20261208144830.970531-2-riana.tauro@intel.com>
 <axguymjk3_ymu0Ga@black.igk.intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <axguymjk3_ymu0Ga@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0300.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21e::13) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|DS6PR11MB641336:EE_
X-MS-Office365-Filtering-Correlation-Id: 91f9a064-43b9-43eb-a398-08df5548f93f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|261028144727099003|10067099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261022075727099003|261021123027099003|4143699003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info: Iziiuh2yAqTonVXipu5Ze8vawMLp5GVPEzezgry+CivmPRRleZJNKnBLBybCcphIEb/SWo4y3G1BbGK8isWgTWi5tmY3z6XS2bjRTrLP2Z4tY/1Cj54SVeVumlIn2j/JNbi8qYdf2QS4Vl43JJlI2uNyUhnAbH4UWCMu6ASYOYCs0xcslDPcbQV5AN0l7nFCbMPP16Vo2sjGIoz1PjjRAAL6Qa47LD/sbGc3q186JoXfzpMBgseAfz8o4ol3rmkpP9ZUdp1E+9a7D15oZhmNhj59LJC0EqX3HCMf/9+Xga5s9DSWA+jw1BZMYsNfuQcQxgqt2fiFPFj4ix+CweFwHLaajlBQdg87FgxGilbx8nVRdh9bapTr8Dd04XxNvp6kHHzSsLZbmTqvmk1Qf74PJn74bRMejqM0nmHBdp6xUU5HaXO9fD9pwUHg+UW/21rjuebE7RdvdsoEjtMFpRXBPuMqMQEDAxm/SxJGeeKyZ5lVQChSgLPfPGYoe9NP3F2wWYpuTc7SjGhcVrA1STfrNlmDKZE/VU4pW0EzkivJidKv4dK/llUCCMz3UY5XYTxaGeolGbr8EGGui03v7iO73aV4nCiONwcE2oOUu8gpL9QDWk45DKESjdS0D8ruWPjlQzBIUFcFYVpH4uMXalbZE69n+UiD4tuWQ+YyThveXQc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(261028144727099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(4143699003)(11063799006)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VVBOREJHUlNhUzY3RkYvZlg3dGJpbFJXa0tEemRzRVAwWlBHbmlNKzYxcUxW?=
 =?utf-8?B?eC8rTVAxT0dYU2kzWTh5cjl5V3N2dWs5KzdlTjdheHgzS3A4NnZKTnBnSjJm?=
 =?utf-8?B?c3dyU05rNGZUZlVnTDQ2SzgyUWptcGduK2R5R0FYcWVQZ2h3djJ6T0ZpLytR?=
 =?utf-8?B?K0hWTHY1dEVBSmpmQjQ5ZUt1b3ltMU1VQ2YyS3dLVDl4UUE3VFRIUkZ0eHVs?=
 =?utf-8?B?bHVyS2JubFVVdkJGUVJ5N0F6TFduenEwZHNmVHlVTFpuRW9PWko0WXpMKzU5?=
 =?utf-8?B?Y3ZHTkZ4TEFpSlBrejA1bHR4TzllbEYvQ1NPOG93U2NCeVdBM3JTMWFab2Uz?=
 =?utf-8?B?YldBRTNUcFEwWUFoMWgydGUvN2V5cllpZ2dMUVl1NXp6NnJGU1BjakpBOGNX?=
 =?utf-8?B?Um9WQ3BlMXdMRGdWWUxQdW5oQW50K0pPU1BKUThMNlIxcDkrRVBXQnhsTWlZ?=
 =?utf-8?B?Q2l0Qno0Y1RwOHRmUy9WcDRoR1l0V1orclkyWFdjNytrais2eXVNSVNVTlJB?=
 =?utf-8?B?ZVpVOGgyY085MUdCeWtBYVVJZW50cHJlbGg3MThZcnYvdkZ0QUlLSkVLVTJK?=
 =?utf-8?B?S0JMNUdYZmFXeFNjb3hYaTNvdFZUVG9tVVJZLzR3VVJjNW03MVY4NHVTOUtZ?=
 =?utf-8?B?S3BPYUhtV3ZpblhsUnZuejVhYXVFV3puRkQ3bjllQm96SU95OGk2T3g1bGNa?=
 =?utf-8?B?bnJJcmpHWmxVbFpVR1cwZXVmQXQ1OXJ0K2RzcE5hY3k0TXhpbmh0MUFiYjhn?=
 =?utf-8?B?NFF1akcveVFabnpndkFiRkFudlFiSmh4Y1VEVEc5ZmN0bjJVV1grQlZITEw5?=
 =?utf-8?B?d1VvMUlMc2ovaGRaUkM4OFptVWZwSjJ6cU4yeTUvUi9UZzFvdFJJUS9vcXJw?=
 =?utf-8?B?SmxKRXV2RzV4ZGp5NEJWdjVKSGdzQ3YyZVpzVGJXcEdhODM1NnBPZURKb2NY?=
 =?utf-8?B?bU1uR2thcmJHUGtaTzdYb2M3dDR4UEx2RkRraFJuZXprbVY5WUE1R29NM1ZX?=
 =?utf-8?B?bG5CQVkwdmVCR2piRWJ2amlSS2JTWUlYNUdpMUF2cDUwZG5RNEVHdUhZbGV3?=
 =?utf-8?B?SDZxYlpDUUc4Q2puZW8wcFcvZ2hVSzNjYlVWeXBxQnVNZ2xLUUZqV1BPR29v?=
 =?utf-8?B?Vm5DSWtUdGxRenZiZUpXQlR0VlRlRnVPVFNLSVF1Wjk2Q2IxTzQxK0dtOWZC?=
 =?utf-8?B?aU5KSUoxTjFneXN5N0l6N2RCZTdWWk1NaFFDS0R3YVB5UEh4SGJOWUIwdm5Y?=
 =?utf-8?B?dys2QWJPaXBhdWtjeStoZUtCa2FYZ2t4eExFRFpwbTVwTTlMdncrZDI3ZlBR?=
 =?utf-8?B?L2JLRlBiOXJKOFFmbmZFY2dJQ21OUXdzTlZhUEZueE01UXdQaTVjbnhFU1lq?=
 =?utf-8?B?c21EaENFVkg5Z0E0SldmaG1tQmoyZXdTRnZLWU9vbTdhampoMDdtWVRMOUFa?=
 =?utf-8?B?Um9yUWFUZk4ycmY4NzBWQkRWRGI0blhsbHBrZi8weTBOZ1JkSWVqcEs1Qm81?=
 =?utf-8?B?a1p4bHNBVWZ2aE42WVIwUCtXcDMxT1A4OWtoaU9SWE1rT05DUUh5K284SU01?=
 =?utf-8?B?eUNLOUw5czFzMnlYK3JsVWlPalhYbHZkemZncDRMTGNuNnNrNUtDM3phMFAx?=
 =?utf-8?B?NTI2WkJvYkNJY1JXY2VEemFWZjFpUHdzRTE3Z2xhcVhoTDBsVEt2Ylc1bmR4?=
 =?utf-8?B?dnB3Mm1YQWZuam1yM2xjQnc4blNZYTExbVlCejBvcUFiUVBBOEpmMm1acWQr?=
 =?utf-8?B?eGtiMVR3blZsYzNYZE1wTDlYNXhoMksxTkYwNUFzc20ya2VxWUhCanhpRGZL?=
 =?utf-8?B?d3lIaTVtOFEwK0FuRk5ZRlEzUVZvTjBqTEJFVG5td21ySnJ5ZS9RVk9DRVMy?=
 =?utf-8?B?QzFEdk5VNWQ0b291SG0wYjhyOUpNSStRRmo2ZGdYMXphaWxnSVlrSDlQamRD?=
 =?utf-8?B?dzJHT1NBYnAzT1dtY2FNc1pFeFh3T3ZobEoxak5VTWtKZWxuL0lsVXA5RE11?=
 =?utf-8?B?S3NhZTVtYm5FbGRsNThEa2V2SW1IYkU4Q3laaStybExGQk45c2JjM05UU1V3?=
 =?utf-8?B?OTZHMmVESDlreWxycjFublJEZmt3TWladGM1TXV6VVVtazNJeTN6eUU5cElJ?=
 =?utf-8?B?Y2Qzbk1lWjBwR2Q4L0pQNXF0YStvMnl6bEhXbnZkcFo2YTdwb29PTWptTWd3?=
 =?utf-8?B?WDFZRnlENERWY0ZFQXJvbFhPaGtMU2c0WGNhdGxqMFg0UzZ2NW9VQXVmYVBl?=
 =?utf-8?B?TERzVkJ5aXgwbEttZzQ3MEVWcExkbUo5d2NFVVFuTjRCV3Axbmx2NWo5YmdE?=
 =?utf-8?B?QStISlNjM243VUl1WTI5RGUwOVUrTWpDbCtTalRNMHUwdnhwOUlNdz09?=
X-Exchange-RoutingPolicyChecked: kaU7eND25BinNCCayxWv1EKWcx3RxIXvfBK+2zQqrqrhXaGxj2MsvSt66+AMJsLbj2Rw6Gliw3dbnzwIyL1mlPrrmSqDpOUipGegLWiYifTDaBaxuZVIxprlNw60kZ8bIqCZusw0RWpa5FmbJg1Om1xSlDstlC/lBx/w4FcHOgku/fCo84AE80I1oMeu6Fm1VuovvWi350B2TN0/BFA2gEdQ4Ub+e8lWZYwh7F0tKL39G/qY/UpcYntAlfB1p9kawKrZGcxTCxPciFgzFytOmih+l1esm+bNwqrUYmfunN02vnrl7AApstLkb0AfMnh8d7f0S8yMslbK0HD+kdYUYA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 91f9a064-43b9-43eb-a398-08df5548f93f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:33:22.5912 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Eobz2hSHO9gjfdRBbcJcjVfDth2tZX7MV1vsc1slJ2Yil2ozFT/skQUC7whB3ZJh/xHaupsQZoQgeWNXqtl7Tw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB641336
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 08-12-2026 21:52, Raag Jadav wrote:
> On Tue, Dec 08, 2026 at 08:18:31PM +0530, Riana Tauro wrote:
>> The nvm auxiliary device provides access to the internal non-volatile
>> memory on DGFX. During a PCIe FLR the device is reset and MMIO is
>> unavailable, so the aux device must not be left bound while the reset
>> happens.
>>
>> Unbind the nvm aux device when preparing for FLR, and re-create it once
>> the device has been fully re-initialized in the resume flow.
> I thought the idea with FLR is to not mess with device model, or did
> things change?

This was suggested by the nvm file author.
Any alternative suggestions for handling this aux device are welcome.

Riana

>
> Raag
