Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D8A606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 08:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BIGGrKcM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03AD010FF8D;
	Thu,  3 Dec 2026 08:35:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EAA810FE36
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 08:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796286932; x=1827822932;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=uXAbas8ldrs9D6qd+lTU+4b0e+xutAEzZJf2OHVLehU=;
 b=BIGGrKcMNCBD3mBC4uiW+H1VHVfvUYyNtV70YBFoM3k5p6ukWGnIW2PZ
 /Ece2MjIgVITr4BuUsNIoPQ6jM6AaB75FVrOWOwr94bQgIQ6qFl3K3b55
 +HVr4eDTvewNc3xnlMVikNP6Fg3AnetyWCx+8Ryy5IMkw4XTsP++tXT1M
 XJVgkyTBzJ2J/eGHXNYolhy2GvfBMrSeSMdlkmoaCLJ5wJ74+bjjTG3Qv
 8RL8HUSAwE/X1FMYa5EjwldSK2vCF/EFBf+ibmXtlq428gObQvP5CiuCN
 8vbJ1GmHAQWuFTNSfDqdzLpJQkHIGkg8cA+0CqozBqNlKV+ivON0Jo424 w==;
X-CSE-ConnectionGUID: YVOaD0YUSA+JDZqOuMjzDw==
X-CSE-MsgGUID: P6TF64T9QZm8yTGVIrmTSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5232731"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5232731"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 00:35:31 -0800
X-CSE-ConnectionGUID: s1bhZLXCRvKm6Uk2jJKvQg==
X-CSE-MsgGUID: ElPcKwetQDOkn8kG7Phqaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13683970"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 00:35:31 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:35:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 00:35:30 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.61) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:35:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HN0o2oOCgwKZ5Kt0qKOEaBW8r0ULkqh2FvmCkcSS+aKGoFgxdJIKxKTx9z1amL1ksEwlhvlxQAIhS3rudx/aEBJWmGG5O9az8SOAOPnBm5hpvLwdH+xejT1h3KIl96E4BETTR27bnqWWxD62oA0cVvBkIEE70V9K5DhnaqAgHUh/zbulY+oryejsYaBEOchAb3zgrLr2U3S4vSib+Y/JXyebqa7tahjyDBTDvIiz3D6qyAMGJxVy9cTVaNpg5x/5xneyQR8J4VSE+Xy5+TKTiJu1sYsC9l68rD9wxV0v6lIPCJnB7EvAHBMmyjyANCJeWxCYQzGFf3l8oVPNvkXCKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uXAbas8ldrs9D6qd+lTU+4b0e+xutAEzZJf2OHVLehU=;
 b=qoWrp32glBMmclaq9p4yW2V5yF+bg6EKwAJFRlL3kODOJ9g3uZrr2a2KmNYzfDPGMeNk8rbxw+ybU4FQFy8Q2KWLX3ZC+ot2pd4Vvoi6PBKQ0OEeB0yGH6vdXTyMQIW6Nojm135VQyaaacweBv9+2q327AbpyGM1ACoyamY67xKCymLtGwpiHIvZepx996wJlp5mqe4C6RxMlbj1AWR559NHkEC51d8KxmNjpW27a7zVWevEhTd95dPpfOSKVbeCDac5PH4G+G55jjTpbErACFVGIYymAU8Y6XSgKf/xPOxFzV8SxATMA22vpUcY6fADAj8pxdlLq8W2haNvC82xWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by DS7PR11MB8827.namprd11.prod.outlook.com
 (2603:10b6:8:254::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 08:35:28 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 08:35:27 +0000
Message-ID: <e96f7886-7341-4d86-9b38-5801b02786b1@intel.com>
Date: Thu, 3 Dec 2026 14:05:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 10/11] drm/xe/hwmon: Refresh fan data after late
 binding
To: "Nilawar, Badal" <badal.nilawar@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <raag.jadav@intel.com>, <soham.purkait@intel.com>
References: <20261203054211.2277454-1-karthik.poosa@intel.com>
 <20261203054211.2277454-11-karthik.poosa@intel.com>
 <195472e3-682f-4343-b2bf-322a67d3a810@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <195472e3-682f-4343-b2bf-322a67d3a810@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0284.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21b::9) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|DS7PR11MB8827:EE_
X-MS-Office365-Filtering-Correlation-Id: 1261293d-32ff-447f-2747-08df51186204
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|261009221227099003|261009223027099003|261009220027099003|261009223327099003|261009221727099003|22082099003|18002099003|56012099006|10067099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261022113327099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 6BmbOQ4cjRsvpfjW0wdGHh5Tw3T0UlMq1sQwOJrUp5fyRz0C2ZknT/cpl8+cSV60iDUvSkuBFVamMiU0l3VFwk6CMdIIycNL0Pskaudeo0ovXsUFeCYrzG2ThjJyRvdg31qYPXLxqqVmqyUZQLchnGQu2ww8sdx0A0zh+rpcvo3mTRtNs/ybjCVrs24IITnjalD60jOTwiXuXrsjpTiLI8ZhyhWGwlspUjI9oRy9ZVIcGvMPBNZwwFICgCkWI8M3Gmy7ocisEuFRC4caVYWJ+PFYtudJYSOCkOhPUgVz9IX3frMajoUbaMQA0QGDS8BfR/ESdQZadBjhnMU685xAqTXFt4TvVixLqu4xZrTOTPtSiAwOWAe/DcRfQVR72qB2VUa8IxrvvjT+LlYNc6GVkBYL0o3Han3IE7ZMspvqWFvdo3QRHojvdmuj9pWXX1ytFFNTLOkA+7eNdS1VjIHbAIUo2gP+GKfwB9Q2uIyJVt1UNNT/S9rHd2VisCiy2oi0fVrloTy5JjqfnrHmUEb6s5moq4zQMVxQNTym2N1FK0A5+LRMhDnmbvhgHll0a3DeFwcD0YwugdGVmg/eR0ZX5A7T7LDPSkxYvdb7qJMA30hRm2iG6WGhZ9vXmzSbmKppJrOLsDsvkjH1z78pSRz9ZR4+rE8YPcC5XSj8gxUhhtk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(261009221227099003)(261009223027099003)(261009220027099003)(261009223327099003)(261009221727099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VlUxVk9ObmQ3ZDYvYisyUkNEWm1tR0lFTnNQWFNNaTI4RTgrZkVGTTN3M3Bu?=
 =?utf-8?B?VDFtRmREUTFNZmM4UTUvUVp4SG9yUE9XcHRxWmF1N3hBT0E2Rmg4T0cyVlYx?=
 =?utf-8?B?SDFZa2lxdGZ1bTBUT0V5cDltK3duSHpFNGdUN05EZjVpalVGSFgraDJzeER6?=
 =?utf-8?B?RkVMVFExNXhQQXROWHZWemZ5S1hMclNISFdyMTdZUFR5aGEwa1FQVlJmbGJv?=
 =?utf-8?B?ZW82cmN0dEQzV2FmYjYvWUZMMHFwMUlIK1pkV3ZIaXdBclprWDVKK1Q3cEl5?=
 =?utf-8?B?WnRkUW1jSzZ4dzJDQ2tRb01LVHN1M01CMjdjd0hzWUhvQzVRVjgzZWFFUWZX?=
 =?utf-8?B?MEhPS0g0Z0xnWjVGTVowSmUzKzRpT1Y5UjIwejJLTzNEaXRSbFlWRFJGV29P?=
 =?utf-8?B?eFFYcDdnTVRBczJyaTZ5enlrUUhJY01UUDdGNGlNN3ppOUtHemRCa3VNdXNU?=
 =?utf-8?B?ZXdDYzI5bFUrOHR0Sy91T1RLR0tqWGxCWG1sT2pCZlBYMjBqOGNFcG9Xcld0?=
 =?utf-8?B?aGtCaFgxNkx3dGZWbWVITVltclU1bHMzY21ZSGhjMnJpNmZNL1Q2YjhIWlo2?=
 =?utf-8?B?L3Z4aExiaE5zdnRCc1FVWm5kZHFPL3QwMG1pblpLVWhrbmRpN2lsWHhjc3BM?=
 =?utf-8?B?S0swT21XSFVoRWluNTh5b3VvVVhoeTBwa2hpa1ZIdVRyOXpoaWlTSk5JV2ti?=
 =?utf-8?B?MktjUjVoNGk0QXBpNklBSFlPR3NrM3FtdDRjNVhCblhCbG9JdnJjS0lMd0p4?=
 =?utf-8?B?dXY0dkduTTYvSWt4bjJ3cEdZSkdHUkZtU2duMmQ4NDRtKzFCd2EwZGQvU1BQ?=
 =?utf-8?B?WTFkT1A0bG05TmpPWHhhc0ZaSzJ4dGlHV0RHd1FyVlo4TWZIZlg2a0h1NHZk?=
 =?utf-8?B?bFV4SXNGQTlOaUVYeC8yMFM5c09qSGRGdkVZQ2RIVG1ySzV0RHdqSXJKNnVa?=
 =?utf-8?B?NWVxQzUzcGRkNzcrQ1VXcWZZN0UxQ0xZVGNnWWpwbjdzYnlPYmtoNVVhdlpX?=
 =?utf-8?B?aUNyWW9OdjB2MEEwRCttOUtWNTk3bHk0RkpjU2VCSExyTDdYWGcwYWtHOHBo?=
 =?utf-8?B?Z3NJLzBmbXhGUTg1eWdCdGVJMlM4RUFhWlp1R3crUzMvN1lJQVBXYml4dWhK?=
 =?utf-8?B?N0p0aFFqT0ptRGc1OERwd3o3a1dvdTRZM2dKWE1HS2ZqaFdUZkM3Y3ZOUStj?=
 =?utf-8?B?QlEzbUpZQlBTa2dDKzNVQUJGb1hCSy9aSU53L2FnMnlSNjBDUTNlK1ZtRmVC?=
 =?utf-8?B?ZE1KSkQzYmJPbXkwK1hubWNnbFg5YnNhTWJMcmVhTUhmdm5GN0c4UHNISlha?=
 =?utf-8?B?Tk1ReXNwa25YZ1VXK2tlTTdCdGk0WmVxTWdrRTBIZlRiajFSVEtWVEVpaitO?=
 =?utf-8?B?bDlkalhjYmpzVklXSTFac3BOWW9hRERxYU1OQXRRNGlhWjVYcEdIV0p6RDla?=
 =?utf-8?B?cXZaZ1g1TDcvM2RuYnNpQTlKSm4veW1ERXYva3I3UW1WczE4UkdzT3RMbXp3?=
 =?utf-8?B?RWthS3pQbC9QK2tSNGpPQVROUXpTVEVJNzN3TGljN2ErMWxWeS9QajdnS3di?=
 =?utf-8?B?NC9SOVlrL0tGR1Z1MFM4Q0VDOU85THdzSFRyWFpjMFlsaTFHbTZIYmNnUmM1?=
 =?utf-8?B?c2t5cTZkS09YV2prZCsrSlc3Ly9TNHdFVUFJcitmV1Z1NzVDd2F5Y1hQQXZj?=
 =?utf-8?B?N2VsN0F1RTFqTStzUURSM00vSU1xVFVUTVF0aXp2aURITnpMVDhqWVhDMWpW?=
 =?utf-8?B?THkyc0J4TStTUzByWmI4K0NTSVJnODlzUGlZU0h6cnhCdGJXTkUwcUlpeHpV?=
 =?utf-8?B?a2tLc3kyK0Q3eG84OWxkZUxrVGIvQmlnN014MkpqdWVSYXZhK2p4RzBNWEdB?=
 =?utf-8?B?VGF4RFhwQUs1YnZPbkR5cUxqMFVWUDI2c0RxVnRqL0FKaUFBSTBJdC9XKzJN?=
 =?utf-8?B?dWVKaHpSenp5RTFJSFVDcGl6amlQd1prakVxOUdaem5GQ0V0cXRnNGYxVFQz?=
 =?utf-8?B?MTY5S2tJVWRDTndlV20zNkE4c2w1S3V1bWN0SmxYSWtWNzIwT3hHTnUwWjNB?=
 =?utf-8?B?WGpLbDlhK2JQNWxpMGE4SFlyclJHd1NJbHIyem81aVp3QmJRVHJicXd3MG5r?=
 =?utf-8?B?RlR3cnladHBmUDFialBHdXNoSVRCYzM0cjM0MkN2WTNpb3MyUld2K2I2V0NK?=
 =?utf-8?B?a2NCMHpBS1A4R1RpeE50UVFvNEt4eTRSQ2xwbEVSbmo5S2l2SUZNR0hkSlhy?=
 =?utf-8?B?cVNMZW9QZnBMY0xvQ2t5d1M1b1dKOGRWNGR1eUlUYzNqQnRmRzdnQUgwU1Jn?=
 =?utf-8?B?R3NPTndSQ000Qmh2WU5pckkrMlRIL0NNMlZHWTROSUpVWFcyTEExdz09?=
X-Exchange-RoutingPolicyChecked: JofdIifrpZj4ni3cxMaTBeR8fUf+zfW5kj7Yln831YbF7QzmxtRz7XVFo0JN2NY0sgMyqk9pKUl84sB6k469OikifTwRA0UfIg+ftFQbH5qqRbM3CIJEtvKcW7G7R8RA1DiVK5hEjXfsbu1K9hQj7pikc2JCX3nkqFq6WTb2f+it+o1IiVMC5PQ8kFZCU9/zYtRoHG9H1hYaGHM9D+qjttD0WP79oWGYjQ4u031mQqlLmlfNuFaAWmpAaV0XH/cYrO3YdFc8pfEEc2aTnkf62J2cN9q6n9/SY7OsYLYEmW8RO1CRS+Dbg+MO8YBecXN9CEt4ZSxjGJhlecJEkd+L9w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1261293d-32ff-447f-2747-08df51186204
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:35:27.8617 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ivUPvOW3wrPFQwzgVLVl9lgouQ+VBcbu6+siEg0zcyeTQTwgsB8Ll3erDUACfFCK+y/rHjUO/uRs/tKmBDiBgg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB8827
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


On 03-12-2026 13:13, Nilawar, Badal wrote:
>
>
> On 03-12-2026 11:12, Karthik Poosa wrote:
>> Refresh cached stock fan tables and maximum RPM for registered fans after
>> fan-control firmware loads. Keep the previous stock table if a complete
>> table cannot be read, and keep the previous maximum RPM if its read fails.
>> Re-program user tables for fans in manual or full-speed mode.
>>
>> Serialize refresh with hwmon registration and teardown. Protect cached
>> fan data reads against concurrent late-binding updates. Unregister hwmon
>> outside registration_lock to avoid deadlocking sysfs callbacks with
>> late-binding work. Use drmm for hwmon state shared with the late-binding
>> worker so it remains valid until DRM device release.
>>
>> Signed-off-by: Karthik Poosa<karthik.poosa@intel.com>
>> Reviewed-by: Rodrigo Vivi<rodrigo.vivi@intel.com>
>> ---
>>
>> v2:
>>   - Compare lbfw->id with XE_LB_FW_FAN_CONTROL. (Soham)
>>   - Use xe already in scope. (Soham)
>>   - Spell out "late binding" in warnings. (Soham)
>>   - Start fans enabled after late binding in automatic mode.
>>
>> v3:
>>   - Serialize the refresh with hwmon registration and teardown. Flush
>>     late binding work before releasing hwmon state, and protect
>>     fanN_max reads against concurrent max_rps updates.
>>
>> v4:
>>   - Keep the previous stock table if the refresh does not read a
>>     complete one.
>>   - Re-program user tables of fans in manual or full-speed mode after
>>     late binding.
>>   - Unregister the hwmon device outside registration_lock, so sysfs
>>     callbacks resuming the device cannot deadlock with late binding work.
>>   - Keep the previous max RPM if the refresh read fails.
>>
>> v5:
>>   - Fix xe_hwmon_fan_late_binding_update() kernel-doc; it does not read
>>     the number of fans. (sashiko)
>>   - Drop a v2 note that does not belong to this patch. (sashiko)
>>   - Use "late binding" consistently and rename
>>     xe_hwmon_fan_update_post_lb() to xe_hwmon_fan_late_binding_update().
>>     (Soham)
>>   - Use guards for hwmon_lock. (Soham)
>>
>> v6:
>>   - Move late-binding status polling and fan-data refresh into hwmon-owned
>>     delayed work.
>>   - Poll V1_FAN_PROVISIONED after hwmon registration and resume; avoid
>>     waking a runtime-suspended GPU and cancel the work during unregister.
>>   - Remove the direct dependency from xe_late_bind_fw.c to xe_hwmon.c.
>>   - Read maximum RPM into a temporary value and publish it only after
>>     success, preserving the previous cache on mailbox read failure.
>>   - Allocate shared hwmon state and locks with drmm so they remain valid
>>     until DRM device release.
>>   - Protect fan cache visibility checks with hwmon_lock.
>>
>> v7:
>>   - Address review comments form sashiko.
>>   - Gate fan provisioning polling on the fan late-binding capability.
>>   - Cancel polling synchronously before suspend/FLR state snapshots.
>>   - Restart polling before the D3hot resume early return.
>>   - Delay the first resume check and retry inactive runtime-PM acquisitions
>>     within the existing retry limit; release only acquired PM references.
>>   - Replace deprecated system_wq with system_dfl_wq.
>>   - Remove the stale acquire/release pairing comment and use WRITE_ONCE()
>>     to publish xe->hwmon.
>>   - Add few debug logs in fan late binding flow.
>>
>> v8:
>>   - Avoid fan late-binding refreshes on D3hot resume. (Rodrigo)
>>     Add fan_late_bind_refresh_pending flag for this.
>>
>>   drivers/gpu/drm/xe/xe_device.c |   3 +
>>   drivers/gpu/drm/xe/xe_hwmon.c  | 202 +++++++++++++++++++++++++++++++--
>>   drivers/gpu/drm/xe/xe_hwmon.h  |   2 +
>>   drivers/gpu/drm/xe/xe_pm.c     |   1 +
>>   4 files changed, 200 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
>> index d11e01ce50ca..5decebc0361a 100644
>> --- a/drivers/gpu/drm/xe/xe_device.c
>> +++ b/drivers/gpu/drm/xe/xe_device.c
>> @@ -1152,6 +1152,8 @@ void xe_device_shutdown(struct xe_device *xe)
>>   
>>   	drm_dbg(&xe->drm, "Shutting down device\n");
>>   
>> +	xe_hwmon_unregister(xe);
>> +
>>   	xe_display_shutdown(xe);
>>   
>>   	xe_irq_suspend(xe);
>> @@ -1465,6 +1467,7 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
>>   err_display:
>>   	xe_display_pm_resume(xe);
>>   	xe_pxp_pm_resume(xe->pxp);
>> +	xe_hwmon_suspend_abort(xe);
>>   	return err;
>>   }
>>   
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 236df4c039c7..d366a359c830 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
>> @@ -9,6 +9,7 @@
>>   #include <linux/overflow.h>
>>   #include <linux/types.h>
>>   #include <linux/units.h>
>> +#include <linux/workqueue.h>
>>   
>>   #include <drm/drm_managed.h>
>>   #include "regs/xe_gt_regs.h"
>> @@ -16,6 +17,7 @@
>>   #include "regs/xe_pcode_regs.h"
>>   #include "xe_device.h"
>>   #include "xe_hwmon.h"
>> +#include "xe_late_bind_fw_types.h"
>>   #include "xe_log.h"
>>   #include "xe_mmio.h"
>>   #include "xe_pcode.h"
>> @@ -190,6 +192,9 @@ enum fan_table_type {
>>   /* Maximum number of fan control points supported by each fan. */
>>   #define MAX_FAN_CONTROL_POINTS	10
>>   
>> +#define XE_FAN_LATE_BIND_POLL_INTERVAL	msecs_to_jiffies(1000)
>> +#define XE_FAN_LATE_BIND_POLL_RETRIES	30
>> +
>>   /* Minimum number of points required for a user fan table. */
>>   #define MIN_FAN_CONTROL_POINTS	2
>>   
>> @@ -276,6 +281,8 @@ struct xe_hwmon {
>>   	struct device *hwmon_dev;
>>   	/** @xe: Xe device */
>>   	struct xe_device *xe;
>> +	/** @registration_lock: serialize registration with late binding updates */
>> +	struct mutex registration_lock;
>>   	/** @hwmon_lock: lock for rw attributes*/
>>   	struct mutex hwmon_lock;
>>   	/** @scl_shift_power: pkg power unit */
>> @@ -300,6 +307,12 @@ struct xe_hwmon {
>>   	struct xe_hwmon_thermal_info temp;
>>   	/** @tjmax_fan_control_state: saved TjMax fan-control state */
>>   	enum xe_tjmax_fan_control_state tjmax_fan_control_state;
>> +	/** @fan_late_bind_work: polls for fan firmware provisioning */
>> +	struct delayed_work fan_late_bind_work;
>> +	/** @fan_late_bind_poll_count: polls since the fan firmware check was queued */
>> +	u8 fan_late_bind_poll_count;
>> +	/** @fan_late_bind_refresh_pending: fan firmware may have been reloaded */
>> +	bool fan_late_bind_refresh_pending;
>>   	/** @curve_sda: fan curve sensor attributes */
>>   	struct sensor_device_attribute curve_sda[XE_CURVE_ATTRS];
>>   	/** @curve_names: names of the fan curve sensor attributes */
>> @@ -1710,6 +1723,8 @@ static umode_t xe_hwmon_curve_attributes_visible(struct kobject *kobj,
>>   	struct xe_hwmon *hwmon = dev_get_drvdata(dev);
>>   	u32 fan = index / XE_CURVE_ATTRS_PER_FAN;
>>   
>> +	guard(mutex)(&hwmon->hwmon_lock);
>> +
>>   	/* Manual mode, and thus curve writes, need a stock table, as for pwmN_enable. */
>>   	if (!hwmon->xe->info.has_fan_control || !IS_FAN_ENABLED(hwmon, fan) ||
>>   	    hwmon->fi[fan].fan_table[STOCK_FAN_TABLE].point_count < MIN_FAN_CONTROL_POINTS)
>> @@ -2379,7 +2394,10 @@ xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>>   	case hwmon_fan_input:
>>   		return IS_FAN_ENABLED(hwmon, channel) ? 0444 : 0;
>>   	case hwmon_fan_max:
>> +	{
>> +		guard(mutex)(&hwmon->hwmon_lock);
>>   		return IS_FAN_ENABLED(hwmon, channel) && hwmon->fi[channel].max_rps ? 0444 : 0;
>> +	}
>>   	default:
>>   		return 0;
>>   	}
>> @@ -2388,6 +2406,8 @@ xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>>   static umode_t
>>   xe_hwmon_pwm_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>>   {
>> +	guard(mutex)(&hwmon->hwmon_lock);
>> +
>>   	/* Manual control starts from the stock table, so it needs a usable curve. */
>>   	if (!hwmon->xe->info.has_fan_control || !IS_FAN_ENABLED(hwmon, channel) ||
>>   	    hwmon->fi[channel].fan_table[STOCK_FAN_TABLE].point_count < MIN_FAN_CONTROL_POINTS)
>> @@ -2448,7 +2468,9 @@ xe_hwmon_fan_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>>   	case hwmon_fan_input:
>>   		return xe_hwmon_fan_input_read(hwmon, channel, val);
>>   	case hwmon_fan_max:
>> -		*val = mul_u32_u32(hwmon->fi[channel].max_rps, 60);
>> +		scoped_guard(mutex, &hwmon->hwmon_lock) {
>> +			*val = mul_u32_u32(hwmon->fi[channel].max_rps, 60);
>> +		}
>>   		return 0;
>>   	default:
>>   		return -EOPNOTSUPP;
>> @@ -2890,6 +2912,8 @@ xe_hwmon_get_preregistration_info(struct xe_hwmon *hwmon)
>>   	return xe_hwmon_init_temp_info(hwmon);
>>   }
>>   
>> +static void xe_hwmon_fan_late_bind_work(struct work_struct *work);
>> +
>>   int xe_hwmon_register(struct xe_device *xe)
>>   {
>>   	struct device *dev = xe->drm.dev;
>> @@ -2905,23 +2929,32 @@ int xe_hwmon_register(struct xe_device *xe)
>>   	if (IS_SRIOV_VF(xe))
>>   		return 0;
>>   
>> -	hwmon = devm_kzalloc_obj(dev, *hwmon);
>> +	/* drmm keeps this state alive until late binding work is gone at device release. */
>> +	hwmon = drmm_kzalloc(&xe->drm, sizeof(*hwmon), GFP_KERNEL);
>>   	if (!hwmon)
>>   		return -ENOMEM;
>>   
>> +	INIT_DELAYED_WORK(&hwmon->fan_late_bind_work, xe_hwmon_fan_late_bind_work);
>> +
>>   	hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
>>   
>>   	/* Zero is XE_FAN_PWM_FULL_SPEED; stay unset until the stock table is read. */
>>   	for (fan = 0; fan < FAN_MAX; fan++)
>>   		hwmon->fi[fan].pwm_enable_mode = XE_FAN_PWM_UNINITIALIZED;
>>   
>> -	ret = devm_mutex_init(dev, &hwmon->hwmon_lock);
>> +	ret = drmm_mutex_init(&xe->drm, &hwmon->hwmon_lock);
>>   	if (ret)
>>   		return ret;
>>   
>> +	ret = drmm_mutex_init(&xe->drm, &hwmon->registration_lock);
>> +	if (ret)
>> +		return ret;
>> +
>> +	guard(mutex)(&hwmon->registration_lock);
>> +
>>   	/* There's only one instance of hwmon per device */
>>   	hwmon->xe = xe;
>> -	xe->hwmon = hwmon;
>> +	WRITE_ONCE(xe->hwmon, hwmon);
>>   
>>   	ret = xe_hwmon_get_preregistration_info(hwmon);
>>   	if (ret)
>> @@ -2944,11 +2977,17 @@ int xe_hwmon_register(struct xe_device *xe)
>>   		xe_log_err(xe, HWMON, ret, "Failed to register xe hwmon\n");
>>   		goto err_null_hwmon;
>>   	}
>> +	if (xe->info.has_fan_control &&
>> +	    (xe->info.late_bind_mask & BIT(XE_LB_FW_FAN_CONTROL))) {
>> +		hwmon->fan_late_bind_poll_count = 0;
>> +		xe_dbg(xe, "queue fan firmware provisioning check\n");
>> +		mod_delayed_work(system_dfl_wq, &hwmon->fan_late_bind_work, 0);
>> +	}
>>   
>>   	return 0;
>>   
>>   err_null_hwmon:
>> -	xe->hwmon = NULL;
>> +	WRITE_ONCE(xe->hwmon, NULL);
>>   	return ret;
>>   }
>>   
>> @@ -2961,11 +3000,27 @@ int xe_hwmon_register(struct xe_device *xe)
>>    */
>>   void xe_hwmon_unregister(struct xe_device *xe)
>>   {
>> -	if (!xe->hwmon)
>> +	struct xe_hwmon *hwmon;
>> +
>> +	hwmon = READ_ONCE(xe->hwmon);
>> +	if (!hwmon)
>> +		return;
>> +
>> +	/* An in-flight late binding update finishes before xe->hwmon is cleared. */
>> +	mutex_lock(&hwmon->registration_lock);
>> +	if (READ_ONCE(xe->hwmon) != hwmon) {
>> +		mutex_unlock(&hwmon->registration_lock);
>>   		return;
>> +	}
>> +	WRITE_ONCE(xe->hwmon, NULL);
>> +	mutex_unlock(&hwmon->registration_lock);
>> +	cancel_delayed_work_sync(&hwmon->fan_late_bind_work);
>>   
>> -	hwmon_device_unregister(xe->hwmon->hwmon_dev);
>> -	xe->hwmon = NULL;
>> +	/*
>> +	 * Sysfs callbacks may wait on hwmon_lock held by a late-bind update
>> +	 * that needs registration_lock.
>> +	 */
>> +	hwmon_device_unregister(hwmon->hwmon_dev);
>>   }
>>   
>>   /**
>> @@ -2983,6 +3038,12 @@ void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
>>   	if (!hwmon || !xe->info.has_fan_control)
>>   		return;
>>   
>> +	cancel_delayed_work_sync(&hwmon->fan_late_bind_work);
>> +
>> +	scoped_guard(mutex, &hwmon->registration_lock) {
>> +		hwmon->fan_late_bind_refresh_pending = !runtime || xe->d3cold.allowed;
>> +	}
>> +
>>   	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
>>   	if (runtime && !xe->d3cold.allowed) {
>>   		xe_dbg(xe, "d3cold not allowed, skipping fan state snapshot\n");
>> @@ -3033,6 +3094,36 @@ void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
>>   	}
>>   }
>>   
>> +static void xe_hwmon_fan_late_bind_restart(struct xe_hwmon *hwmon)
>> +{
>> +	struct xe_device *xe = hwmon->xe;
>> +
>> +	mutex_lock(&hwmon->registration_lock);
>> +	if (READ_ONCE(xe->hwmon) == hwmon &&
>> +	    hwmon->fan_late_bind_refresh_pending &&
>> +	    (xe->info.late_bind_mask & BIT(XE_LB_FW_FAN_CONTROL))) {
>> +		hwmon->fan_late_bind_poll_count = 0;
>> +		xe_dbg(xe, "restart fan firmware provisioning checks\n");
>> +		mod_delayed_work(system_dfl_wq, &hwmon->fan_late_bind_work,
>> +				 XE_FAN_LATE_BIND_POLL_INTERVAL);
>> +	}
>> +	mutex_unlock(&hwmon->registration_lock);
>> +}
>> +
>> +/**
>> + * xe_hwmon_suspend_abort - Restart fan provisioning checks after failed suspend
>> + * @xe: xe device instance
>> + */
>> +void xe_hwmon_suspend_abort(struct xe_device *xe)
>> +{
>> +	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
>> +
>> +	if (!hwmon || !xe->info.has_fan_control)
>> +		return;
>> +
>> +	xe_hwmon_fan_late_bind_restart(hwmon);
>> +}
>> +
>>   /**
>>    * xe_hwmon_resume - Restore hwmon state after resume
>>    * @xe: xe device instance
>> @@ -3048,6 +3139,8 @@ void xe_hwmon_resume(struct xe_device *xe, bool runtime)
>>   	if (!hwmon || !xe->info.has_fan_control)
>>   		return;
>>   
>> +	xe_hwmon_fan_late_bind_restart(hwmon);
>> +
>>   	if (runtime && !xe->d3cold.allowed) {
>>   		xe_dbg(xe, "d3cold not allowed, skipping fan state restore\n");
>>   		return;
>> @@ -3094,4 +3187,97 @@ void xe_hwmon_resume(struct xe_device *xe, bool runtime)
>>   	}
>>   }
>>   
>> +static void xe_hwmon_refresh_fan_data(struct xe_hwmon *hwmon)
>> +{
>> +	struct xe_device *xe = hwmon->xe;
>> +	int fan;
>> +
>> +	guard(mutex)(&hwmon->registration_lock);
>> +	if (READ_ONCE(xe->hwmon) != hwmon)
>> +		return;
>> +
>> +	guard(mutex)(&hwmon->hwmon_lock);
>> +
>> +	if (xe_hwmon_read_fan_control_info(hwmon))
>> +		xe_warn(hwmon->xe, "failed to read stock fan tables after late binding\n");
>> +
>> +	for (fan = 0; fan < FAN_MAX; fan++) {
>> +		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
>> +		int ret;
>> +
>> +		if (!IS_FAN_ENABLED(hwmon, fan) ||
>> +		    (fi->pwm_enable_mode != XE_FAN_PWM_MANUAL_USER_TABLE &&
>> +		     fi->pwm_enable_mode != XE_FAN_PWM_FULL_SPEED))
>> +			continue;
>> +
>> +		ret = xe_hwmon_activate_user_fan_table(hwmon, fan,
>> +						       fi->pwm_enable_mode == XE_FAN_PWM_FULL_SPEED,
>> +						       USER_FAN_TABLE);
>> +		if (ret)
>> +			xe_warn(hwmon->xe,
>> +				"failed to restore fan %d user table after late binding, ret=%d\n",
>> +				fan, ret);
>> +	}
>> +}
>> +
>> +static void xe_hwmon_fan_late_bind_work(struct work_struct *work)
>
> This function name is miss leading, it sounds like its doing late 
> binding of fan, rather it is refreshing fan data based on Late binding 
> status.
>
> Please rename it properly. May be refresh_fan_data_post_lb() or just 
> refresh_fan_data().
>
xe_hwmon_refresh_fan_data() is already there, so this can be 
fan_post_lb_worker()

> Similarly for xe_hwmon_fan_late_bind_restart, 
> restart_fan_refresh_post_lb() or just restart_fan_refresh().
>
xe_hwmon_fan_late_bind_restart -> restart_fan_refresh()


also we can change below names also.

fan_late_bind_work → fan_post_lb_work
fan_late_bind_poll_count → fan_worker_poll_count
fan_late_bind_refresh_pending → fan_refresh_pending


function name changes:

xe_hwmon_fan_late_bind_work() → fan_post_lb_worker()
xe_hwmon_fan_late_bind_restart() → restart_fan_refresh()

> Patch looks good otherwise.
>
> Acked-by: Badal Nilawar <Badal.Nilawar@intel.com>
>
> Thanks,
> Badal
>
>> +{
>> +	struct xe_hwmon *hwmon = container_of(to_delayed_work(work),
>> +						      struct xe_hwmon, fan_late_bind_work);
>> +	struct xe_device *xe = hwmon->xe;
>> +	const char *retry_reason;
>> +	u32 status = 0;
>> +	bool active;
>> +	int ret = 0;
>> +
>> +	active = xe_pm_runtime_get_if_active(xe);
>> +	if (!active) {
>> +		retry_reason = "device is not runtime active";
>> +		goto retry;
>> +	}
>> +
>> +	ret = xe_pcode_read(xe_device_get_root_tile(xe),
>> +			    PCODE_MBOX(PCODE_LATE_BINDING, GET_CAPABILITY_STATUS, 0),
>> +			    &status, NULL);
>> +	if (ret) {
>> +		retry_reason = "failed to read fan firmware provisioning status";
>> +		goto retry;
>> +	}
>> +
>> +	if (!(status & V1_FAN_SUPPORTED)) {
>> +		xe_dbg(xe, "fan firmware does not support fan control (status=%#x)\n", status);
>> +		mutex_lock(&hwmon->registration_lock);
>> +		hwmon->fan_late_bind_refresh_pending = false;
>> +		mutex_unlock(&hwmon->registration_lock);
>> +		goto out;
>> +	}
>> +
>> +	if (status & V1_FAN_PROVISIONED) {
>> +		xe_dbg(xe, "fan firmware provisioned (status=%#x); refreshing fan data\n", status);
>> +		mutex_lock(&hwmon->registration_lock);
>> +		hwmon->fan_late_bind_refresh_pending = false;
>> +		mutex_unlock(&hwmon->registration_lock);
>> +		xe_hwmon_refresh_fan_data(hwmon);
>> +		goto out;
>> +	}
>> +
>> +	retry_reason = "fan firmware not provisioned yet";
>> +retry:
>> +	mutex_lock(&hwmon->registration_lock);
>> +	if (READ_ONCE(xe->hwmon) == hwmon &&
>> +	    ++hwmon->fan_late_bind_poll_count < XE_FAN_LATE_BIND_POLL_RETRIES) {
>> +		xe_dbg(xe, "retry fan firmware provisioning check: %s (ret=%d, status=%#x, poll %u/%u)\n",
>> +		       retry_reason, ret, status, hwmon->fan_late_bind_poll_count,
>> +		       XE_FAN_LATE_BIND_POLL_RETRIES);
>> +		mod_delayed_work(system_dfl_wq, &hwmon->fan_late_bind_work,
>> +				 XE_FAN_LATE_BIND_POLL_INTERVAL);
>> +	} else if (READ_ONCE(xe->hwmon) == hwmon) {
>> +		xe_dbg(xe, "timed out waiting for fan firmware provisioning\n");
>> +	}
>> +	mutex_unlock(&hwmon->registration_lock);
>> +out:
>> +	if (active)
>> +		xe_pm_runtime_put(xe);
>> +}
>> +
>>   MODULE_IMPORT_NS("INTEL_PMT_TELEMETRY");
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
>> index 50874b6b6527..4eba2bbcc469 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.h
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.h
>> @@ -14,11 +14,13 @@ struct xe_device;
>>   int xe_hwmon_register(struct xe_device *xe);
>>   void xe_hwmon_unregister(struct xe_device *xe);
>>   void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
>> +void xe_hwmon_suspend_abort(struct xe_device *xe);
>>   void xe_hwmon_resume(struct xe_device *xe, bool runtime);
>>   #else
>>   static inline int xe_hwmon_register(struct xe_device *xe) { return 0; };
>>   static inline void xe_hwmon_unregister(struct xe_device *xe) { }
>>   static inline void xe_hwmon_suspend(struct xe_device *xe, bool runtime) {}
>> +static inline void xe_hwmon_suspend_abort(struct xe_device *xe) {}
>>   static inline void xe_hwmon_resume(struct xe_device *xe, bool runtime) {}
>>   #endif
>>   
>> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
>> index 4d4b398cbeda..65728995cb81 100644
>> --- a/drivers/gpu/drm/xe/xe_pm.c
>> +++ b/drivers/gpu/drm/xe/xe_pm.c
>> @@ -608,6 +608,7 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
>>   	xe_pm_update_pme_enabled(xe, false);
>>   	xe_display_pm_runtime_resume(xe);
>>   	xe_pxp_pm_resume(xe->pxp);
>> +	xe_hwmon_suspend_abort(xe);
>>   out:
>>   	xe_rpm_lockmap_release(xe);
>>   	xe_pm_write_callback_task(xe, NULL);
