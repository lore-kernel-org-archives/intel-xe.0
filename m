Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08056606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 01:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VUUz9ajN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFDF010EB11;
	Tue,  8 Dec 2026 01:05:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 192BC10F6E7
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 01:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796691946; x=1828227946;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=cG16PjhxdZdIL0q88LI1T1VZ0jzZzSBXtlumi+ZV/vA=;
 b=VUUz9ajNKG8r6CLzdIAZjI4Bz4o8wEQUcpPnhRX7CHfV3vcTRM+opFvF
 ecF20pdmY2ULjDY7XebK5Lf0F1Va7cEMdc6N9UGoEAsjrpPSbUVlVcZTf
 +D/Hbtj5HFfmIC+dM9oufs5kJjNjR3CGqzHrqnjaq1B3ihu40dSo8dsDF
 DY+8iFAn/N/bIQ7tJJDfHr4rmaPiFWCE51FND1YNFwz0SrNkTM7h9warP
 j9PVMpWpbLmKsk+wJF8yNXAFP1JXIHIJ1hm0y5NX8aq7xaC3R2nAOAJmX
 vNMSFstns1IIGGbEtGo2Wm8icgab8iS8b4ZN84Tv3ZLirFztMOM3X5NUc w==;
X-CSE-ConnectionGUID: rQdISV4lSVGAU/maC9+XCw==
X-CSE-MsgGUID: b6bAB+M5RzGCVxAe0b7/0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5533142"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5533142"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 17:05:44 -0800
X-CSE-ConnectionGUID: 5J1j9DykQLmVyQK7Mqo58Q==
X-CSE-MsgGUID: 4eoQiURBTVKoF3kKj7NDtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16813666"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 17:05:43 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:05:43 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 17:05:43 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.26) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:05:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k42xO2Z8OUnjUaJRVl4SLFjvDfB7fjYEqfCIAWqFhEVnRaoxo1k+iRkgKQ32oLAI3APuzucUy0lC9jH/UVItQR6WwTYmevYuP6QJaQNIwObH8TkmjCxYOszoEaEeI19QR875g8G+xqGpaBQ2h7yn5ixT/6actucQBT1QhwOFwtPtRYKz0I3JuRUnDwv/V5vWS2Cn9UmteECZTtlvk+7m+bY11yeJ1pkEKXXpFjdms9xw9JTsYSIv3q6I4h7Vs1MKIiasnZnkMaGmiSA+Nrjtk+9aulhqzYvIH6m177eFaMQAwvEYUquuX1f+dKXpFYPQErNDWXzL2YlZ/nBGiEOO+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cG16PjhxdZdIL0q88LI1T1VZ0jzZzSBXtlumi+ZV/vA=;
 b=W10PioX+lYXeZAzi++fHsLxJEq9+4VZQYvFwjZh3s+VYJ2cFUidxfhReucDRMRwvLuLigosrSqUip+Yu93UQQ7GBhNHY7RuCeZ1AoBSdCEAfPtMF+52NwowzAfumj8s904L+n2nYpyhFxldhpnpihSow81WE/VNlb4BnJipBH9Fl5Ey4/BRdcKhxyg0/u4aA0GZopLoPZxXYzFg40hIdWkfRiYkcgxeT2m076bgN/iy+L7LYBWLc74oWKHF9F+042te2ym1VaM/Xj0KRB5QiYXtDIDWcbyOmgot9DYK25p22X7jO7orQ6wm4d8NFyJzc29bjgKMG5E+kdgsrwdHoeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by BN9PR11MB5290.namprd11.prod.outlook.com (2603:10b6:408:137::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 01:05:40 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:05:40 +0000
Message-ID: <09158dad-ee71-47e1-9457-93ee0d3ea531@intel.com>
Date: Mon, 7 Dec 2026 17:05:38 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 00/11] Enable GuC log and debug error state capture for VF
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
References: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY3PR05CA0004.namprd05.prod.outlook.com
 (2603:10b6:a03:254::9) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|BN9PR11MB5290:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f6e9a61-8791-4c7a-ecad-08df54c76051
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|5023799004|11063799006|6133799003|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3rB5uSNqFOdGQDmNmVTF35w57jGv7zoVxYjdPzpMqnG+P6oIwUCgPB9qKy0ZnPtkv1yPsoAVt3poLdVoXROEwuHyNu/8zkXEdFKnL8rEC2WGieCrl4kmlvzG0deQ7aFfp/Tn8Rc7eiQwLFfAPwcNKKn1YAbLoMjIc8KSr/LoGIS0RLsW2dskX0PUQvfhiifjVMlzEfmboWMjIl7vzOHThnBz1nDGeYV+tJf67k6lxOzptzi9RClU5O7Luf2HAx15iAWnU++90oCqMUcuJbQ0/Yx5FheGihGA5L1Em7zu1g5lnjebwX5hxfN3ah6SRDmeG7cBmiL1B3MOHG1yWe1d/ithquH87uTN7vX5MdRRZySMUiRCwVfNOea9m4ckmNglMhW5eFfK6zdFBZEyuyJOmXrnKpnReL0ysMCeI2eRi929n+ruxeSYdkCcEViSlNQrhJr9TjCDWxOw/NBUXcmGsbjNcbLJQNBFR5EFnuvrGfHWJUWCFJV+CKvk667v745ImGIVJwFpcpaky9A/jzgdYXUMh8gG56ligl1YDwS242cSoKkt5AJ587icKj1DQwyz8eIqol5OqG61Iq7oysqm/pmwqmsLnqpV0HjWz7w4zCe7yraBjOKhZCFG66rRIamWqovWFDsxeXoalm8kib0TBmMp9YdVbmtkowe0T31PHs8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(261009221227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z0xWbmRzSjJNN3dUYzlKZFdKdEdoMXI0SmNWN3kybDUyY0w2NEVmWkh2d3BF?=
 =?utf-8?B?REIyN1U3by96V2xBWnh2bjRLeGhOT2VCaHMwUnJ4RzV4Z1NPY2ZXdllKV1E0?=
 =?utf-8?B?c25pVFVYdnRXTmNSaWhNSks2T0ZkMEJiYWEvY2Z0OUxWRHd6VHVYUkdESlpr?=
 =?utf-8?B?b0lZcit4TFI2RU9oYUJvZ0dkWTN6WVdud0FORTdDUVZOdFRQMnZkeWpyUlNM?=
 =?utf-8?B?N0pmUXhzemJuckorOHZMVzl0T3BhT0xnems0WUlCNStUdWFxWXlqZ3lQVEFi?=
 =?utf-8?B?azVJcmRBcjJUVVlhRXF0dVZmbzdZM0tBc3NhV2FXQ3ZjNHFqSElFZ0pOK21x?=
 =?utf-8?B?SDQzN09QV0htbGJ4MlltZjdmMXNGOXdLYU85eEVTZitZOXdQNzl0dWJtL29o?=
 =?utf-8?B?V3BoUUlQSE4vbGJRcFB0ZUdqNXhWQTRlRkVLRVZPTjZ1ZHp4UHJlZG5zb01E?=
 =?utf-8?B?MmxQRU9ZUlBLbG9LQkhxaTArOFlERllXcmZHaGtaWlB3cHhXSktwelRZeXVW?=
 =?utf-8?B?djZURnN4R2hnVEJuS1dWeUFOV3JyZ0ZkVlRYUmx4ckNLTStLUFVCeW4vNks3?=
 =?utf-8?B?dFVGVWJERmhoU1kvaUZ1OHBYZlpQRU5QamJyTloxWHpkQnJtdE93SlpIRUZI?=
 =?utf-8?B?UEVrcDZnZTdYanI2YlIzOFZrakgyT0k5M1RhcFpKY3h3NFlkNk9DeDlqZmRa?=
 =?utf-8?B?ODFuNXIxc2ZJMHBieG12VnFIOWJhY21XK3Uwc21razlwaVZKQXVRSkJ6Vmty?=
 =?utf-8?B?eU5MYi94WDlPc1FXNm5zSk5Qd0V2cHVReDloOWVuTEtmcGVXRXVrVkFnUVQr?=
 =?utf-8?B?QUFDcnA3RE45WllUV3FvcmxwWWJMTmE4Tkc4aFdQOUZraldpTnRFMDQ0R0ZZ?=
 =?utf-8?B?bC94bHZ2aTlKRUI3cUswVGxkUlQxOEpJL1Z1RHJNVjNTNmp2dEZ6RFhhSFZC?=
 =?utf-8?B?a3ZFSG5UUkxXbzhvOW9XaUZCcm1TWFRldHhHYjBKaFcwOVord2xzNUxIT3V4?=
 =?utf-8?B?TWt4c0tzK1ltU3F3d2cwY0NlVG5uOHZjVkN3L2VIRFRLSjJBdXJQaG1uYk0v?=
 =?utf-8?B?UklsSmwyS0FKaWxneHU3Um9wRkQvT3hxa0lSeGM2WjhoaUdMWUxTdkhJaUQ4?=
 =?utf-8?B?VWdCRkVkOHd1eWJROUdIUHdvQ0xIVVdkV3RZQ2hpU1JMeDQxZlNEM01nSk42?=
 =?utf-8?B?TytoYVdHS1pFU3VMSUowakdWaFJJQlE1UUhYODZwblYzYWcvUnNFVmpRV1BX?=
 =?utf-8?B?Wm11OHZjZ01iZWFKSXNMaTVhRllGR2NLVWRsWFZURkpVc0JGUVdrMVBrNTkv?=
 =?utf-8?B?WDRyRjkxT1F4SlBFSnlRelRaQ0hPakZPUUxOanppek91VGFPMWtQU3Q1NHBX?=
 =?utf-8?B?SWZuRVFJYWVnTXFHZG03V2xQcUdDSHFMdERlRmRkWnFKbVFmdk5rbFd1T1E4?=
 =?utf-8?B?UVFVb3JNU3ptSzR6NTJHbW16bTZteWUwQVRtSDJ5UUhpbUpJdjZzY2EvWnF0?=
 =?utf-8?B?VEVkUDRPY0xzRUthWHVGV0xSVTYxTmMyVGZiSXhMWE9ZcGtIc01nZjdaMCtH?=
 =?utf-8?B?K1BsamhUTHNtOFBwa3pIbFJvNWViMVRHQTRlWGJFc2ZkYVBnRUh3SHk5bVY5?=
 =?utf-8?B?ditKcVdYYmJuZzh5Slg4eWg3eTdEa0hDZFN0bFBCOWVJa2YvSHVvdFg5TFpY?=
 =?utf-8?B?RzBSK3NlTkFwY0dVNXhSejVwZGRrdHZYejZuZE9obUFEczR0bzZkRm8zKy94?=
 =?utf-8?B?R0dRelM2RkYvVk1BTVNHSkNJR3lPNXJjaE1oT0srY0JGT3lROTh1c3ZFeEVy?=
 =?utf-8?B?bGpCRnNacnVhanFVVzU2TDdQcm1GbUc0ZnN5UEc0TnhCUURMWmtyLzhOR0lz?=
 =?utf-8?B?NTdMeTZFdmpIR3RTanQ4Y0VwSkNiVjFoa2FHTTh6WXkrcWNYUmVmeEt6L0V4?=
 =?utf-8?B?T0p2cUZvR21IS2RIZ0dLL01Eeno2ZDNubHZ4bUE1SVdqNSsvTlhFaG13OFBV?=
 =?utf-8?B?dXRTQmR0ZUZubzJ1YndEeS9tNkpWOStXUGhEbCtBWCtsOURodGloaWhkbXN2?=
 =?utf-8?B?K2pQZXBDdlRheW5UR25HaEFkdi9IKzdmekNWTTVqY3VTUFFTcjdhSWgvd0dX?=
 =?utf-8?B?bkpLT2Y5WTY1ZTErUFdnaG4yUEUxUVlxQVVHc0F2anRGY3lZQVVPYzhmNFBR?=
 =?utf-8?B?V2VpZ0hFN3NhU1ZpTGlRRzFOMHdQRUpuSzVVeHQ2a0h5MjUxRzBKazAwdWpU?=
 =?utf-8?B?NzJZWHB5OVlsK3JrNEhEdFRnK2JBdkZkeTNhbDcxQWJ5bldxTDZMaER1clV4?=
 =?utf-8?B?WDdmZDdoMmc3amprTXpiYUh6SmpkQW5XaUVzVFpuQ2ZwS1dMWkxabStsZm5Q?=
 =?utf-8?Q?T5/B3Kmfv56JD2FY=3D?=
X-Exchange-RoutingPolicyChecked: EjxDtPGauVq0XhbQmOoMsvAiQjybht4nsHh+GG53nSFQ6yCnp2JJ9vUg7kc4fQJQdiilGC/l/DyUHr9wIOJchnOM3/SfqILyi2IgFin6EJJ/xTa1yzEtkYMfFYd0TkbmbpkpVbvGqZX4E3XoFcbZoti0yp8v97PDUa1gC5BYRkNH7pGXLdoaK3Zv9mNR7hbKguvuu26IavFZpTEH6khRgMJdbovb0NfutwMPVWTZYyF1pOiRq5pr3Im2g4iBDFyI4B4q1PRNwzM4fRj3OH4iWkfguWp0nIjl59FeeFMddU0T2qI7KU+yaKbQQgEZTt6vqy7CYmCudn+Yxpn/pKt1Cw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f6e9a61-8791-4c7a-ecad-08df54c76051
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:05:40.2336 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1hLMqgGGP/jyxnUU5xKQNgAjRpwe0jTYDc7/Jk/AIebiZIZfVLJMyB8LSlraKDjN9w7lvPOs4ZXwZ/uS7vr6tXQt7FwK4ig+N8EfHTls6qA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR11MB5290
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



On 12/4/2026 6:47 AM, Satyanarayana K V P wrote:
> We do not have any infrastructure to debug critical isues from VF. This
> series adds support to capture guc log and debug error state capture from
> VF.
>
> VF KMD queries sizes of BOs required for GuC log and debug state capture
> and allocates them accordingly. Then it registers these BOs with the GuC
> so that the GuC can write log and debug state information into them.
>
> GuC log can be queried by user on demand, but debug state capture is
> typically triggered by specific error events.
>
> The GuC version is still unknown where this support will be available but,
> for now it is assumed the Guc version 70.84.0 supports it which is not
> correct. The version will be updated once the correct GuC version supporting
> this feature is known.
>
> This series is sent for early review comments and for pre-merge results.

I've left a bunch of high-level comments across the patches, but overall 
I think that the series could use a bit of shuffling, because there is a 
decent amount of code added in the early patches without it being used 
and without any explanation on how it's expected to be used.
As an example, the init code is added early but only activated in in 
patch 8 when guc_init_vf is introduced; for this specific case, I'd 
suggest to rework the order so that guc_init_vf is introduced first 
without doing anything new and then when VF support is added for the new 
features you can add the call to guc_init_vf  in that same patch. More 
generally, I'd suggest to either add the code when it is used or to add 
better explanations on how it is expected to be used.

Daniele

>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>
> Satyanarayana K V P (11):
>    drm/xe/pf: Allow VF access to GuC timestamp registers
>    drm/xe/vf: Enable VF debug logging only on supported GUC versions
>    drm/xe/guc: Add KLV definitions for GuC log and debug state capture
>    drm/xe/pf: Enable VF debug logging only on supported GUC versions
>    drm/xe/pf: Enable VF Guc log and debug state capture
>    drm/xe/vf: Query and allocate VF GuC log and debug capture buffers
>    drm/xe/vf: Register VF GuC log and debug state capture buffers
>    drm/xe/vf: Initialize GuC logging buffers during GuC setup
>    drm/xe/guc: Register VF-accessible registers for error capture
>    drm/xe/guc: Handle GuC debug state capture notifications for VF
>    drm/xe/guc: Process VF GuC error state captures
>
>   drivers/gpu/drm/xe/abi/guc_actions_abi.h    |   4 +
>   drivers/gpu/drm/xe/abi/guc_klvs_abi.h       |  56 +++++-
>   drivers/gpu/drm/xe/abi/guc_log_abi.h        |  97 ++++++++-
>   drivers/gpu/drm/xe/xe_devcoredump.c         |   4 +
>   drivers/gpu/drm/xe/xe_gt_sriov_pf.c         |  15 ++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c  |  30 +++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h  |   4 +
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h |  15 ++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c |   2 +
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h   |  11 ++
>   drivers/gpu/drm/xe/xe_gt_sriov_vf.c         |  72 +++++++
>   drivers/gpu/drm/xe/xe_gt_sriov_vf.h         |   7 +
>   drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h   |  12 ++
>   drivers/gpu/drm/xe/xe_guc.c                 |  72 ++++++-
>   drivers/gpu/drm/xe/xe_guc_ads.c             |  71 ++++++-
>   drivers/gpu/drm/xe/xe_guc_ads.h             |   2 +
>   drivers/gpu/drm/xe/xe_guc_capture.c         | 162 ++++++++++++++--
>   drivers/gpu/drm/xe/xe_guc_capture.h         |   1 +
>   drivers/gpu/drm/xe/xe_guc_ct.c              |   7 +
>   drivers/gpu/drm/xe/xe_guc_debugfs.c         |  35 ++++
>   drivers/gpu/drm/xe/xe_guc_log.c             | 205 +++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_guc_log.h             |   6 +
>   drivers/gpu/drm/xe/xe_guc_log_types.h       |   6 +
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.c  |  22 +++
>   drivers/gpu/drm/xe/xe_sriov_vf.c            |  31 +++
>   drivers/gpu/drm/xe/xe_sriov_vf.h            |   2 +
>   drivers/gpu/drm/xe/xe_sriov_vf_types.h      |   9 +
>   drivers/gpu/drm/xe/xe_uc.c                  |  10 +
>   28 files changed, 939 insertions(+), 31 deletions(-)
>

