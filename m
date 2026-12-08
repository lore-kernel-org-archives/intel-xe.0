Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CD5606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 06:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dkp2yBZ9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D31F10EAEE;
	Tue,  8 Dec 2026 06:03:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 922D210E3F1;
 Tue,  8 Dec 2026 06:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796709820; x=1828245820;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=DVL8vBOPl6ivZR2ypl6qbXfQwZnvZ0jfra3gvPGs8qU=;
 b=Dkp2yBZ9ri5CHQ7C3K1jlEIVT+WCyT0hPCSIzOlGEsUwvPsjFqQR4abL
 tv5VwO6sg8rp7BRgMtOzmnQczNNIqCGWaCZsItx1I4YRVo6N4u5BJ8Xfl
 9seF+MO0M66BH/31DnkpoKm/TdHLxVPrffGqRCXMGyZHGpZF3S4v0BDT1
 pjw/1UPrOKJq+9jpC67NLM29WznEJi0w71rLQPqK0AelKKwwNENMv5v5R
 kyl4ev0RLtgF+iOL6gyeksI9c95ElnJnLlz2JDQ1FYfQKn/ySSgBhV9bQ
 47iqUf3wZPjGsKWL+wFM3FcbC0BY5YJs9WxE9oimbnUqgDa4G9Clq614S g==;
X-CSE-ConnectionGUID: kg5j+JqrRfOcjcycU2xHFw==
X-CSE-MsgGUID: cmNHGkztSAG20wjxrPkUFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5659393"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5659393"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:03:39 -0800
X-CSE-ConnectionGUID: NgBX9K0rQqqsTT7bs+3Ihw==
X-CSE-MsgGUID: VSwB+nNbRSi7Tpbg9Xaxnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15487027"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:03:39 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 22:03:38 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 22:03:38 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.51) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 22:03:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ag6cm0JFheqKF498iv8E7RJkaq0fYe5JYfwuHIn5NSMEnWz5TY4B2HtomsprmHisfPuJiPuXtcZBe0oSJuIfi6uEyDnvqUVNz0zAaML+2rqzuz3mIJnk9gRMj4g0KWzw/oOYO6Y49L3aUQR1epZLNxRfJmyPqtMPji2F4Ig6f0gx16M0u+SIX9bpu1/Xc8GD2Ot2K+L53CUOWuY+gRo3l3yhozeKPtaEjNy4Ro614QcX+1THNHsUxPoyPYWGYZoy+NbmC2Q96bXQvW2L3xp2Wg8Cd1bUNha2QouD8Jer7V5a+WsfzmW5qbNAF9yEDnMyt+1HxjJ/lKFlXnlIjR9bcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DVL8vBOPl6ivZR2ypl6qbXfQwZnvZ0jfra3gvPGs8qU=;
 b=ir15n504vdakEf9fSW388/GiT7oQBSheCYJyj+znVqejb9lWb4agqed+DB2m+X2GiAkOUsWJ3sfzSxi0mIrpY2M0La3zf3wmP5x8CJDirqJpP2xKsz6aD1j8VHcqXZriZGDxoTYhWbO8uCyIVPbKG+BDzIhEabqVVPkkAM9LRdTywSfVzaBtdZC0C3v14n0+rztF+5yo8EzVSACeDrsbQJUokea7q3taa5thBPtvs0nmtaBDPd8zRf7eI8DSDGjAH3Pw0MqxeFj8S+gRhWD8gR7ATv279AcKiWUmLz21ZDfLRypF3+w7CShP/SyxdXNi5LO4JlqDNlsvSC14sz1S7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by SN7PR11MB6995.namprd11.prod.outlook.com
 (2603:10b6:806:2ae::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 06:03:36 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 06:03:36 +0000
Message-ID: <4afe4181-ca46-4c2b-98d5-987dbe07e262@intel.com>
Date: Tue, 8 Dec 2026 11:33:28 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 12/18] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-13-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0090.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a8::7) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|SN7PR11MB6995:EE_
X-MS-Office365-Filtering-Correlation-Id: 0651267e-db1c-4f27-d1f7-08df54f0ff15
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|4143699003|5023799004|6133799003|261009223027099003|261009221227099003|3023799007|22082099003|18002099003|260925022911599003|10067099003|260925021911599003|260925021311599003|56012099006|261102123227099003|261022113327099003|261022075727099003|261021123027099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: BTZzM6qmdCdnSXmrmpYc0CPLMIetsXzCKHFW+3xflsxbWpX3e9i2noS69Fw2jm4JKd/MDrtUJ7r5BOD6nq0TT2XoKAtPI2k4wVg1jf9tmbCAWgSyC9Shw3ZjZfK8fzc8hSpVR7KG19JeQ8Wxxk5rYeVkwtWyeJmXmoheEtNvk0lqUkNM/zsIIn9MC+YgqfCfAbm5enhwDlnRJCtF9eStsTE43jwiX46SKORvYHWneH4cNLNUa6ecrC2ZBgd7RgAW+xN38Ulo43K++YtXEq5QcdCeclw0i0enP2jpDquZJLw6JJGTSXjANkfHpGMkYcq0VagKR1fblV1AotUiy0dIqEBIymVqvVyv7QqrpJukxOhG39kvlK3hoXmiKu6fopq15sV/5BoJppnnxKoHCJWNtEv/BL1arn89VOyh4A2d8gk0b3y6+PYrjrnmjrTF6KgEeGfl9mzQmOVja6/kSG4/GGXW+frMGTc7Iw5qtcnwNEB+sjfzAbaEZdSrWLts2GSQkQP/qr8ymPTQBKiHxmR+rJRnfS9vkI1Wd1x0Q14s6VUFKdKA/kxHvmUgASkYZXCfkcqIpcJskLbEGdWkTOZQwhpCW5FD68+RevjAzhIL1LSiD3o6k6H7baSWP8+Ypy9pvj0ks3JNsxnlWS6Fp5StZgyI3FdXs2izfora35FQhwA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(4143699003)(5023799004)(6133799003)(261009223027099003)(261009221227099003)(3023799007)(22082099003)(18002099003)(260925022911599003)(10067099003)(260925021911599003)(260925021311599003)(56012099006)(261102123227099003)(261022113327099003)(261022075727099003)(261021123027099003)(261026121527099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VzdHSU5qV0VDbUtlN3NiRTQ5SVdMTXhOcnBRRFQ0SzBuYStsT2pTNGhxRFVE?=
 =?utf-8?B?V2VUWHF1dDdiNVJPb2M2TmdkK2xqLzdRUWwwUjRzN3lZRmpuUnVWNzZNby9k?=
 =?utf-8?B?eThmVUJMaUVGb1ErUGNhOTJ4cUlJc1NsSllWUHpzMnJXNXBOcmpPdHpjcENI?=
 =?utf-8?B?K0JpeEFaL1p6Rm5yb3ByOXlibkFBQ0s1ZFFDblRDMU5SSXpCWmQ0WWVMTHo3?=
 =?utf-8?B?QlY1c2tkOGs1dUpCL1NENytWdGFSY1VET1NhTjkzVndBYnVOeU1MVFBmc1JS?=
 =?utf-8?B?Z053KzFEaXM1bGtmaHFBenIvajRmcFhlT25GRGNQcmM4SnFlaWNkNFJkajhj?=
 =?utf-8?B?SjBSbHkrcmdnejB6RUhJNDlOblFoOFJBaGdlR1A4dVh4ekZibVhMOE93aWpM?=
 =?utf-8?B?Tytub3VraU5zZ0dvU2xocHRZdmZKdW1PaEZQMjVKbDgrWGtCb1RBWlNUWnEz?=
 =?utf-8?B?elBUVjJNQ2taZlZCM2cxOUFuYWdGeGdUeExlZ1kvWjFOcFdqejBzeFJ4Umo0?=
 =?utf-8?B?WHE5MTVwbUhJdGpzVHEwUEhYTTNsdnJnOU9SRzYrejNsTjArNCtlUExUR0Mr?=
 =?utf-8?B?NzJyT3F2RVZHeEVqOTI4VU9mdW5aWG5VeFhBY3J0alZWUEF6eE5lekZiZ0RO?=
 =?utf-8?B?WlE1MHplSlcrU1VEWUhJYXJvTm5VN281T3kwSTd1bG9wd0FOMlhsRjVaNEJW?=
 =?utf-8?B?MHZVMHdRZ3MvbjZTdi9BckpIUFBMZGcyT0lXbW4rZHdTRXZNRURVRTdmQ0do?=
 =?utf-8?B?NnJTUThGNEpIUW5IK08zWnF0UkRWbTdUOGsrWktVSXhvMjJjZjQ3Q3crVXNO?=
 =?utf-8?B?UFhYUDlBcjBjV0hFS2dTVy82ZjIwb0pXTGQ4K1JVemI2NXczVXpKVkdoMmhE?=
 =?utf-8?B?dlpVS083aXQybUZjdmJlYkZaRjUrQzRNZmYwbXd3Y09PbGxXTStjR051N2FZ?=
 =?utf-8?B?TnRxUk5keDIxV3lkNFJ3MEJheFRaTS9SVUZZTWNYUDVsSnllcW9sRmdubndD?=
 =?utf-8?B?aGI1Q2pDeFVTOWhSLzVwMG5KYWQyMmtlTkhqYTV5YUV2Z01qVzdFc0FmOTJx?=
 =?utf-8?B?c1hpR3MrUWVKTFd2SytqTWUyQzdNZ21kd2pZcG5ya0pQOTNaSTBBRitZS01H?=
 =?utf-8?B?MGE2QVlTSVJnNXJXUmFSMytKNndBYVFUWjZMakFCSThFN3ZqVFhXTzN5dkNx?=
 =?utf-8?B?RnI3ZnNxNDBya3owT2JDQ2VTWURIWEZVTnFRNU1BMUxkTzlxMERlRE8zWThj?=
 =?utf-8?B?WjBYUCs2alZweGJOVzNHVzk3M2VaMTd4OFF4OHhEbWEyR2NLTWFiV3hpZ2dP?=
 =?utf-8?B?TlIvQldEaW90UndUNDRvYXY2VTVyTUwrbXczaElaWDFPckp3aFlmNkJhNjlU?=
 =?utf-8?B?eXRlTmJWRmFvdmdtUDBpWHkzcndjM1RCVmg1eUd1cmRqNExZMTFxRkNpQW9j?=
 =?utf-8?B?L29XcUJUNFJIaEQyUWw3UFFUZ05VVFRSS1AwYWRKMHdOYmUyQytQYVpoTlJY?=
 =?utf-8?B?YVdYeExUL1JYQnEraVl6SW5ueEVmTUNIYUVIZ3pZNkdycVpRVTZXcDBpQkhF?=
 =?utf-8?B?SmF4VUtHWC9kNm5SWi95cmtNSzdnNnZnWStTOE5yRWFZOU9nOVZ1VWtpNC9o?=
 =?utf-8?B?bTYweEhrOENvK2ExS1NLWW1GOEUrVjRjMVRYWlY1eENiaDgvbUpLYklLRW9s?=
 =?utf-8?B?dXBuWkN0Z05NQzArdDV3bi9PMjRGVU8rL2RzaHo1ZmkxYzF2S3kvRTdVai92?=
 =?utf-8?B?UXZHekRnT3liWWY2UW9CaUk4bWs0d251M1R5V3ZGdllGRHB0VzN6cGFsa2NQ?=
 =?utf-8?B?UE82ZjhOSVZTMTNRczM2Z2hHakRJK0Vvak1oSWpRVHcxSlpJbEVNQThuMWMr?=
 =?utf-8?B?WDRxaFE0SUZ5aXVpeEhidnMyc3Jsa3VSbjZXOVJoSDRuZFhISC9GUGRmcHI5?=
 =?utf-8?B?QWFBQVVubDRvN25GTFBBUXZOdDFRVmtTRTFUZCsrR0pickJsSVg5eTRKT0FO?=
 =?utf-8?B?YTB2U1V2Z1hjbUVFdVNwT1hqSmxwZlZJMkhic05uZjU1cnNBSHB5ZEVsRGRq?=
 =?utf-8?B?N0prMW5pUVIrcVNGN2lYQm1vRk10aXJXNHFLS2hUTVlxVFRZQlBMeG0xM3M3?=
 =?utf-8?B?M3hjU29KNnUyeXZYMm0rekRReHVmRXpUeDBjUkFQcExoVHEraHNqb0drMWRJ?=
 =?utf-8?B?UTVWODF2cmN6UU1kOXNoM09EMnBTODRKbmh4N1QwYnAyNnJGd1NqTHI5bjV0?=
 =?utf-8?B?eWc2N0ttTXN5bnpJai9yYU9pa1l3amxmUTlaVDlZSThpZXNmV0VOR1BHWGRO?=
 =?utf-8?B?VVNwajl2ZG9zdUl2SFpsWHdtLzJ4U1RrZTBScWhtbjRUd2lnVk1HeE1BOWVT?=
 =?utf-8?Q?ykNEi/+CVCYBFteg=3D?=
X-Exchange-RoutingPolicyChecked: cJ4E9HqEvQ6XRYQja+kxaadt9czEWttgkm0wBAaRGbVUMksIZK1OGxtm+tre8HK19VkpP5/UxblVz1+a2CH3KJkicPP7knyo3ROeGmnBScccdEmOBEW5wRQZPpv2L2iCav70Wt8Pg34YqFUhxsQKtnUnrlFPSwbwK9Aa/+TAYDuaNlFHK4WxpJaGAB8N6oyqCRWxeN2Zb8mYN8QVfsj7QrQUkarpsh2Zf0Jd/2QshzE/tU3ZcWb263jP8BUqFqzwHmMUsb3YSbVTKb3u1dyRLGd5Ez4PL9voQA9oaFjQx568Q99lcXWNpxZX0xlDYsSxYs4JMYi6JqYHlAFQxvhsWg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0651267e-db1c-4f27-d1f7-08df54f0ff15
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:03:36.1370 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YfWuGMha6WM6YmZeFuwlKeC8OyDZaaC2cpCoiC2/A6u9FcXFrZzWNydlmph4mDzGT5lOQAsw4vQuDLpENYMXGFiGlw3uTvEtVo8QCtHBuqY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6995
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/27/2026 11:39 AM, Suraj Kandpal wrote:
> Port sync has been off on NVL since it was defeatured, so the tiles of
> a tiled DP display run unsynchronized there. Use pipelock to sync them
> instead.
>
> On top of the port sync checks, pipelock needs the tiles to have the
> same PLL, bpp, set context latency, VRR timings and guardband, and the
> same SDPs. DP to HDMI protocol converters can't be locked, as they
> retime the signal. The timing generator start delay is computed from
> the link M/N ratio, plus the MTP slots left unused for 128b/132b. If
> the delay doesn't fit in a line, fall back to syncing just once, which
> is only allowed when the refresh rate can't change.
>
> Also make sure a CRTC only computes a sync group it's part of, so that
> a tile that can't be locked doesn't end up as a secondary.
>
> Bspec: 68938, 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
> v1 -> v2:
> - Add HAS_PORT_SYNC() in a new patch and use it here (Jani)
> - Rename transcoders to transcoder_mask in a new patch (Jani)
>
>   drivers/gpu/drm/i915/display/intel_ddi.c      | 15 ++-
>   drivers/gpu/drm/i915/display/intel_pipelock.c | 91 +++++++++++++++++++
>   drivers/gpu/drm/i915/display/intel_pipelock.h |  6 ++
>   3 files changed, 111 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index 30c6ba2c186a..cbfb61737ff0 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -79,6 +79,7 @@
>   #include "intel_modeset_lock.h"
>   #include "intel_panel.h"
>   #include "intel_pfit.h"
> +#include "intel_pipelock.h"
>   #include "intel_pps.h"
>   #include "intel_psr.h"
>   #include "intel_quirks.h"
> @@ -4670,7 +4671,7 @@ intel_ddi_port_sync_transcoder_mask(const struct intel_crtc_state *ref_crtc_stat
>   	 * From, xe3lpd onwards we have defeatured this with reference to
>   	 * Wa_16024710867
>   	 */
> -	if (!HAS_PORT_SYNC(display))
> +	if (!HAS_PORT_SYNC(display) && !HAS_PIPELOCK(display))
>   		return 0;
>   
>   	if (!intel_crtc_has_type(ref_crtc_state, INTEL_OUTPUT_DP))
> @@ -4692,9 +4693,18 @@ intel_ddi_port_sync_transcoder_mask(const struct intel_crtc_state *ref_crtc_stat
>   		if (!crtcs_port_sync_compatible(ref_crtc_state,
>   						crtc_state))
>   			continue;
> +
> +		if (HAS_PIPELOCK(display) &&
> +		    (!intel_pipelock_possible(crtc_state, to_intel_connector(connector)) ||
> +		     !intel_pipelock_compatible(ref_crtc_state, crtc_state)))
> +			continue;
> +
>   		transcoder_mask |= BIT(crtc_state->cpu_transcoder);
>   	}
>   
> +	if (!(transcoder_mask & BIT(ref_crtc_state->cpu_transcoder)))
> +		return 0;
> +
>   	return transcoder_mask;
>   }
>   
> @@ -4738,6 +4748,9 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
>   			~REG_BIT(crtc_state->cpu_transcoder);
>   	}
>   
> +	if (HAS_PIPELOCK(display))
> +		intel_pipelock_compute_config(crtc_state);


Not related to this patch, but I think platforms providing tiled display 
support via port sync cannot handle VRR.

Although intel_vrr_compute_config() sets vrr.enable and other stuff, we 
are not sure about VRR with port sync.

So block the VRR request here, where we know that we are dealing with a 
tiled display running on multiple CRTCs.

Something like:

         if (!HAS_PIPELOCK(display) && 
intel_crtc_in_sync_group(crtc_state) &&
             crtc_state->vrr.enable) {
                 drm_dbg_kms(display->drm,
                             "[CRTC:%d:%s] VRR not supported with port 
sync\n",
                             crtc->base.base.id, crtc->base.name);
                 return -EINVAL;
         }

Also this is the right place to avoid CMRR and DC balance also.

Also, CMRR, DC balance are currently kept off for every tiled connector, 
even when no sync group is formed. More on this in comments on patch #8.



> +
>   	return 0;
>   }
>   
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
> index 765061638bc6..9e70683f75a6 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> @@ -3,9 +3,17 @@
>    * Copyright © 2026 Intel Corporation
>    */
>   
> +#include <linux/math64.h>
> +
> +#include <drm/display/drm_dp_helper.h>
> +#include <drm/drm_print.h>
> +
>   #include "intel_display_core.h"
>   #include "intel_display_types.h"
> +#include "intel_dp.h"
> +#include "intel_dpll_mgr.h"
>   #include "intel_pipelock.h"
> +#include "intel_vrr.h"
>   
>   /**
>    * DOC: Transcoder Pipelock
> @@ -53,6 +61,9 @@
>    * configuration.
>    */
>   
> +#define PIPELOCK_CLOCK_CROSSING_DELAY	8
> +#define MTP_TIME_SLOTS			64
> +
>   bool intel_pipelock_connector_possible(const struct intel_connector *connector)
>   {
>   	struct intel_display *display = to_intel_display(connector);
> @@ -61,3 +72,83 @@ bool intel_pipelock_connector_possible(const struct intel_connector *connector)
>   		connector->base.connector_type == DRM_MODE_CONNECTOR_DisplayPort &&
>   		!connector->mst.dp;
>   }
> +
> +static int pipelock_tg_start_delay(const struct intel_crtc_state *crtc_state)
> +{
> +	const struct intel_link_m_n *m_n = &crtc_state->dp_m_n;
> +	int delay = PIPELOCK_CLOCK_CROSSING_DELAY;
> +
> +	delay += DIV_ROUND_UP(m_n->link_n, m_n->link_m);
> +
> +	if (intel_dp_is_uhbr(crtc_state))
> +		delay += MTP_TIME_SLOTS - m_n->tu;
> +
> +	return delay;
> +}
> +
> +static int pipelock_line_time(const struct intel_crtc_state *crtc_state)
> +{
> +	const struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
> +	int symbol_clock = intel_dp_link_symbol_clock(crtc_state->port_clock);
> +
> +	return div_u64(mul_u32_u32(adjusted_mode->crtc_htotal, symbol_clock),
> +		       adjusted_mode->crtc_clock);
> +}
> +
> +static bool pipelock_per_frame_sync(const struct intel_crtc_state *crtc_state)
> +{
> +	return pipelock_tg_start_delay(crtc_state) < pipelock_line_time(crtc_state);
> +}
> +
> +bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
> +			     struct intel_connector *connector)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +	struct intel_dp *intel_dp = intel_attached_dp(connector);
> +
> +	if (!intel_pipelock_connector_possible(connector))
> +		return false;
> +
> +	if (drm_dp_is_branch(intel_dp->dpcd) && intel_dp_has_hdmi_sink(intel_dp)) {
> +		drm_dbg_kms(display->drm,
> +			    "[CONNECTOR:%d:%s] No pipelock behind an HDMI converter\n",
> +			    connector->base.base.id, connector->base.name);
> +		return false;
> +	}
> +
> +	if (!pipelock_per_frame_sync(crtc_state) &&
> +	    (!intel_vrr_is_fixed_rr(crtc_state) || crtc_state->vrr.in_range)) {

vrr.in_range only says the panel is VRR capable, not that VRR is requested.

With this, a VRR capable tiled panel driven at a fixed refresh rate 
loses pipelock whenever the start delay doesn't fit in a
line, even though Sync Once is fine for it.

As per Bspec, per frame sync is only needed when the refresh rate 
changes during operation.

So we can have something like:

         if (crtc_state->vrr.enable && 
!pipelock_per_frame_sync(crtc_state)) {
                 drm_dbg_kms(....);
                 return false;
         }

Also let's use vrr.enable over !intel_vrr_is_fixed_rr(), the latter is 
also true when flipline == 0.



> +		drm_dbg_kms(display->drm,
> +			    "[CONNECTOR:%d:%s] No pipelock, start delay too long for VRR\n",
> +			    connector->base.base.id, connector->base.name);
> +		return false;
> +	}
> +
> +	return true;
> +}
> +
> +bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
> +			       const struct intel_crtc_state *crtc_state2)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state1);
> +
> +	return crtc_state1->pipe_bpp == crtc_state2->pipe_bpp &&
> +		crtc_state1->set_context_latency == crtc_state2->set_context_latency &&
> +		crtc_state1->vrr.enable == crtc_state2->vrr.enable &&
> +		crtc_state1->vrr.vmin == crtc_state2->vrr.vmin &&
> +		crtc_state1->vrr.vmax == crtc_state2->vrr.vmax &&
> +		crtc_state1->vrr.flipline == crtc_state2->vrr.flipline &&
> +		crtc_state1->vrr.guardband == crtc_state2->vrr.guardband &&
> +		crtc_state1->infoframes.enable == crtc_state2->infoframes.enable &&
> +		intel_dpll_compare_hw_state(display, &crtc_state1->dpll_hw_state,
> +					    &crtc_state2->dpll_hw_state);
> +}
> +
> +void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state)
> +{
> +	if (crtc_state->sync_primary_transcoder == INVALID_TRANSCODER)
> +		return;
> +
> +	crtc_state->pipelock.tg_start_delay = pipelock_tg_start_delay(crtc_state);
> +	crtc_state->pipelock.per_frame_sync = pipelock_per_frame_sync(crtc_state);


Per frame sync is selected whenever the delay fits in a line, even at a 
fixed refresh rate.

Bspec says the start delay is only needed when the secondary syncs every 
frame, and Sync Once is sufficient for fixed
RR.

Use per frame sync only with VRR:

         if (crtc_state->vrr.enable) {
                 crtc_state->pipelock.per_frame_sync = true;
                 crtc_state->pipelock.tg_start_delay = 
pipelock_tg_start_delay(crtc_state);
         }

Regards,

Ankit


> +}
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
> index b08b10f8da34..b75efa71a831 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.h
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
> @@ -9,7 +9,13 @@
>   #include <linux/types.h>
>   
>   struct intel_connector;
> +struct intel_crtc_state;
>   
>   bool intel_pipelock_connector_possible(const struct intel_connector *connector);
> +bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
> +			     struct intel_connector *connector);
> +bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
> +			       const struct intel_crtc_state *crtc_state2);
> +void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state);
>   
>   #endif /* __INTEL_PIPELOCK_H__ */
