Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6B5606A689
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YKKkAimA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC4EF10E0BC;
	Wed, 30 Dec 2026 09:05:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F391F10E0BC
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 09:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798621530; x=1830157530;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=XPZCT+gr7Cz7Q4z8D0x6mOI6ZAaDcpeWTxgZiHkhSPc=;
 b=YKKkAimAwdVaV/6nwMw8/mK2y5o8q0ZXsFVmJDv7k2/vqLOVzhCI5YTe
 r/BJzwUGGUhOE0zTykBEwHfMrVN2a93fx1MlJWkqFdUG52aMBdYV4mSqh
 kjPbrqlO94QxFVXcbnQGH2wu9RQA0aZ7+fDF3Wtx46r/D4jEDheNycNR7
 qxsUqBBxx578D+MEBIufBrrARXKlGrYSly2KhN79jSU1WjVjOHNsGWxEl
 ofuMXe4StVBiCo0RcFt99U3ikitlQ0eyOz05YtkmxpHHNrKVjRrg2bk7+
 Yz6/q/99RYkfPvKHi3D51K/p1FbNe1utE0PXsxTWEl+FUZi/xT7JDsTGW g==;
X-CSE-ConnectionGUID: 2mOxzt+UQU2P3VenZjjOjw==
X-CSE-MsgGUID: Z6twsH5WSh2zvok7aVF0WA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7491151"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7491151"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:05:29 -0800
X-CSE-ConnectionGUID: XMAjyn1MQ82ejKlLQ7dagg==
X-CSE-MsgGUID: CJcRvulFQpiPYyj732W4Yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20805045"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:05:30 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:05:29 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 01:05:29 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.30) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:05:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bf1QXxGRlSLtutKJj9r2FHmujCjlv3HIuuaOSgO/VRHcvxAjfxve8Y7KH0T9xcC9Kb5pTgfINqqISyUw+FsaeofFUThkA8KTpxi54BP8JC/iZtbPKT5d49aWs2p4hq73sg3wR3BUM9GTjsvnKLzduwi0/XQ9C3hC5sw7l2d4xEXNZ3m/WQ8TpF41CFLwDE4QKJ7B5nuDPk6yDnJ+TqvB+6sqlJwkG9+qoaXL2/vGKtb/+smLxDsyrwtrGO0azBZh/Gn6iis+ESekOb65N9X77vqucFgRDzQRjzBHq3NKLWikicMW/rjbWUxWbzhciPw3GRczAxaFGCQ2WYHgGaiWxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XPZCT+gr7Cz7Q4z8D0x6mOI6ZAaDcpeWTxgZiHkhSPc=;
 b=qGFJuUgdURuno2AEVtFtgQzlgfcxq2SSAsYtzxrRaQGwO1feB+wHjGU28IFv5qM4EAEazI2VZxL7aqRiMrxtt5rA9+D8l3zhIxDUD3Y7wDY+0fV8IgZIJ6OLdM5biUtrStEyhnh+sB4QNHbws1hKsrcw2m9cpOj3QyUDVtn3s02UdtmCaibIN/Da0t5OTIjrDTpBjuytXx0ZJh5CuQhugDTWqFoSmh2YX+pQVOjkLlhyBWfYWd8qCUcrUG7yln1jm+tQCC6G4i4FT77m/hkBtvzbW4zglR7+BUmRZs2XfaH5XTMnH13Uif2o58KyU3/LoDs6YxVAQzKAgdcxOzjs7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by DS4PR11MB256287.namprd11.prod.outlook.com (2603:10b6:8:50c::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 09:05:19 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 09:05:19 +0000
Message-ID: <096f3aab-9ed8-445e-90bc-85e2a2097e08@intel.com>
Date: Wed, 30 Dec 2026 14:35:08 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe/ras: Restore USP AER settings on driver unbind
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <aravind.iddamsetty@linux.intel.com>, <lukas@wunner.de>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261221140408.2628349-2-mallesh.koujalagi@intel.com>
 <e70b4636-cd86-4f9f-87b4-8961efd5111b@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <e70b4636-cd86-4f9f-87b4-8961efd5111b@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0113.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::14) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|DS4PR11MB256287:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e8d1c60-486c-4da9-679d-08df665406e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|1800799024|23010399003|376014|22082099003|18002099003|261022105027099003|10067099003|261028144727099003|261026121527099003|261009223027099003|261102123227099003|261021121427099003|261026140227099003|261022075727099003|4143699003|11063799006|56012099006|5023799004|13003099007;
X-Microsoft-Antispam-Message-Info: xZZft957aDjkK7gIFSA4nVnskYo88ORzVycXURZcxwPpEJUKkiVoG4weL8+7eDkZs1of25pSwwvCEyfy9/eqPhsY2+NSUezHNGqE+FUtqI4KllHBpuG+iFlhav7YuSpM7bivQn6XeP6dVDrFB1EzwDErPPNsc8GP03lsBKpfasCkStngq6j0+kEC/CUcPCRi2cwBrF7qBTQqcOZngmu06LAGwiru6qy5BzIjr33t6N08/SZh+R45qfIV2DX7yb2QH08SEK6Sih0uYMDMksOhKtv30l5Eaxbwy2PEgWYDShkFjnv2ktCMGAkiSNo5ggHhuTWEdhtuUfTxz3PnTMgXSA3h6LykATfXDRVt52OOUn32ee6wnMyswPpg7K65FDqijPl0J7Y4/c8j4LPllQWDfdZndfE8fKHH953KbfQ/gKGH/IvccfC5e/i47xmhLSeCDxnc/9Vkzsjg29EDswDLCIO/0Lh/3PMjDhWssXB9lBOPshmNjJv7WXQqun/WDbmq5WTKMwlE+3HIuVGA49XjkpuarelOcwsC+RMYjW1fNUulaw38jchrYbkhwRkoElyCoDl356Z1XCGGGIY79RoH3O1BdT/R6gSqbpdW1Gl/+PFqJn0IA8mXVp5rjAOWuezi
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(261022105027099003)(10067099003)(261028144727099003)(261026121527099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022075727099003)(4143699003)(11063799006)(56012099006)(5023799004)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TkVRc09nNW1tQVVVT1h1dk03ZVhYTzVCdjJud1FLeFZ6WWQ3aWdpTFk2NDVz?=
 =?utf-8?B?ZTRDVmJjSWFRLzY0UW9SS3RWL2RjVm1QVWk3WHFnZ2xQNnRTcDNPVGRQdndm?=
 =?utf-8?B?cFo5cTVJY1djWWovSGs3SGN0VzY3UHZtVnlodktjdXVZL1NzZFpEY3JETnFS?=
 =?utf-8?B?YmliWXRObjIvc0NjWFdjeXR3b0lndXNZdlBOS2tvSW5Dd05MRHExQ2d3QVEy?=
 =?utf-8?B?VnhhMUdoekZoVkVlS2pOdzJyMDE4U1FaUElDQnJTU2NsK2IzK01qdzRzM3U2?=
 =?utf-8?B?Qmp5K3puVGtsd3RnMVRINTdyeU43U0x0MWZteXBFMUs5OVVkbUtReklrbXRn?=
 =?utf-8?B?M0FoZVpWNFJSVWVxSzNKQ0IvZXhmS1NxU3AzbVRBZ3RUckc2czlpR09jNFo2?=
 =?utf-8?B?VitqUWlwM2c5Y3k4WWhFV0tOdThOMTFuRUl6QWpJTVd0emtlV0xud1Q1M2xs?=
 =?utf-8?B?MFptQnNlN0ptTUwwaDBuU3pqY05kSGNXYnBrbU9FbTlxcHpkWGI1VHB2RU5O?=
 =?utf-8?B?MjlPUFJJUnRZVlhQcG1ibEZOT1dCWG1Fb3IzbW9qTVhzWlp6eWI2cVBpSHN6?=
 =?utf-8?B?MVJnWUxhWDFrL05kcUZZSzBzOENHd0IxYytsUDJXeVFPeTA3OTJJMmliVFlt?=
 =?utf-8?B?dE81c01VTzJVd01mUGZ2RnVCL24rZDY2M1ROalpHbDVoZHF4TVFOYnRmOFZK?=
 =?utf-8?B?ekpVeWxzaDN1ZXY2N2p2Ny91cy8xZ0xWYWprREhnOHJGTU5zL3Rram1rSVFu?=
 =?utf-8?B?ZnlOeFBFQ2tCVTdXVmZ2TVJtL0hVZnRUWXhHRXAxTWp1Nk42YklyOVFPV1dl?=
 =?utf-8?B?MXZRR0RyUkhjbTk5WlRTL3laL2JremgzSno4RTZUTnptWkNBNEo3ZEhUZFcw?=
 =?utf-8?B?QTBpOHJOb2hGUDF3b3dZN0JLUEpzNzVJRUdIRW4zK2NBL25QR1VsWnF1L3JR?=
 =?utf-8?B?amNzZjRrNjh5allVUGhrYURMcEJnbTZ0VGl6Uno0LzA4eEFtWnR3ZE1XbzBF?=
 =?utf-8?B?THFVWlV6L2pvK2ZVaUpyMUFzMTZlOWRHcVpkTVZSRHRML2h3WXJaVjBvL01T?=
 =?utf-8?B?cjQwYVlIZ1VyTTJCV1ArQjF2dExTZkFNK1hXb0NSUlJvMHQ1SDQ3ZGVicXFL?=
 =?utf-8?B?SWluN0FnRmVvVmx5bDMrR2NFOGpUN2tnL2FoV3Y5RUVaMzRLTE1jVnNkVUdH?=
 =?utf-8?B?UjRIeWhuSFROS0VzMFFPYjVxTGpVazFCUG5TMGppOWt2UDhhamVKalRQUXZB?=
 =?utf-8?B?Vm9Yamp3Nng2ZlpsTEY1SGFDNndzbGVWR2RHL0Zwd01STlFrVTRrdG5DcFlm?=
 =?utf-8?B?a0ExdHdxdUJuZFNZd2dOQkZvY1EzVkh2UTQ4c051R3dxQmhrbE5tL21vNSty?=
 =?utf-8?B?Kys3UDQ3QnZCcmM5VWlHcDBLQVY4TkMrQTBqOWVad3NmMDFDQ3VXQk1mRkZY?=
 =?utf-8?B?QmlCLzBncTArbzBiNWp2YjhFT2wrYzJaRDVmdmNKakUySS9xTlJEUUdUTSsy?=
 =?utf-8?B?ejhFYWtNNWVkQkhHelhrWHpGbzRIcmF6RkhWeHZqa1NVcTVZZWIxMVRLSEZV?=
 =?utf-8?B?b1JLYXoxczl0ZEpnbmU0UjNDZ3BtUGZGbEVGR1N1TGtwZWlaQkk1RTA5bjVs?=
 =?utf-8?B?L3F4Zkh3L0svaHFpYnh2YjFGNHFlbFU5dVo5V1BuMmJLdjNqbUpRaytJaHJU?=
 =?utf-8?B?bUFSOG5tNS9sOXV1K2hPb0FXNDdLcDhCaXlSUllKOFphWGg4Uk9SNWpRVWhI?=
 =?utf-8?B?eFF1SXdhQllKWFNaMW85b1poQzFreVBTclhuVTNCWTZ1cm1MVUZFbFRtVkpW?=
 =?utf-8?B?OXQ2cFZIczZ5SEtCeFNWNEhwdVhXaGMxOVBTQ3FJalRMbXY4TDdyZTZuUklz?=
 =?utf-8?B?dHFiTFJZcWMvM3prV1RTeWMvNVpoSWZibU1LRE1vWUp3WUY3bEQxNDNtUmgv?=
 =?utf-8?B?bnR0aDJFSytnOTU1cmM3SW83UEo4TkVSWG5uTWhRNFZlQmJlbVVES0wxTllC?=
 =?utf-8?B?QXFpeUhPYm9GU05xNGR4aGdDWWRkQUFiVGZKQ2tPUHlJQzduNFcxU3FsRGZX?=
 =?utf-8?B?YjI3S1pLT1lWWjdnYlJ1ZGJjN0gvZEZBSXpRZjVzL3gxVHNtbDZJajczUkVT?=
 =?utf-8?B?R1NhVjVOS3VYRlVHSmlJbExXTU5qMk5mbm44UDRsTCtZaGZUR1hrWVU4L3hQ?=
 =?utf-8?B?SDVVVHdYc3E2bmh5ZHVsQnIvL0xQRTl2dDBCZDZXRWxDYUtUSUJ0dWUyOW0v?=
 =?utf-8?B?UHRFb1N6dGUvY25pZi9wYkZoanlCVkZnUEUyMnJ3VGtUUmdxM29JZ1R4ak5q?=
 =?utf-8?B?YVBZNWFRN09tVEFYTjJnMTBwSjJvMXdzV2FRSnRuc0hLMDNCMkhnNXNxNkNa?=
 =?utf-8?Q?9qaTAOVTp+bDGs08=3D?=
X-Exchange-RoutingPolicyChecked: I6yh6W5WHdL/9EAo3MU4GUDYavxiTN3cL64185w8tlmaw2KJy/9oUD+0XSAn2qrGoaxXLnQTb/JdlcFs7JmAlgjR3uMjQH4WlxF7vGpcdEXgNkch6qwJLo1u/oDjCuCcTiq5HAplbun26/JR1EM/Zc9xukFe6GNoO3HcNjc8X/FOhgLTGXryIPQWt7moVmQ+66vxI4wpxgP31SKy3lvXS5qk7lpLANmiCO/6ZcAycIQt8iDgXgGH7Ru2kKCjfvlZDTwf9QV44vGZWsOAdO/KGrCLiwu/3GWZPHfCMYi9bIkQX+v1lncYJqO+2A+yRed+Oi9qlAd+Wp7AEkdC30A/zA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e8d1c60-486c-4da9-679d-08df665406e6
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:05:19.0400 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D1Zp0PCXuqidnMrR9M4m+KKMb9v9fMnQ/dtzhJtvs+sKt/FX3ynRAipGZuM/VYUeKIyQU5reqCIPZntb7m+WZafOQxi0ljnLBL7BURTnw94=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB256287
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


On 21-12-2026 07:45 pm, Tauro, Riana wrote:
>
> On 21-12-2026 19:34, Mallesh Koujalagi wrote:
>> ras_usp_aer_init() unmasks Uncorrectable Internal Errors and changes
>> their severity to non-fatal on the upstream switch port (USP), but
>> nothing restores them when the driver is unbound.
>
> Patch Conflicts the suggestion from Bjorn to use gpu firmware for 
> downgrading
> https://patchwork.freedesktop.org/series/181751/
> <https://patchwork.freedesktop.org/series/181751/>

Hmm, Thanks for pointing this out. Totally agree with you, it's overlap 
with Bjorn's suggestion

to use GPU firmware for the downgrade.

Does that patch restore the setting on driver unbind? if it does then 
I'll drop this patch.

If not, the problem remains, we need to handle that.

>>
>> If an error occurs after unbind, the PCI core cannot recover the GPU
>> without a bound driver.
>
> Isn't this expected?
>
Yes,  recovery failure without driver is expected. The problem is that 
xe unmasks the error on the

USP and leaves it unmasked after unbind. So the error is still reported 
and recovery is still attempted when

no driver is there to handle it.

Restoring the default (masked) setting on unbind avoids such issue.

>>   This can leave the PCIe slot in a failed state
>> and cause the next driver bind to hang.
>
> not really hang, it processes the errors on probe() which is expected.
>
Agreed, "hang" is not accurate. The problem is that AER recovery fails 
when the error

occurs with no driver bound.


Thanks,

-/Mallesh

>>
>> Add ras_usp_aer_fini() to mask the error and restore its severity to
>> fatal, and call it from ras_fini()
>>
>> Fixes: 7d8c45885481 ("drm/xe/xe_ras: Initialize Uncorrectable AER 
>> Registers")
>> Cc: Lukas Wunner <lukas@wunner.de>
>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 35 +++++++++++++++++++++++++++++++++++
>>   1 file changed, 35 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index b759fb11de6d..84567b9a3b29 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -4,6 +4,7 @@
>>    */
>>     #include <linux/bitfield.h>
>> +#include <linux/pm_runtime.h>
>>     #include <generated/xe_device_wa_oob.h>
>>   @@ -567,6 +568,37 @@ static void ras_usp_aer_init(struct xe_device 
>> *xe)
>>       dev_dbg(&usp->dev, "Uncorrectable Internal Errors downgraded 
>> and unmasked\n");
>>   }
>>   +static void ras_usp_aer_fini(struct xe_device *xe)
>> +{
>> +    struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
>> +    struct pci_dev *usp;
>> +    u16 aer_cap;
>> +
>> +    usp = xe_pci_get_usp_dev(pdev);
>> +    if (!usp)
>> +        return;
>> +
>> +    /* Resume the USP if it was runtime suspended during cleanup */
>> +    if (pm_runtime_resume_and_get(&usp->dev) < 0) {
>> +        dev_warn(&usp->dev, "Failed to resume, AER settings not 
>> restored\n");
>> +        return;
>> +    }
>> +
>> +    aer_cap = pci_find_ext_capability(usp, PCI_EXT_CAP_ID_ERR);
>> +    if (!aer_cap)
>> +        goto out_put;
>> +
>> +    /* Mask first to avoid a fatal, unmasked error while restoring 
>> severity */
>> +    pci_clear_and_set_config_dword(usp, aer_cap + 
>> PCI_ERR_UNCOR_MASK, 0, PCI_ERR_UNC_INTN);
>> +    pci_clear_and_set_config_dword(usp, aer_cap + 
>> PCI_ERR_UNCOR_SEVER, 0, PCI_ERR_UNC_INTN);
>> +
>> +    pci_save_state(usp);
>> +    dev_dbg(&usp->dev, "Uncorrectable Internal Errors restored to 
>> fatal and masked\n");
>> +
>> +out_put:
>> +    pm_runtime_put(&usp->dev);
>> +}
>> +
>>   static void ras_send_error_event(struct xe_device *xe, u8 severity, 
>> u8 component)
>>   {
>>       struct xe_ras_error_class counter = {0};
>> @@ -1512,6 +1544,9 @@ static void ras_fini(void *arg)
>>   {
>>       struct xe_device *xe = arg;
>>   +    if (IS_ENABLED(CONFIG_PCIEAER))
>> +        ras_usp_aer_fini(xe);
>> +
>>       xa_destroy(&xe->ras.state.offlined_pages);
>>   }
