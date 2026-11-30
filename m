Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9F9606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 11:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l0GRqWqd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1078D10E26B;
	Mon, 30 Nov 2026 11:23:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A96ED10E2D2
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 11:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796037794; x=1827573794;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=78Szr3Z0QXglFh5DzBkQUKcvlH465t/qMRpl/3/NDpU=;
 b=l0GRqWqdEbdogXZPJZoTFZ8Q+H5XO/XBAp9+Ex0CfnAIuTTZBTyizB54
 9vuNmRwyo57kry1kY0hldDQWqcOyB4yzryQLQxlllFYqnV8RtXc9FTPU/
 0ZWwEWEjlD4EAn2ub7bl8zAJpAmSU7vB47J1liIJ6aeZMQDYA1gCTAZlK
 MmKfIbfeIlDpWSY6hvgSf6/5NvmysDMPYRgTRubAjOu+UeKDzt0Jl/OSc
 3oiUTy0u0jNHTA2yQZwrOj/3or0emXiZiOd82HSiTdisG8U1OgLVOMk2K
 deY+bVGQZb/y/hVnd7FGJvtErDKieur788f/FajFaXmJr986qqVtA3qPL g==;
X-CSE-ConnectionGUID: KIKJaEhkS82PLRkgMxDtFw==
X-CSE-MsgGUID: CZXAf3ffS/axM4nElkw9iQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4768306"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4768306"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 03:23:13 -0800
X-CSE-ConnectionGUID: Sv0Th2m/TxKDI6IVFiBx5Q==
X-CSE-MsgGUID: u9UQwe+0T5C9A5VfALj0YA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="14916620"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 03:23:13 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:23:12 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 03:23:12 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.13) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:23:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y3FxKJxbuOi/Z4LsmsY2ILFAocM+n2V9hBUO1duEyPPmVqbZBeeSxm/QuWLGxBif9b//IHyT/IFTKFN5GGSSr2zZp9IkVmYJFZlx0b4LRveZOdB7zPO+syN+oGJM5a4+sk3LyKfoJ1rlwqoms/FhpOwsJ3ibk6WkSz6wCt5+CV8w0b4IYoy1pMGUd/y4+WxWF/pwPX6sVhDV5wk+HniCYrwnifYXLe04Ta93YUvsZuYvQrg+ryVEdjQ0aixUNeaR24d2DiIK7N4KPy4LFdxUEJMLbRG0Z1u9woU8FHewU0Z0jOzpEl4yhRv7B5+GPeErR1+zWRcEd00iVRaJQ4NF1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=78Szr3Z0QXglFh5DzBkQUKcvlH465t/qMRpl/3/NDpU=;
 b=SbLQDkxJVEc6SRoaLgNPA2um2+xwtls6Lnau8g/UxbtShAaBK/HPtRjQM4UXyid7h27IeQloPn4WkjXSaq8LzQ39AO7rlMAKKA+RWlw5O5RCffBwaKCVfqJvVMBgANT5VdGGwjBsrrDLHDr/sjzTA9jJ2hiH5k5Z8f/50Of/2DVHT6tSAEdJwymQ78Fwu5JmjdtvVXTjxmWgLb062uxCJrKcnIyWsqTcTWPk2sfoQ7Kq5C55Qz6qdy9w5qNtbBum4VFxf4yT3++LAAEmHahlj70AvPqGvq16fdjkf/HJRGi8T3OEGF8Uoqvs2t90mZZxVxgLPuh0KAwwrvm8rOEluA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by SA3PR11MB540622.namprd11.prod.outlook.com (2603:10b6:806:531::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 11:23:05 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 11:23:05 +0000
Message-ID: <b4de6ae6-608a-4882-bd39-0e844e955049@intel.com>
Date: Mon, 30 Nov 2026 16:52:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe: Unplug the drm device on probe failure
To: Raag Jadav <raag.jadav@intel.com>
CC: <matthew.brost@intel.com>, <thomas.hellstrom@linux.intel.com>,
 <jani.nikula@intel.com>, <rodrigo.vivi@intel.com>, <riana.tauro@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261126100446.2167521-1-raag.jadav@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <20261126100446.2167521-1-raag.jadav@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0144.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b9::11) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|SA3PR11MB540622:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b201926-612e-4b11-8ee5-08df4ed44d9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|6133799003|22082099003|18002099003|11063799006|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: +EM+I4a7ZdsK+1EEiDn8tst2XY0kFrASdPrmpIzey4xWLcTPfyJQKxVxUkM+Sbjvn+93QSybcfXNb4JyhQ3Vi2nkvAlwWFlxILmi3GRCm0v1mqTyHnY30ZqVOPDep9ZugtgMvFj1q4H4buux+zxd7Lq7ayvKGZ7YDxfzTiBkv9mXeGZ3b96j+wurhnVxmyU6klUyWWmz019pWb/5A19Yk/QhOITKzt8WI2Aqc7DgtbORNCKtbrej9YVKhoFB5/cYfhkCo9i8K+L0cbEk+jpFgDEmZLosJ0fOKTmswtoJpQferoHUEawI9u8CI6x89iWw5iDCIttmZM6vyWpZ53N4nOwikxFqujl0LNb99XcasWT5bkNnxj9GNKmEmgdtj0OSSGU/ck9RRCrvpcw6L73qhS1+VVdIQxDwZaumk5pVbR7Kp/BrDcS7OmQy7TJHakeeLaAIZTVSKeYhX7UsjglufWJ363qetAr6uca0M7Hev9jYY7U4SujV5U/gI3VMDT3wT1+XvmS8hwFW9SyXHWdBVeKzTCY6kBDacsERox9fFYfQQ+AJu0TphQ3Tlya7kASiAUUEvzlZrqLaOyOIVr+iznhhXyxj99SWZDBWjZZa/hGzRyvq72xQhCn+zsO/JrcGf1VJ77KG+1wWkX+aMbAMW0MFXa6NYJ3HUsOzcO3ZZVE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(6133799003)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VTBWZGEzSDAzVm5hQ21NK1lTV0pnR2lDUGxIZWdvaitiQUJsT2hadmlCazF1?=
 =?utf-8?B?YVlkR2hmNmJsL2gvWmdib25hYitDTmJZQWlOMmRDK3pvUFRNem8zdjR2RFFn?=
 =?utf-8?B?eWI5Uk1MeWhaaFdYNGs4bTJ3amNWVHI0Z3hzcmQ0OTV6NFR1TGpXOWJsNEd0?=
 =?utf-8?B?V2FXbkd2TDNOb2xOVjk0WDh4M3hqU05OOXkvdHY0c25POVFyRHZ0SGNJRWVZ?=
 =?utf-8?B?YmlHTUhNajNvazJET2dIaGZidUhmNFdGQkNzWEV4T01reTNqZnp4VmhKVEVR?=
 =?utf-8?B?Q1B6Y1dQVkVwRzZ2NXMyMnM1V2lBM25GdWxhSkdDZ1NndWUzSVZmRnAwSUx5?=
 =?utf-8?B?N3BISXp0WlV0a2ZhaFA4WHdhWmk1WUNXSFNTYS9WbUFmN2dvZTZsWWp3cEhq?=
 =?utf-8?B?Z3plRUJEYXlRcktac0hmYjliRnZSUlRJaitqOVI0ODhMWmlBWTd4UXVuWkIx?=
 =?utf-8?B?dGg4VFhPTDlDOUJZOFB2elZxNjExNksyZWc0VVZwcGdpL0V2UEU1RGMvVXMy?=
 =?utf-8?B?aFhoMXdWRU5leS9qLzRZYXZtcFNYVjM3a0dkUks5ajFIZ3h6Rk1rU3NieSt6?=
 =?utf-8?B?dE4rZXYraGRaWmNOb2Ntbm0wWWJpZGo4OUhhcnRpVVRIbmJ2aFd5b1l1MVJq?=
 =?utf-8?B?SzBZVUZ5U1V6dTZ2U2NlY3pmeVRyMkpwOGVBNE83YVdPSTJhdlljZEFtVnJ1?=
 =?utf-8?B?cHdTQ2VmdWRCdW1YWmlZL3dEUG5Oak1mUXpFbld4ckdHZkJjbnVuRFpqeGVK?=
 =?utf-8?B?NkdYQVF4Z0habmppVHJ0cWkrbzNDVkM4bjRVSHQzUklhWGZZT1ZpbXJFN3ZN?=
 =?utf-8?B?SjViZzFyUlpac0FZN2llcGtqdEgwWU5tbzdxU0xQenYwZGZRd1hIRXlqcGlO?=
 =?utf-8?B?eGcweVJodStwV29aME5xczVzcGpYY2dJZUhOdjU1QXI2eUJYQWxGT0RaY2FC?=
 =?utf-8?B?NjhsZ3ltNE9tSy9wNlg4dWxpN3JSZ0E1NlRlZG5WbFhnWGVuVVpwK2xCVmZv?=
 =?utf-8?B?aEhzTjFIQitRZHdkREh6MVRKbE84d05admhFYnNiV01JdjdmNnI2RWhxc1gy?=
 =?utf-8?B?eC9nV1dLVWxJUFNvM0VaeFR0dmorODluMFBScGluUytYZTk4b0gzMTEySUpz?=
 =?utf-8?B?TE02Y0EyV2YzcWM2S0d6M0dDNmU5RTRqWld3SXlwemc5VXcwcnZBcEg0anVw?=
 =?utf-8?B?TDZpMGRqNU8zYXpOdDQ5WjIvalprUzVraVludzY4bWhjK1hwYmltUFVnYmw2?=
 =?utf-8?B?VHdZSFA1d2gwbEZvcTJQd1ZPQzVocnVITitqQmFGRE5LdHdRSEoyd1pJdFpG?=
 =?utf-8?B?QmRoMXRyTDg1RDcxYzJSOUJnaVhTTTR2dGNUZVdEamhWdUhrM3laWXBlS0xI?=
 =?utf-8?B?cTVSMUJPaHZCbFdrQU4yUlN1clNBb0MxUXdDWmhTeHh3bi9KdGlTU0hpVCtu?=
 =?utf-8?B?TG91cnB3V0RBdnR1cnVSWGxnZzdUNUpqYkp6RUdYVGM1U0JqdENIM1J0VFAz?=
 =?utf-8?B?MktzWFRJYU1BaXBlU2M2ZUw3am9tQXVTa25qNHBjN3pNTCtPQ2ZJclB3azV6?=
 =?utf-8?B?d3BHVDBWV3V5dU5VemlMWmdSRnoxUGF0Z2J6Nm1aWWhGWE1XVExpSnFKYVBV?=
 =?utf-8?B?cW5CRTVXeWN0Uk5GalBVMzI2QUtUNW1pRDk0M3VnQjlhdzZiVTVOaDd6VnlZ?=
 =?utf-8?B?MzZCa280aVloczdyU2t0eGpCdWFmTGJFUVVCaFYxdkdLSEdHeUNXT0JVYVIr?=
 =?utf-8?B?ZDZzZXpySXV5enNKUm53azZxakZhbWNqeUFUT20xdkJMRUVEcDArNDc5Mjc2?=
 =?utf-8?B?VUc2eGZuekk3RnkzYzVPdjZJdVQxUnZoMGNDclJLdnhGbnpETHRmd21ZZy91?=
 =?utf-8?B?WDdzM2Z1amlhQXpSOXpvSFl1V3ozN2VkWXgyQlI3NDdZbWYzcThtdCtvU3Vv?=
 =?utf-8?B?QXJ1MjlJbG9MUkxpY0JKbjdJb1h1UnZpbkdYUUloVDA4cGNxVnlBYldPK00r?=
 =?utf-8?B?d2daTHJ3cDErZEtydnpXMldmRmJOOEY4eVM0Z1ZNN2xiQlNwSzYwY0J2ZDZW?=
 =?utf-8?B?WFYvMjdtTU5iY1NSWEplMWVGVk44RmoyNU9oU1N2dmFpcXZWUSt3RHR5TGdu?=
 =?utf-8?B?eVc0dnpTUU5zUmZZZW9tUWNkcjB2ZC96eGhTV1d6RlhjQ1hPY2RJaVFpMGw5?=
 =?utf-8?B?K09CSzJlM0l4ZXhSWlJWTU5xSm42aFdROGZCUjF2R0h4ZlgxN3IwTWlrdGFh?=
 =?utf-8?B?SzhacWtVYm0vY0d4cnBoVGVkQWdxc0s4K1FhNnJ1Z2I0eHFjUnlYanJPVGhn?=
 =?utf-8?B?VFlQckpXeFFBMVdyaXVuMlIyZlM0YUk2SXBZLzFHWWpNeEYvVENPeVMraWZs?=
 =?utf-8?Q?dwjMZqjgVLSigMWA=3D?=
X-Exchange-RoutingPolicyChecked: aqkWeXWjspWgAFlRA1BC74Dl96GH4LCTAH5XjvwNvoUy5m+kJYB5eEiHNafyC0Q5dLImbFUH2uIv5FfgLuwbA2n7VpTbEdUzBNSOFAHithiIagSGQgDNPDBXBLPkKMnTZBQph3NFZLuIPOK7okeFWYESCoSji+jvxY7s+unrPjIcxaoLjOktBuw0pfOLzH5ACWebxYgaYOSz9K8+MJI9vLGq+Hw/H67cNf/OO9Zb1s93OArPI7bIPkP+vSkHx/mjC8yPkV2I5WewpQR5dbw7HC9G5o215t9qm5CFoJf3MPNlK5ZoTzoIveKQSRJN1VjlcJXRbtSgVQQYpZTY97x8ww==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b201926-612e-4b11-8ee5-08df4ed44d9c
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:23:05.5804 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: euGIl749m4qM15eu3UU7MFrdX9AYz8RLX3EXeo4vsqyjrVsy//q9129zS7DgTAbpnYcscX9peKmBPLeAEbrmj7mERzvKwaNi5vbiaSCNHek=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB540622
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


On 26-11-2026 03:34 pm, Raag Jadav wrote:
> Currently, xe_device_probe() failure unregisters the drm device
> but doesn't unplug it. This is problematic for code paths that rely
> on drm_dev_enter/exit() until the respective cleanup actions are
> triggered on probe failure.
>
> Explicitly unplug the drm device on probe failure and fix this.
>
> Fixes: 60bfb8baf8f0 ("drm/xe: Unregister drm device on probe error")
> Signed-off-by: Raag Jadav <raag.jadav@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_device.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index 36693df65594..fccb0eff54ee 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1132,7 +1132,7 @@ int xe_device_probe(struct xe_device *xe)
>   	xe_vsec_remove(xe);
>   err_unregister_display:
>   	xe_display_unregister(xe);
> -	drm_dev_unregister(&xe->drm);
> +	drm_dev_unplug(&xe->drm);
>   

Looks good to me!

Reviewed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

>   	return err;
>   }
