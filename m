Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD41606A693
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 12:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=McJ45jIc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02EFC10FA55;
	Tue,  8 Dec 2026 12:49:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA62610FA5C
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 12:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796734164; x=1828270164;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=EAb80a4N87cU8PVOBNhcHVkblYgBDvF1nwOxyH5/alM=;
 b=McJ45jIcKBwaz6dpsJwiX70HjNCoORpDSni5hQZQ1mMxu962Us+y9Gg2
 BIdptjkvvvaaTpe79wkMAjn3K+UXSmQHh8wzdsUM+SlDNTAFe3nMHe+OA
 GRWTQ4DLH7Rv+NkeT/Zek8AFhma0uGFw5VE23HeNQNZACp4ZSDotws+CJ
 fQbBkxY+P1yYPYRbOU45WQ15DlgQb1k/2y2/JwcqFwG2CumOL4X+v1fj0
 a8AXRnXZmWob11TJfGtZ/ZifZmtykLyNvMf2ZUzW34lNHk3OVSQUhq4pY
 EP/RvNwyQcUVsssHknmOd+ocxGss2BtV9rsbVBQODgontn7Exjk9ZVDqh Q==;
X-CSE-ConnectionGUID: ndIdu9M/SOe/zdjiJYzttQ==
X-CSE-MsgGUID: B6cj+ozDRlmojpfwQggNeg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5583167"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5583167"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:49:24 -0800
X-CSE-ConnectionGUID: psplvXZgRfmwkIjTQKO1fw==
X-CSE-MsgGUID: a7IRhWdmRAmuxDggbcOzgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16938545"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:49:23 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:49:22 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:49:22 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.57) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:49:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q9netPX9HpMxzPIeNORRTA9wprVhXF9/V20VKfyrP46ARiBrvLO8AXbvBs1V3TfxlJfoDaLeyBOdiB0k3FV5QIulwbyN/LZNwML1/0TO91UHFHb6exHuYmyIKdorcQj9LxPuFCdbtxE04RixGIunl+5F7ISvps2corpkRq1TN7aD5x4cyg/RL9eLCkMeY3Ebn6E673mtVELK2NEUZeFDGDsFsvpqL98HGTCcp5fQSEQJwRgEGeFBUjxzQHj1oWORZm0SH2o8oSskKwqfuVhr8rASuUCrQZLxT97s2DUhqMnaqdcdzuHXHDcskNb8ON/AgE075VYyEE7b9g+naDWS2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EAb80a4N87cU8PVOBNhcHVkblYgBDvF1nwOxyH5/alM=;
 b=ZJIaYbAsWORlKozT1yFksuECicYvKK7m23uc+GlQksKIIkfDIJR5VLuj9TkorVXikfmyBOyrqAM03PgaA8ZSaGADC+33ktJITPkr+L/r80G3xcl8UrL3MGzTnDopgudMye8oQAky1iMgH4rM9FMHAbqbHB3+y8EGJcKXxVDk1wVbeNgfjgHcQ4ig8NwiatRqEjzshF/fG2hwxj2X8WqbpgKCSgCgVVcwhDwcOSW6m4CXb6g2dlUuvU1v2UlJeJjtpfgJarOIB16/jl9eMaD/0HHV2HbEK95GCFvQsk7SKCrqyFIJdfifbyYs9DFt/eTr19utSvqeGsxf1yQdYVY3Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by PH8PR11MB6998.namprd11.prod.outlook.com
 (2603:10b6:510:222::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:49:20 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:49:20 +0000
Message-ID: <a1ec63f0-ee08-485a-bfec-1251421dacee@intel.com>
Date: Tue, 8 Dec 2026 18:19:12 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/15] drm/xe/hwmon: Use xe_pmt_read() for the PMT
 telemetry
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <michael.j.ruhl@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-20-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261203201003.2301159-20-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0149.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b9::14) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|PH8PR11MB6998:EE_
X-MS-Office365-Filtering-Correlation-Id: f2cb39e9-59c0-4983-490d-08df5529ad73
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022115727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: CS8MLQePEMZFJ9AQumWLEiYmVLudgFzgYbsVb3aCBtz5Vl6ATTBE8ALw93v8P1mLi5OcZ/rJ/9cKYiKB6oRnI3ye6CH5VdUvbylIk25ipDSU4a+EB68Lk69jIcq4eoFsB12IHlJjKne/NbHN0bMu1JSnC5+cv/iYBgyHmYmbVldbrcyEGr9cv1H98GLrSifprnZeKJzxfgINsHb8puFK7FtBqWAPFDj5yhh2B4CdZQC6fDSTz4I/E54e1fKOjGpAfGTKJH0TscaMEn5lXKriqYSdxc68qEAfc1cwwFtoHp/QRoZb6fQiBF32V+NBn9hZc+aDRHY1Yq2mQTKo0NMWtOyqrqtnPlqD+SFspkxaLclW5HMjQub/iMZSccJ+KFA08tCCHCH9hum+An1Ucf9gEjOvVRZK5Pgq8AqIk2YEMmLM8luw4HvDaQtP2TOuVcewFD9E7w+1KU/HciAmpoHmmsPtYuWCwbWrzoAvS+4cAScom+fhPA2MtXhwJptSR0xPdtv0g+WfPDA3NFzfqORiBuhD/jWtl4jIdg29JWrXwF3SjRcL9UXAOJFIoxvB5gWWyAHsPzWQVwxyGBpHgAT+BGdmXnEHbt81QVW0UbPvapTkrhG700FeNutbKfGecTwCnLryQVubfdrDp4Jzcv2VkVOCkzTPawCIaM9Vx60Ho88=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022115727099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cStUdUl4QTdYZVBYOHRGNU12eW5yNGRDZThuMHkzcjNFbDBkc3Y3Y3h1WXh0?=
 =?utf-8?B?dEtHT1hpekJTVXNRZWp0ZlM5c25ycTdoYzNwcFZkMnZ2NVNHQklSeXQzZDdT?=
 =?utf-8?B?S05xUVJiZDdMYmQ2QnZveFNjR296bU8zaDJhTjhBZGw1Vm9VUzFYRmVHcnYx?=
 =?utf-8?B?RG1hRFcxd0JnUmhYdkNkajRrZzdCWnY2ZkgvVitOVS9BWDJyZktvMmpCYnhS?=
 =?utf-8?B?bWppVmY3Q0tabkN3dXgwK3djWXIzMUZLeTlMMFdwSWFrTFBJc21wN2dFMUZo?=
 =?utf-8?B?YksvQWhyd2xTK09QOGR2UmY3aUE2azlTYkxUVDV5eW16cHpoV3JIKzRwMzBi?=
 =?utf-8?B?bjdNOFVMb1V5RjlCblhZNWhpanJPM05Fc0JWNHZNTlhNbWRTWnlMWG9TR0FJ?=
 =?utf-8?B?cXVlSHFMK1dXOGpVc3Nnb2ZwMFFJU1VlaXJkQ0VkVjZ1V2tsMmcvY3B5Tjl6?=
 =?utf-8?B?ZGF1OENDdG43dEhGaDdZcDJIWlJZU2w5b2R1MUt0bFJWSXY5QnZVQmUvdytq?=
 =?utf-8?B?NHF2a2lrN3NuMlA5Z3YyM3pLUkRxTEdVeDc2M01tMWFlQldabzZBbkZ4UE5t?=
 =?utf-8?B?TmwxR0NSZWp3WXhEN0RaYTE0citGbjFVaG1XUUE2VnlQZEdhYTRjWUpPbHQ5?=
 =?utf-8?B?Z3RtZ0hLT0FKSVNyeWtYUzdhNVd2ZURGQkZEc3JyN2tzWUFMV2JrZktQZ1Fx?=
 =?utf-8?B?c29VakZkaUdmMGJqQ3hhU2JOendDVzdwZmlNS2VjS0pvMUU4aFIzb1IwamEv?=
 =?utf-8?B?bURqQXZrSUZ0Uy9JRVVnUlVoZGM3Tm4yTUtnSS91QXJPeTUyUStMNDNDRzZt?=
 =?utf-8?B?OEJKTG1nTFlUZTlBQU1LOFMrRlNqK0lOVDlzdkxuVk1tMG9oMmtHa0FHM2Jz?=
 =?utf-8?B?K2Mvb25nSnhZVXN6eWdNUHVwSGxrNWg2eDEvZjhmbTRLYnhXTVkxbmtDZkFT?=
 =?utf-8?B?TTVTNGpYNmpLbDluNFFDZ0huRkNSTEJJTjFWSjNrb1pGOGRpM29tYjZINDFz?=
 =?utf-8?B?OGJrSGZzQXk4a3BOMXJQQ3l4REsycWxTYkVIZnFSalpuMnJWYm5pZ1JnY2dC?=
 =?utf-8?B?cWp1VWptOERwNGpvci9NcXAwejQ5VldCZE40Q2hkVTYvVWxVak8xeDhJSGov?=
 =?utf-8?B?ZWpQZXppZ1hhZjU4OElFaFM1NzR4OHlWOHFmQW1WMVpjenNMbER0NHY2K2dZ?=
 =?utf-8?B?WHdMck9uSHlOamtETmxzTE1qdi9DUGk4ZHlqbldEelA5NzBLaFdtSnlDZ3M4?=
 =?utf-8?B?dk9pYitYNW5weldocUQraXRPbjlpaWxpWnJkK25hb21qZElRb3NGVzNvYnJz?=
 =?utf-8?B?QU1GNXVlendRZkJyT3Y2VmZlSWZ0TEhDQ2gyb01Ra3pFQU5FVmVNdlkyNnFx?=
 =?utf-8?B?aHJtS3JBUERYdlZrTHJjVWVJcXRvWmxpYzhnRktJSE9SRUtGQkhHMFhBTGMr?=
 =?utf-8?B?eldMOGN5WjVIayt5dHlaTjJkK1lEQUpNSEdlRGdSRGVRdUNXNmJxb21uaEZM?=
 =?utf-8?B?QVBsZktJZUlMZHFKdStnU1ljajVscXdaL2xaeVp1WlhyeURsd0NKbGUxMUpv?=
 =?utf-8?B?dS9MWkdod3lKeGJ5Vll4TW5IYlJHZTFwenhpdkpDWmVYdjY3RTJaSmtTaEdP?=
 =?utf-8?B?TGJPMTFEQmhPNENMWUpzRzRYZXZ6bUhVeFhsOTNwcm9UNzY3M3NuK3EvMjVa?=
 =?utf-8?B?MlZVVWtodlN4RUxwZzduTitzaXFPVE5lbGNiWnplcEUyQ0d4QzRidlAyeldI?=
 =?utf-8?B?QzhveDg4dlpkNWdidy8vTjRjZHJER3o2TEtSZ3V2aFpQcUltT0NZNkdMaldj?=
 =?utf-8?B?anNiRFVIUm9zUmJENzNmUGREQ1dzUFlTelFVL3cvcDlsdEp2Wm9BbXVyeStn?=
 =?utf-8?B?ZE9ad0pUTHd3QUFPWlJReGhNSUtYbkNZdDBhd3pHTkFENWJUVFI4UFNDc3Ju?=
 =?utf-8?B?UjI4WVpIQzNzOUxtRG5JYW0yQ1VjSmVKUm94elo4dmF5ZHlWZkZQT1gvRVdM?=
 =?utf-8?B?VlhVTml6TXZIN3dxQUphK0xVZUZXSlRleklaZDBYdXFUR3planMrZ3ZTRzFm?=
 =?utf-8?B?bEFjZ2p1TTZDMzhGK1JJV1RRM2ZFOVowcWR1ajRxbG5rb2VIaW1pU1dlTTBj?=
 =?utf-8?B?UXZnZVplOC9hU3AxOFFabTYxSVNxODMyViswbzdubGo0VGNFN3dIUXYrc21j?=
 =?utf-8?B?djF6Z0I0ZHZCNXBUeFNXY1VZdWlvYzdXckpWQTJ5ZUduSGdEZ1dMOGJtMmNF?=
 =?utf-8?B?a0JnK1pRUXNUam5ZSTh2aUlSZTluRjJxZUVROVJJUnErSTRyVHdzTER4N0l1?=
 =?utf-8?B?QmE2VzJ0M3oxakNXaXV1clNtR0E2U1ZjTnVMVjBuSFNKcm1RL0MzZz09?=
X-Exchange-RoutingPolicyChecked: o1En7EtDwTtHXp+KEq0xTzdEpvHcTSvupBvjhSp0cDYAi7nnWUSguzKZS31ZQnEO2HJGTvLdZ8MsBpqOGO5bRDz9XImtSYeemMCt5JX/+vVY3jOc1K9UG76c0+1CUeOdxT+qoKUblOxIweTGBfKc5s8h0jLEtLdUMtLXvNEbwXWyUoOdwNYDIG3g0K2tkpEWsy7Hp2ccer33NqfGENIBNUnwE9XJlb4LvcbeEyCz1WX/euyqHBiB+KToPfKtv9Kjab0mfwDMb/6GQkQCXL5uRX2ZwTz9Fv9s7c5SDjC5YXzLWXWvOmPSNHvB/3yYJzHphH6MmFPCSjfnCfI2lVl0aA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f2cb39e9-59c0-4983-490d-08df5529ad73
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:49:20.5233 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: khYLgKVENx/vl+t636Ua65wranFVWV1m6NyGWC4SeY70TQaV207JRNxKOdRW+Mu0R8Tu3tMHIsezyMvmTV7iMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6998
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
> Read the BMG energy and fan PWM from the PUNIT telemetry with
> xe_pmt_read(), instead of getting the GUID first with
> xe_vsec_get_guid() and then calling xe_pmt_telem_read().
>
> No functional change.
>
> Cc: Karthik Poosa <karthik.poosa@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_hwmon.c | 23 +++++------------------
>   1 file changed, 5 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 152699801e05..e7406337e39e 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -805,16 +805,9 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
>   
>   	if (hwmon->xe->info.platform == XE_BATTLEMAGE) {
>   		u64 pmt_val;
> -		u32 guid;
>   
> -		ret = xe_vsec_get_guid(hwmon->xe, &guid);
> -		if (ret) {
> -			drm_warn(&hwmon->xe->drm, "PMT device is not available: %d\n", ret);
> -			*energy = 0;
> -			return ret;
> -		}
> -		ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid,
> -					&pmt_val, BMG_ENERGY_STATUS_PMT_OFFSET,	sizeof(pmt_val));
> +		ret = xe_pmt_read(hwmon->xe, XE_PMT_PUNIT, 0, BMG_ENERGY_STATUS_PMT_OFFSET,
> +				  &pmt_val, sizeof(pmt_val));
>   		if (ret != sizeof(pmt_val)) {
>   			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
>   			*energy = 0;
> @@ -2633,7 +2626,7 @@ static int xe_hwmon_get_active_table_pwm(struct xe_hwmon *hwmon, int channel, lo
>   static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *val)
>   {
>   	u64 pmt_val;
> -	u32 guid, pwm;
> +	u32 pwm;
>   	int ret;
>   
>   	lockdep_assert_held(&hwmon->hwmon_lock);
> @@ -2641,14 +2634,8 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
>   	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
>   		return -EOPNOTSUPP;
>   
> -	ret = xe_vsec_get_guid(hwmon->xe, &guid);
> -	if (ret) {
> -		xe_warn(hwmon->xe, "failed to read pwm, PMT unavailable: %d\n", ret);
> -		return ret;
> -	}
> -
> -	ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid, &pmt_val,
> -				BMG_FAN_PWM_PMT_OFFSET, sizeof(pmt_val));
> +	ret = xe_pmt_read(hwmon->xe, XE_PMT_PUNIT, 0, BMG_FAN_PWM_PMT_OFFSET,
> +			  &pmt_val, sizeof(pmt_val));
>   	if (ret != sizeof(pmt_val)) {
>   		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
>   		return ret < 0 ? ret : -EIO;

LGTM.

Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>

