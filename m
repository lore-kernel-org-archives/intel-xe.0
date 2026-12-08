Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB15606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JmC6NqS4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 821CD10F860;
	Tue,  8 Dec 2026 09:07:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2BA310E5D8;
 Tue,  8 Dec 2026 09:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796720863; x=1828256863;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=vMr7XGmrRiyQLnfVgdxiyoIe0fgCTyBW0WinxuIdT04=;
 b=JmC6NqS48KHsUvI08snBifs+bqfXChXGa/qPAthZyRDvlSmJPhNDq72O
 R8jfJL4zTKmiKLaSF5JQNIFVrUdwcrrXat3wOQXpAcP+AbWWa2Tj0hvNU
 VoVoKqD9syUl9KpPvurAehww12A7WUk4VE3LpVMhYxEDNdBhjY1cmrtcW
 nXqwOcokuWrmVLXbqHU4LeQwazBGYjkTSFws7uu8AmPFJHdwKhdmN/O8w
 euyt4YduwhxswId8jbgyfCg1BD4+sNiYYjYIm3lCMSBWJtBZgvDgf3XZV
 akCNHakD6d+Y4Vcpv93E3TYAQ+A8OZvLOHalMGpFnYWLPOWHk3tHEOlTt w==;
X-CSE-ConnectionGUID: Cf1IHZwSTlSS3pAGjiO4dA==
X-CSE-MsgGUID: h1F5CT90SuyEbqoEheSDJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5639580"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5639580"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:07:42 -0800
X-CSE-ConnectionGUID: MWdP0oWmSqShsCRZFVsVQw==
X-CSE-MsgGUID: bArtzWEIQMKVMWDipZCxvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14811624"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:07:42 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:07:42 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:07:42 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.7) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:07:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LnZdX3ZhRweJE+0FbbU/9/FAmS30nzkb1cWY8X6fAZdVjvgDwsXFHpXMSXtd8sr7Gy5/8x/MEuoqDQWcKqxRZM6JLXtBYrzpyVTnabP1hGTWSa+Fgc8Pq4m25E32MHe1lxhsVCv8Cceg8c6YKAkOoHughVJvSJ/bZISBXc59d3D4pP7b+IMY7gGNpOcudy7QVpBXI1bAp+TMAbIR8BwJl6WpXCNm+OZA/wHKvUA7VlCUhvJbvQKjowuTekja2aml+50I9H4IG/QRnO4egBbHdu3CYPoZmlGHkNDNdBQ/jTpCFAfxPzKNxAvG99ZbFHEf4qu1NVHK3QuDDB1JX6V53w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vMr7XGmrRiyQLnfVgdxiyoIe0fgCTyBW0WinxuIdT04=;
 b=AcSm634nKx2htzZSicbSqV+iMZn3zdyV0fwHQGwVosxITd3GmLqHvi3rvAR1omarpxG/bJANf4+0rFFenfQUeQ9oArhaJa5zFIGcJ9vd3pcSj6ZOkUMj6mFuLiBySvi6KCTMOEewJTzWrIQ1mqZneraIDBSCSGMPtYlMjFYeppaYg3IYEscXgW+y9Hk3rEC7tE8kDPpYFEpsG/5frPoSRZV/R2vDWsChlWRrKsTWRRN5q1+Sb8Jp+ksl+/iMkABGHV2DwwPmR6SOEs02uwGN3GVg3VSo1ebafEWk5cVwzs+v00BoXF8S/GsQheymyKXaoT9z60GBbmpJam9wkpXBzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by IA1PR11MB7943.namprd11.prod.outlook.com
 (2603:10b6:208:3fc::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:07:40 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:07:40 +0000
Message-ID: <432cae1c-42d2-43c7-be69-5f6c79775a1f@intel.com>
Date: Tue, 8 Dec 2026 14:37:32 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 17/18] drm/i915/display: Use pipelock on PTL
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-18-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-18-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0021.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:b8::9) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|IA1PR11MB7943:EE_
X-MS-Office365-Filtering-Correlation-Id: f2ebdbca-8d87-44ac-ba79-08df550ab5f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: oY9eLL6eJFY/qcw7tJiIEMf41krkfpsL64ndPGACyVZ/LDsoNLz65t6T43fMGYmNPkTQtTQBIHvKWYEF3AXpyuOdS+KWMWFhBoWxGsRtIxG+50S7AzIUEDC1Cfl6XLEmxHyF26wuGzqVjBOyZZCuW/bOY77V8HqR4eb9VrScSZO/KMDqx77/mX1Avm8ADvon/3ugrktpbCNx1bTOrB5KVTm7w6lqXT0cRvFRgrnDB2WdEgPkSAijp6nnv32kKSGj+Drg+I5f9/xZlSo73OY0LZL3ue2YTaS1iTY2XNyVv7h8/G/sLt8yOhrsjtBQa0u8MeAFihr/JDZ0XWWndSgLTV4NNVFNTkzaDer9XFYzDd+aTdsvuT/uLa9jZ35rfZiVnckx3rJcd6OaVleZR0sdsvbfiGGVux8AHjo/3rgCyeLu+YVhmJpZjgDHLZbQiXASooceLDw/KMJmBJiXHjh2ZiTUP0rYQYCjSXOlr23/S6vhK2Gm42UeX4fTnGhRVrmYgaTnECqiFoFW4nXfgmBt6IpjqPkflEuEYtkkSPIHtyVK9G1Ie+7Ts2cvcREw3yi64ddm5ItWjeLtueU1EFHQTWqgsFlQcf2Is2Q7+lkaGpT10ViF0LRWGFzo8Mhx+t3BLAcn0rMSgyTNFyg3+k0c6sXI2TbULMwT/3Qhu+EWKEQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VjduNWpEMU9yRmVrTkdnaTEyVUFhWWMyYjBzSG9VMkNycTNKaEFWY3Z1clM2?=
 =?utf-8?B?RXBRYTQrSTlZMGJiS0RldEE3WWdZNmp5b1YvbmdobzZBSDJJVCt0dFVhQ3Vl?=
 =?utf-8?B?THNQcVFZVXpzMmpuUnUyRjk0TGFnczZRVTdWSHc3UytpTUJhZWxWTFI5VlFi?=
 =?utf-8?B?YlNBYUk5OVBFQm4yeTlpMTBoYXpEKzFuUktGcCtZdWs0SU9wZUR3MFVXTFZh?=
 =?utf-8?B?T3hkTU95QmRIYUJrSGJ3OGRudXBoL2VFWmthWHpvMDVCSVpxS0Z2MDlFYlgz?=
 =?utf-8?B?amhPSmpDRktONi9pTERNb2w2WkVMdDd4VWlNR09hNHBTVEhuTnBWRFIvanlT?=
 =?utf-8?B?YUZvQ0dCMitPZys4dWRBalZSdTRyaHEyNEpXUXAyZHVyYTV1aTNzbmpHcnpS?=
 =?utf-8?B?eHZrRnR0N2FsTnlPZ1Nyb2gxTFNjTnpVK1p0UmU5L29pMFpKS1ZGN2YveUhI?=
 =?utf-8?B?UEpaTmVLbEhpUDlnL2l1ZnpPSXBVNTBqV0Z4bmV5YmJYTG1HNC9KTUtUNGdQ?=
 =?utf-8?B?UWVYT3BjTWdFUDduSHBldnkyZk91Njc5amcwUExJMVlsOVlRYWYxRmVXRVpH?=
 =?utf-8?B?aDlIQ2I0clIxRWJoMnBxRjM2ODk4Y3lxTXU0UngvMVVFaE95VGZ4WWhlcXJQ?=
 =?utf-8?B?YTNTWm1NQlJRUy9xY010U1kwQ01IUFBEbFZXaDYrc1JlbEhuUVBCemorZCtm?=
 =?utf-8?B?dGY4YWVRb1lLdXpXRENuUEtEYnpENVFDb0lhRmlGQmI3cGVSZVdTNWhmSWVT?=
 =?utf-8?B?VTg2ZjUrME4rR2pQRFRHN2Q0SHM2eXVNVU9Qai81TGRNR2twUUMwNWxQMTNP?=
 =?utf-8?B?bTE2ZTVPRTllanpMNUdBcXlMaW5jVytnN1lsRGFMaU1kbjhLY3BPSEtiYlB1?=
 =?utf-8?B?WXNzNloyNXBXUDJzcUtxQVU1VFJ2b1QyVitHRVdMU0dhM3ZzQ21tZnVtUmJQ?=
 =?utf-8?B?VityUTJlSWNNejFmVm51dVU1QmY5ZXpwc1pxeTZlY09OVzd5NVRtcHdqMVp1?=
 =?utf-8?B?USt6a2svYTRrbWt3T3FFWmcxYnpackVQK0lpU0hoUDVNL1dxaGFRRk5oNHRD?=
 =?utf-8?B?RFJTQU5DQ2xnN0I5Rm1EY0F4Q2xXVWxrZlU1d0Q5S1VTWXF5cUl1dTlITlFl?=
 =?utf-8?B?WE1WRHZ1ZERkVFltdjVxVlBlTmhYMVVYdFlmZVY4b0wzQmplMStxWEhNLzhO?=
 =?utf-8?B?eXh1THMvQVJUc2lENGtmb0lTSFRqRTJKdFhlbDhuTEozUzRKc3JqSXQ5Q2FU?=
 =?utf-8?B?NGJyZG91TE5wZjBsQmNmRVFSK3dWTHNWZE0yYW5LeFBTczdDV2ZFZnR0cFlH?=
 =?utf-8?B?aXZuMmhWMjh5bmdDN1FpQTh2c1l6UW04ekNLaWJIQkdiWVlaU1ZEangzeG5C?=
 =?utf-8?B?ZmJ4SnpJSTV0UkN5L1BxYmM4TGhTUy9yZml0T0N2NC9JNjBVOEpNUGRiZ3R5?=
 =?utf-8?B?Y1lEMFJPZXYrbWFWUmZaRVlCSFpRRW80SlJDQmtrUnZ5MlJhaEVWWitQVGxx?=
 =?utf-8?B?NGNKMFAvODIzaUN6RnVESldaaFJrU0E0R3RZZXVxUnZwcHdXOEE0VlR6eEg3?=
 =?utf-8?B?MExVb1piakZvTS9UTGVjMlB1ZzRCck9xZEJqZkxUTG5GeDZMZHp0V29hTFhP?=
 =?utf-8?B?VnlrZ0FrMzBRakpKMFdnbklqQWpkMFRqOHZDcW16dFQ1Yi9WQnEvcXgzdkpD?=
 =?utf-8?B?UUNzMGJYWS9HTVo0RGZYQU1NTUI2c2pxTWh6UEIxY21wTk1PaEZDTEgydjVD?=
 =?utf-8?B?L3dNTys2cm1HZnZyMjVjb2h2THZZOStZQWc1MXoyQTh6dGdOM01ZZlFkOGsx?=
 =?utf-8?B?NHZZK3UvQnJVVW1IZkF2YkllT2FlYTVoNnRhODB0Y1ZaVWJDY0tOampaOFhi?=
 =?utf-8?B?UW5IMWo5TnlDVzhqK29ZWVFOYm5ucU9oNjltc3lmSTlaSUptd2dUUlUvdkNX?=
 =?utf-8?B?eWFjMDhsVW5zcVZMdjlCRjltcXFTNHRwVG9lWm1wcGFFSUFxaU9wU3ZOUXIx?=
 =?utf-8?B?TnR1STN2MXZZVjhPdFlMWVhPeGtLOEZEQ1pZQXE3QXltY0dld2dzRmtwcU5T?=
 =?utf-8?B?WlhNUU45aFpPdkxUS2h6ekNTSnBlVUEwUU5jdlJ1czE0dEhSQ3d5VzFNd3dt?=
 =?utf-8?B?dUt2VkhxME90UUJ6MjhSRXQxcVZRYjY2NFVhVHhHNVRFekpiU0txcWRrRlJr?=
 =?utf-8?B?YjAzOHlmbXhYeFhzVGkwOVNMNmp3Y1lZY0l1Y2tGc2g5ZkRyR1lqQjZkMjFZ?=
 =?utf-8?B?dnRnamEwU2U1d3gzdnN0Tk9VR1U5bVdsV2lVS3BGUmVpQ3hQNTM2L3BPVFI5?=
 =?utf-8?B?TWxLeDZjdUVGMTdtazIxM29zZHVtMXdIZlZCNGhHYjgraDVtMTJUMDZDZWph?=
 =?utf-8?Q?JOtT8D41jM0EpyNw=3D?=
X-Exchange-RoutingPolicyChecked: m3gWs1Mj2ykh4Db3jiVhvJO65GmIzWbEiAbdSX0m+9/jBT1/QSKzwGeJxfo3B13HAdmRcfECtet7LYqampEuUCUgeXQEeNX5JpC80u1jZNnzccIAEKfkgsUyqJiHA0NzYSpiPmL8RjGtWkPOZtsXZ7gJbJ2sggLYnSjd/Rs5N2vysGKJXH+OPEV1q11GXuBifmSrGgSCsJuJPVjtUISO1sXJfY0554J6zJGzI11usGLQ83kFhdk6adWMdsf4lzYasve/6D1pbx5XJ9R5HXINRozCvVYbc04M8/v6yDWN0e+FmTEY8THsTglYuffRCee/Lvwuygkzr9S/6BF5gEGCvA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f2ebdbca-8d87-44ac-ba79-08df550ab5f2
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:07:40.3376 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pH73OZpFMpq6GhzlD0ke0WsqU8iOS1Ez1KqslXZqIhNMaP7g+19DBEj7u5Q2w24fAo4G5NaDGk1UHrs03J1WL4+HAa9gH+3Gqp4j2/Fiop8=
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/27/2026 11:39 AM, Suraj Kandpal wrote:
> The pipelock fields of TRANS_DDI_FUNC_CTL2 are there since Xe3, so PTL
> can sync the tiles of a tiled display with pipelock, the same way as
> NVL. Enable it on PTL as well, which replaces port sync there.
> PTL uses the C10/C20 PHYs, so also keep SSC off for pipelock tiles in
> the CX0 PLL code.
>
> Bspec: 69965, 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
> v1 -> v2:
> - Check for a DP connector before the pipelock check (Sashiko)
>
>   drivers/gpu/drm/i915/display/intel_cx0_phy.c        | 6 ++++++
>   drivers/gpu/drm/i915/display/intel_display_device.h | 2 +-
>   2 files changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_cx0_phy.c b/drivers/gpu/drm/i915/display/intel_cx0_phy.c
> index d13bb3b2750a..1d8906b5bcdf 100644
> --- a/drivers/gpu/drm/i915/display/intel_cx0_phy.c
> +++ b/drivers/gpu/drm/i915/display/intel_cx0_phy.c
> @@ -25,6 +25,7 @@
>   #include "intel_hdmi.h"
>   #include "intel_lt_phy.h"
>   #include "intel_panel.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_snps_hdmi_pll.h"
>   #include "intel_tc.h"
> @@ -1992,6 +1993,11 @@ static void intel_cx0pll_update_ssc(struct intel_encoder *encoder,
>   	if (is_dp) {
>   		if (intel_panel_use_ssc(display)) {
>   			struct intel_dp *intel_dp = enc_to_intel_dp(encoder);
> +
> +			if (intel_dp->attached_connector &&
> +			    intel_pipelock_connector_possible(intel_dp->attached_connector))
> +				return;
> +
>   			pll_state->ssc_enabled =
>   				(intel_dp->dpcd[DP_MAX_DOWNSPREAD] & DP_MAX_DOWNSPREAD_0_5);
>   		}
> diff --git a/drivers/gpu/drm/i915/display/intel_display_device.h b/drivers/gpu/drm/i915/display/intel_display_device.h
> index 769a634f5a7e..5c76516ec115 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_device.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_device.h
> @@ -193,7 +193,7 @@ struct intel_display_platforms {
>   #define HAS_OVERLAY(__display)		(DISPLAY_INFO(__display)->has_overlay)
>   #define HAS_PEAK_BW_THRESHOLD(__display)	(DISPLAY_VER(__display) >= 30)
>   #define HAS_PIPEDMC(__display)		(DISPLAY_VER(__display) >= 12)
> -#define HAS_PIPELOCK(__display)		(DISPLAY_VER(__display) >= 35)
> +#define HAS_PIPELOCK(__display)		(DISPLAY_VER(__display) >= 30)

With only this change, there is a confusion as to what will be used for 
tiled display for PTL - Port_sync or Pipe_lock, since both are supported 
for PTL.

I think squash the last patch with this patch to avoid confusion


Regards,

Ankit


>   #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >= 35)
>   #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >= 14)
>   #define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 30))
