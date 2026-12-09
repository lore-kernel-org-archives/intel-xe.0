Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69D2606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NSzGumHp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E83110E546;
	Wed,  9 Dec 2026 10:11:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D96C410E546
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796811065; x=1828347065;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=lGwXqUQMuGZ8t2OkcOyzVptYQv8CePTiztXd7NAJ4W4=;
 b=NSzGumHpir+PuFBGlksivv0JMJwkL0zRYR6H8BpVOxlS1Py1xZJYqoxl
 B6JzCmDl6IXShiCdps6FkTkuagS4FPimvqaP9A/i3eBMHB+rdPxJiwaUs
 PZqcn/w1PCqKze/1/8KUxyQJrTWSGBjqbv8Wl5NE8Uopo3PM+KKEJEF6m
 Uv0lZy/PQMvEEwmbc5oZXPNkhCSCFziuLwHZ3I3Ftj3L/n1ghfXiStCok
 6H97DPntbvZmh0l+4lOv2e/Xqu5valr4tZedYdN1tM0nbLXaBVBRVF5ad
 WtdALvaDGiC+5HQEwZso/zv8fhnQm4x4FCNskFrRTRvsSUkWaB94NJl5x g==;
X-CSE-ConnectionGUID: ucteu5L0Q3Oijd8q3snsCw==
X-CSE-MsgGUID: PMFVXVYPRw2rtcMrKrdGGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5787190"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5787190"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:11:04 -0800
X-CSE-ConnectionGUID: GKJBtEQKQuWvUmn7umtD+A==
X-CSE-MsgGUID: QFkDwtn2TFKxlCUYvtqnog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17186991"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:11:03 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:11:03 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 02:11:03 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.45)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:11:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gm5N1C0rXTPMXG1RcGtFeYRPvVzfa6gKy6MJmRgq9zDWPPReo06u6+4TPssAaUw+IMKDCSpe8JwuqjDIupdVYX6FTD9iXof43saLTgv3qPq0xWvgLPdoKoL7quIXWGM51V2oqiPpD7RuWEQLY1KhmnAKyItibyMmfgep0DpbxIsCTp8JAKyFXvn+XDvo7V3UORobtvboAG6g5N/uE++/lDPgS4qqJfBKqDrUFI0XYE/9xNvpO7D78RjYjnOFblTY0f7+9spLNzAqGlAvmYMz/EXnoaxJ4krQ5dN/vIziQeMi+lDnMJ+QBGsT74c6SH7B2qgasO+xrS/4zOyDplGUAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lGwXqUQMuGZ8t2OkcOyzVptYQv8CePTiztXd7NAJ4W4=;
 b=rrz6Up7IpPYkCarCjOnnbr2DdGMoeED3YdZ2NDmDOS2BO3BXgyKJyWBaM3nrYasQ+XcYCvsrpZqtH0nzWrBGBtL4dZfAnwuH84tMLKIw4f21+DVCLdQHWnnr5aWbE0n7X50m3pSoDQCE0867HvkvOLV3t9C74s0+XPDB7umJkfXYTf/jOS5m4HzkcBkVsYmpLTmWz/utSOkznTuNF4P9+lc8pdRf8IEGPIwN2dlnXx0ZEbKK/l5hYkoqT9b7K6Y2NbD7gMIpYSssGqAjn5uRMWlXY35YMLkpesuG4IB7H94YUWU9c0Pz+ADUkYTxIWIB2NhC9e0g/k0IA9Rf3t5cAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7955.namprd11.prod.outlook.com (2603:10b6:208:3dd::6)
 by LVUPR11MB9787.namprd11.prod.outlook.com (2603:10b6:408:39b::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:10:56 +0000
Received: from IA0PR11MB7955.namprd11.prod.outlook.com
 ([fe80::6021:79ca:45d2:ae46]) by IA0PR11MB7955.namprd11.prod.outlook.com
 ([fe80::6021:79ca:45d2:ae46%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 10:10:55 +0000
Message-ID: <959f65da-86c4-4163-9448-95dfeeac9b92@intel.com>
Date: Wed, 9 Dec 2026 15:40:41 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] drm/xe/ras: Skip reports for repeated DB-ECC errors
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>
References: <20261209100259.2440988-4-mallesh.koujalagi@intel.com>
 <20261209100259.2440988-6-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261209100259.2440988-6-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0074.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::8) To IA0PR11MB7955.namprd11.prod.outlook.com
 (2603:10b6:208:3dd::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7955:EE_|LVUPR11MB9787:EE_
X-MS-Office365-Filtering-Correlation-Id: 4772600c-df36-43cb-6011-08df55dcb6a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|4143699003|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: lDjlqnAKeVPU0HEoWrKuQ5dhX8z4MBDYg0f/jxVbR4yWX8a1JiZvsEwBlCDcrSPM5GV6rJhFDJCc0ST9aU1q7XDTlTslePrZ3GtsJhB5ifSR8+bqxOx/TbPZhKcgn+jYsdG1h7ZMMXoX6NcwfyaNvWbIPFud9JXSrijhBnnKOvC/70mSvjCZTrirFCJX9xASiQqYW2Nar4JJhvfcpKwGDMghIweYDrR7VuXcktmGRf43ukD5Kh2LAgubgxJZXTTavoyjorv1XGk7kqsRyWI8ftafRU149S8wzTb4QMSJFr59iGU1b6yFwLMsLc7XvxHa/r8Lf6EGfGqV6atcfKSz1KTeQFQcNsnZAyggbNl3BvIatN53Nc07WvCROSz/nFjv7uu1GxbetlW/eihoqXEUwtLgan9iO3FEprnjriIrvZYpdRKY8JpdFhmDwrz96w4/04a4aZqSKxonIMaEAd9BoFvtO2DIoefCKwkGmcLVbAV3JaoSXGkbLG3Jvkc7u20jX/Q7tF9e1xcm9Kjtz1fXyTpBI7SIjAgfKcsjdKQNzUESC9VU7sBU4+LNY7LwYwjLANiBfL8iT+erGNSspD+8OBWEmrmE/UMP5Ly9HVPZdNtCtm/jl5aB47wLm8rAGFlI2UEWyLv0U1k+Mi9vcmdRkCOSOcHfm22yHEiNZ89Zs4M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7955.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SG52TnhYK2FnQkpCdTVZUWxRdDUzaXhrR0NVK0pnbWhCenlSbmd0bVU2UEJ0?=
 =?utf-8?B?T2Q5Q3ltaHcyQWs5QmpIdThIbzYzS1crdTB3ODlqVC9XKyt0M1JPUnF0RE0w?=
 =?utf-8?B?dzZoTnZlMlU5Y2s1NGx3MEV3aXZCcXRPZXVNSlNKTU5LeitYYlNOd3dDQ2tO?=
 =?utf-8?B?YjZ4WDVwdVNmNnppOGVvRXc1T0djQi9KL2EvRWMrQVloREJjcUdTUDBNdGRZ?=
 =?utf-8?B?WncxSTlIVkcxK25vSkMxTUNNekRKNDZKaXNubkQ5NEU2ZENWeHNPUExZNTdp?=
 =?utf-8?B?UFhlVDZHNjNsOFNRY0hTQlVLdmtEYm02S1JrQkdWd204ZjFWQlh6YXpTb3VV?=
 =?utf-8?B?V1BLV1p0ZWFGamgzRE1wNmllSTB4b1Nkb0VlZGI2QVYwVlBadnUzbDIyMDhC?=
 =?utf-8?B?clRITkxidlFKQUFCaStYYVcwOEhRZCs3bTlBWGFYWkZMdGNRL2EzUTR2YzM1?=
 =?utf-8?B?TG8rd010VlM3NjJHQ1NjT0d1amZqRTF3SVV6TFJGQ0FxTVRBc1Q0bWxxdnRC?=
 =?utf-8?B?MW5lRkZvUWZLdWtoOEdDbUNNTzhTWDZrbitBSmRzRDNGb1BIMG0zM09mck0x?=
 =?utf-8?B?UnRqaU1tWHdEVHNNcjR6OHMvR05BYjZRNnNLNFRoQXdUK1M3UGlNOE51SUla?=
 =?utf-8?B?cmhxbzYvTzhtNHp1MThJV1ZTUzVXaDl6OURxWFZ4MmhBVlFLUDlMNXR6N0RR?=
 =?utf-8?B?UHA4cElUbWZtMWQvaXJyQ29nT0FFaEFXdU1qOGxyeUhtKzJYWWVxbk05c1dP?=
 =?utf-8?B?QjZmWjBnVGthU0hKNVc5KytUb2tmQXk2OW9lNlFWZENMQlFOUE1mQjU0QWRa?=
 =?utf-8?B?b05tOWUxSkkxT0NlZjBIS2kwc0I0RzYxMmRtRFJRTjRqK3Q3NGdkVVlNZ1la?=
 =?utf-8?B?UFBGemNyVDJ3cDN0cHl1TStYcEFRY0tkdU5QVHRFZEJ3ckVTVi9nRWg1aEFE?=
 =?utf-8?B?TkFHc3I2WnVTWUJ4ZjNtM1VxdG5PUFBFdGlIdHBNd3BqczBxcGd0VzBvZFh5?=
 =?utf-8?B?M0hoWmtZMks0Yzl6WFA0cWUyV1VJemhpNnI2eVA5cXFUeGMwSG5pSmdWV1Y0?=
 =?utf-8?B?R0pJYTdsVm1BQlkzbDVwdnFkSzN0Y2xVZm5jcHUrcE4wZDdhMXV2dktZUU11?=
 =?utf-8?B?ei85TkRrdkg5clFHanZMQm9TemxsNVRCVmxLNU45clJEd2taZG5tNXh0aTZw?=
 =?utf-8?B?RXd3bTlhbXU4ZlVZeGkxWEw4d2MzNHdWN3dwQlAyejR4NjViNEFPUjlFNlFJ?=
 =?utf-8?B?a3lka3FtV2FST1dVTVk0WTMvZDZCaFo4MTF3UWlzMWRVTlVBWkFVQ0Y1QWlH?=
 =?utf-8?B?K2g0aXVSWlBHWDZwZFd4SVhsR05XUHZqS2JrVzl4QTBnWGkwdmcyMlpWd3N2?=
 =?utf-8?B?LytGbDFaMUF3SFRIR2dCV3I3ZkVsS2lLQUdjdHlEbE1LZFdMS0N1K21nelVs?=
 =?utf-8?B?UkIrVkJFT1NuSzRyRldsRmdlVE1lY283cFREa0hSVnFXUmg2YXpYMGNxYzdM?=
 =?utf-8?B?TUdGSzlyUmFTcHZsdVhGa3pKNjhvZ0UzbmJaTUMrdHpvMHhaYk5aS2szS1NV?=
 =?utf-8?B?YTI3amxMQUJlcmU2cTB0RGRIdXY5Z2pCQ05iVWc3d0xJQktVRHpmMkxNWVVR?=
 =?utf-8?B?aWtlVjJtTW9nbE8wL0FzOTJ4a3FkS0RMakVKS2FlZWdOUFNxbU0yWWN3ajRN?=
 =?utf-8?B?dDhLTTBvZGh2U0JoRVZ2c1ErTndFS3c1OHpqNThmU2ZGdjZWZEtQb3BUMHlU?=
 =?utf-8?B?MmNyNWhLUTdRTUFYU2VvQ1pHZkxXWGtHMEIrUVFKWnViU2dLMTZyZzdwVEd2?=
 =?utf-8?B?UzJaeE9vYjVkcmFPTnNkaGhMSTZCM0owcXhHcnFZUFdnbkUyVG41b0NkTWVD?=
 =?utf-8?B?ODVlUFl5TWUvWjBaeTJaZG1KbUJiZ3UwSW1VUVJLUDc4Q05FalNxOHlDSW44?=
 =?utf-8?B?VThwZUN6TlRueXZuVDB4d08rT3FCbmdoUERJTXVjNE51a2t4bkNCc0haVmRO?=
 =?utf-8?B?T0dlUEtWR293bHVaVUZ4ZnJyeXQyUE8vUTl2czdSMlEzZEorNVZsd2h5ZUwy?=
 =?utf-8?B?Vzk3OTVQTTN2dGgxTGJXZm5lZXFCTVNuRCtzNTVmWGx0TytOeDdxUCtHQXV2?=
 =?utf-8?B?eU8veDdFNnFHNWJ1YVFLclhUdHRFZitZQU41Y1ZtcHdob0tab2pjSUJ2ZTdp?=
 =?utf-8?B?d29vQ0xOdEJsU2lZMlFHeTA1WlZKKy9TTThBbWxWcXE1a05qckNjMnhYQSs4?=
 =?utf-8?B?T1ZKaGRQZFI0elhmL0JId3k2RlZ6SjBjbXdSRnp6a2l6VEVFSmFsd3c0NUNp?=
 =?utf-8?B?bEYveVFkRGdVUGtCamZvbk9XMFR4SmxLZXBOdFEyMkI0bEZCdUVUUT09?=
X-Exchange-RoutingPolicyChecked: fFAF/A7C3kq3vKHwiybe8XLKGi4vbJ1b+BnJccuMgE+OX5s6W1tDU/GsY45qpIGpv/rXlLuERp8paX8hd2m+44f/MDVmU+HWD9r4Jhejzkkmb65nWhJAgrTY1KUumbpGqi2Hvc/uM6eqMNiwhUpqM7k3XcjL0gUGpXWy5Gwh86/PPgo5txRoZZhCOpbiNA2iNrq3YDcZY1kqnxL+Knx+00DxMGQ38iJ3lP5QMAw/14tagVQYadyg9UH45HzpDa10oD3mUyMU0OwSu8DYpJN4nlNCrjVLfNpfbiOjn4lGJX85QV40RUAjGA3YXQmxrzyAFcprBS6+q4w4Tx2dB/vCdQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4772600c-df36-43cb-6011-08df55dcb6a1
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7955.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:10:55.7074 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8UmNZbfsE/ONT6G8Uigq4icfalLLq2IHbPCSBV9sUOAOKfnT/P19LynWJzY/BMC6hG6gzTcJ9SrQFjSWUgXekQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR11MB9787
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 09-12-2026 15:33, Mallesh Koujalagi wrote:
> Repeated DB-ECC errors can be reported for pages that have already been
> hard-offlined. These reports are not actionable but still generate
> logs, CPER records, and DRM-RAS events.
>
> Suppress reporting when the repeated error is handled successfully.
> Continue to report failures so they remain visible.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Suggested-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
> v2:
> - Let the memory handler decide whether to skip the reports and send the
>    event after the handler. (Rodrigo)
> - Remove info log from xe_ras_process_errors(). (Riana)
>
> v3:
> - Set quiet flag in handle_page_offline(). (Riana)
> - Handle DRM-RAS event properly. (Sashiko)
>
> v4:
> - Use is_page_hard_offline() in xe_ras_process_errors(). (Riana)
>
> v5:
> - Add is_page_hard_offlined() function and remove first patch. (Riana)
> - Move xe_log_comp() CPER emit function in handle_page_offline().
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 33 ++++++++++++++++++++++-----------
>   1 file changed, 22 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 148353db5655..4c0ac21a114a 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -313,7 +313,8 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>   	return 0;
>   }
>   
> -static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw)
> +static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw,
> +			       struct xe_ras_error_class *counter)
>   {
>   	struct xe_ras_state *state = &xe->ras.state;
>   	enum xe_ras_page_action action;
> @@ -325,6 +326,12 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
>   		return -EINVAL;
>   	}
>   
> +	/* Suppress reports for already hard-offlined pages */
> +	if (counter && !xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT))
> +		xe_log_comp(xe, ras_sev_to_cper_sev(counter->common.severity), DEVICE_MEMORY,
> +			    counter, sizeof(*counter),
> +			    "Double-bit ECC error detected at sw address 0x%llx\n", page_address);
> +
>   	/* User policy set to disable page offlining */
>   	if (!xe_ras_get_enable_vram_page_offline(xe)) {
>   		action = XE_RAS_PAGE_ACTION_REMOVE;
> @@ -447,7 +454,7 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   				((struct xe_ras_offline_list_response *)resp)->max_entries;
>   
>   		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
> -			handle_page_offline(xe, common->page_addresses[i], notify_fw);
> +			handle_page_offline(xe, common->page_addresses[i], notify_fw, NULL);
>   			/* The pages are already offlined by firmware */
>   			if (!notify_fw) {
>   				index = common->page_addresses[i] >> XE_PTE_SHIFT;
> @@ -565,6 +572,17 @@ static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component
>   	xe_drm_ras_event(xe, drm_component, drm_severity, value);
>   }
>   
> +static bool is_page_hard_offlined(struct xe_device *xe, const struct xe_ras_error_array *arr)
> +{
> +	const struct xe_ras_memory_error *info = (const void *)arr->details;
> +
> +	return arr->counter.common.component == XE_RAS_COMP_DEVICE_MEMORY &&
> +	       info->category == XE_RAS_MEMORY_DB_ECC &&
> +	       IS_ALIGNED(info->sw_address, XE_PAGE_SIZE) &&
> +	       xe_ras_get_enable_vram_page_offline(xe) &&
> +	       xa_load(&xe->ras.state.offlined_pages, info->sw_address >> XE_PTE_SHIFT);
> +}
> +

Nit: too many comparisons.  Probably could've split some into a separate if

Either way
Reviewed-by: Riana Tauro <riana.tauro@intel.com>


>   static inline bool is_local_sw_error(u8 uncorr_type, u8 fault_code)
>   {
>   	return uncorr_type == LOCAL_UNCORR_ERROR &&
> @@ -690,11 +708,7 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   			break;
>   		}
>   
> -		ret = handle_page_offline(xe, info->sw_address, true);
> -		xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
> -			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
> -			    "Double-bit ECC error detected at sw address 0x%llx\n",
> -			    info->sw_address);
> +		ret = handle_page_offline(xe, info->sw_address, true, &arr->counter);
>   		/*
>   		 * Wedge the device with a bus reset for errors that require SBR to recover.
>   		 * TODO: Trigger SBR using pci_reset_bus
> @@ -908,11 +922,8 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
>   			if (!ras_counter_is_valid(xe, &arr->counter))
>   				continue;
>   
> -			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
> -				sev_to_str(severity));
> -
>   			/* Send event once per component */
> -			if (!(sent & BIT(component))) {
> +			if (!is_page_hard_offlined(xe, arr) && !(sent & BIT(component))) {
>   				sent |= BIT(component);
>   				ras_send_error_event(xe, severity, component);
>   			}
