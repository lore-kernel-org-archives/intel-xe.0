Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61906606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 04:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KM89sFgH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 774B410E374;
	Wed, 23 Dec 2026 04:23:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBDCF10E05D;
 Wed, 23 Dec 2026 04:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797999825; x=1829535825;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=BmAlOusTtu1N80XKPCVemClGlSNBohgDKrtYolxDSA4=;
 b=KM89sFgHTl1W5yqh8wK9eEYCZeH44HKPPDn2MBoO+A9aFOtsHzeQ+Pau
 OaSHNAnYt82ApxO/pPA8UGl87kpt5MGPzivq63yAfXA6zbpL1LvytqvLM
 15nLwgsAKgg8Y8q5J4bsuaU0J4TXD9HtQwBYHmgjD79dyiTDfBU8W6bdJ
 9v0oZHqIx/hHqj/zowW1TBfo7w9yZfTMf5jLijoJX+xe6+dk88J+5ffBl
 IuSZQTlKQsqAsaHMUAdW9RTf2+IChNc4TDf88FW3TadsgxGhJNIhZp5S4
 LixNRstDC84tAKICaS0y2Xxm51hpFB/WEgwIg3LXcIVkEJduCZ1GDtC85 w==;
X-CSE-ConnectionGUID: 4ef3kdQhQEewo1VY84p7Ow==
X-CSE-MsgGUID: XrwvrcVNS2ygwVFo1vPqcw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7039649"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7039649"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 20:23:44 -0800
X-CSE-ConnectionGUID: DbiIs25YTk22i1G+tIdWZw==
X-CSE-MsgGUID: 6tI9FSsMS0+0pJ7slpz+Gg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19449620"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 20:23:44 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 20:23:44 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 20:23:44 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.41) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 20:23:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ab0x6HwN/6z/TDsG7R4pZTThowBm0ZfZre2HPNlugxKeTzESoDSitDezdmbu8Vlh4iRM+/Do0F1IfY5Tefn1KnUHqb7mXaHrcPpbJKPpIeCZTCKi1HOqZmzxXATW9FZn41SuP0P98byKwgJDwFPLZz/1NguQKRUVBs86SDsw4zKBNBVK6G9meRyg3UZ7G1JKX+JUosQxmDq28JoITeOVHMkL4W6ClRrnPY41hT7qPQZbjqqDae7DSABnbLHZvHe0292DvXE7SCiNy9KzlGzRTkV38doSDBjv08eREz6x9Im+rTuVpkmsenJa9JKQWzqRVw3kWFEPI+TvQ7nyqnZflA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BmAlOusTtu1N80XKPCVemClGlSNBohgDKrtYolxDSA4=;
 b=IOLy3BOc9InlqrDrMGspEZyH0m5VgsE4ugZsbjTUvNE2S7tGUD7jje6euBqbU8xlz1sPOdAJv+ryoLhMwZ7ktGIuRCII72mpuuikWIvWXbDaT/OgARdYzUadAFKWRKSs4pCQfoFFyYL7TCBzqNewtZ4kdXvcyXd0x62hNtj7UFN7N8A55F2Xp53TvNuAnjTIpjK9liynKqAeuMTdxsGTzNKUPj8JU7yHz8eMdnv2MciS1gof00Ldpj0aLe2J9HhHqRHGeSm26bAOp6TRfkXPtBBsyqhlrGCJNk28VJjRaw3FfsL2gZhiRubuqN6Ue4/H4qTlJcgV6c7GOBn67ouGgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by SJ0PR11MB4877.namprd11.prod.outlook.com
 (2603:10b6:a03:2d9::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Wed, 23 Dec
 2026 04:23:32 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 04:23:32 +0000
Message-ID: <bbd4b13c-9541-4f58-b73e-cb0ed3c92ff3@intel.com>
Date: Wed, 23 Dec 2026 09:53:24 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/i915/vrr: Don't touch VRR timing registers on
 pre-MTL+HDMI
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 <intel-gfx@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Julien Pause <julien@julienpause.com>
References: <20261222144825.18196-1-ville.syrjala@linux.intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261222144825.18196-1-ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0225.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f3::18) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|SJ0PR11MB4877:EE_
X-MS-Office365-Filtering-Correlation-Id: a322c534-8b1a-4a06-0ea3-08df60ac8107
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261026121527099003|261102123227099003|261009223027099003|5023799004|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 6NzPmdE254NndwsBve6B7htLbwLmIfPnGaelnuPmyiizz8gH0O7s4xiYsBoKHBxueIf+ZwlW8He/noGCLYmyTU+i94Mfqnp9QmggpCYbFvFL6vHZgzFhBXw7AxN87/X6MdyhHmUabPoBEKC9Z/kNjb1WpBEUKly4bJ3b1MbgzH2BIe+lefjI/H5xkyEZ3vc6T7w3NyWTYIo78disG+uumYEP9iapGNWJyYA1kpjtSSAsOVxPs0g35q3SJAxz56qQiqoyGkr8irXBqNe58bOn5Fk97JFXChAes+wSCzmw390Pmq5VIT/WxkeRVUVg31A8IIce7ESRMl1XDMUsH8U16QJGH61/T+bffENFJfll/EgPr+WhfCaljdUf42niCS4/UAmaMrf6SzmeA2v8/nNt+pwmzOP4asJobPIiDHpDH2WiZS0v7Wml3OvB0HQha1n2p57vjjqyPJupl5Ts2rnYI/LMpHv4jeX1xIrRFX2cUfC+9fJloKa9IIbGmon/JgNp1AfNFtznoD5LYKzOk2MbuMlDQUug6nOBQuaMP4eZ2Cg8BOr1Qd92IWqaqpvEZmNUhpn0jxuNWZ3txKANInF3D2/Q8EYdcTMSqyBn2GsK4s0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026121527099003)(261102123227099003)(261009223027099003)(5023799004)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aHFYTzZ6blZUbko1dk9YcSttOFRyQWFvb0Q4WjZuWm9wYWxWQWtrSGI3VTla?=
 =?utf-8?B?c3BST2dUMnI0TnJJQUR1WDNxU3pMMUJ1eG0zN1lwNzJ1ZUlyRHAvS3pGUWV2?=
 =?utf-8?B?QjZ4M3U0TkpNbDJZNVBWaW92ZUlGKzA2K0d5eHZmZFQxZFcvTjhLQ3NvRTJE?=
 =?utf-8?B?ZWEyQk9pTmFvWW5DbXRIUm1CL3ExYjNxcHBDUjRLUHVqYjVMZFN1Z2tsdE1U?=
 =?utf-8?B?VU5uWmY2Qit1Sy9WQk51UFo3Tm03MUp6amZ5RjNxSmN3TEt1SUYxbXErdGJP?=
 =?utf-8?B?RUJybU55Yk1CUXBZM1VENmo3ell1M0FwMVlmd2hVN1I4SThxalQ5bkZnTWhx?=
 =?utf-8?B?Wm5NZGtnZzZVb3d5SGw3K0RhTzlNMTBRVnlIZExEbDVJRi9zaUh1ZDNRN1do?=
 =?utf-8?B?Vnp0RlRiZUorTS9mODdYdmhJNFdtM2pZUUUrZnZhaEJxNjdBZ2V0dTdFQTVw?=
 =?utf-8?B?eTR5UmZCZk1MelYzbC9SUGRnV2ZyYkJRU2hxVFkvWjVQVnBiQUJ5eVF2L2s2?=
 =?utf-8?B?dG1MVTNJdDdhaWttSWFPamlRb1lTcTlDL0R3dUtVU0s3aHU1OS9JVitZQkxJ?=
 =?utf-8?B?MVlKdW5yU2NaNmVQNUV5S1FaUEZGY0trOTJjRC9hZ1dZbmRrWjlDU21xa25J?=
 =?utf-8?B?NVNwQlFiU2Z0aGhST3ovWTdXUnFVWlFpUHRpZ2E4TExFWXhHazVEQW1mQUJF?=
 =?utf-8?B?Y1hyeEE2WXNqOUp3Nk9HeXozWXI5VWYyaXRBSW9LNStoMXdqODRKUTIvR0dK?=
 =?utf-8?B?TGw1NkJ5MlM4a0NzQTc5QzdpRkhLcmRVRVFWWlYvZXR4cTZOY2E4MHB5ZkNz?=
 =?utf-8?B?ZGdkUkY1b0xhRTh4SWNJTndqUktWOUs5L29lYm03UHliMkVmWEdQWWtPMHN2?=
 =?utf-8?B?OWV6cFZ4WVpRbzVhTjZZeWpKVEo2bDZ1SWdRL2NwL1RXUk5wNlJQenFLc2tQ?=
 =?utf-8?B?dC82SndIR0FhQmJDb0gzU1ZaZTRacmpyM0ErejBqL1NRRmZEc2hFdTVFS1lQ?=
 =?utf-8?B?RDVuQzcrV05jd1hVbUwvSnllTkZQUmptTGcrRGVyV2VINzZtSXVuTGxhZTNW?=
 =?utf-8?B?K1NuMElrZ2U0NlR3bmZFNlZ6Qi9sVTBJenh2ZFVkK1lsdmt6TEQzZ1JLc1NI?=
 =?utf-8?B?Rm5DWUt2UkxVbGZ5Z21ERTJEMFZuRnh1Tm5pNlpMd1pvQ0thUXhsMWU5dTVP?=
 =?utf-8?B?Mlk4YmRJdnA1Ym44ZVU4WDFaSldsQ2pFUzhDaytCeUp1TWRmeFRNVEJEcSty?=
 =?utf-8?B?QkUrQ1Y1VE00UEhKalNMenUwNGN5V1ZzRTJ2SGhCRFhBR3FJajZ1WUxyOCtN?=
 =?utf-8?B?QXZXOTdXWFlZOVpSWVMwdDhYeUg1UEp2RjF1dFJTQmppT1A5L2xLQlRHVDhX?=
 =?utf-8?B?YmJLM2hXQ2hCcjdRcGF5RXpwNGJsUVQ0dUd4bnBGQ3pwTTlsS1hReS9xeUdh?=
 =?utf-8?B?dGFDdCtORVp6VTdwSnBZblJoWmxQZEJ1ZU1oSzBHTjFCcnh6NlRhNDV1U3Vq?=
 =?utf-8?B?a3RkMUdXZVVFWlN3RXcxdTh4cXFmYlhTV243ajg4ZXF0eVVyODJBTGVocGlK?=
 =?utf-8?B?K2RRRnhsUmJWVjk0WEdpYm8xT3NMK2NXcUN2Vzl1TTErOW51N1pHM1lKMTlR?=
 =?utf-8?B?UHVnbXhkVVlLRHNGdWFUNTRSdVJBQVNEaVMzR1gvOC90aUhMTHVwRlMwWXdY?=
 =?utf-8?B?Y3FvdW1qdDJ2bHZ4L0MxQ3NENmFhOStJb3NhTm9rN3dJQXJnRUZ2TmlkU0cx?=
 =?utf-8?B?VFN6amM2aXpqd1lNeDYrRWxEWGdKSU1iYWtQTUROQzc3SXhxeDFHS3hGRmZH?=
 =?utf-8?B?b0h4dG5aSWJZRDZUemN6R25wNXZreitBM1RlR08xRFczb0xwMVA2UG5GYXJ0?=
 =?utf-8?B?cGpjbWRPNkZHZ3VZem9BaVQ1cGdFMkRPVWYyWVM4U0taeTJOVWYzRVhwS1ZN?=
 =?utf-8?B?Rm8zNUwvNFcyQVgzREJNZUd5cUJPRG52RjRYU3BrM2cwb01hZmJLTzN3QUl0?=
 =?utf-8?B?RDRzTHRJTnZSak5OSFJvblBSaDVUNk94dEhValUxaDBSSDV0NkVVTEk1L0o1?=
 =?utf-8?B?eXlaZytIZHlEV0tZaW9DRFRnWENTZzdKSDdjdlhQRzA4SkU0NXZQNVBjU3c3?=
 =?utf-8?B?R3hrS00wMnJ2UW1yVXI4LzVVSFVFMEtrZTRBN0tYRmtTeGJQMFd0ZVZxSnI5?=
 =?utf-8?B?ZFM0blJIVlZuY2xXSFRwSEtUbUQ1MUNsckswOW4xWTN4aDNrU0Zla2xoZkpU?=
 =?utf-8?B?Wm1aWEsxLzk0WktwZ0src2NVSnFKOGFPcUNDbHRCNU03c0J0RER4RkZBTlJ1?=
 =?utf-8?B?aUZOM0RXTlRRaHZPaSs5Tlg5cStzbXpUZEFWTk43aVNQK2RzQzdrRjc2bHpO?=
 =?utf-8?Q?EhYiLd5FXQSpCpv4=3D?=
X-Exchange-RoutingPolicyChecked: RUX/iYeFf0AlWSwmqYgCATaEd03o/Uo+FVC1YuX/5K15ZmKhZnpC3CWQuWdTWQIeRG74z5Jf1/dnDolVJ2LDCJBxwaJFGnqXqIvbvMweX6cGKwpzSeUx65rMlYbM/a07Zvv2Av+asP1/ml3BJWroJyYYFus9xPCf/azhISuS2S2Yt48WSU8WKx0c+pSeX68/raP1L4qbnZe532mzlS9PEtoG50kp+5kWKHh2V6GezB0nuVufnpEdCXObRFc4dNwO41zf2JZ0o0joE1EQWkJ86JC2CfXrpT6k/qRqmzpcyd7wwuwkswGqqcFB4jEVfWSmUiTI0kFWMG7+/3qMtbFKcw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a322c534-8b1a-4a06-0ea3-08df60ac8107
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 04:23:32.8136 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qEpezao7KbWiG+b3KiQG0RcvAyBW606AFxj8EyfgKBC6xhNgoi5AxRPJZISyYmgH9+FOt5oedctFdFyQ4Ye8q2PtV5vYJJQvNWuod+ICC6A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4877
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/22/2026 8:18 PM, Ville Syrjala wrote:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
>
> Apparently some ICL machines (eg. HP Laptop 15-dw2xxx) can still
> hang when writing the VRR timing registers when using an HDMI output.
> commit 93f3a267c3dd ("drm/i915/vrr: Configure VRR timings after
> enabling TRANS_DDI_FUNC_CTL") fixed this for DP, but apparently
> it's not sufficient for HDMI on some machines.
>
> Sadly I wasn't able to reproduce this locally, but I don't have
> the exact same machine. What I have is a Dell XPS 13 7390 2-in-1
> which doesn't even have a real HDMI output, but I hacked the code
> to add a fake one. No idea why some machines are more hangy
> than others.
>
> Avoid the problem by skipping the entire VRR state computation
> for HDMI outputs on pre-MTL systems. HDMI+VRR timing generator
> doesn't work on pre-MTL anyway, so computing the state is
> pointless, and with no VRR state computed none of the VRR
> timing registers will be written (only TRANS_VRR_CTL will be
> written with 0, which is apparently fine).
>
> Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
> Tested-by: Julien Pause <julien@julienpause.com>
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/18124
> Fixes: dda7dcd9da73 ("drm/i915/vrr: Use fixed timings for platforms that support VRR")
> Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_vrr.c | 12 ++++++++++++
>   1 file changed, 12 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
> index 7aa1a3c9c111..9fc17fb9194b 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.c
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.c
> @@ -490,6 +490,18 @@ intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
>   	if (!HAS_VRR(display))
>   		return;
>   
> +	/*
> +	 * HDMI + VRR timing generator not supported prior to MTL, so
> +	 * no point in computing any VRR state. Also some ICL machines
> +	 * (eg. HP Laptop 15-dw2xxx) hang if VRR timing registers are
> +	 * written while using an HDMI output, even if TRANS_DDI_FUNC_CTL
> +	 * has already been enabled. Skipping the state computation
> +	 * skips all writes to VRR timing registers.
> +	 */
> +	if (DISPLAY_VER(display) < 14 &&
> +	    intel_crtc_has_type(crtc_state, INTEL_OUTPUT_HDMI))
> +		return;

Hmm.. HDMI VRR came with native HDMI 2.1 support on Display 14+.

The pre-MTL HDMI enable sequences in Bspec don't have a VRR step, but it 
doesn't say explicitly that the VRR TG is not supported with HDMI before 
MTL.

In any case, skipping the VRR registers for this case makes sense.

LGTM.

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> +
>   	if (adjusted_mode->flags & DRM_MODE_FLAG_INTERLACE)
>   		return;
>   
