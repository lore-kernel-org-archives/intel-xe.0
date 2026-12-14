Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBE4606A32F
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 06:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NCUsw7Pm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C956A10E1C5;
	Mon, 14 Dec 2026 06:05:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D89B10E0A8
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 06:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797228321; x=1828764321;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=2uEDVnWrfn/M8mwnX6cNcuB2HDAp8kAKAcKQpid2wQI=;
 b=NCUsw7PmZwvWPIGUwi+yfpLjznjQDuDj8lnT6X0xFykd8IH+cqiFv4by
 Yvtp/jAxWjyVL0jJzGn/ovlhNxEKxmINc+tLtA6/3Lx3iQ8AFED3V23oO
 hFVga/GQgVGkYap59kKTjxzM5hNaToU0sOF8w+ZIssIZkhxwdSEYu5snD
 PzYQ8CTxX5WakuIIecEPjcnE1tvvjFULa2fJPNbqDdAAlsJQiEZPOFpUH
 sTXX261YYmS4qEq1Pgagq5Ca7C4xnzWS6IM6AOBbI75+a4u+mYBgbCPjP
 DinVTXZ9fY1pcgNX+fbqd8UiodC1UIPtkbEs2UeGJMS4qZm/kK37RcJ03 w==;
X-CSE-ConnectionGUID: m6dLuJnWSd2dHaPaEnZeJA==
X-CSE-MsgGUID: 2rlgp8wCSpi7ne4S9llMaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6163270"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6163270"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:05:20 -0800
X-CSE-ConnectionGUID: 9aflXId2RJ2AIPRFfqt8JQ==
X-CSE-MsgGUID: cWeRYAIOQjKDE1KwSQA4HQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16552570"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:05:19 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 22:05:19 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 22:05:19 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.18) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 22:05:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WHLZcifsEddUYkrhDTOiC7Fbp10uy3LyoqLGGMrWmJn8yfLQ37eqW6TiFv/TKni4ZgYVQZ3eBJnwSNrdxp4QdIfd1uvWq2GNZew1JZZSaHufrsOxaPVWJJwtbHwf70fcEinF1bf5qfjeyKcyMU7tT6YS/e7R0cjYTcFsZUzFcGdFjD5HAElpjDSgdx9+qAiMA7W74Vv5s4q0s7ecH+l4c07rmWyr20xUGp3zYLGHkAWsp0pGGUeYiD/tfOFm5toJrqPQ6bRrApxQ8h+7cdR/Kbf56kcg22nWaVHh3zStB0JfpxNtjMDBoNpxYD//4rutHNT51O7CWuCjhDdifeDSTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2uEDVnWrfn/M8mwnX6cNcuB2HDAp8kAKAcKQpid2wQI=;
 b=DYjjsSZrCxFB1GSGCN9dsjI9uHUNudKUCzPyjR0Ppq7cA+0Tl7LHOp5XAfwo+7lZ4p6UGwCJqrfD8vpbkEGfyCRigb9zZaATsZ0zBrGX24vyx0670iIs9sQfpSvLHN2S6TH3tUCcVRxj2cb8x7MdaF1gyfkFacgtLyo8uPrO9Xq0t8wMzVh1wyLP2clqwu0k9pqvtR6xsflzaOMM10yajKEeMqsBEZsmtUj90xxAW2Xx2JLnjjWIdQ3gfKXeny9qJOrwwZ/xy6z6l64TAkhpY2zeOeb5yNETNtd8DmlEf9wxecBllude8MO0UOHu/Yh2jq0vFGRq69dG+mj37nWDGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by LVXPR11MB9756.namprd11.prod.outlook.com (2603:10b6:408:389::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 06:05:17 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 06:05:17 +0000
Message-ID: <6d46c31f-9e4b-44b9-9057-e2cd49756a44@intel.com>
Date: Mon, 14 Dec 2026 11:35:09 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/1] drm/xe/cper: Add KUnit tests for CPER GUID mappings
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261211092339.2558368-3-mallesh.koujalagi@intel.com>
 <20261211092339.2558368-4-mallesh.koujalagi@intel.com>
 <sashiko-outbox-263066@kernel.org>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <sashiko-outbox-263066@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0215.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f3::19) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|LVXPR11MB9756:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a798f15-08c6-4ef5-89e1-08df59a839da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: seBOnwAMN5gITyQIF4e7Fy8GakzloWwRWpQArbK2aLfTa00B9YaRepEZW8eGwCf/2lOx0PgsSU9PIoITvBbo87cpH9UeY/y8w2G4jvzyUK63i60t8cYmmK9vREIWIVma7AyKB3bTqu+bNmv37Lha2OLra9082YlcnEMrWu86yjM5TaNo8TPV11dlZve8BKeAodyhcPMFgkKReUEaFvkCdniaFoHFzDuYMZjX4Ra2bRxBrzvclSPR7yqEYH8hV2lOibovtqspvg5/lNwnE/wGT+nrcX9N6cob2fuSDFyWMyiicWMV53S32sk+inErjpn9Nxb57EH5iAjHVBawjCnoG5C7yoNd5duji3g66Hj75AAo4U4BjNsYIIRwCqZKPnjlbnbjdUWUjJ9mI/tmO7VdNNyEYWgT6lo07Kzua+pjJDT2pyp3sEcAcSyH6dTrHSvoBVZ8JbzRLfFXQWLtyDKbICGMh64tUdMXeKBXAd48EsKPqgiHw89o4vxHC9pImaeYKt47B+DVu00d4vRnsPmXg71kCOJvNYC0U7RrrjS1Obo6ZoB0OqX39WWDbQHrmbWcpWdFspb8LtMIVlXwCJk+ZP2Z2cO2ayuKcpA4bcvKVtr0AzsnxvvHhy810LCLgtkdMx0DLPibfGzMTJu7M5CenNgQqCvMi45M/qdZ6Swc8E0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L3VlK1hnRzQwZE5XeEtmd1UrTXZjaWh4dVVQWlFpcFRHdWZzUUhsMEM5dTdD?=
 =?utf-8?B?Uk9JRTBDZmYyaHd2ZGN3M3Y4MmlMWUlBYUZGOW1xeHhDbXE0RmxFUkNvbmdz?=
 =?utf-8?B?SUl4SEllZkVnSEg2U2Mvc3ZZZXBLUlE0TVJhVVU2bG1VV2RMQWUyMDBOTldM?=
 =?utf-8?B?QTV3NnZmY0F5cFdvMTR6QmV3SDJiSzh3N2ZOYjhYRXFXWDlKdUtRWmJHWGQ2?=
 =?utf-8?B?bGVjbDNrMmpiRHdxWHh6ZWJvSFJnUnNWYVFmaDFYTllweXcwWExuKzNDK2NN?=
 =?utf-8?B?ZFVTN3AxOWV5MmhwZkZONmsvWm9Mdm5lMldkZTdHU3MremxVZldpVDJoalR3?=
 =?utf-8?B?cGhyWkVYaDhBRzJtR01PV2NsNEhubzRkdnRHbXI0eSs5eGcrY1RqdlM3ZUdv?=
 =?utf-8?B?ekZDR3hjZ0hiSnAvTVdocGVzWTdtMXY4ZjZ0Zk82RWpPMng2SjgxTi9lajhK?=
 =?utf-8?B?TFo0NVFJVW9nOFlaaXRIZFlnZFE1cjgvdXFyNHZDVWdDNUtDVmRGT08wc3or?=
 =?utf-8?B?QVdvNElneDdqWHFzUWx1YXgwRU9hNjFnWU1ZWTFuQXBYb0ZqdzhaRTRRSEZU?=
 =?utf-8?B?QTQwUzdLOE40eVFhR2Y3bVRkc1FTcUVBL3AxTjJyTHVKdXErRlNobURoOXQ1?=
 =?utf-8?B?c2FUS0pUSXF5L2NqNVRDang4a09IaFpHczdXVml3VGxRSHhIMTlhVDdIejda?=
 =?utf-8?B?RGl3RHVCUWJoWTVYTlAzVXI4bnNpbUoyOVZhcDljTmRlZER6RklMcWVEVVpV?=
 =?utf-8?B?cUgzeE5US1VRRURXNjVHMzBXVGk1RTg1cDZncEV0SVRKbWdmZVJkZ0FYcGNG?=
 =?utf-8?B?WnVpNDNzOUd6a1cyYXhPVnNpMXk4bzVHYlZqWmtuYytqOWRUaS9hK2pQVEVG?=
 =?utf-8?B?MjBYWFU1UVR1WTQrRmlGelVDZU9Jb3phWEk2SnlRUDArT3BSc2ZxK3lrcXRm?=
 =?utf-8?B?K2hhcjhpRmtNUUVtejVKR3hWbG5INkZzWjBWbHZPWjlLSlpTdjc3MTRpeVZK?=
 =?utf-8?B?aUx2WTMzKy9pWlVqVzZBdmFKVVRNaHVaengrMEs0d0s5NkdsS0IyMFVxSm00?=
 =?utf-8?B?eWdFVDBSN2lNNVl2aVpIMWlzSVdjMDdHTXZ3VzlnOE5aTnVHL2tWc090b2Zj?=
 =?utf-8?B?VnN4RWNTZWNnOGpWWHE5cE1SZ29VV1ZyZm9IQmFRY2x1YkFTU09UbXVhK0tW?=
 =?utf-8?B?RTdhN1V2RmJkVXBxOXMwWHJQVXMzZnk2RTNTUDVYazVxcnZuSWpHMEpyMjVW?=
 =?utf-8?B?K1RFUlg0YXJTOTcrUmE4Mm8vT1B2NTc4MTJkNGhaODZoTUxEL1VJYld4WHNz?=
 =?utf-8?B?OE83TjIvcDdWSmpCOWNyZUt2b2M0UVBaZDcyK2lGTElPaTI2QkFzVE9pS2V5?=
 =?utf-8?B?VWV4aTUxUjM4bVAxb1lNak9KS0RuQ0Z3b3NESUhrcXF0cTZDeDJZQ3FlZldD?=
 =?utf-8?B?cmtSZzZ3VmRGMmkwdmdScU5TUmsrdzc2cGhiZmNhb0ZEMGtyNjJNMlhWNzRV?=
 =?utf-8?B?ZmcxancxT1dCMm9FamxFUFIyL0JjV3JiUmtHYktpVWU5WXlWVU1PQVBqUCtz?=
 =?utf-8?B?bWtSYWZSd3lQRHI3clRKaTE4cG04aFdOODVZTm5TZDJoOVFQRnpFWXpZTFBo?=
 =?utf-8?B?cTdrUW9raXI2L3JnTVptYlpWNmlpL2dVd1BTSkF5Wm8xNDhhVXpIK3YyWDNi?=
 =?utf-8?B?WUVPOVpwNVpoSC94SUNjRXFNMzR1WEh6RExncXI1Z2s1V2lTc1c1ZXoveXR4?=
 =?utf-8?B?WTYzQnVqV3UzaG1zeDM4N3liTkNnWGFkby9NdENlUUNLWUZrVVhuemUzUFhD?=
 =?utf-8?B?aVBMR3o1dCt1OEc2ZytUaUNRdzJHRFk3UEpMcHBaSkhhTkhkd1d0eURVK0JX?=
 =?utf-8?B?R1pHWkdjckE4cDZYUkh0bUZCSVFNcng2YUNOMWdmM0JiRTlYV3BZYUVuakZZ?=
 =?utf-8?B?UEVkNElJdWlzUkx3YWZHMXVvZWZZT0xsQTA2S2ZJUmZ1SldXSU9Kck45VVNJ?=
 =?utf-8?B?dXVpWnpnMFZoNzVQK01NbW1lcVAwWE1UTUpDMXFQM0haSWNBVll5UkpSQkF6?=
 =?utf-8?B?Tlh6bGZ1SUdkSjdrcEdIUklFaHd3R0ZGcW0yLzhCWHFqTDZYSWg5bXF0N1Bn?=
 =?utf-8?B?VUVCTnpHa0pkb281TDU0Qk5xNUdRZ1pWNkpiMm4rUXB0cjZORXNMY283RmVa?=
 =?utf-8?B?eVk0eEpkUGlmNlJ5NU5Xd2R1NFRNQS8zWXZwV1BaOEorNEsrQzBzMkpOZG9W?=
 =?utf-8?B?bGl2SEJ5TlNabkM3QzV1Vm5abnFGeXFLQ2JKbEJ6Ymt2YmozdmNPRXIxcU52?=
 =?utf-8?B?YXl3S0FhN3FyREJpMm00anVaUDhyVW1Oczg1eU9LMUI5Rlh6RTVXdmY5M0F2?=
 =?utf-8?Q?dPPgRB4JPXc5gttA=3D?=
X-Exchange-RoutingPolicyChecked: TQB6TNE6vKt0m1K4bSJTUD67WsCVB15hG+Ao75NZAfUx/ShM0BnXDoRCozp9xAru8qw/4ywJvim5f49DlmHzTLZTstdLqROJG8OZiUmLWJjEkmHYw7+yRZf+h5N0JS6JSSizliSsCsGJ4e+wDJsHVO6b9Vckk7Iwez8wz0q+xPXR8KOH5vqs++oXlwYO4NRQWyVpH61E5TsMLYDW2S+A9HdIhsFOJacXF5S7GshGFjcAQxq37ecuF6ofbj3IzTmCU6TSV7AArwxQAzP6ftFXJx8oNZvbzt6rZm1n+CMc3AILU7tDhAnUUJkSIL71zsxnfU/3CeAXQbRV3bETL/BH8w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a798f15-08c6-4ef5-89e1-08df59a839da
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:05:17.3573 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0MsqesCqvRrJ0exr3f8fv0AvZmGSgoYn4QsomV9rTvoMybe0U4nKk00F4x8v6b/mwBjct3G0PMhcmMajKWEidfi4dzvJA0s0rcxYaFDV9Bk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVXPR11MB9756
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


On 11-12-2026 03:46 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/xe: DRM_XE_KUNIT_TEST selects UEFI_CPER even in modular
>    builds
> --
>
> commit 2534ca9ca7aaca343dceb7a0a653ef1bd98b05c2
> Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>
> drm/xe/cper: Add KUnit tests for CPER GUID mappings
>
> This commit adds a KUnit test suite to verify that CRI PCI IDs and CPER
> GUID table entries in xe_cper.c stay in sync, and selects UEFI_CPER from
> DRM_XE_KUNIT_TEST.
>
>> diff --git a/drivers/gpu/drm/xe/Kconfig.debug b/drivers/gpu/drm/xe/Kconfig.debug
>> index c7a877cf63253..c3ee6f43561b2 100644
>> --- a/drivers/gpu/drm/xe/Kconfig.debug
>> +++ b/drivers/gpu/drm/xe/Kconfig.debug
>> @@ -77,6 +77,7 @@ config DRM_XE_KUNIT_TEST
>>           tristate "KUnit tests for the drm xe driver" if !KUNIT_ALL_TESTS
>>   	depends on DRM_XE && KUNIT
>>   	default KUNIT_ALL_TESTS
>> +	select UEFI_CPER if !X86 || ACPI
> [Severity: Low]
> Should this select be gated on DRM_XE_KUNIT_TEST=y?
>
> UEFI_CPER is a bool symbol, so selecting it from tristate
> DRM_XE_KUNIT_TEST forces CONFIG_UEFI_CPER=y even when
> DRM_XE_KUNIT_TEST=m (as in drivers/gpu/drm/xe/.kunitconfig-display).
>
> That builds UEFI CPER into vmlinux and compiles xe_cper.o and
> xe_trace_cper.o into xe.ko, even though xe_cper.c only includes
> tests/xe_cper_kunit.c under IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST).
>
> Using "select UEFI_CPER if DRM_XE_KUNIT_TEST=y && (!X86 || ACPI)" would
> avoid forcing UEFI_CPER on in modular KUnit builds.

Original works in both cases, so gating is not required (It's optional).


Thanks,

-/Mallesh

>
