Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8041B606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 04:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KNUl3A0T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE47810E24F;
	Tue, 22 Dec 2026 04:46:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C236510E24F
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 04:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797914775; x=1829450775;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=OElYzHBZuqx12G0ruihkt2YT/Du481rCoLC1zvyFBug=;
 b=KNUl3A0TK9L2DGjVVnRbWShAXCyLoiAwv8vNuycnRuLjZgtnUPdGECMe
 tDAUQYCpTRPu8tYkQgSyTUPIbKNOBGnDplUQCXaUV2ELmFgvwp0Lh4uFC
 i/UhszKeQHta8xpUCFZlyfP3gsU36InzLdnmvGdOPz40ovzHaLN+Wp89T
 8Uap9ufvUj6ppGoJ3qoP4lhzwnX+11ZZNHpa48xb6yShCfqN26wQbF1tl
 yn9XOtUPMqIVVz1DWS7+ZqHvaO9Da9+vkyuQGu8N20QTIkY8hY+L4vxja
 OEpntq5w+CbTzHhsjF5BWIOCTGLH6h/XY/Ph/PjGomynJil87YvLWrPT/ A==;
X-CSE-ConnectionGUID: kAOVQDwmSn2aB1pdhwCdiw==
X-CSE-MsgGUID: PYEYOZ2nSmCVbyJfb6+Gkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6900734"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6900734"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 20:46:14 -0800
X-CSE-ConnectionGUID: Nx3k/LAfQXiVKDS3p+OKbQ==
X-CSE-MsgGUID: pTTQvUVBSXeJdJ8gt3zicw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18991375"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 20:46:14 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 20:46:13 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 20:46:13 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.1) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 20:46:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FAp+NI3cIXk07x7y7bxSFFzdV9DzlD8KiiQu4oomg7eWS59KJaYVhQTXyXO/REPB/efehawEM+XX+R+0mkjsBzlBO421v1vMHRr+4y75pNHV8pXkKsaEUHCeVB5gVbtNcKw9AtSxG20GGSBvpiPAjTuyop7C0RwmCCOYJKmpVZyw2cyrZ2hD5m+Iwh9RALJ6eTvPutmYtMgAerCG9Jo/tiNg9cecMqqrqJM5zhZ+bM7f6FRztvUW56A1Fhzeyd3dyuybZ7sw9tcPbr5LBL8h5kNGSM+hMhtrPVb3awlHFfPhK65UZgX92zPqKdehWhGpnl5jAEiJ3QOItw7QURYAZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OElYzHBZuqx12G0ruihkt2YT/Du481rCoLC1zvyFBug=;
 b=ghN1NrU1824eukReGMpzTBSTGyzH8JZtGuHy2+vnmRPTZR2cN0kKTR3aTDccBaLWsNz33zYZ8vy1iJXC+1RMBUw38Q0Ipr9RHKpQgYNd7W4aZc4SLIx7e1XPS1SIydQw/oFBiMgXYlpw/C58nEolH4D0kbvJ88jcUTcsLJqVL8IJ2VtNNqfI4KrArFRdEb7FBWy8/86ee1n6xTq5y5mLXqoNy1Z6h0nJhFcu40iW/h54XRCc9IC4ffbDYWDBuo7wSXxAGbxQrcEmTM3MLliJWNch5Ep/18rwkyOgklAcvaVad3kllzeFuw9oYbWm0Vv7qxaL/gMFMTFKDQWMif3n2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by SA3PR11MB7462.namprd11.prod.outlook.com
 (2603:10b6:806:31d::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 04:46:06 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 04:46:06 +0000
Message-ID: <6098ca2d-cd1a-430f-8825-cf6072e129ff@intel.com>
Date: Tue, 22 Dec 2026 10:15:59 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] drm/xe/svm: Record pagefault error on get_pages
 failure
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>
References: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
 <20261218101551.1564094-4-himal.prasad.ghimiray@intel.com>
 <aynd9UoKc+0rXgrA@gsse-cloud1.jf.intel.com>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <aynd9UoKc+0rXgrA@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0262.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::16) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|SA3PR11MB7462:EE_
X-MS-Office365-Filtering-Correlation-Id: a47e69b6-8643-4adc-aa33-08df5fe67d64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|261009223027099003|261021121427099003|261028144727099003|261022105027099003|261102123227099003|261026140227099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: YJ4h/Od4Uk0ZXmAsVohWhit2xeEHUVmTQJbtjQBoNieK5vFN9ZeOBzShIrX3BSWceQ6HgbuqQ0MeeNaQdBP5UE3CIw+f4E/ihzSUjDjkQRilHGD24O/c+qYE750L97K5hO6eBZkw8QFr0O1g//W0Y9BqvcG+sANuXfHfjYkReHeG98xSOu0GKQUJVzxvPw0Nkmi5lOfZRNBo8kVnx4zybq2uq90efVQUKc5MA1lEvvDN+iVELWN6dqPHsRlAA9LIGupOJxGpSl83ALpF9Vhj8PlQqW5oxZRAKMyyqnHllWzmkwfFG4/Otl5BmMo83yAu54IOtPdcEU9TujudOhoL/UU+pnght426ixNUVE69qb6SIh+om8DhNxC3QMLxo7/5KtB1DKKIQmoo02th0qO7NhyuNuZT5Kg4jNb2rjM/8XzWGoPAJZchuQa6iC5k/1848gcDXSzPEkjBuFOGDhVKawhh+7w7CVgTW/nKGDnv4WvG/GcgAHGjXLHXv5u8J2vt1ukIEcakrfm6EE0zfhAf9JYRAhX7efqpkVN4etf2JkAi4KRnc4LgJKeSkO7idFUyi06iIY3ypfladcLCidLzNPbCCz9TD00FIQfXoB/OEY22fpJhEwim4ikJqwYiJjWXurReJTfIR+WyBvl9FVbU2nbJNlFQNkY+gyYrcYavIeI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPF691668CDD.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(261028144727099003)(261022105027099003)(261102123227099003)(261026140227099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aU1xR3IzanViSG1obXNuMGRoZ0Q0RzlzaGhwSTdIN3BOODRINjhVK2ZHZWoz?=
 =?utf-8?B?TzlvNWRLajNkb1kzV3J4bFQyOEIzYkdURUl3UVF5YjRtbFMvL3FndVpSaStl?=
 =?utf-8?B?WHZmNFA3bmJXbVdoVWdnM3VKb25XUDBabUVKQmQxZzFUWHhxTElSUkdkOVNJ?=
 =?utf-8?B?R1I3Y2YvT3BDT2Y3TENTM0RkVWZISzVZbGJyQnNWNUd1TmljeTAvODE4QVA1?=
 =?utf-8?B?SkJhcHNFcFlyN1FoMm95anJoOUpoR2hzQmF3M3dibHg1TWxPelhhWkZZaWpB?=
 =?utf-8?B?dHJmcTNveGV0dHZBazV4aXdzQ1J6N3VMU1JzMEx6Q2tZTHlTaXdGNlNTZC9C?=
 =?utf-8?B?eDJJNGVyeGJoL1RMMDZURE0vMFY5bncydFc3VWdLN2dIb1lETVNJMVpjZnRx?=
 =?utf-8?B?MzhxR1FIQ3lPZ0UrNG8xWDRuSmhMRGdKR25hb0NaY1RpVUZ5ZlJ0L3pZNFpP?=
 =?utf-8?B?R1o3U3g2TTB6YmhIVmFBL3cwMmlWL0Fjc0xEanFuZ2h6Rzd0S0lrYlZHa2hy?=
 =?utf-8?B?dW9zQlV3VklxTkpHZHkzdFlIM1hxV1NTaXkreDBub0h5UVNiYndnNVZ3b0NO?=
 =?utf-8?B?Y3JwWFNqL0F4TnBpVlBGTXJQSS9aYU5lcDMvSmFrTHVEL0lIblhkNVNtMTRH?=
 =?utf-8?B?c2NTWitrZ0daQ3FXNXRmaG5mWEY5Q1N0aHdFWVBEZmZ6bCt6a2dhU0pFNHJV?=
 =?utf-8?B?MUFJQ0lLaldkenhyN0VDb0lzdWozWjN5dkYyY0lqNGFMNkx1SzlRcWRscnMv?=
 =?utf-8?B?alIyeVg3ZE8ycmlWOUZ5b3Z5bVRpSE5kbXpyVmFQUVM2SXQ4VUMxL1VLTVlp?=
 =?utf-8?B?K2RmUCtTU21kQ1pVbzdOUzZ4WGJHY2dFbFUxV1JLcTcvL3VsbC9zeXBNN1ha?=
 =?utf-8?B?K0VqTDMxZTdxUHU1VEQzdFQ0VTcwRTdqdFBUS0tFbUFZV25HTGU5ZTJTWTdN?=
 =?utf-8?B?WWoxbVRGOWFiQUxqQlE4cnNMQ3U0TEpyYUFWaDl5RjR2ZU5HVGdqNGZhT0lw?=
 =?utf-8?B?aC9hR3lDWC9ITFI4RngreVV3L3ZqSlg1blVtMURobjNvaGw2cXJhM1I3a0Fu?=
 =?utf-8?B?U1haeEFtek5CV0g5OS81bjZrTjM3UktFYmIwVmV6MHhqamJlbnZvQnVHN2h2?=
 =?utf-8?B?a0NLdUpmTUJIa2JTaE9pUU9acGdYczg3OFcxMFRheFpwQmVJNmE4VW5JeDI5?=
 =?utf-8?B?Q0ZWTDJ4WmZ5QTZTOWtMeU9iWUliYW9uUjB2a0xxRUdLaEh1YlU1VHBpekha?=
 =?utf-8?B?eUw1Vjl6T1V5MUd1MWRHbnMwZ2R3dmx0U2pqUm5zMWljdHFta29tRXArdXV1?=
 =?utf-8?B?Tll0bVBWTSs3MzM3YjBCcTFwaXhoT3BkZ3poZW9OSksvMlRSVUxSSitNN1hl?=
 =?utf-8?B?cXlYSExLY3lPQmd1UEE4SytIS3V2QWZxM2pST0k5UFJNckJhKy9GK2loblk0?=
 =?utf-8?B?T3E5bGx5L2pFa2J4WmVBcTQ4MldOcTFxazcxMFhPcWVycVZsajROT1YrSFhQ?=
 =?utf-8?B?eDV3MnRzZWJYMDVBbU5heDRRT1RKQ3RFbkc1ZWJ4eXgxeUd3MElXclhvTnpB?=
 =?utf-8?B?T09xTEZucTljK1FKMnh1M3paWXB3N1dmdTczUzc4UEMrTTJoQ095bFdVOEVE?=
 =?utf-8?B?NTAwbmNmQXRET1pkRWhjRy9OUWFMc1BlS3VYaVdJQk5sL2xFVXovNzhxWTVL?=
 =?utf-8?B?T1d5c25DRUV3Q0lvbG1zZDNCQmY3Yk9zQ21zUUJHT2Y3UTliYzNxVDlhWlFZ?=
 =?utf-8?B?TGJSRmdqbWVrd0FVUDhFSnMvdHRwNGdOMm92MXZPdnRUdFZhZmRRY1o3R3cy?=
 =?utf-8?B?b0tWWUhqaVgyNVA2UUc4NURCb1VISmlKZDhFMFVSN0xCU1VUclUydmNMNDNn?=
 =?utf-8?B?VGRUT2NoRmNPdnQrMVEwMHpIZEVoc3ZQTDNUbTZJU20wbkU5Z2NDRVhpd1JV?=
 =?utf-8?B?UGxBSnpQUVFYcjg1KzRHMWd1MXVTSmxZZmlCenBETll2Y0FkcXJSMmtSMGNV?=
 =?utf-8?B?ZjR3N0c0ZmVmT3BwcGpYREFlNDcvTFpPTXoxTjVLNXJmY1lHK3FvVW5MNVQy?=
 =?utf-8?B?MXZoV0hJMTJGS0NkRU1tcnp1M0V1OXY4VmZOWXJvQm42S3pISFFidjFIeVZv?=
 =?utf-8?B?NmlVeTFYRVR1UFkya1lVZXB4K2lKTzU5bXBvbUg3RmV1Y3lMQy9EcGN3cmRR?=
 =?utf-8?B?NHpWRGJDVTFpOGt6dUt6WWMvcEhQSmdEbGZNdGw0dFdXL1BjL1BJbVVtT251?=
 =?utf-8?B?UDdpVFhWNVpGd2xGejhMTEk5Vnl5NENSNER5WU1JakdINGFPZWZlbkhBV0lF?=
 =?utf-8?B?QnV5QTlaY01NTXMveVBuVkRicU9PVGE0cVpobXZoSndVSW5OQzAyS1NSa3Mx?=
 =?utf-8?Q?m8WbtENvpBUmw4Js=3D?=
X-Exchange-RoutingPolicyChecked: XKs+PRCbiLuHV94du+bYSfYde/x2iRsDaQw2/kPOjvk140I8LMUHZEbW0WPVyIDtCpkbpCgBwAhQ6fgLf11/oL2nhvIj5d6KvDSJIZM1mB2O0hh5V0Rey/C7yqdPIpm2jXuwnLrJrCycS5ZWV23f55AzO0Ba9V2iuNy5FB/lXgfGXeehwci4HEcpKo3d6L7VfyS7Nkx5lE1BOw9luPc1zAj9WRhopILaEmW5JGR+CELcnRLWo+Srfdxva6yNDtfy7xEcGAYsZp+pGgezugCROApx6ItM6HEtV3w8WSf9B6yhTOX3V4RccoHSXp2z0Wp69X7QCHcZ1nOEH1n6Lpr+cQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a47e69b6-8643-4adc-aa33-08df5fe67d64
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 04:46:06.1956 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V6UvNA8xquW89jDqrn9kBscdVrcEWSEY8dcG/8qpg4a+c9Qcr9U8m5Qko9tZsPeGglQPft6IMYSHfGgBZsh9jmZj8Xf4Q013P4vFs8K5/+c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7462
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



On 22-12-2026 07:48, Matthew Brost wrote:
> On Fri, Dec 18, 2026 at 03:45:53PM +0530, Himal Prasad Ghimiray wrote:
>> get_pages failures in the SVM fault handler only report the generic
>> SVM_SERVICE_FAILED. Add XE_PAGEFAULT_ERROR_SVM_GET_PAGES so the failure
> Can we get two codes - one for retry exhaustion and one for early error?
>
> Matt

Makes sense.

>
>> point is identifiable in the fault print.
>>
>> Suggested-by: Matthew Brost <matthew.brost@intel.com>
>> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> ---
>>  drivers/gpu/drm/xe/xe_pagefault.c       | 2 ++
>>  drivers/gpu/drm/xe/xe_pagefault_types.h | 5 +++++
>>  drivers/gpu/drm/xe/xe_svm.c             | 1 +
>>  3 files changed, 8 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
>> index fdc20ddfac27..4e93a49a3621 100644
>> --- a/drivers/gpu/drm/xe/xe_pagefault.c
>> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
>> @@ -616,6 +616,8 @@ static const char *xe_pagefault_error_to_str(enum xe_pagefault_error error)
>>  		return "SVM_GARBAGE_COLLECTOR";
>>  	case XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND:
>>  		return "SVM_RANGE_NOT_FOUND";
>> +	case XE_PAGEFAULT_ERROR_SVM_GET_PAGES:
>> +		return "SVM_GET_PAGES";
>>  	case XE_PAGEFAULT_ERROR_SVM_REBIND:
>>  		return "SVM_REBIND";
>>  	case XE_PAGEFAULT_ERROR_SVM_NEEDS_VRAM_CHECK:
>> diff --git a/drivers/gpu/drm/xe/xe_pagefault_types.h b/drivers/gpu/drm/xe/xe_pagefault_types.h
>> index 56defc05922e..dae85afa0a05 100644
>> --- a/drivers/gpu/drm/xe/xe_pagefault_types.h
>> +++ b/drivers/gpu/drm/xe/xe_pagefault_types.h
>> @@ -94,6 +94,11 @@ enum xe_pagefault_error {
>>  	 * an SVM range covering the faulted address
>>  	 */
>>  	XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND,
>> +	/**
>> +	 * @XE_PAGEFAULT_ERROR_SVM_GET_PAGES: Failed to collect pages for an
>> +	 * SVM range
>> +	 */
>> +	XE_PAGEFAULT_ERROR_SVM_GET_PAGES,
>>  	/** @XE_PAGEFAULT_ERROR_SVM_REBIND: Failed to rebind an SVM range into page tables */
>>  	XE_PAGEFAULT_ERROR_SVM_REBIND,
>>  	/**
>> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
>> index e7ba7b4fc9bc..403e6b539e7b 100644
>> --- a/drivers/gpu/drm/xe/xe_svm.c
>> +++ b/drivers/gpu/drm/xe/xe_svm.c
>> @@ -1401,6 +1401,7 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>  	}
>>  	if (err) {
>>  		range_debug(range, "PAGE FAULT - FAIL PAGE COLLECT");
>> +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GET_PAGES);
>>  		goto err_out;
>>  	} else if (IS_ENABLED(CONFIG_DRM_XE_DEBUG_VM)) {
>>  		drm_dbg(&vm->xe->drm, "After page collect data location is %sin \"%s\".\n",
>> -- 
>> 2.43.0
>>

