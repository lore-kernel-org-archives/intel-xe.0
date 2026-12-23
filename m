Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569A3606A686
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V+1tglnb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C13D10F155;
	Wed, 23 Dec 2026 08:55:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24ED910F155
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 08:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798016120; x=1829552120;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=m7De9Go9wMd0mPlO510hp+ru3SkIvsm7huDjZHeHuGg=;
 b=V+1tglnbT456/vBRiDjuQEA5AKJ7Sb1swmAkGNcTVQ+GupNhtqGjSTAA
 m/A8qOPVB+wqyXeqa7cEsCP20DnZy10jVeCxV1+lvsUc9rM1Yj7ZqlqS2
 iDg0kIOK1F3h+0GY7ZcME0ErKIdcszaM4tGb1SJ0SXInalOqvEzZCb4a2
 qQVqmbgLXufLWI29YAicTMrZDWdl+E3Hioq1vuj+szt4tzi9bdu8PPasA
 tW+aTGKQC/4K4dPKfsB88WEoBWHV/C4yOuNg7StLYH0+p5OtIDfBz96us
 rMc5ehz81JAZL1MpFIJQxhiSlnQZ0/tXT3FX8sImWaX0+dy/QuSNGV05c g==;
X-CSE-ConnectionGUID: KBoxJWUhR/G8zW8xSLfflQ==
X-CSE-MsgGUID: IJ5If/A1Rvq7kUJy39Eq9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7150084"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7150084"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:55:19 -0800
X-CSE-ConnectionGUID: cp8+UVuWReiZo09KrqQ4Eg==
X-CSE-MsgGUID: 95RNK1RnTrqNLrIki85XkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="17022953"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:55:19 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 00:55:18 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 00:55:18 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.6) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 00:55:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HUJLXSQ2D4ZfAddzYm1rKVCkuxFCRc9+cI9whuFEQHnevYjjHysyvmROG2Wh9vVO+lJop6zIox/7GxwxqrZKVAXGHmK3zj6WTeiLhB/ERZUaz7o90dSIp5dXR3inup52gdzuz+zZSsLJQJhewVII4yNcD0FZPre+FeeyXHkxs7vfRZDna/4oXUa57a6d/hsGNLn3Nj79Dw6mDvcqH91NlqaUCzOruRODPgA1SesLWn14sIf+96zzcxvcHzZkuuptChVm2Rfjf9kpjcvYtg+VyijdgYKtSWgzUdnNMGHXJrH1EYsKotUQE1xwb1SI9/5UVVjkilRoLhA7X+1toHAbMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m7De9Go9wMd0mPlO510hp+ru3SkIvsm7huDjZHeHuGg=;
 b=t87XdH/CT9VWTKfGZEB4Vh1SszJ7S1Ktd8+LxekTdCkpa12vUXeQs+kagX4cgMvCRgqMlu2aRRmT6oBOvjfXrxN6GomNRgh0S1ij7jU3xChe7XVkIvc68Q8GgLnmlS0Qk7VXJHAoGHU6C5RkfMFwkWYa9+T1rwH0bS+hugYVKZV+ShhUPHBp/37nB/b1pmII3BWEhjYLbr9J8WY7jDZR2an6KcPsX0VcHK0PtKZaeivUvlVqqHmFwDoecYuLkW70Vrba6LKBonDqwDvDYiinyMNeGX165JAmGZHMRXAVe5Pktai11q6EG388tWIme9lCERS+bmkozHBj/gSwT7rsKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by DS7PR11MB6223.namprd11.prod.outlook.com
 (2603:10b6:8:98::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 08:55:15 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 08:55:15 +0000
Message-ID: <c1525397-b335-4581-8b07-9779b65a7c2f@intel.com>
Date: Wed, 23 Dec 2026 14:25:06 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/xe/svm: Avoid drm_pagemap_put() on
 xe_pagemap_create() failure
To: Varun Gupta <varun.gupta@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <matthew.brost@intel.com>, <thomas.hellstrom@linux.intel.com>,
 <arvind.yadav@intel.com>
References: <20261223065230.579895-2-varun.gupta@intel.com>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <20261223065230.579895-2-varun.gupta@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0114.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::12) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|DS7PR11MB6223:EE_
X-MS-Office365-Filtering-Correlation-Id: 62911bb2-fae4-420f-f7ca-08df60d27623
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|10067099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: lxPAivgFLIR0S2VAE4DWUrVBXM75mkYHFH19mv4OHrRc0Mb8xdq8YTYOdF8W0y2gj2i0T3rOYXVThDPj3Gh8UW/WZFjl72/NJQGBn5FbMUTE5pEs12AvWtMA2WgtDj4/wx6YxyrAv2zM78P6n72ZOOxgIUsY/0gfUk/2ZAJve5SqSv8ITdcGSZrO1I/PxbZgEvf8ANmGsZeRk7yMDT4m+sQoqtdm8q2z71DVZTAx5eV91FCK/UFamxYFi6wInQjjREcwDDRRJ3GgDgicjqRVNqJXBx+yep+xjl1sNsXniG0WcVzTGSk0rBRiiL75WnMcfuxFhNVyxVburl2mtzyrl/gUKRFZlVZ/Xyza4BiNWy2gqOMkvywFnmyum2+6Sd/TwoEoR3b0GTFwA/UKip1RRID+tW8jZeaH3AqZXy/DCOuhTbBIaqtImUYPhTurpYfE5C7L0JMcG0qcEA+T/rca6K/ikRgmMLaPXO+GxXIW8y1vx6L+uwHkzW7VOi6s8ULcXy9D0a0AH55lhHNLGzhZksRNyrpzPu/2yOiTmGy7R8Fb1UuEooCQk6Si5TROkBXRYXdXnTqK9GjkrXCTxvqxML3mYAZ5Cjb1dMg6Gnoq9tQKt69PtkxpwHw+HarenJnac8IVBztz7M3ZqMELREUtMETCWGSC0zkWnCCMZ3CZyFM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPF691668CDD.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y29pQ01GRVh1Q3phRXhJUENGOXI2T1RpWEJJbVJrQ3Btd215UHVPZS9EeW9z?=
 =?utf-8?B?ZWxDRFBkRVJWbW5hVS9rOUJjV3lzenRQQnVCSXJlNHBNWlkxUnRhcExySThE?=
 =?utf-8?B?eSsweVhVTWQ3b0RrTnVoeE5BSmdSSkRIU2JNNWdQODlyQUE1a0k0QmxlZW1Q?=
 =?utf-8?B?ZVI3NEtVcUlLUDNqbzNiajQ1SnpURGxvbU0xdGVhWUJEWXhwRHYxb0hhamx4?=
 =?utf-8?B?ZG9uSjQxaVc1alV6V01VNmh1TTVHZ0NLNEluaDJiN1NQZ2hQbEpQcnVxcHpS?=
 =?utf-8?B?dVlPTytZNmMzUXB6NlRSbWNyOUcwVSszUUQrcDIxU3dqdUJMWSt6WWdMNCtj?=
 =?utf-8?B?a2hIeFNrVVVHWnZSSVZDMjRhMEZvaEJFVzZtSXBvY2VxaGU1d2VvbXpVRk01?=
 =?utf-8?B?bWpkczR5L3pNZ1g1WjNxMUg2dytIbXVDZHAyTFlDdjRpM1d2cGJMdnRub1Jt?=
 =?utf-8?B?OVh2U0R6WVBmbndsR2pvODQ1SHJwQVo2WFl6REp1UFNPd2tWNUxZeExrN2c1?=
 =?utf-8?B?MjhnSFFBK3VJZ1JXVmZ6UEZYcUdEV2xJemw2RzlTTWUwblRSRjBURHhsSi9S?=
 =?utf-8?B?MGJrUVRJd0Y1QmZkUjJYN1Q5TzBXSzI0eVprQjdqdG9QSjBnU29scDFzOEFp?=
 =?utf-8?B?Q1RKd0Y4dUVybHA0bm1NVFRzWC8wRkJRQW9RellNUEVzemdsQmVGNFNPMjVH?=
 =?utf-8?B?MWxpMmhEVmM3MkN2WkFRNUdBSWJvMmJjc2JPUi8vMFdqN1NXcXFpUmZVMTJm?=
 =?utf-8?B?M3hxaGhLU1hXL29tN2x0SGN4NENQei9lM3ZRdHM4Z201ZERzL2RYSkRQRXR3?=
 =?utf-8?B?MTNIeGdMRXQ4dXZ4RTZOWUJFYnJ4emFTcG5zK3pKT29ET2hBNjFORDdpRW9i?=
 =?utf-8?B?VVJGZUxnL3JCd0hKb21aRWN0L3pORjFvNFVYMmptUE5iV1FYUUNUSEo1N0pV?=
 =?utf-8?B?K1pKYTFpY20rV2VUSXhUaEt3TmdyOVp5WkVLa09GcnVBSnRYTFFOeFM4NG5Q?=
 =?utf-8?B?Sko3VW03bTdVR21Oajl5U1k2QUZuMVVtNlQzM3djTEh0enIrVDdYWEo0Qm1S?=
 =?utf-8?B?Tlp1V3F4ZWxkcDF6dHRDK0ExV3dUTG92NTc3YUg2cXRIVTJPK1Q1UWMrWUZ0?=
 =?utf-8?B?WEMzSUxnTm9UVkM4MXcyK0VielFuSTJ0ZDBrc2xIQ0UxNjE0amtZOHQyMW9z?=
 =?utf-8?B?VHN2WlNRWEFGeWtsbmpULzl2c1Vld0lkRzRBR3FIQ2RjV0FrREhZd3EvL3NQ?=
 =?utf-8?B?Zy9YeWJQYkVtNlVGMXMvZk84RU9xZUxvOG1lOXdQQVFCMWxJSllIblhyeTB6?=
 =?utf-8?B?Vk0xRElGRS9ZMXZCbXoxdVErMi9mS3RzV3gxVElLRitmYTFUdjBkZ1JMRHZH?=
 =?utf-8?B?dzEzL1ljMzhGT3M4Q240ck5HOUR6WTVObmN6YStnamV0OGwvcVFVZlJ6SXBT?=
 =?utf-8?B?YnNIZUtJMW9VbjI2R0cwVlZyQVhONHRvY3dWSjdvSEtTM2NHMmhpMGx0U2V4?=
 =?utf-8?B?clFGenozWldSV0lzV29QWlJLUUxocXJCcEM2cXRlNjNTbnVCS1VtaTg3eDg2?=
 =?utf-8?B?RklLcWFxNlJpUzRhLytWZlU0ZW94NDJvUjRjbUw0dUZSQVp2bUJNTFE3bGZq?=
 =?utf-8?B?eFg5a2p5YVYzYjdiRDZzZzhEcTA3MGdmVk9NbS9CQW9FbFlWcE8zVWhvU2lu?=
 =?utf-8?B?NEkydGkyWlV5YXFMcmo5cnZYUHl3SlV3MzNUeDBMRlNMT2hqUzRPREJkUWF3?=
 =?utf-8?B?K0x4cTJiMTh2ekZWT2EyTkdaVHlKaUtqWHNTV0t6MXE5TnFhbGJQL1NCRlRt?=
 =?utf-8?B?M2hpMzJheWhEa2dmaHFrTnc0VUpIYmFKTnJWVUw3NDUrckROOGZ3eTNBbDNp?=
 =?utf-8?B?eHI3cFBqRzVJR01VcHJXVlgxcFozK3VXQ0FkYnQ4V0FtVU15M09hMVg0MDI1?=
 =?utf-8?B?L2JBeG1YM3NMSGFNRVdWVStLMWt3elUzL1JLdTZ2WEYwbThISWNPdXFubUo3?=
 =?utf-8?B?NG1lclowL2M5R1VZa0pwdE8rdFduNXI0TTZJZDhIMzFzV3JSSjBBY1RFM0ha?=
 =?utf-8?B?MHJ1dFNjQ2xFQVdqU3dORnpLUE1LMThNRjBvTS9DYnVZUVE5cTRQeXdDTkFC?=
 =?utf-8?B?NWs1Vnc3MkgzdVYrWllJNUdJQXViRWIvMFh1cTF0V0FWUzgzcGZGS005QmZO?=
 =?utf-8?B?bkpUV3FIWEE4U0E0cTFaS21QbzZXR1poVXhZMjNvTHFNNjdRVkJtREtTYUNs?=
 =?utf-8?B?NzBHT0llaWhWNFpxWm4veE1rWENqb2czTGNYaGZLTmNjbjAydDVwTm5yR0Fa?=
 =?utf-8?B?RXNoV1NHa2xSN1Z5cWVUaDhxbXoxQkFEcEFJcWRWRXRMb1NJL05DQUtKUE1S?=
 =?utf-8?Q?WMr/3D5mntfBuWjY=3D?=
X-Exchange-RoutingPolicyChecked: nV0KeAeX1+wbTPzw2D9Nlk69vzEb/cxTEezL2+NKDdOlLnHJZR1QNpAYW1H2A8FnukOxGjyfNnbBc97BgVoYyMjMGRE3JLTF91ko+/vmQH/aHcG+DT6uVMsErEudeXbJWF6dUM4P+//aa8K7Wa3oNISbSt/Qv4irLpyJ8wPVdF9b3w7nSlGvYiKOC2oAg9fH73FWFOgRf488LWtVCrL4IudhcI0kuB3Xgf/cQkuRJcxOY0qWqoTwyBp8Axz6vstI+ilnPp3BtHN4BDT0MofLjSTDYfU/W2Po7HY30E5IZYPBGF8+7qykTkVCITW90Zaf9PAEgCVrNcuFPXxd/AVLPA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 62911bb2-fae4-420f-f7ca-08df60d27623
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:55:15.5645 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LwhcZpwy69MbGyW5kehIgIv980qg1xQOxkLyItJLbOi+AZz4821QbVVOVDNJYziZu6SIpzD1WoTJpwsnbfSj71PjIXWxHFBYmeQkEHoRGoM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6223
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 23-12-2026 12:22, Varun Gupta wrote:
> When xe_pagemap_create() fails after drm_pagemap_init(), the error path
> releases any acquired resources and then calls drm_pagemap_put(), which
> invokes xe_pagemap_destroy_work() and attempts to unmap pages, release
> the memory region, and release the owner again, triggering devres
> warnings and a duplicate owner release.
>
> Move drm_pagemap_init() after devm_memremap_pages() so failure paths
> unwind directly without calling drm_pagemap_put(). Since dpagemap.drm
> is not yet set during drm_pagemap_acquire_owner(), store the xe device
> in struct xe_pagemap and use it in xe_peer_to_dev() instead.
>
> v2: Move drm_pagemap_init() after devm_memremap_pages() instead of
>     special-casing xe_pagemap_destroy_work() (Himal).
> v3: Use xpagemap->xe in xe_peer_to_dev(); vr may be freed before
>     destroy_wq is drained. (Sashiko)


LGTM
Reviewed-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>


> Suggested-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Fixes: 8a52f4d9b1ef ("drm/xe: Use the drm_pagemap cache and shrinker")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Varun Gupta <varun.gupta@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_svm.c | 22 +++++++++++-----------
>  drivers/gpu/drm/xe/xe_svm.h |  2 ++
>  2 files changed, 13 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index bc6902b5bf57..bdd5cfb38e83 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -881,7 +881,7 @@ static void xe_svm_put_pagemaps(struct xe_vm *vm)
>  static struct device *xe_peer_to_dev(struct drm_pagemap_peer *peer)
>  {
>  	if (peer->private == XE_PEER_PAGEMAP)
> -		return container_of(peer, struct xe_pagemap, peer)->dpagemap.drm->dev;
> +		return container_of(peer, struct xe_pagemap, peer)->xe->drm.dev;
>  
>  	return container_of(peer, struct xe_vm, svm.peer)->xe->drm.dev;
>  }
> @@ -1960,17 +1960,14 @@ static struct xe_pagemap *xe_pagemap_create(struct xe_device *xe, struct xe_vram
>  	dpagemap = &xpagemap->dpagemap;
>  	INIT_WORK(&xpagemap->destroy_work, xe_pagemap_destroy_work);
>  	xpagemap->vr = vr;
> +	xpagemap->xe = xe;
>  	xpagemap->peer.private = XE_PEER_PAGEMAP;
>  
> -	err = drm_pagemap_init(dpagemap, pagemap, &xe->drm, &xe_drm_pagemap_ops);
> -	if (err)
> -		goto out_no_dpagemap;
> -
>  	res = devm_request_free_mem_region(dev, &iomem_resource,
>  					   vr->usable_size);
>  	if (IS_ERR(res)) {
>  		err = PTR_ERR(res);
> -		goto out_err;
> +		goto out_free;
>  	}
>  
>  	err = drm_pagemap_acquire_owner(&xpagemap->peer, &xe_owner_list,
> @@ -1989,18 +1986,21 @@ static struct xe_pagemap *xe_pagemap_create(struct xe_device *xe, struct xe_vram
>  		err = PTR_ERR(addr);
>  		goto out_no_pages;
>  	}
> +
> +	err = drm_pagemap_init(dpagemap, pagemap, &xe->drm, &xe_drm_pagemap_ops);
> +	if (err)
> +		goto out_no_dpagemap;
> +
>  	xpagemap->hpa_base = res->start;
>  	return xpagemap;
>  
> +out_no_dpagemap:
> +	devm_memunmap_pages(dev, pagemap);
>  out_no_pages:
>  	drm_pagemap_release_owner(&xpagemap->peer);
>  out_no_owner:
>  	devm_release_mem_region(dev, res->start, res->end - res->start + 1);
> -out_err:
> -	drm_pagemap_put(dpagemap);
> -	return ERR_PTR(err);
> -
> -out_no_dpagemap:
> +out_free:
>  	kfree(xpagemap);
>  	return ERR_PTR(err);
>  }
> diff --git a/drivers/gpu/drm/xe/xe_svm.h b/drivers/gpu/drm/xe/xe_svm.h
> index ffc1cc808102..9c013dcf10a7 100644
> --- a/drivers/gpu/drm/xe/xe_svm.h
> +++ b/drivers/gpu/drm/xe/xe_svm.h
> @@ -80,6 +80,7 @@ static inline void xe_svm_range_put(struct xe_svm_range *range)
>   * @peer: Used for pagemap owner computation.
>   * @hpa_base: The host physical address base for the managemd memory.
>   * @vr: Backpointer to the xe_vram region.
> + * @xe: Backpointer to the xe device.
>   */
>  struct xe_pagemap {
>  	struct dev_pagemap pagemap;
> @@ -88,6 +89,7 @@ struct xe_pagemap {
>  	struct drm_pagemap_peer peer;
>  	resource_size_t hpa_base;
>  	struct xe_vram_region *vr;
> +	struct xe_device *xe;
>  };
>  
>  /**

