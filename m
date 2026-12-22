Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5A6606A33B
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 06:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y52RP4Sq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B87610E12F;
	Tue, 22 Dec 2026 06:35:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 454E810E30A
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 06:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797921329; x=1829457329;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=VFfTrDrqjeaj5+1smIJkEPb3XXW769VsyNrbK2akDg0=;
 b=Y52RP4Sq7+lfJeHY7RIxdgb0Nz4G39oWnx1bPHH8BnCFZ4Rxa4yxmiXr
 sswce9qPw/Pnlv2ve+JkAOyTOvjTqvsWjGajWCL4bGhFAoV6Yqoc7A23M
 HVT+wlbAtHE5zTrFDfFjCiITbF7+vh8IvLbhKkNfR1qzxkGDsRw29vcoX
 3TV3wsRBr4dehuwo7T8AwarKlp9KSU56fFgNkQ1u6wU4MbCRtGa6DL14h
 8rnGHa3jBf0twuzmyV1D3muMt0y9/rzDurEKrn+WofUDCJiK2rYqcnvHy
 /U6t+ZhLMqAeJs58XMIPhSxoCjE/V47nv7znpksFrlTPjcaow4OcLYRuZ A==;
X-CSE-ConnectionGUID: DQFtLq7xSsKR6GSbT3F3lQ==
X-CSE-MsgGUID: DZWXpLO8QbuORFZBtk3b1w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6907464"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6907464"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:35:29 -0800
X-CSE-ConnectionGUID: 6iLXoN9sTzyPlScNtd5Bzg==
X-CSE-MsgGUID: zz8xRaH2RWmbKeSEZw9jFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18680037"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:35:28 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:35:27 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:35:27 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.63) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:35:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lsx7Fr8i8wIBWQdSGiBv8qDHqfTimJPq4Wp9Jzj7v6azB7FSGJpBHppYWaV9IAKy8YuogfKLMuyNbE2X5dKu2QQZvUHWPpI4wZLV04HP3l5/VfC3wc58SeEIoHCJeFCtjOyk3VEPH1lfZEexSaMR/Q0GwNoxjIi/hdXwIF8ZEBw0q4+C6gYWqcNLmYO2H0JmKbMlT6VRJEZfjHVhOxDW8WJUxAJm1X9N68ZD1PQE+9Dz7Syts9i03orjrxpeUHOZ06eoY3sUskh5D1Y9K1OjfBXQXtBtc+rqH23yueqCVZj2aVBtsomQaodJLlTnYUcy31zT+KUWl1cD8gUJBNbCRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VFfTrDrqjeaj5+1smIJkEPb3XXW769VsyNrbK2akDg0=;
 b=HcgAVqgsoP7Qg2+7g4CD1q+efDu07DHz8iSvZrnJ8rM9VyqwyTRAXO29zyiJz8NdQcvAtHUQlSVm88QwuY8JEBPEb1jpDulDdhSoz/cjbn7U4Wvdr7ZJpLboJhl+4qmCGSVvZhQNMZnRKsRX3xuvodxqbp8oTFF28GUY3f3m3DFGHIdCdjPIHbDhr592zh+UmKDKCEHFJzTSfsx5KNNOOcdH+E2lq4yuKs97YahNJYrFutGq1xJkt8MdAZ/qELlY67hNVSRPnui7WEOYFpLOlFRhAU/GWcCfmdtCmktFtviqvpPRqCnwb3ORE2mc55zJVAmppdp/vnqkkjjUhN4WrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 SJ1PR11MB6153.namprd11.prod.outlook.com (2603:10b6:a03:488::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 22 Dec
 2026 06:35:24 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:35:24 +0000
Message-ID: <7880156c-ed5d-4077-bd36-57359a6bf5b3@intel.com>
Date: Tue, 22 Dec 2026 12:05:16 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/xe/vram: Use drm_info for VRAM information
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <aravind.iddamsetty@linux.intel.com>
References: <20261222005110.2630921-2-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261222005110.2630921-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0187.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b6::9) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|SJ1PR11MB6153:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e77f716-8e25-4af2-f15a-08df5ff5c24f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|10067099003|6133799003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261022113327099003|261009223027099003|261102123227099003|56012099006|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: R5AkhXXgpVIChLN4FGD4QJB/rU6xstStVRidn67tNwjckePY/O5DqCYJwOzds3Q7u0+w1ayWa/4fE0FsFvDyzvNXr7RfJ5qhgkMv7bs2AyOJesaJ6hPd70DIbDmn1U/giy7Ynaj1nUb0+MZAOuJBW7DHqcTZMUDUHmMVVCbB516bXu0QSV/EI8Oke9HIwwnrthZfjex5fvv8gzxhDNh6NUEthIr10/2JeICWz5GYXAyYhCwj1N38FHgSili0P83MJrPitkP2AhXsbpUpP+LzcWKOEbG2NBXae2tL1qv6REnZ5QSrTN/LkFcvegfOl5Ww/HE7cD1pKzJ1zKS6tUdn30dCRUCFBV1BJBvNjkIe4zdvl2OyGa8CkacOel3dZehjfAENa76XJYsmt9lSA0eI8dFvruy6MIrL7MW7XFIIKV6eH67OXZHNWyTn76QkPgrOyPyMfyWr25+TE2KIqEWiceFIXZkl40Dja/soRnDEsZPdSKfC8nEtsrVlFNpPAJM5IHF1ixNTfLwBqh+B4HgtPJ7xpjuUOMt/blxzwu+5d7vpJpuGbRqtVBoOyycMO+iSzi2KLS5nnJpZhYQOuTo5FDqnonnt1tglqh/0F9w47VWD4iJh+7/3hRWrJPskwxAgdtVuBAc6wprKDE6K7R5GS9uuC/FzW8/kWF/olF+63Sc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10067099003)(6133799003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022113327099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QnFxNWxBRkdZaUxlQXhqVGxZcjBVcTdHTW5zeE55V1RDL3pQMWVHRTh1REFh?=
 =?utf-8?B?R1VGNGtWcTk4QkhneXpNWldMYStxandjTGFEMmVVZFBNdlJPa0hQaWNWd3Nw?=
 =?utf-8?B?YmxwcVVSb1RseXppaWlnUWUvanlOMzBxQmdZSndjU1V4dlhyTXhIQ0l2NzB0?=
 =?utf-8?B?SDJoaHA5cTZlZVp5dmFBckhqQmNTc2xsRzNxd3NZYi9kN2dNNkMyeFpjWUVT?=
 =?utf-8?B?aGZicXdETUo3cjAyWXZWM0NaOHJHYlQwODNYempUdEtXRGR6WlgxR3QreFdk?=
 =?utf-8?B?SHUxK2ZNV0dzRDFqZEM4Vi9JbnA4SUVOQ3JjUEpYNEI0QUlnSUw3L0p4bVgr?=
 =?utf-8?B?cHZSaVZxOG8xcTIyeGE5THVWNmxabDJMYll2dk5XckdzaGN5L0FFSXJzbGNV?=
 =?utf-8?B?V0hzdC9iV1JHUUVabXlhV1Q2c3QvVklWaXpQamIrZ3k2TDBXZWRCd01lYU5y?=
 =?utf-8?B?Tk1wZ2hET1UrRGVQbDlVTTNDd0c1Yy9WcWllQS9RUDRudURNQnM4SXJDK1pt?=
 =?utf-8?B?ZTNsMStwUjUrNGI0UDBZT1RGa1lWYmFmVW1BWUFEdkRkMDZxczJKSFVNTFRL?=
 =?utf-8?B?ejdIK042YllUOHRNTFV5NlB5aVROUURJcTFiaHFNN05NRVg4S3V4MlNmSjE0?=
 =?utf-8?B?RnJZTzhTemNsWlRRQzIxSlJjdTk3QXhBUTVEMWdVTUZYaFVONjE5cTIvM2dW?=
 =?utf-8?B?WXlxcDFuTXNOUStVeWFHb1hwT3BZN1Y2Zitodm1YVDJLa0dwZEZDMEdPd096?=
 =?utf-8?B?QitzZmJObGE5anlQNXlQUy9nUGZVVUc1TWk4TVlSSEw4Vk04c2Z6cHlBT0Iy?=
 =?utf-8?B?c2syUUhmenlBU25SZko1WEcwMk9XbEsyQmk4Y0kvbWo5V080R2h3Uld3Z1o2?=
 =?utf-8?B?c293ZHhvem80a3dMWWlEN1dZZG8yeExzaWk2UG9jYW9zdklsOFNhRGhReC9V?=
 =?utf-8?B?Z3dVMGNYZlloQTU4K0lkaStEczhyc1ZiOGZnS2RhMmN0cmVwUFhiOEZkeS9L?=
 =?utf-8?B?SUdybnFoMGE3a1hTbjJHaFJpTjF0b2dEVlAxQXFJNUFrajRiS3MxTmdJVWxR?=
 =?utf-8?B?Q3M3ZkFzaHNVb0p4TldENGZwbktjeG1yK2lLUi9ocThzT3Z3dEtTbFQrWFF1?=
 =?utf-8?B?RmZnN3g2QkFKOFVuUktwRjZpc1haeGJzbTI5RnJqNEk0WmU1Y1E0Y0MwRXRP?=
 =?utf-8?B?bDlWcU50UmJjcGJMU0ZUVGs3MlhMM3k1UkM3eS9POUloejd5bWhoQjF0NnJ3?=
 =?utf-8?B?ZnFrS1l1bUE0VnljeUQ1Mlg5RkkrMSsrbHZpaS92bXNRUGhhdDRaRWtNMzlV?=
 =?utf-8?B?UEFFdnFDa3hiQk50ZGY3bU5VeDBKbllSK3FMOHp1NW16VWF0MldqR0EvTlBu?=
 =?utf-8?B?OEo2aTkzeGZmVDRYMDM3MU5DR2hWcXVOSHhSTkt1MXB6Y0NEaFlaekZFeXQz?=
 =?utf-8?B?ckdYV1NzNVFTQmNEK2hIQTNKdmVncklHeWF3eWcxUnVBTWxaOVBmd0YreEJj?=
 =?utf-8?B?OEt1MnNPblNTRlVGZnFuT1VmbCtFVEc1WDZpQ2tXM2crK1NZUXZ6OUJYbkV5?=
 =?utf-8?B?SDVhWkZ1TEdXWlBLbVQ5cWRLV2hqSzlyN0F2OGN1TElWMk1Cdm9iYXhidnFx?=
 =?utf-8?B?YVBzdEE1aHNLTDNCNVhubUVERDVkUzAyajRvTndtRzg5Qy80eWVJVjY4YVRY?=
 =?utf-8?B?OVByT3hDN3ZzRTBIaDNhd2VqQ3MvanZiQUxuUkFhY3FJSU1nWlJMYkNXKzd4?=
 =?utf-8?B?bHhOVmJRa0NsSzU5RTQ0Wk9WUklaWHp6S0VRV2FJcUlKVHNDUGZkUGhDTFl5?=
 =?utf-8?B?ekxJYWxUbkpwUzFNS3ZFRFgxTTZlbThSWTNOZng5ZklkSU9rRStmUHJ2M0cy?=
 =?utf-8?B?WjloMjE2T0RLa3YyMVlaMGVWQXpUUlNCK3RKK1Vnc0I1eXVGc01BQzVJK2c4?=
 =?utf-8?B?Vk1MZjhVSmpnZ284a0xJWUM2ZE83blhQZHE1QTBTcHJadzhPc2toY25CS0hF?=
 =?utf-8?B?MlYyYWlNR1JxODBXblkxem5BRUwwS0dmRmVOUG9FK3pScmhaZXNCY1JMY2Zr?=
 =?utf-8?B?Mm9uSnFqNFlSd0taTmdCNTVYd01udWdDUklHUmlUM2lmc1Y3eFBnUXBRYWcr?=
 =?utf-8?B?TmZ1RXU1bS9IaHEvWTlKbHhjRkQ2dFhscmg1QjlRc1ZUYktxaENRejQ1d0F5?=
 =?utf-8?B?b0VXMExsOVdHSUtOd2pxMGZVV05xQkVqYVNlTFlHMWUzcEJOT3d6VUppeEQz?=
 =?utf-8?B?V3QyUjNuUUdyc0srRXYxbVRaNjZmMzZsTDVHdmIzN0xaSmI0WUFyTFRuaVI2?=
 =?utf-8?B?M0x6c3R5YkNhM0RxNW9jeUQ1U08yd1h0UktMMEZUT054NlBCSW9XUT09?=
X-Exchange-RoutingPolicyChecked: UJN9cRgV0Sc0ModcK6II29pUSZWOLG551iDkykA/o9JbD7BPLZ4kFfuTeMNP20h3A8AiisZ7LhbEosC+ZPbwO4K9DzkgeXAERZXLajCFVxfpoUaW/X7ltbuCfQVim0cMD+BCwq9NyHcETAy3dKYmYy4QzD+4v300pmpFiQ9/F/Jpd2Sp5ov0Eg36EZ/og0gNb+P0HavCkgOt8cgBW0xHe+Ff4riS1u7jKa+TEGMTnR8RxUs6JzlyKGxxGNjBtnj4buZ1D14dlxtTR/y1Kl2fp5s2b+ChYQmdc2/7TJ9bRCUikYGSeLiHqL86WtdZ0us39Za/u5vlkJAEW37gwC3w5Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e77f716-8e25-4af2-f15a-08df5ff5c24f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:35:24.3374 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CEOEYegXIKe7PRKE+3Hy12iJIEdoBaW1p4zVTY5NS4Sak46HNQL7RPPKoVIB67lkrkt8FisSNeNgO6Uf6j/GTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR11MB6153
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


On 22-12-2026 06:21, Mallesh Koujalagi wrote:
> VRAM size and range messages describe the device configuration,
> not errors. Use drm_info() to avoid reporting them with a SIGID.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Badal Nilawar <badal.nilawar@intel.com>
> Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> Fixes: 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured xe_log API")
> Reviewed-by: Aravind Iddamsetty  <aravind.iddamsetty@linux.intel.com>
> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
> v2:
> - Add fix tag. (Riana)
>
> v3:
> - Use "VRAM:" prefix in format string. (Sashiko)
> ---
>   drivers/gpu/drm/xe/xe_vram.c | 27 ++++++++++++++-------------
>   1 file changed, 14 insertions(+), 13 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
> index 946970236208..986bad58c5ae 100644
> --- a/drivers/gpu/drm/xe/xe_vram.c
> +++ b/drivers/gpu/drm/xe/xe_vram.c
> @@ -229,15 +229,17 @@ struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
>   
>   static void print_vram_region_info(struct xe_device *xe, struct xe_vram_region *vram)
>   {
> +	struct drm_device *drm = &xe->drm;
> +
>   	if (vram->io_size < vram->usable_size)
> -		xe_log_info(xe, VRAM, "Small BAR device\n");
> -
> -	xe_log_info(xe, VRAM,
> -		    "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
> -		    vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
> -	xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
> -		    vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
> -		    &vram->io_start, vram->io_start + (u64)vram->io_size);
> +		drm_info(drm, "VRAM: Small BAR device\n");

Not all Sashiko comments need to be fixed if they are not revelant
Is the prefix necessary? Do all the info/debug logs follow the same 
pattern in xe

> +
> +	drm_info(drm,
> +		 "VRAM: [%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
> +		 vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
> +	drm_info(drm, "VRAM: [%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
> +		 vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
> +		 &vram->io_start, vram->io_start + (u64)vram->io_size);
>   }

Can you please restore it to the changes before this commit

Fixes: 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured xe_log API")


-       drm_info(drm,
-                "VRAM[%u]: Actual physical size %pa, usable size 
exclude stolen %pa, CPU accessible size %pa\n",
-                vram->id, &vram->actual_physical_size, 
&vram->usable_size, &vram->io_size);
-       drm_info(drm, "VRAM[%u]: DPA range: [%pa-%llx], io range: 
[%pa-%llx]\n",
-                vram->id, &vram->dpa_base, vram->dpa_base + 
(u64)vram->actual_physical_size,

The previous logs had VRAM[id]: which was more accurate than VRAM: [1]:

>   
>   static int vram_region_init(struct xe_device *xe, struct xe_vram_region *vram,
> @@ -324,8 +326,8 @@ int xe_vram_probe(struct xe_device *xe)
>   	err = determine_lmem_bar_size(xe, &lmem_bar);
>   	if (err)
>   		return err;
> -	xe_log_info(xe, VRAM, "VISIBLE VRAM: start %pa, size %#llx\n",
> -		    &lmem_bar.io_start, (u64)lmem_bar.io_size);
> +	drm_info(&xe->drm, "VISIBLE VRAM: start %pa, size %#llx\n",
> +		 &lmem_bar.io_start, (u64)lmem_bar.io_size);

not consistent with
drm_info(drm, "VRAM: Small BAR device\n");

>   
>   	remain_io_size = lmem_bar.io_size;
>   
> @@ -347,9 +349,8 @@ int xe_vram_probe(struct xe_device *xe)
>   			return err;
>   
>   		if (total_size > lmem_bar.io_size) {
> -			xe_log_info(xe, VRAM,
> -				    "Total size %#llx is larger than resource %#llx\n",
> -				    total_size, (u64)lmem_bar.io_size);
> +			drm_info(&xe->drm, "VRAM: Total size %#llx is larger than resource %#llx\n",
> +				 total_size, (u64)lmem_bar.io_size);
>   		}
>   
>   		remain_io_size -= min_t(u64, tile->mem.vram->actual_physical_size, remain_io_size);
