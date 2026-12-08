Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD06606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 16:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sh32Dmcc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9736810FC98;
	Tue,  8 Dec 2026 16:08:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A9AB10FC99
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 16:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796746126; x=1828282126;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=w+kxFHU63aa8PY9aFMzgnfe8OORVH2J7UITK441h1sA=;
 b=Sh32DmccRjuWnS/JSoX/Feg5nckLSbUeAzOUOR0a5x94dZhAFxuNBqZD
 wd39DN9Zq2P+/5+zWM45A2CkdbYX4YgQUd2sLekI6l7CHGUnSaFxEGVc+
 Fa8bta5aMRUi3howv7hM5a0NUo53aU6wZlo3BkRvzAjfhftpa6fgZfqQ+
 kGOL/e8iAUg8+U2wX8JTzDBznzAq9/Z93GKbQ9SSJDbIon2HcRdXXRok7
 8A777MR/8pfFg/wYnA3jsJCw1msePizReayKBxh3RQlB7K4Z0Ubnh/HNQ
 DdrKRz1VI3kxf83JPzEgriKbEV3p4puZofZxkQl8OHlvqEVjIM5oCJytn Q==;
X-CSE-ConnectionGUID: LBG7+I25TfmYFjhRSJ9XPg==
X-CSE-MsgGUID: VP5atzxsQ3+RobROukKSKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5608421"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5608421"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:08:46 -0800
X-CSE-ConnectionGUID: teaffRHOQ8m9BIcYwjUnZA==
X-CSE-MsgGUID: ck5ol41wQ9CJBOrudsxQzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14910164"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:08:46 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:08:45 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 08:08:45 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.37) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:08:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OxuWAAzDq3jwZR6LOqwmPBosxLQgOZYW6bwikM8n/hKsN02xq37NQOrIHIviRMmqzp3J8JDb5o+vTOUOuMyUhxVZR02oYvVkIgKci07sU8yraruyjAhm5cWcPgjIUB8ccE+wZR6x3nDxGE+Blcpz87O1QNdV6FrKm0Ml1MTwHOPeNnyb9Y3IF1UUJyzmIJE3Av8pev74PXslybu0/L/qTuD8Po7apoSEdiv64aSxcS6SSfwE4gRRMFnG3g2nBGzfuxFlSj4btqK4um+ENiWhb4kyVo2rGII73vKmRQTRdqdHG0UKXrVSFbmF7PdLqKY3tbmscyGNEF3pktssdPj4nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w+kxFHU63aa8PY9aFMzgnfe8OORVH2J7UITK441h1sA=;
 b=dJtH6APTJdFnWb67cId7diqE9qBmo7QhBVOZa2ffBVN8gnvODT2mX71GiDsIkFqONq+IOtzuTwgakcB4eFU06lh0GepbHUazS3hDfWE3m920IhKu+tuO9/hRni5GlBGwAKxPTh2X0Da62nkvz/wKgkX0T7QXo4QrZmZb5CMkhAJ316HrwWuTs04MwjMR4h/peiAsc4i2DZ30p+fVJxVH/hAuYkXESRjk30ywy2jgsNvssynBRMMEVTaxAPCTeRtHi/b9jJndWLaA73ufO3m/ECSvfEc+XfFaU2Nw+6pxTbGYhOsiOj3nbjOEtvS2a9iO0aQdiEnuc6t46ljFBUoIYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by LVUPR11MB9566.namprd11.prod.outlook.com
 (2603:10b6:408:39e::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:08:36 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:08:36 +0000
Message-ID: <942ac0e2-f5cd-40de-8726-d187eacff4df@intel.com>
Date: Tue, 8 Dec 2026 21:38:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/15] drm/xe/vsec: Make xe_pmt_read() static
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <michael.j.ruhl@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-28-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261203201003.2301159-28-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0285.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21b::6) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|LVUPR11MB9566:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b61d1fe-c9db-4367-7acc-08df5545838b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: JBhnPLNa2P3FAHQwOev6E5vmzk5AEruLx3igr4e77DcFh7QI7luLDHpO4f0ZewenGt6MP2IBVzpQ/56ZsQNHBd21Udp3wmgzRC579T2zxFFEOegvLT/QhGIA0nV5+ax0VQL7lo4gK9GUMtdrhYhLik1ATziAMhyh02egJrh28cIgkCx5p9oXrpl1LtUhBZCejt0XimhG8uFMo63sbDsfhr8E8xYLpZvW/ijJyJYPV7F29Ur/Y9/JBge8v8o5VA1nbdKKIhHrn3njZhF/nTsnjVmrU2JcmtOOv+338KwiWhfFBmx/eUafkZMNRwtlXBbTRVbPaVIXvLZrjuOVJUW4I0oviqU7L4HBmTdTWhzvJ1QyoE+0nFK7pb2dDteY243hE73IhkDkO4jRkWuDRfJhmoC4g9s1ODmYI/6davumGPKViw9TnhlMi+n+dQj1x/4++ZHO4Pxmcv/dFXiIBpCptS42GoiF9zdbIumFqcFruMRvbtdZEmA6UiRlgNm9kQkENr/JetZJEvvvYZoiLZvS2Ck/z4Bl03QAi8tpEwrdYBzqwgPZZQ5X/8JGpWAGH9D4DajykUDsXZfjY0LWOmP1hzsIt7xUCZV/XLmzQNvgRVKs80Zg4oJH7nlLUzV2SZOpX3xiVnpQCM57mtphKiQJpsrT+52pImI0s5iFZWBdyY4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MkRBdjJaWW9WNUlUZnFrN0FKajJnZCt5ckVvTXB5VVA3NlNMV25xWUpVOEE0?=
 =?utf-8?B?clRTeEl2SE5wSjNOTUFxUnRjR25qYW1UUForVGgvR2tkeWUyQVVJVHE4Mll4?=
 =?utf-8?B?THBKRHhuMXowWUMwZ1BqZ2xrVCtDc0kyT0pQS3pKUXlMYTA5WlBEZXdmQ2Ir?=
 =?utf-8?B?QkRITmszR1lCRzhUaHZMVlk1N3VFZW1hL3FIOGliaXdDbGxFU3JiZC8zb1Nm?=
 =?utf-8?B?bFpjVDhnV1ZwY01OZlRCMUJ0UjBSZ0NQdEY1TlZ6bldSQjBvbmoxblFFdGQ0?=
 =?utf-8?B?SUdjcmh0M1c3djJnczE0Y0N6QkZoaU1ibjQ5OUdFdkh6Tmk4a1ZCd3o2SVpn?=
 =?utf-8?B?WG5OSDlmVk5zeDBoWVZEMURXVzhleEVLWTNpTjFsYWRodkFtSXdsSXBXcDVO?=
 =?utf-8?B?bnNVTnFua0lQNzg2Z1NQMnBwS3FaYjQ1RDNHbGdxUFIvYXFoY0ltQnpMVXpV?=
 =?utf-8?B?OWg0ZlRXR3ZNT0VlNW9PaktiNC9sZStCaGtkNmdUd1I0ZnpMek94Wm9GVUd5?=
 =?utf-8?B?aFBocXpoOG5XSTRtU1NQUHh2TXhLYVBuRklPRjNwR2FBZGhzWCtWbzhTZzNt?=
 =?utf-8?B?a05GS3JLTTV6cTY0YVZma1BhQmFoTitDYm5ISG5uMVJxdkIyNTNzUEVtR1Fh?=
 =?utf-8?B?VzNzYmxSZTJaQ1V2TGNSNDFJNGFpcnRYd3M5cHh1OE5ycHZsQ3dIRjNwU0Ji?=
 =?utf-8?B?OHptTXNxVTVPMU5vV1lITHpkT2JaQVRkc1YwQTY2Ymw3dUVVaFJ0S3JOZkhW?=
 =?utf-8?B?d09jQWV5WUNVYXJuSy9RZkdnYk5ZOVZzeXl5bW9jQldpVWFlVjdrcFQwdjIr?=
 =?utf-8?B?TzU3UXpNTHFOdnNZVzg1ZGZOc0ErUit1Zm1zQUYxcEh6eE1CVUFmSWVYS3Er?=
 =?utf-8?B?V05DT09OTXFGSFRRMC95ZVlVZ1NWN1FTdGlObjhieklJd3dQNytWL0lObUo4?=
 =?utf-8?B?blNESmx5UDVCQUcvMGJQWFF1dm53UVJqSkRiM1VkRTA5ZER1ZkdpMDFtbWZI?=
 =?utf-8?B?YWhWMWt6RHlmKy9kdEJleGRQVVAzb0ZkcFhkdm9WNVNRQXgrT1JrRFhpMyt4?=
 =?utf-8?B?c0Y2QnpCME1MN0pYSHlwNjU3Z3huR1N2WkJsZE5CcEFFdmtHOUhrVy9iZ3cx?=
 =?utf-8?B?K2wxbE1PeUgxYm4vaFBIWW5sME1WQVg5SE1DZVlIOVFmUyttd1Bvdk01dGtO?=
 =?utf-8?B?aW9IV3FsbS9UWXdGalVSSkc0YmJZWGN5eWtqNXN2NGtlNEpuL1FMOG9USTZZ?=
 =?utf-8?B?TGlERmZ3T3JNRmQzclJmc2FsdjJaU0h5ZWdFSE1WelgvSHZuRHpROEZYUk5P?=
 =?utf-8?B?cTN2TGZlNndwOHVPbWhVcmYvdkNJOElkQXNqcVVPNmtPMHMxZ2NOdmZuM3U5?=
 =?utf-8?B?RytMbXJqdGRFdEZodmpGTzFkdVpSbzMwQTJWMGM3RHMvUkkxcGVjNFJFbmlo?=
 =?utf-8?B?ZC9tQVNqd0RoWjNlYm43SjFBUDlJdEQ4VzhqUDIrSkxrTzFQSlZrQ0c4cnRn?=
 =?utf-8?B?ZGhxL0xoL3B6RHZVYWlnVG1lcjdVWWZ0WHdhMGM2NExPRm9TcW1iOXUrd0NI?=
 =?utf-8?B?MjZLbTRsckh1UkNhNDFEaVA3MERnYWVkcDhkUU10aVZXUEV1ZzRHTGxRTnJG?=
 =?utf-8?B?VHRMREdwS1BEbEdyaWxDd3pYVEM5a3k3K0x0WlQwQzZJTWVBUEpaNWRVNGJV?=
 =?utf-8?B?c0txRXZQclh0enhJaG5CcFZrdWR4YmY2TCtFdGtmMXo2Z0w0RGx4Y20xUmNS?=
 =?utf-8?B?Zm1aTWpvL0xtaURlSjNZSGRIRzd2MGZMQ25EM3E0TVhBTjJQeDFsWGphcGNW?=
 =?utf-8?B?OHRtakVmSHFuUk9MU0Izcm40YVQ3M1RuajdVM3BqWmc4RXVmVlZ1UFM5cnZv?=
 =?utf-8?B?ekkrN1hNN1V0WDN1OC9nb3k3NTlTaU9ueWxCemowTGpiYzlEUWt1anFEOC8w?=
 =?utf-8?B?bVBXaER0dGtnMG93eDJVeWhFd2U1V3JMYkdSbVpsSXJueWE0eEF3TSthdFZO?=
 =?utf-8?B?K04vN3BJdzRwb1pNV2dEdUw0TXZORUhJNlZuL1d6elJiTG16UUtwc1dhT2FT?=
 =?utf-8?B?M29xL3RxdE0wc2w4Wk03NTJhWVNSbzFoNkNqeUI2R2hjVkdIaUN5eXduYWhW?=
 =?utf-8?B?endFUGc1N2hHYkhLbXB4cCtxRCtWNG8yVGs4a0dIL3NNQk9mejBFYzJKTHZK?=
 =?utf-8?B?SGVuZXYzL3VZeVROSE5iVE5Pb3BrcGJnWWhiM0FKOU5GTHRwODVWS2JVMWcr?=
 =?utf-8?B?NStrOWlJdTlTczY5b1hvY0NCSVNUOTd2VzNzalVKK0tzUDJLMHR0ZmtTZmZ4?=
 =?utf-8?B?ekJwWll0RWtRV1djeXdFb3dTSE5MWWRlcHFMZ1pUVjcwSStjNWt1UT09?=
X-Exchange-RoutingPolicyChecked: HzxWYK/ApaMIi46dom7G/tgcN+0TgBWFyVabfK3ghQmziHr9yIi5TgdSfG/zT0SoH/FszyNioSL7YMczvYcvyDasHH56FUTwJjs84l+QlOG9bgicQuNSVKG7ko0mWnXZO640JQ7Ca/NvLOmfzk0/wC2llFQmYReiT8eLvhscgcpY0xpxS4qGQY1FpHS2SzQ2I4D084uN134Yc6VIvzlExhQulmxhFzD5Af6G2tFT1Do1f7KmZiRbRie+jckrHtQLlSLgovyK2BV8d31C2fdiEQYdvgC8iNEVlEzTTcB7JQkX/Yu/qYCC5AyXjb1fevYmj1QaR75JkqIO/sUhlNR9MA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b61d1fe-c9db-4367-7acc-08df5545838b
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:08:36.1162 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xyckorgk9ipBx6IMY391HCUtc2Cs/xO/RtyQ9dLo7zdX9871NGboVgSMDxXEn9L7NXilS/GUlu6Idnm76sxWnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR11MB9566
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


On 04-12-2026 01:40, Rodrigo Vivi wrote:
> xe_pmt_read_sample() is now the only user of xe_pmt_read(), so make it
> static.
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_vsec.c | 4 ++--
>   drivers/gpu/drm/xe/xe_vsec.h | 2 --
>   2 files changed, 2 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 82b9f356bd7d..2d3e05527f30 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -740,8 +740,8 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, enum xe_pmt_record record
>    * * count   number of bytes read on success
>    * * or any error from xe_pmt_telem_read()
>    */
> -int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
> -		u32 offset, u64 *data, u32 count)
> +static int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
> +		       u32 offset, u64 *data, u32 count)
>   {
>   	u32 guid;
>   	int ret;
> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index 1b595646f3bb..dea53a646bfd 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -68,8 +68,6 @@ enum xe_pmt_record {
>   void xe_vsec_init(struct xe_device *xe);
>   void xe_vsec_remove(struct xe_device *xe);
>   int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
> -int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
> -		u32 offset, u64 *data, u32 count);
>   int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
>   
>   #endif
you can do in patch 02 itself, in v2

Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
