Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A52606A335
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 20:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ikwxjYDV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D565B10FDE3;
	Tue,  8 Dec 2026 20:17:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5635E10FDE3
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 20:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796761074; x=1828297074;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=0h/xmrIO1JfsIy73gSPqYE32uU65R/kklsRFXgneiww=;
 b=ikwxjYDVdpmCjxfD0DU4tPChGj/e1KmEGZxpCyozzAtRqt/mBT4sYaHX
 Bn+Z4gSAZka5dYPtJ351dA5323ibayLE6FHv8YePwF012HUDphltyBC7G
 z1KcMYBFmXToPfXXqcPykVzdEhIN/P3MixK9zO4jsNOfp/DQhwoV1fk3r
 BSpIJV/Ux83IoEDFvDXlTqILuYAoKKo6JmfWIxqVDyg2Qef+6XhMwYQIu
 mbBVBYfMYGIb2TGE9ROlKGKSL6lpX4vIgoc7L7QzJb5bz8AZHyR/AuP0G
 Pf4sEEXH8Y4rOJ8t9F9D2Nyl5tA54+njZsZcNUxLX/tO0QK476Lme5MW2 A==;
X-CSE-ConnectionGUID: rwy+DACcT6Ko5Az8xXecDw==
X-CSE-MsgGUID: kuotn7lWTpOF/AV8G9AVkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5624040"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5624040"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 12:16:17 -0800
X-CSE-ConnectionGUID: 3QbUw0pUTGa3pJdVPjrLSw==
X-CSE-MsgGUID: o4FlA6vZSwSXt8iVZPTo1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16808110"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 12:16:17 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 12:16:15 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 12:16:15 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.14) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 12:16:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oMDTgIqUYbvSHaL85BQBKYVF93DRRTk/FPQDMWUl73hFgM8ngB0VjaZ8zbzazIOS0FoUaZffgoHjetAXboE54M84hExNF+xVp2uBkJZxEdPhQd8HIYbZyH0CzNNZ4LgP4gUBHg7eUlqoTDBz5DLLCEWDzW3kDhfWIE/9DPdFijXx/Bn9U99am7LHD2/wj/5ZbPrAUguIWvIUckYlXXn63/O0c+BQ0AnXnlwCSfVXHLkUs5s+UEaeM6zn3mPHlf1718AUSaO5+6ToOoRPKxD5H5CENm3rB+um156vZgLEdpYLSqw01dkAcdVqetuNXi/JPKshT4XkMnMsa3p/RZle9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0h/xmrIO1JfsIy73gSPqYE32uU65R/kklsRFXgneiww=;
 b=PLlltT3D+YQfiiirSHbD4KAIwo5d766A6+m0RZl81PQroh35kmlEqHyf6xBQBmtcGIPl4BOpEwkE+UN70wfGXlxZ/RDOrJ5fKKpbiTxJ2Uc/qRNkFKh2E6jCav0lGglPR8vQvQeC53sl+z+FaW7Urek71i1zLaE8Dj2mh4V6t5+GoKrAjGXNfdBnf+KzoOqT87jDPfabaYm7ihj9C57uGxQYWv/4K8+M5uAI18qBokawU20Um9Eq9IIvlsfXMbnOHQQK6yDwBoycMiOAu5w9hpo6iWERCDZ1fyaLoFJDQrQoHdGgj6bF66paU7AdQtRz9zdm++o1JsQZqW7uCXVNIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH7PR11MB6403.namprd11.prod.outlook.com (2603:10b6:510:1f9::9)
 by PH7PR11MB5767.namprd11.prod.outlook.com (2603:10b6:510:13a::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 20:16:06 +0000
Received: from PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7]) by PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 20:16:06 +0000
Message-ID: <7969d077-9b91-43dd-b00d-c4f483e9b22b@intel.com>
Date: Wed, 9 Dec 2026 01:45:58 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 2/2] drm/xe: Add sysfs to disable RPe
To: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: Rodrigo Vivi <rodrigo.vivi@intel.com>
References: <20261204014137.2470389-3-vinay.belgaumkar@intel.com>
 <20261204014137.2470389-4-vinay.belgaumkar@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261204014137.2470389-4-vinay.belgaumkar@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0315.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21a::16) To PH7PR11MB6403.namprd11.prod.outlook.com
 (2603:10b6:510:1f9::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR11MB6403:EE_|PH7PR11MB5767:EE_
X-MS-Office365-Filtering-Correlation-Id: de3e0af1-0b85-4136-cfde-08df556816a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|3023799007|22082099003|18002099003|261102123227099003|261102130727099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: q9AstYD24F3zsecVQbgSLGcqnIlGWeXZwTka8J0IaZ4VLgTJqiLNnacissACvQGIT0piF3dZs0n0lZPLjAHN69q1erb1+gBQoH46nSRElEDE94615wkh9/PrjJ0bStlif09LR3ACeBjs2wWLYdgZlTef6ZGQVYfHaDdRdQZjcYgIR+PtY3tSYP32J6Hmrj6AYR1am9/yKtfR9t4nmkAPsBC1WPgWIPB/1cWw+nxr1F4liFycICO4Ij/M8+fk/h45Tu8TwRbN3R4hoygnso4LQiOhLRWR7hUdgieJPQ+rVspUla+c7D0QUF5++3aXi+4UW1ebAboJ+Ic6WhJbb4IyzadEW3Js3DBIZqoTe4AfqlUxLol8a8BNXXoGWqJKXxHJxvKdwmspHQIt9/yUb851OPK0PYtmQavnzH37b/Fnhaj+DIFzMJ/p9xpL8WpLNYrNyLIOMpRRmD9n4FOp0rBOHsdp4OWEDtLCi1wMUMF8BqNwFanRurLnDrAFS1koGuvNNtLt6XgGxdwUyZ5SAD/aSw6isbZHH2LGYlsPadXqhrmfOmi4/to2Z3+wuFSfBtI8I6PlywNyuz3+96wdM5eLxAl5XfIQtUKYmqxyhQeqoFNRnm/Ocf1pw0ff619aerkej1W2ydY+ohjyl12UO5VsT/UFZPJkj7TZphqaZuBc/Oo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6403.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261102130727099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b245K3d1RmIveExVWGhLSTFVRGg0Z0p5eWw5TDJUUXlySy9ndnBFOEt3a3BT?=
 =?utf-8?B?NEZVTCtJZVNnSjJOcTF6VEZvdHlFL2tDYUc2Q3VzYWVTYlNMSFZabGt3OXFJ?=
 =?utf-8?B?SktHQXd0dWFXajR0cENYV3p4NXF5WFoxb2dyUm9CQStqS0xHZUMrRHNXU1Ry?=
 =?utf-8?B?NytkclI5aWV2T21Jb2xCcERySzVhdTRDMU1NOVJrL0Qwc0hhZ3Z3M0ErR3BP?=
 =?utf-8?B?UEJhU3ZETVZ5QUhMWmlib29NcVRJZ2g4YXJTaG8zMHkwTUtVOVY5ZmxmQWlu?=
 =?utf-8?B?d3g3LzRwU1FZa1RGRllyZEpwSVdkcXhHUFFDaGJzQnQwcTFsa3NGYU9sNVVC?=
 =?utf-8?B?Yld0TWdMaEw0RGtwdFJUbTBIdEx0d3FaWENJL2Y5aitIcVU1aHVaWC9HTHFT?=
 =?utf-8?B?SUtGWEc5VjhZTDViZlV4MmN1OXZ4N1J0U2E5dzYveEJuQXpHMEVRT0doSGhU?=
 =?utf-8?B?bzZObE1mTTRaRkE1OVErRXVyUDRSMGJyK2o0UjZEZmFNV1RwM0FPUEd0Y3VI?=
 =?utf-8?B?ZU1GOGZENTgwd09KT2FzdHd5b3h1bFhWNkRRQWhyUDZHZUR2WWJMY0I1M1pR?=
 =?utf-8?B?b3RucmtuRFFYdHR2eGhhcXRacklrZTNqb0JWaUhqMHgxaGlKaDZrcUdUYm8v?=
 =?utf-8?B?V3hyeW1Ycy9rbEtKdm4zTlRuNkR3ZE1kd3hDbHQ5WWRVOWQ1ejZlcWQydkc0?=
 =?utf-8?B?WHV4SjNkaDV5T3ZtTFVpQzlQbFR5QnF2RnA3Y2pqRVMxN1NZODByaU5aN2lS?=
 =?utf-8?B?alZlcXphbWFtbWd2VXp3c2ZBNWkrOUU5Q3M1dzc3WE1qbUhmaHVHWXBCdit5?=
 =?utf-8?B?MlVCc25VbER4THdhcTVpVVk3M3NKeXpHODFpN3ovaTRkK29jTTBuREtZaGhS?=
 =?utf-8?B?Szhzc0NkcEtvN3VuQUVSN1oyZUpLb2lZTU4vdGxVSGNmazd5SGVUKzJweERL?=
 =?utf-8?B?ekRJRDdhdjZydnErQ2UyQ2Y5OTRVWXo4c2l5QzRqbkpqWGJ0dUJPNEdwWnVp?=
 =?utf-8?B?K296ZkpSQ3JtRkdmbnV5NSt3bzFwcWZ4QVpKN2xiOVlybU8wS2hLenhUTS9R?=
 =?utf-8?B?NzhlUFdWVlFHcVpSZUR1SVdyd0xkWkFPUitpSFVLU2pYZW05MUtJQStLbGRT?=
 =?utf-8?B?ZE9BR2h0OWhYamk2cnZKQ0szQWRKZUJhYnJ4UFZGdnA5Zjkxci9oQmNJN0Ux?=
 =?utf-8?B?azV1L3ZrUys5L3g0ZVh5MjJUdVlTbHhIZjNnYXBQZFBzNzhDR1hsNDg2bFl2?=
 =?utf-8?B?dWhkbC9FeFVBcnFhUmNIODlxVlpETDJYS0doUWM5RzFRVnFKZ3NFNzZWdXN2?=
 =?utf-8?B?dktJaVdWUjRTdGlNc1U5c0w3d2ZianNaYkIreVlVeGdtVWdQaFJIeXRyYi9O?=
 =?utf-8?B?SEpIc1UzaGdDU3dHcHdOcFk3MFByeUhvZlZRbjFSeUR3LzdPb0xTaGIwOThL?=
 =?utf-8?B?TUZoVjc4YnB4UEg4VUtpeitYY3ZXbklYdkx1ek5mY3J1MjVwTHc3bEIwdmVF?=
 =?utf-8?B?ODBNRUVBSXEvZ2xrVTg1d204cE1YWkphRGxZaFBkeEZTTDFyMEIwNFg4cHRG?=
 =?utf-8?B?QU95c0tMQzl2ZkJPMHlpL0hHc3FJNXIwaWp6MG1md2JaS3BneVFJNmowdVlk?=
 =?utf-8?B?RzFvQnhGc3RNTUlFZDVSdmF0YWNWNkk3N0FGQXIrSU0zOVpYejluem5sVFdX?=
 =?utf-8?B?VTlUT0JMUUVsRXoyUWREMXlraHBybmtrL1JSS3FjbWgzaHNVeFBqR2p5TDJ1?=
 =?utf-8?B?Lzdla0cvZlRwT05qK2hLMlprdXVwMXdwS091d0pKNDZZWVVZTi85RzMwVk4x?=
 =?utf-8?B?YlRhNGJTVFVWSTQ4aTd0cTd1eGFCb1FKK1grKzFhNDNjNmpkbDhrRDBrTGVD?=
 =?utf-8?B?ZjRraTIzaHpmRnNzT3Y5bGdlVHpYK1grMlJJSVRVS2JQSDRrRzlOcDBXVmhU?=
 =?utf-8?B?NkZ2QVBvVUtTUlE4Z2NVWmJiMTJyeEFpb2JjTmNsUTRiTzNSK2U3SWFiMHJ4?=
 =?utf-8?B?Vnp5WXI3Z3FkckZxNHY3ZjdLaG8rUFZnNm0vR2J3am9QOVNuZ1RxTEJPRDNL?=
 =?utf-8?B?cjNwRkp3UjhrMGR1L1haak1DTzhJeHIxcndhRUpienh4Y1djcEhaUXphaUY3?=
 =?utf-8?B?QjQrOG50UDBDZEZac1VFbXozQmNRdHVMNWhFZDAyVUc5MVFicWMxaU1rNkVP?=
 =?utf-8?B?bkZWUDFHcFU5Q3E2emIvcEdKb1lBaVBLTW9maVdXS2t1UVJ1ZjUxRmlhTXVs?=
 =?utf-8?B?NFlPcE8yVURwSE5ja3RSZm9teUJVb2dHKzV1NGFoWVFpbGVlZUgrWEY5V1FY?=
 =?utf-8?B?dHpwbEpndEFPVEdtdnNqaW5XZjdFQXk5NHRUb1FaR2hZdjlrQ3hLQT09?=
X-Exchange-RoutingPolicyChecked: FNTNrgkWqNQFs3omVhCJ+NH7FAzkgA0JwmDmBxFJ/duOsQX6TyA3sfwPeCZESu0Mh/HHMPOpx52LuLuRzRBDbE6yLkSpUuZGFiQKOAZnfpHMufQOfRHs/5iOfDZs/V4z6ajycWFlYJfHd8SF4u4S7HJbuSEKWu8hKtU1tnIlmBeEvCSMFKWH27M8o1zG8Scjtj1AWHd7Zj4gHafMNocFPZBBUOcWJcYsezsC8xbEkMEmcbylQFnyxm3EY8IWUE6j3F/u4aFfu2rSo/bi1I8tctnRlafrEQ4qwhkhwx5dSz8o6APYyddk6m/+nghMjdh0e+47fldLsxHpggQg1MKyqQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: de3e0af1-0b85-4136-cfde-08df556816a2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6403.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:16:05.9090 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fcEy2ZUwOb3As/x4CDKv4DLJ+geRxgHZFD+FiV9WWzYMN2pse8YKNP/u74OQWxtuEtjssaJAQF+hDqNABtL3dw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5767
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

Hi Vinay,

On 04-12-2026 07:11, Vinay Belgaumkar wrote:
> When SLPC is initialized, GuC sets the GT min freq to RPe(efficient) by
> default. This frequency is desgined for optimal perf/power ratio. However,
> certain use cases may want to run at lower frequencies. This sysfs allows
> user to disable use of default RPe behavior.
>
> Efficient frequency will now be controlled by this interface alone. Setting
> min_freq < efficient will not disable RPe. When RPe is enabled, GuC raises
> min to RPe and lowers it back when disabled.
>
> Update pc_set_mert_freq_cap() to now disable RPe before stashing min freq.
> This ensures we are saving the real min freq instead of the elevated one.
>
> $ cat /sys/class/drm/card0/device/tile0/gt1/freq0/ignore_eff_freq
> 0
>
> v2: Address Sashiko comments.
> v3: Disable RPe before stashing freq before mert cap (Sashiko)
> v4: Disable RPe inside pc_adjust_freq_bounds (Sashiko), make use_rpe a
> bool (Anirban)
> v5: Restore use_rpe while under pc->freq_lock(Sashiko)
> v6: Fix bug in pc_init_freqs (Sashiko)
> v7: During mert_cap return the correct min (Sashiko)
> v8: Rename use_rpe to ignore_eff_freq (Rodrigo)
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Sk Anirban <sk.anirban@intel.com>
> Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_gt_freq.c      | 35 +++++++++++
>   drivers/gpu/drm/xe/xe_guc_pc.c       | 87 ++++++++++++++++++++++++----
>   drivers/gpu/drm/xe/xe_guc_pc.h       |  1 +
>   drivers/gpu/drm/xe/xe_guc_pc_types.h |  2 +
>   4 files changed, 115 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_gt_freq.c b/drivers/gpu/drm/xe/xe_gt_freq.c
> index a40dd074106f..b02a9c1fe33e 100644
> --- a/drivers/gpu/drm/xe/xe_gt_freq.c
> +++ b/drivers/gpu/drm/xe/xe_gt_freq.c
> @@ -242,6 +242,40 @@ static ssize_t power_profile_store(struct kobject *kobj,
>   }
>   static struct kobj_attribute attr_power_profile = __ATTR_RW(power_profile);
>   
Please add ignore_eff_freq sysfs description in "DOC: Xe GT Frequency 
Management" block, similar things we are doing for other sysfs entries.
> +static ssize_t ignore_eff_freq_show(struct kobject *kobj,
> +				    struct kobj_attribute *attr,
> +				    char *buff)
> +{
> +	struct device *dev = kobj_to_dev(kobj);
> +	struct xe_guc_pc *pc = dev_to_pc(dev);
> +
> +	return sysfs_emit(buff, "%u\n", pc->ignore_eff_freq);
> +}
> +
> +static ssize_t ignore_eff_freq_store(struct kobject *kobj,
> +				     struct kobj_attribute *attr,
> +				     const char *buff, size_t count)
> +{
> +	struct device *dev = kobj_to_dev(kobj);
> +	struct xe_guc_pc *pc = dev_to_pc(dev);
> +	int err;
> +	u32 val;
> +
> +	err = kstrtou32(buff, 0, &val);
> +	if (err)
> +		return err;
> +
> +	if (val > 1)
> +		return -EINVAL;
> +
> +	guard(xe_pm_runtime)(dev_to_xe(dev));
> +	err = xe_guc_pc_set_ignore_eff_freq(pc, val);
> +
> +	return err ?: count;
> +}
> +
> +static struct kobj_attribute attr_ignore_eff_freq = __ATTR_RW(ignore_eff_freq);
> +
>   static const struct attribute *freq_attrs[] = {
>   	&attr_act_freq.attr,
>   	&attr_cur_freq.attr,
> @@ -252,6 +286,7 @@ static const struct attribute *freq_attrs[] = {
>   	&attr_min_freq.attr,
>   	&attr_max_freq.attr,
>   	&attr_power_profile.attr,
> +	&attr_ignore_eff_freq.attr,
>   	NULL
>   };
>   
> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
> index cc1869e6bcbe..bda0dde9c19f 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c
> @@ -344,6 +344,21 @@ static void pc_set_cur_freq(struct xe_guc_pc *pc, u32 freq)
>   	pc_set_manual_rp_ctrl(pc, false);
>   }
>   
> +static int pc_set_ignore_eff_freq(struct xe_guc_pc *pc, u32 val)
> +{
> +	struct xe_gt *gt = pc_to_gt(pc);
> +	int ret;
> +
> +	xe_device_assert_mem_access(pc_to_xe(pc));
> +
> +	ret = pc_action_set_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY, val);
> +	if (ret)
> +		xe_gt_err_once(gt, "Failed to set ignore_eff_freq to %u, %pe\n",
> +			       val, ERR_PTR(ret));
> +
> +	return ret;
> +}
> +
>   static bool pc_freq_in_range(struct xe_guc_pc *pc, u32 freq)
>   {
>   	/*
> @@ -358,13 +373,6 @@ static int pc_set_min_freq(struct xe_guc_pc *pc, u32 freq)
>   	if (!pc_freq_in_range(pc, freq))
>   		return -EINVAL;
>   
> -	/*
> -	 * GuC policy is to elevate minimum frequency to the efficient levels
> -	 * Our goal is to have the admin choices respected.
> -	 */
> -	pc_action_set_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY,
> -			    freq < xe_guc_pc_get_rpe_freq(pc));
> -
>   	return pc_action_set_param(pc,
>   				   SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ,
>   				   freq);
> @@ -615,7 +623,10 @@ static int xe_guc_pc_get_min_freq_locked(struct xe_guc_pc *pc, u32 *freq)
>   
>   	/* In the middle of a temporary freq cap, return stashed or min freq */
>   	if (pc->mert_freq_cap_active) {
> -		*freq = pc->user_requested_min ?: pc->stashed_min_freq;
> +		u32 min = pc->user_requested_min ?: pc->stashed_min_freq;
> +
> +		/* Return what GuC would report based on ignore_eff_freq */
> +		*freq = !pc->ignore_eff_freq ? max(min, xe_guc_pc_get_rpe_freq(pc)) : min;
>   		return 0;
>   	}
>   
> @@ -947,6 +958,15 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
>   
>   	lockdep_assert_held(&pc->freq_lock);
>   
> +	/*
> +	 * GuC enables RPe by default during SLPC reset, regardless of
> +	 * ignore_eff_freq. Disable it so min_freq below reflects the true GT
> +	 * min freq.
> +	 */
> +	ret = pc_set_ignore_eff_freq(pc, 1);
> +	if (ret)
> +		goto out;
> +
>   	ret = pc_action_query_task_state(pc);
>   	if (ret)
>   		goto out;
> @@ -1103,12 +1123,23 @@ void xe_guc_pc_remove_flush_freq_limit(struct xe_guc_pc *pc)
>   static int pc_set_mert_freq_cap(struct xe_guc_pc *pc)
>   {
>   	int ret;
> +	u32 mert_freq_cap;
>   
>   	if (!XE_GT_WA(pc_to_gt(pc), 22019338487))
>   		return 0;
>   
>   	guard(mutex)(&pc->freq_lock);
>   
> +	/*
> +	 * Disable the RPe floor so the min queried below reflects the real
> +	 * underlying minimum (RPn or user_requested_min) instead of a value
> +	 * GuC may have elevated to RPe. This stays disabled until
> +	 * xe_guc_pc_restore_stashed_freq() reinstates it.
> +	 */
> +	ret = pc_set_ignore_eff_freq(pc, 1);
> +	if (ret)
> +		return ret;
> +
>   	/*
>   	 * Get updated min/max and stash them.
>   	 */
> @@ -1121,7 +1152,9 @@ static int pc_set_mert_freq_cap(struct xe_guc_pc *pc)
>   	/*
>   	 * Ensure min and max are bound by MERT_FREQ_CAP until driver loads.
>   	 */
> -	ret = pc_set_min_freq(pc, min(xe_guc_pc_get_rpe_freq(pc), pc_max_freq_cap(pc)));
> +	mert_freq_cap = min(xe_guc_pc_get_rpe_freq(pc), pc_max_freq_cap(pc));
> +
> +	ret = pc_set_min_freq(pc, mert_freq_cap);
>   	if (!ret)
>   		ret = pc_set_max_freq(pc, min(pc->rp0_freq, pc_max_freq_cap(pc)));
>   
> @@ -1153,9 +1186,11 @@ int xe_guc_pc_restore_stashed_freq(struct xe_guc_pc *pc)
>   
>   	/* Apply any user min/max request made while the cap was active, else the stash. */
>   	ret = pc_set_max_freq(pc, pc->user_requested_max ?: pc->stashed_max_freq);
> -
>   	if (!ret)
>   		ret = pc_set_min_freq(pc, pc->user_requested_min ?: pc->stashed_min_freq);
> +	/* Restore ignore_eff_freq override from pc_set_mert_freq_cap(). */
> +	if (!ret)
> +		ret = pc_set_ignore_eff_freq(pc, pc->ignore_eff_freq);
>   	if (!ret)
>   		pc->mert_freq_cap_active = false;
>   
> @@ -1189,6 +1224,11 @@ static int pc_init_freqs(struct xe_guc_pc *pc)
>   
>   	pc_init_pcode_freq(pc);
>   
> +	/* Restore ignore_eff_freq */
> +	ret = pc_set_ignore_eff_freq(pc, pc->ignore_eff_freq);
> +	if (ret)
> +		goto out;
> +
>   	/*
>   	 * The frequencies are really ready for use only after the user
>   	 * requested ones got restored.
> @@ -1211,6 +1251,32 @@ static int pc_action_set_strategy(struct xe_guc_pc *pc, u32 val)
>   	return ret;
>   }
>   
> +int xe_guc_pc_set_ignore_eff_freq(struct xe_guc_pc *pc, u32 val)

Please add kernel doc for this function as it is being exported like 
it's neighbors.

with these changes
Reviewed-by: Sk Anirban <sk.anirban@intel.com>

> +{
> +	int ret = 0;
> +
> +	guard(mutex)(&pc->freq_lock);
> +
> +	/* Might be in the middle of a gt reset */
> +	if (!pc->freq_ready)
> +		return -EAGAIN;
> +
> +	if (!pc->mert_freq_cap_active) {
> +		/*
> +		 * If ignore_eff_freq == 0, GuC elevates min_freq to RPe when
> +		 * enabled, and resets it back to the previously set min when
> +		 * disabled (ignore_eff_freq == 1), so no explicit set_min_freq
> +		 * request is needed here.
> +		 */
> +		ret = pc_set_ignore_eff_freq(pc, val);
> +	}
> +
> +	if (!ret)
> +		pc->ignore_eff_freq = val;
> +
> +	return ret;
> +}
> +
>   static const char *power_profile_to_string(struct xe_guc_pc *pc)
>   {
>   	switch (pc->power_profile) {
> @@ -1447,6 +1513,7 @@ int xe_guc_pc_init(struct xe_guc_pc *pc)
>   	pc->bo = bo;
>   
>   	pc->power_profile = SLPC_POWER_PROFILE_BASE;
> +	pc->ignore_eff_freq = false;
>   
>   	return devm_add_action_or_reset(xe->drm.dev, xe_guc_pc_fini_hw, pc);
>   }
> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.h b/drivers/gpu/drm/xe/xe_guc_pc.h
> index 1025a2b15f5f..4638465b8c74 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.h
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.h
> @@ -31,6 +31,7 @@ int xe_guc_pc_get_max_freq(struct xe_guc_pc *pc, u32 *freq);
>   int xe_guc_pc_set_max_freq(struct xe_guc_pc *pc, u32 freq);
>   int xe_guc_pc_set_power_profile(struct xe_guc_pc *pc, const char *buf);
>   void xe_guc_pc_get_power_profile(struct xe_guc_pc *pc, char *profile);
> +int xe_guc_pc_set_ignore_eff_freq(struct xe_guc_pc *pc, u32 val);
>   
>   enum xe_gt_idle_state xe_guc_pc_c_status(struct xe_guc_pc *pc);
>   u64 xe_guc_pc_rc6_residency(struct xe_guc_pc *pc);
> diff --git a/drivers/gpu/drm/xe/xe_guc_pc_types.h b/drivers/gpu/drm/xe/xe_guc_pc_types.h
> index 9a6ea2904e33..71b13183e951 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc_types.h
> +++ b/drivers/gpu/drm/xe/xe_guc_pc_types.h
> @@ -37,6 +37,8 @@ struct xe_guc_pc {
>   	u32 power_profile;
>   	/** @mert_freq_cap_active: Wa_22019338487 min/max cap is currently in force */
>   	bool mert_freq_cap_active;
> +	/** @ignore_eff_freq: Tell GuC to ignore efficient frequency (RPe) */
> +	bool ignore_eff_freq;
>   };
>   
>   #endif	/* _XE_GUC_PC_TYPES_H_ */
