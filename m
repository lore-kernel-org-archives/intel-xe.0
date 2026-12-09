Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EEFD606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hsAoxSnz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA0AB10E611;
	Wed,  9 Dec 2026 10:13:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8178C10E611;
 Wed,  9 Dec 2026 10:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796811212; x=1828347212;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=WRoyw+iH1CtCraQJjMS5xS/bIr9XHvbacNJAqnVHD2c=;
 b=hsAoxSnzoS15A+XthtUpuJrB1FzABz36TR7WVM2ZNJbnxhQyiMiuLT3A
 z5zRlB99JAAtXceJ+/QEIahCj/ueRuVS4wBS3B+poajb3w48HvomnvS0H
 CjXDOkzkVZsCKt7+O9yfUXrC5sukGuN8d0hkOC9Sz600QFeFEmRyiCbE0
 mDSpXops+fWuINGOSot6cjHft8vrLqsxm8rDJDyeiUCKrUwsjm3y1ghl3
 6ei4XIThG7qZOnhRcYrQiv3ZEPF65/4+ZQfVkHT6LzKVOhG7nnq3C/82G
 Oz/dAkA5L0Z+ZtR/AQSv5Ur6gJWdZifPQGJveH2/mrUk4KWlT7zgjhmZR A==;
X-CSE-ConnectionGUID: itT0WhxzT6CC3zINfwkzoQ==
X-CSE-MsgGUID: TIKxVVgsSc+3YbrOdRJs5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5782202"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5782202"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:13:31 -0800
X-CSE-ConnectionGUID: zwqBmwG4T7u7WO2cIeiGLw==
X-CSE-MsgGUID: tej8bZeMTlmb0zKdHH7F6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15043343"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:13:31 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:13:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 02:13:30 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.44) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:13:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LAHnA6if0XH3sHpQgnH9XjvaQwsqdadD015BvReXw4g1ED/0o5bHcAv8hJS7jh2iCGi0lNMwtV8Go0DbZDMbkgCmmQp2g18t4g9WWrov47tL1R8nparVS1T2KBevNR6wPVFPmeg616gfAMehMwWNYpWsmNCj+QIdGq2LDyOfQSjlHGrDx2AtWVPro//nXl3MEQbBoo8hr1jpPYAn34WVuoVL4r5LU5GA8mEcA6AD+F5CWNjr0uBp00/vir1NdHDDmLatu/e4+PnCbtbUkChYUpB733noALI1PIScYGxxFWNI/1Dun4pGwdnQfdnRUo5jr3fTlYu3dxEAEr6NuD/H8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WRoyw+iH1CtCraQJjMS5xS/bIr9XHvbacNJAqnVHD2c=;
 b=qCODMkkf8+dicbknAJqPztLi9Uq9LWfUzUz88maLITxS1azX/t6pvZJU7wa8PRiLAIcItibncJO46e+jzDf2d+LireQH8ybcRpRkAiU41ykM9oS+bH26dwEZsVY5mQNj+htszIcuG4ta8b/GFEN2ti6aFZSE8skOvMcvwRf6OZa1qHSWDRMc5azmjxd3c62fvcwm0PUyrCqvwOXgM+0W1hI1svtcTNg+coDM9pL79qmZA49Yp7SpeA3WyVmROBxbcK14GhD9XT7BMc8ysnav+gwOTwaZxQllZFhQqAEa1Bt/mmZQHz8Acz+TDga7/YVPZbLA7HJDe0S1+VkgI4OdXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by PH7PR11MB7513.namprd11.prod.outlook.com
 (2603:10b6:510:270::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:13:28 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 10:13:28 +0000
Message-ID: <47ad3b55-976c-4d2f-9c4d-57a86a2ed11a@intel.com>
Date: Wed, 9 Dec 2026 15:43:20 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/5] drm/i915/color: load the 3D LUT in the order the
 hardware indexes it
To: Matthew Schwartz <matthew.schwartz@linux.dev>, Jani Nikula
 <jani.nikula@linux.intel.com>, <intel-xe@lists.freedesktop.org>,
 <intel-gfx@lists.freedesktop.org>
References: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
 <20261202143225.3049308-3-chaitanya.kumar.borah@intel.com>
 <43e532b1f53ef3bdfca5b7a2438cd877c023cbf3@intel.com>
 <68c3f6d5-4ef9-42a6-9fb1-c6ee13bdfed0@intel.com>
 <0e7acc53de4bc5701363bc276ab5027340148e9f@intel.com>
 <ef405450-e6fb-41a9-9fed-9cbdb365321c@linux.dev>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <ef405450-e6fb-41a9-9fed-9cbdb365321c@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0068.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b7::7) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|PH7PR11MB7513:EE_
X-MS-Office365-Filtering-Correlation-Id: 41edbb0a-458c-4696-10d4-08df55dd117a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|4143699003|10067099003|22082099003|18002099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: l2DmcR2GxyJaKUe2icItb90xtzrredUCC07wwRaltXwRK2hiqyHkDgyV26da32uHWnsi7RtLp0rhXAW8Pml84t5//bYC7BW4NM3I40f+KORE5vgwSSLKQ+P946rM0m5UdaEXlQ6+LrXv/oGHvzsutUWldpetiMo8iox1HQY+UDnA/fO3jQbu99uIb+xVgk0sJpgjDWOu7lL3qRhpxJ0aid+LC6dHLC6MvgslF+Phqgn7NscmwELgFRAnG9B+Nq7obf3OCSY5i2VHNdeR8+KSvVr+yL+Bp8XZ04dtrpSUm0fPcOScUH9jJE4qBkv7xIWniDF5HRg66ZQ1kcd1FMqr1muaX06C2aFTc8vGwboyykFGjLovmnK6BYiH/hv9tBWury+elk1QxQDxnRVrMxOwgIXDVhy786qqIg//nXjLnz6j2xJvT2mj3Ol5XXKus+lOhZjjY3/gR9bY2xUE/vIJQm2UBiz1e4E00Ubxa87hQ7F+6mKoRYMkFxO1BTKofTPzcqRi3CVa2/lmjN6g6CwJSShcIvpyUY8uC5XtMA2cGjKr7cZSV8X5f1uMRoWARpJ4gq8+xWYesJ9yXl7lwr3x3fYQHN9W+jF+KmLQfhgnApOcsBT7KDTCTflSYitv4CZU
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(4143699003)(10067099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NUc5Vit0bWZpZGljbXlZUUFhNUxvUUhVNEQwS09yUzhGTDM5ZjMyb1Y4NFk4?=
 =?utf-8?B?QWRQY0swUVl3cEQxYWF0UU5iTG9TNG9La2NjaHJOK1NLdlRkVlFkZmhiWnJx?=
 =?utf-8?B?Mm9pMDBvVGpwaWxSNXFxejVXcjFpVjJwcDdZMlBUZFBCdWNVdFVvbEJneExG?=
 =?utf-8?B?bWFLei9UZjhadXg4WUVZQTdOYlhQdG5NSmZtOFJxT1QxOE84WnNvcUkwTVdN?=
 =?utf-8?B?T003ZmNBRFAvR1JjNXVMOUdFektnYjZRQWxkbnkxQ3pVVFlFczlnZzc2OWpr?=
 =?utf-8?B?Uk9rNjBWL2pOLy9DVXhJbGVWN1RDd3VVQmp6SnEzVERMdkNZVFZtM0hNUHNy?=
 =?utf-8?B?dWVkTTBqSittZmtBVVlSUllneUpsMHhsYkJFTDYwb2dCbE9PNGFtUFNIZG9j?=
 =?utf-8?B?bWk4ODlWbU8vQkxXTjNqdHJjQkVEODRBQTErMXY2ZTltUTBMazI1eDJ2Yk5h?=
 =?utf-8?B?L2VhdEhqTkl5MXBIdGtPS09mYndTSGlpaGZjS0d6WEMxbkxYb3VJRGIwcE1t?=
 =?utf-8?B?ZGJmK2pYbFczNEpEOFp6WHoxaUFBdmtWbWpFWEVPMWZBM0lmeGZOektVdkVm?=
 =?utf-8?B?VWtUak4vNlhPajBxeVVEVS9pVkl5REx3c1hmWHBtNzh3WHE0enFYOXZ3R3N3?=
 =?utf-8?B?ZmMrbnpXWGFzNWhLZ2lZdTJWU2ZaWUZrZEkwMlN1VXc2RUJyRW9UZU5nUTNW?=
 =?utf-8?B?Y1REamR6OGJ4MS82aFRVS1QzMUNTZmpDdUYvaTZtTVdrQU1uc20wYUhCZzFL?=
 =?utf-8?B?WDRWN1hMZGp5N0p4OXNWTXlZR3hKY2U5QVQwYW4vNEhXS3dxTW5nUnRmd1Bo?=
 =?utf-8?B?ekcxbnRCM0hLVC9EeVQ5eFpsZ05ZNERDaVZtTXBITmJjbjUxaHNBc3FrZ2gv?=
 =?utf-8?B?UDMrNm8ycnhaelAxNlFqelZ3Nm9GZzhJeXp4MXJxNmxTNEtwOExYK2FwNVk2?=
 =?utf-8?B?ek5YMWJ3OGdzOTZWeWJYT2prcUpHYUpLUEhaQjA3SU14eVBrL3orMDVIT1Uy?=
 =?utf-8?B?YzlwaFBXaUtjMmtOOC9RYUthTXdLbzdiUVIrYUQ5anozMVE5UldLQUdLUVF6?=
 =?utf-8?B?Q3JtMlBzdXVudWp5bFFWTEJoU0ttSm03Rzl5c0Q3YzZVWEFRSWVqMk13VGRU?=
 =?utf-8?B?TXpNZGxpa3ZubmlSNTk1M3Y2OHBjRzhxZFMwTVk2eTY0U0EzQlZpVk5hbE9L?=
 =?utf-8?B?UWN4c3U3WGpCRU5pcUUvN3Y5M001ZlJ0aHdYTkwrOW9EL0RlbFIvM2hrUTRv?=
 =?utf-8?B?Vk9oUGF1ZFUrTmlIV1UvZzlUQXFYQytraTdCRk9TY3IyNHF2YjFjcGtvNXE1?=
 =?utf-8?B?MDQyamhVQU04SXBNaHZPZC9pdWZsb2Q3MVlzUmhNRXV2T3lJVHpTUUljUkFH?=
 =?utf-8?B?UVY1S0RoV3BZL25POUg0anpoNmpyd3FaMUU3TmhrVzFiQTMyVWJ5Q2tWcjE1?=
 =?utf-8?B?M0cvcHQvVnM3dHdlcU4ydXp0TWdna09PbHpKeis2WWRXVy90V1hVMVg0TVcx?=
 =?utf-8?B?UElSNXBNM1R6Sjhmcmg4Q21QSFNNR0VaU1lNZ1JRa25HVE5KOTJ6azkzTGZR?=
 =?utf-8?B?UUNKelpnNFVvNjR0L3JyL0JEV0xmb2RENlpWMEl3QXFQM0ErckRNODlJTXc4?=
 =?utf-8?B?UGI5bFpNWjc2K1pyQW9PaUlrWFZIYkZ0Q1hnaFRYTkJRSzMvL2NFUGgvRkhy?=
 =?utf-8?B?eTJXNEJsR0tEaW9EdEtWbnk3N2QyOGZ6WlpPSVlqZVRjOFRSam00YXdDRzNw?=
 =?utf-8?B?T2h6OGR3NHNWb0p6RkhyV1ZGaExSRHU0VFA2djl1SVJ4ZE5uWXRTUkZBWU14?=
 =?utf-8?B?OUlDVC9MRFZXbmpXRnpSTmZNN0FobHMvclREZ1hNcHFNSm1TcjFRZ2RmTGNX?=
 =?utf-8?B?NGw3VjFKZXl1R1pLZnJ3VTdBU0FVMkYwd2I1UkV6WlpGbTRJZVZ4YUZxeXNN?=
 =?utf-8?B?WldkblcyREhRYjFhSTc5RW0yVTB1c08rZ3FKaEVVODhEb3JtaGgxWndzdmFa?=
 =?utf-8?B?U2N4cUlSSklpZFBiM1VsS29QdklPaUpUVGgvMDFnRzRGVmRTVzg3UTZUWjRF?=
 =?utf-8?B?VjNWTUU3RGMvbmF5Rkh1NVk0OS9HWnArY3pGb2VFRk9XN3Mvck0zdmpIWHZa?=
 =?utf-8?B?clY2QjRSRm96ejFBMklSR0lZMVY4bXRLTVlZRjM3bnFJeWgvaXk0ZWZMM21D?=
 =?utf-8?B?cUJWRlVyOFRldU9rMU9wbTlCRmt6UEhndThuRVMyVFFOSUZiVGQxU0ViVjZC?=
 =?utf-8?B?dHJFUXNLUHNjRGwvUkxlbFhaaGR5bWxHdi9RbjByZ3pmQzg0SFZNNHhhMjZR?=
 =?utf-8?B?MUxpVzI3WGtsSER4RjBJYjIrSVRBYklzYXlZRHpJQnBFWjA0dnFCR0dvT3kr?=
 =?utf-8?Q?KdRV2bVwGg9Zb57g=3D?=
X-Exchange-RoutingPolicyChecked: dBQkN0FFKCCJpZ9Sb7RtylytIQSkq36V9wx6qq1UE/30olADK4fbN9qoAjtDzQq/ZDo/R4CF/BRMY3nZpF4jK5BfS04gEbaE9y6FFuuV0mDtZBarJIuR8L6x639wVZMLADUUiKAuRKH5TAd6SCZgbRZpVttiPrYoEPtsXh38EqH5OPnna5LB4ol3+ytNTdSzAFOPDWu04RlH+FLw+cFM+Ai91vP2clYmAVgC8W+LfDNT+P9RSw9gxBWxJBOL8wcYAqlPbuQvUnQT2q5lLC0G6EKLNRHWTwilyOfucjFWXqiIUTDDVMzwsuqnGruszr+fysT+MWCPpZIXfVirYt65qQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 41edbb0a-458c-4696-10d4-08df55dd117a
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:13:28.2417 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B24AXJlhIJSztGmL+eo1PFF6U6gqNE0AqvOyHW1xQVgN/skmKaJM9bdykoNSpL4c4LxwlK0cHRsMhoyrxXJtn2jkMCGapRane3h9BC4XjCI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7513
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/2026 5:13 AM, Matthew Schwartz wrote:
> On 12/7/26 6:04 AM, Jani Nikula wrote:
>> With the previous loop, the code does rely on the core checks, but is
>> *also* locally and obviously correct. I'm sure this could be written in
>> a way that satisfies both.
> 
> This should satisfy both. Chaitanya, could you fold it into patch 2 for
> the next version?
> 
> --- a/drivers/gpu/drm/i915/display/intel_color.c
> +++ b/drivers/gpu/drm/i915/display/intel_color.c
> @@ -4115,3 +4115,7 @@ static void glk_load_lut_3d(
>          enum pipe pipe = crtc->pipe;
>          int r, g, b;
> +
> +       if (drm_WARN_ON(display->drm, drm_color_lut32_size(blob) !=
> +                       LUT_3D_SIZE * LUT_3D_SIZE * LUT_3D_SIZE))
> +               return;
> 

Done :)

https://lore.kernel.org/intel-gfx/20261209080642.370926-3-chaitanya.kumar.borah@intel.com/T/#u

Regards
Chaitanya

> Matt

