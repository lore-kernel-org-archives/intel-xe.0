Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0356606A333
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Be4aDapk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8600A10F869;
	Tue,  8 Dec 2026 09:09:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A32DF10F86A;
 Tue,  8 Dec 2026 09:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796720968; x=1828256968;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=kw+T+eMESCdPwFftgOKEgeZetufSxBpfNHz4zPn4XJA=;
 b=Be4aDapkIQx7+2GT/vS0s/CnVNFGTVe8uwSWK6qcnsPsDh+glSQntpJS
 H7eZWT//iCarcATy49iS3xa3oFXxsDUdmqoTx1/Re//ofOWi/bc3pjjtZ
 N7y7DzxTSmy9FxDcSbqFslEpaDKGeqElc0FL24sh5bsufh0V6ILTdTQSr
 kwXXN+oovjIODWya4eD9U06QyonTvAPTdfv8s952tb2sfbD9Evep/uoNG
 JJxffgVQVPE3RUAyAQlnga7cnmII3MH9d3VqWJSxU2XzEeQ8s1hDQo7LS
 icC3DJin65oQ9AyTUdiRuIGeXmCkt/66Dnbwc2DzGRiOBNp8h4m2hvZqt w==;
X-CSE-ConnectionGUID: Rtb1LP4eSh6PUCP27AbL5w==
X-CSE-MsgGUID: c4uUbJbGS96qxDxDKn6nEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5569616"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5569616"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:09:28 -0800
X-CSE-ConnectionGUID: hvUiiUioROWEyZA3hAtA0w==
X-CSE-MsgGUID: N3DWe6snTWeADXuSb33zxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14970196"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:09:29 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:09:27 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:09:27 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.31) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:09:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uKry3ztj8ynE7+6wNDv7QPI9Oxn9mZRS3yqVL0S2EWb5u2WHIqw4+lwwn+H2V8J/7PSSdikuMG68W78aJm67A4VbMIDacaq0Njx9MoqIa1Kfa/oIWQyaZvvYOtMFyKGCmIwLaTsCLE+fuwkl66lF3zWQ8yKFvMBfPmnElk4lUdm5bsV3goEMww5XX2TEc0xGCuAGRN6g4IyPeC6TXDj6DR2sufBcqdW+PUYN0XDOtKGjYvkmFb3TggQkyUkBV5JZX0xx5OLOyh2B7Q59txE+KtEyskvWOJISKU/PqmIErddmhidxCwNu09jJBPuZA3/rSFE3yKdkyCTxEEGPj14khA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kw+T+eMESCdPwFftgOKEgeZetufSxBpfNHz4zPn4XJA=;
 b=NBjYos7qVLaYqhXfVf74V4GoJbLk2OPQE8A9jTDgDy8IeDEwITT/JvzO21RYZV7F8wU3uWFvQF15pxeqh6XshWmmSkbqiDq3Q3Fc7M97IH5GddhYP09Xc9XNUn+dMpBtg1ehIsv+B9HNa14cXUyDrAhqLaB4W+Z5+VGTuIZrrctj1H/Hj/H4LqW/8sXoTj6QHVTPQx/O+JqZrQ79W5BgqqpQCoMtdvbfHJVnqocnWwiNPCbPw+4L3aLmTYWgLN53Y6d+u5vdxL3tXtszRtCIFA4yMopSovGkhKNipUFleKBJhlYaRjXK/bWxuKIEoui43adK9hux3Er1Rdjwgnvcpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by IA1PR11MB7943.namprd11.prod.outlook.com
 (2603:10b6:208:3fc::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:09:25 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:09:25 +0000
Message-ID: <9b45596c-888c-43f3-861f-699a70a4f2c5@intel.com>
Date: Tue, 8 Dec 2026 14:39:16 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 03/18] drm/i915/display: Add pipelock bits to
 TRANS_DDI_FUNC_CTL2
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-4-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-4-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0067.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b7::6) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|IA1PR11MB7943:EE_
X-MS-Office365-Filtering-Correlation-Id: 3258b3d1-afa8-4b32-9376-08df550af458
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: XzOWrp1oxzvbi1YOLKiSEoT4+2SDN+k3iJVa5g2sMgmnr4haLVSIru3fDyq18bGU8ZQrf0inrS32RCZo0wO9v+4Nwp90cZnPsSrq0/3OTAshgTwJx5f5ys+08+UCl/uUQ3CXqsIUboMFRex4z6HEeDy6Spi7QU7ZQbSYM8Z4G3EVoromKPi1TzrIEbmePazESZIAcE/5lMdrN2L/AkuDR5i7UvVahrARmoPOnGod7lg7u/jNtZKCoZeOZ3oGzMb7Fj707Mb4aNVy/tkL10NGH76CiXfW96cCkG3Zsxs3rrxCQaCckYjt+GPWkste9HWBhDCCmRLqSsXTx5l5PY7fMvhlNmrZ4V9Z7njyk7QdARpUoNuSSW/My3TLO3qMmtTuycyqPKoNSK3DJGHRE4sOc+sEhRknVlMMsyO0dkRoBmPzBvXa2dAZt048LE8fZW78r9sg7bIyMQ8dg9gGSxXTSDgL3t8UexdFOuhu5yuGof9LF0ZwioYWg+BqWwMbjEL2GLWZCtUnj96WR4P7QuMr75nVw2cfqfVnz+byk6XzhrFyxJEqzgPAMTzkXk1RPy80HvPiGdkm4zBZ6PrWNnbs0uU/RTcb5mD/6WOHPJeIM/tUfNJ2kOJC/oqHUuG3A8kX+QLx0oGQTjsNCjBKtN+EzHVqZpA5kCGX8BJm3somem8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bEdEOXFXZjFNNE9LazVpQkpGdSttWGNCMW9XMDFSR2I1YUVHcEVyVjZNWlBF?=
 =?utf-8?B?elNFMXNVaU05Q001c3hDdHJXSVFMYktMVHkvOGhPOVhORXlpTXFSU2Y3SVJH?=
 =?utf-8?B?OUd1ckY1K2Q5dXBHYlpIczQyTjBzdXg0WWJLNjlNZm01eXJDWnJtRHZ6Nkta?=
 =?utf-8?B?c1JWdlZuN0doWW9leWNFNU5DaURFOXhKRHVmU0FVSlh5UGwzT1I4Z0hrTzhW?=
 =?utf-8?B?NUdlTlRIb1lNSVZXdWN0TTliM3dPZ3lLMFVoZEI1TUoxa3dLWGM5K2NnNEpt?=
 =?utf-8?B?Wjc0WW82bmErZmJHYmNtaXhhWnN1N0VhUWx4Z0pnUUlWcmdlTDNXaHc5eWFY?=
 =?utf-8?B?QUllVW1ZblJDZ2UrazBOeURUTS9OWE9oRnFGNVB3bXVlL2R2SmF0WmFBZmFV?=
 =?utf-8?B?SlByZ05nbDJLaXNXMm13UEliK2RYblJrbG85ZGZ6a2NPWkhMb0tCcllBLzd6?=
 =?utf-8?B?RGZDYjI1UlRpbXphODhtTVAxMEZjR08wMlRZTmFSV2sxSWliWXNoYzlrYkdi?=
 =?utf-8?B?VHJQWUh0cXpiVUdmMHE0OVZFc3E3N3ExNXpjUUdneCt3K3dhbjhqZzM1V1Rs?=
 =?utf-8?B?K2V6TkQvYXFEUFI2OVJEZ215NGxPeGpCYlpHZW1zWkJRLzJBR3ZNaW9QYVJG?=
 =?utf-8?B?enlNaW95c00xTDkyM0pNbVdmaERMZ2NrSjRTb0F6RlNkd05wSDhaOURuSGt5?=
 =?utf-8?B?V09uLzE1aEdjdzlVK2xEYnE3N2xSZ0pGanREWEkwVitEeWZ4cmlsRWVic0dt?=
 =?utf-8?B?Zitla20yOCt6bUNNMHFRczFjZytySFJ6ZDczOUZna2dCaUFtTC9aZUdLQXRK?=
 =?utf-8?B?MnNzWWRYcjRLVXhaKzFrMGVxNXU5Z0VkN0xmUlZmYlpwU3YvY0I2dUJaWEcv?=
 =?utf-8?B?QnY4WTJtZDNrZmhDRzUrcTNCeHBkc0Z0UzNXcUdLWCs1N2t0MllOMWJDaDdv?=
 =?utf-8?B?UitaVlNaR295dEhvcDhJZG93R3Rla2V2VVJBTmRTenRnZjdXdWd0MHZUTXUw?=
 =?utf-8?B?L0pWZDFNVGE0bVNxQzEvcWMxOHh1UjBmWldHcFlFUGRJYXVGcGZxVjBoRnl2?=
 =?utf-8?B?T0sxQVlDYW1ITjVubXpuOTBxV1FEVldjNVNxRWdoUzRUZWFUWXhyYnIxanlt?=
 =?utf-8?B?emRvbkkwWGxWd25zU09iTzZENzFLcFI0K2Y1cDZvTTlHam90OGQ5Q3kxVDVN?=
 =?utf-8?B?QStmK0Uxek1ITGd3WWY4c1F3b1N3VXJiN1k2R1JZN1F3clpzd2hucnR4QnRE?=
 =?utf-8?B?SmxtVFdzWCtqWXU4NCs4QnZDSnpIeWFjb0RoRmE0NktMc0w5SzdsRTJyYWYv?=
 =?utf-8?B?RkhWT2tQOTB5RUt5cUlSTFpwZGJHNHk1RDBIekFOQkFTMXNiOG5mRHpSOVQw?=
 =?utf-8?B?THcwNjZjZHJXUUNSODlQVnZqbVUwc1l0TWhmSVBCK3d5RXU2azBPNk84YXVl?=
 =?utf-8?B?eTdTeGFHYnI2NXFWSWlramZqcVZwSHNjTTVWS3FqbGh5SXdmbmU5ZVpya1J2?=
 =?utf-8?B?NFRqZmpoOWh6SmRlWkg1MnM4UDNtVFV6ays0L21ML25kSVdzRUZ6dGRPUTJI?=
 =?utf-8?B?MmVvQTlWT04yaThsNm1TTUxaN0hPV3dEV2lBTmRTcS9BQ3djOFlQMFFKZWFi?=
 =?utf-8?B?dzdpdm5yNm9Wcm1WRGk5S09tTldLa3ROWjVHRzFtaUxvb3lPbUhWcWVsQmdL?=
 =?utf-8?B?b1VSaUw4RzFaOTZnM01VOGxlRnoxYndnTFVISVhncFBXVEJ0MnBEUktUTDJz?=
 =?utf-8?B?OVMvVFo5MTVicUFxTk1QYS9hajdyTG9YTlEwL28xb0NKM2NyS3dKQ0hlTUdC?=
 =?utf-8?B?VmtJNmFMMXVHVXBxRDRTRjdXYnFEUlVQQk9xeXJacDQ4d09wL09PckVBeDE3?=
 =?utf-8?B?cklUVHJWNG95bldYc09IQTVINkV3MldEZTJYRC96enRXWTlkamRMSXVUU1Z1?=
 =?utf-8?B?bzZlbmdZeTdXRXdzQ3lLdXpOeVZGQmFiTndoV1c3emtLdGhseUYyRkVHa3g3?=
 =?utf-8?B?cEJhcC9HZHdjWkhib1VtRHpMMXE0UC9TeFlINGRJQnI4UXprS1kwbGx6cWIr?=
 =?utf-8?B?dVZqS2pvR1pGSHZhUlZvYkVhbGdZb1NHd3hCcTJmNStqM2E1aFZYQXNFRGhH?=
 =?utf-8?B?MmFkYnFKSkRXc0EvNVNuZVhreXl1VS9sQXFtUFNmbkpPcTdqVGJUY2RveXVN?=
 =?utf-8?B?VFpJOVBNZ2srdUJUMVp1Si93amo4eXZ2Rk9hWC9SdWVmb1AwYUxTcnRCd0di?=
 =?utf-8?B?Nmt0WnNUMlpMOXpQUlVMUDFVWXBiWS9YQWx2Vk00VTJxa3lLN2VveFl1NTVG?=
 =?utf-8?B?Z0lOWDVQRStxcmVFbHVvSHNER3RHQjFmVzNPS1E1VmZYSk5pNW51K2dERTEw?=
 =?utf-8?Q?+m549sgrFunMMkng=3D?=
X-Exchange-RoutingPolicyChecked: SIZuuTyr+Dx5/rKwTlrdkGOap0TrCqjMTGB3Qp3w4EEbidkvbexVfSdKX4WWsW0Q7bFdTCODRU+95UlqO8IU69aIoeBxuL0BuEJJyv4Evw2sf0ZYEgatJyTXfMpU9p6O+podyYToi6Xyg796IXDroMojsZ6mWQUQZpjlkyEOUMa4xBourMeXEmqnb/lVXXt1QICR78Dgsn6yPfUpSljYkRi86wYJVyaPAQpx3zaSmoRVR5pCGxQqaFKEO3aMNfhdroW5LTllWvKawQE26RRd/OlHNjdejvVSetrhuwSPV/WilDzXaE3SolWe1ABEuIkG29L29kyABVkdSaY/E4MLTQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3258b3d1-afa8-4b32-9376-08df550af458
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:09:25.0439 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9ws84mscB0zEzUxxKjZPvlADTWInI6VklkOhdz8YUubdzl+yZLieALkDBYAsZ3f69HXuiXSuGD/eUINXQlhza5WnlAmHwbEctnTF6zmmArc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7943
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/27/2026 11:39 AM, Suraj Kandpal wrote:
> Add the genlock enable, genlock mode, per-frame sync and timing
> generator start delay fields used to set up a pipelock secondary.
> The primary select field is shared with port sync.
>
> Bspec: 73521, 69965
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
> v1 -> v2:
> - Annotate the new bits with xe3+ (Jani)
>
>   drivers/gpu/drm/i915/display/intel_display_regs.h | 6 ++++++
>   1 file changed, 6 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_display_regs.h b/drivers/gpu/drm/i915/display/intel_display_regs.h
> index f213bdffcc8d..679ec7bb595a 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_regs.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_regs.h
> @@ -2558,6 +2558,12 @@ enum skl_power_gate {
>   #define _TRANS_DDI_FUNC_CTL2_DSI0	0x6b404
>   #define _TRANS_DDI_FUNC_CTL2_DSI1	0x6bc04
>   #define TRANS_DDI_FUNC_CTL2(dev_priv, tran)	_MMIO_TRANS2(dev_priv, tran, _TRANS_DDI_FUNC_CTL2_A)
> +#define  GENLOCK_ENABLE				REG_BIT(31) /* xe3+ */
> +#define  GENLOCK_MODE_MASK			REG_GENMASK(30, 29) /* xe3+ */
> +#define  GENLOCK_MODE_LOCAL_SECONDARY		REG_FIELD_PREP(GENLOCK_MODE_MASK, 0) /* xe3+ */
> +#define  PIPELOCK_PER_FRAME_SYNC		REG_BIT(28) /* xe3+ */
> +#define  TG_START_DELAY_MASK			REG_GENMASK(27, 16) /* xe3+ */
> +#define  TG_START_DELAY(x)			REG_FIELD_PREP(TG_START_DELAY_MASK, (x)) /* xe3+ */
>   #define  PORT_SYNC_MODE_ENABLE			REG_BIT(4)
>   #define  CMTG_SECONDARY_MODE			REG_BIT(3)
>   #define  PORT_SYNC_MODE_MASTER_SELECT_MASK	REG_GENMASK(2, 0)
