Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FE7606A327
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 23:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ADq1J8Dm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D65D10E179;
	Fri, 11 Dec 2026 23:23:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA62310E179
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 23:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797031390; x=1828567390;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=b6YiSwqL8y0kq1ggqYfhWWVVs8jvVWSNp6Kq5WIG5L4=;
 b=ADq1J8DmFjOysHrYEiZNcct2ZMSn9v7xospmY6P8ZOYORZsj8n1Iu9nb
 roMqwlhOFHzSE2+maZ5FWKdDysp3yYVd5uPF1jaHlDup6MJvUkE0E1D+R
 gE47vM6slFUBF/siA4/wyIzHqQyhXG0rs4Ns1qmCDWKkPk8ldRg+lzRJj
 auWapG22DoLYLXTa1SWlhQEI6sF675n1aG6RtdRZnJuyCPEUbd2/u4AL8
 IeM7LnXa3ZYP/UQy1vvp2+hLgc8H3kd5EjOcrNnlW3dNe3azsPM2r4c6F
 7ISGQRwRGOHaE/svQPfcn+tkH5PpuST98m2mkPECuERNc7QpQrYosZu6k A==;
X-CSE-ConnectionGUID: LP1qg1mETBWVwDnFQI2UuQ==
X-CSE-MsgGUID: W3T+CN8zSTq03xDv8ogRMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5945937"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5945937"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 15:23:10 -0800
X-CSE-ConnectionGUID: FwUfGMkeRMGIDo/Y16yogw==
X-CSE-MsgGUID: ODtBjoAoRA6K0loBRGTUXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17704129"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 15:23:10 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 15:23:09 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 15:23:09 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.0) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 15:23:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rioOLu0UeoWBuqNpC3aAG47A+dM4v8Dx+hpNRQOQ4eDlYhK65IPjNv2aKsHs6gdmur9YO4GcnihFV4+GWWsa8kLLSf9Oa5mTiZmDDIsIWCrjCLat0Sh2QGwc2HzBc7VD4oHL+SCtTS9fAZT0+Afo7Nv0ondkx8Yrt5BTCkwzeslSLxAFKgjnKc6mrYtTOGnlLNS8bvNMd0E2Idb8GKCUyQvjKNTTKy253Jk90tvswmk4NqaJTZ7axFX6HztcHSRxtGok2g/1Kz08zfkHW58/I7VeaFuvKrZKP/D534nG00hI5VZv4V52PKNcQBe/XJ9XbFtGeTzHzbjvwZA2Oz1N/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b6YiSwqL8y0kq1ggqYfhWWVVs8jvVWSNp6Kq5WIG5L4=;
 b=WaVlwM31a2U/SqkYNgS5rx8s3RnABj8P1Lyo2TMb6HN7b3nMZyKIAySvoE1p6A1gmdZx5HOVHd93MzpZ/qXLkR+4upzJEJoPT9APHlzrFplsjQAaBrS9YMGHyfdl/HtD1n/n7w8mYov0Uu7nDh4FqM5+/QxfsUdgnZOtN0zDfLgh6kxGggX7kifF0oDkATMgqakM+BeAnTjH8y4O3JdvzDC0N6ATZ6Wy2OvJDcXXIoJt2rQvno0uYwG8zZaWVB1LpN8uwmTFq9Mmd3+1rAfqzlJuojuyM5CENSrtOPGZRt3FC1AW6CLG0lNvdnh/nuE1wV5HIPF0RkgMP/RRGn0NSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8) by PH0PR11MB7613.namprd11.prod.outlook.com
 (2603:10b6:510:285::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 23:23:06 +0000
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f]) by LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 23:23:06 +0000
Message-ID: <4254331e-f231-4416-bf35-ef1d0787d82d@intel.com>
Date: Fri, 11 Dec 2026 15:23:03 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] drm/xe/guc_pc: Fix the minimum frequency within rp0
To: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>,
 <intel-xe@lists.freedesktop.org>
References: <20261211171307.2354707-4-balasubramani.vivekanandan@intel.com>
 <20261211171307.2354707-6-balasubramani.vivekanandan@intel.com>
Content-Language: en-US
From: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
In-Reply-To: <20261211171307.2354707-6-balasubramani.vivekanandan@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0024.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::29) To LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB183078:EE_|PH0PR11MB7613:EE_
X-MS-Office365-Filtering-Correlation-Id: 80ed93c4-b6ed-47a4-5ef8-08df57ddb610
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|4143699003|18002099003|22082099003|3023799007|10067099003|261028144727099003|261022105027099003|261021123027099003|56012099006|261026121527099003|261009223027099003|261021121427099003|261021135927099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: nakn3aad33d9DXp1KS1rtSZwi+GJrT1zxMBQg29O8WZhASgO8KwR68KPb7eMe3QRRV8ye0CHj8m+HU2f9gKfFl6omeitgTIT8N5Ido52LYbvCPxl3yl7OB/lcaLBfbYDNTBx/ByXGwYbcIppXoyiU1gz/ZrKUMMdZ/1NGco0HYKeVNXV5cPJURGR41n0eqtDFnUrQUcqqO3YNQifhHF2SkyDmTiEfHyGYRq83YbPrMwlTX0+SiDt1zU+ekURyg4Lc6QBDR0If7P4WaHR6V3+bKxLT8zQKPitHUtdyRw39xeVH178zSXbpaJ73lmP4c/L7NhKK39DdE8PPeJhF8eRRJ2/uYKkeqN8sCOe6qQU3TSkyVC+CT66jDWIRPuKLb25CFAAeOVHyQKCWaNGM/eDDdNFuZ5nLNZG+QxePldRSFboDxOp38cWbuBwQYQsDXW6l3BmfnbjixBX6GXuncMEBldlTn1Uw5OemLTDCbndE+JJXJvHAdD+x2I8Y/VRk8rIpEx50uoB5/NkHSssDKQ8oEe+TWaXnqqxHIw+SLUxZLXh2cX1V0Q+hiWdNBLkt2zyLknsS3V8kHB5E8J4m9C2VhR68U1Iv63d9QWHzzT26SB/dqcOp/e35cd4mrxt3FbRAftMvHJo2sLX7nqVpSqNspNhta0ql2Gg2R6R9QzJB58=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB183078.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(22082099003)(3023799007)(10067099003)(261028144727099003)(261022105027099003)(261021123027099003)(56012099006)(261026121527099003)(261009223027099003)(261021121427099003)(261021135927099003)(261026140227099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V21weUNZZ3pXL250WmcrSERzcGcvWWR0ZisyY2dzZVdBTlJ5eE83ZWVMWjht?=
 =?utf-8?B?SlRGZS8xWEdGR0pGOS9MZXZNeG9CN3hTMW1oU05hT093eGlxRTc2elJvOVE1?=
 =?utf-8?B?RzBldXJEWXVEQ2NTUWJERURzOUtVUmVZaXhST01VNEVTTTdZTDlsQWZaUlZV?=
 =?utf-8?B?SE5LWWFLTmpTQzdVM1VTOW5saHhNS2Jja2U0NTdsQVVZLy9HdUJiSkVaNndi?=
 =?utf-8?B?cUZkdEdMcUdkUmd1TjVDSlp4ZThvQmZrZWg1cmwwOXloK0JnemdpcjhUZkVx?=
 =?utf-8?B?TDBaWEFpemQvN282OXNneDF4L1NhL1NERFgzL1JwQ2hRSURRQWRoSEh5ekc2?=
 =?utf-8?B?YnBVUjNvVkZGeHNaRWw4bmpqWEhuTXhzUFNYSGlKbzN1VWltTXNIdlJaYVhK?=
 =?utf-8?B?cDZVcmdXQjlGbXVSTFFrME9BTjlSY3hkUEMyVHQ1bSszWVJ6SWcxNjBzSUx3?=
 =?utf-8?B?c243TEljTHFWZGpUY1JWcWhCK05zSGZ3MXNxYUxRWUMyN2lDMlo1TjRDMG1h?=
 =?utf-8?B?VXZWVXgwc09Pd1NTRk14TDBEcDM5aDMxdWF4TkpwUG5XQWQrSmZoc0toaHZp?=
 =?utf-8?B?NUJabU5IS2txMVlhd2pGWDNLQzR3d1k4cm5JaDZEVDVyeE9TbnE5a05YTmZC?=
 =?utf-8?B?L1BDbDFqY1l4T3IwM1hBSWVRQnRNMmpwZDhJcWVtZEtodUJKdHdwS3VVRlFX?=
 =?utf-8?B?YUMzU3hBZ3dUZXJnKzQyNXVnQm9QZnN0aFJvSWl2N0FLbVZ4c0FNLy9wdjJR?=
 =?utf-8?B?Vnpwa0dxd3k3YWxwcHRhT0VFdUhLZDB5eUQ4QWs3ZkVHcDlScnFWUjZ0UjVJ?=
 =?utf-8?B?UTN4V1ZxenNROUNmNnVFUHlUZDBpYVlzUnJnUGI3UjNQTFR4VTFsM3hxRGQy?=
 =?utf-8?B?U1hlbkFrWitBYkhKbVRQQTlZWG1Vb2lDT3oydVBFQzJvb25ENnNGVnZVNlY3?=
 =?utf-8?B?Snc4K2xjU0V4YkRxVWdhU1VRSGJvNEF6OWMwZTBRNjBGVVBxb0daQUsrZHFo?=
 =?utf-8?B?MUVxU3J6Z09UWVkyTkgrR21oWUgxbHVvV2NLbmVjM05jN0hMUWhhbERuaHMy?=
 =?utf-8?B?OU8vd3JUZnc1a0NKejY3cVJlQ3AvWlZZUGo3RVZKSFFVdkh6b0NCc2ZCeDJN?=
 =?utf-8?B?WUFONUZReVJxLzMvejB0RTYzdUtDWG83Vjd6Y3hRL3p2UnJsUFJyMXpHU3Er?=
 =?utf-8?B?TzZKcW1aU3ZxQ3laZzBvb1NHanVaUjBVRUdnOTYwVy9HMzVOaVlwN1MzWnNU?=
 =?utf-8?B?ZWNENGhXUE1uYzVpbXlQMklBUVRxZG9JcHQxbS9xc05NT09tSFJkRWI4RGty?=
 =?utf-8?B?bklFakpPSlJJZks0NEFZUlcvby9UWkVWbkhPSzVOc0dsdk9KYkQwWW0vQXFN?=
 =?utf-8?B?UHZkY1FsTERuQnRpK1d0SitmZWhVSVhDTE1TUnA1cmJjUmVpWFFTL0VaSnlY?=
 =?utf-8?B?MFlsNmw5Z01GSFZlN0JrZlpEYWxuK0lNemZNQ1hLUnl1TCt1cUF2ZGNIZkVF?=
 =?utf-8?B?YjdHT1I3NzV6dkUyMmg3NGcxMUYxQ2ZLNCtQNjA1SnE2ZzJOTmVYc0d6YURL?=
 =?utf-8?B?U3h5UVRhdWh4OFpUWUczN09GWTEvenJlaE5LMFhpdjJWRVRPdnJTcGo3MmN4?=
 =?utf-8?B?YjgzdkRQWFNlYnpwSkkyN3RxL0REd1gvcjNCVGtEdndjeExNUk9JVmNzTlBW?=
 =?utf-8?B?a2p6Z3lpM04wUlljWC9VamF1TzBVbWtLeWlQOEN1M094VXdld3lMdUhlODUx?=
 =?utf-8?B?Sm9PTENiSFp5TkhMNWpLVXBDU2FKdEd0ekZHdzZjaUxuQk54VnFScFB6NHo3?=
 =?utf-8?B?Qkh0dFhONURQU3B1YWZBVWlTL01GanluSmoxcHVlTFlyQzE1aGtvTzlncjRr?=
 =?utf-8?B?alZURDVpZ2JtWnpMcTUrODU1U004SmVQZ05OT2VXdklxTTJpSS90OW9IdkxC?=
 =?utf-8?B?emt4dUdhREV5SmJGb2c2YVdWUFdCWkpBY0FQemdwTTFHQzBRUjJsUGtjenJq?=
 =?utf-8?B?MFc4RHdzL0ZsZjR6THYrbUNuTzUyZUp4U1I0aWhZNkVaUHpkTUlIOWJOL20r?=
 =?utf-8?B?NTJEV01UVTNlK2pUdjJvVkx3VStRT3J5SHREb1NHSVhLL2M1TEZSNWxCbjJh?=
 =?utf-8?B?dXZrVDg1K29JM09DKzAxN2lxdjFZM2dxd05QejhOZ1ZNVVVsWTJ5NHNZNW5P?=
 =?utf-8?B?SVdJSmtCRGtZOHhhNElTS2NHMmZVV1YrN3RFWW8raDJ2NlhhZ1NxMXJreVNq?=
 =?utf-8?B?cW1IQ0h0RkNLL2g0cWN5NlNBVytVNXRNL2U1OFloWmh6cnRWdFp5cWFsRGF2?=
 =?utf-8?B?MWgydEozL01UbHFlVFlzd0hqVzA1bm9kUFhBU2xsOG9ueGRucWp3c04zU0ty?=
 =?utf-8?Q?WzfMiKFAxEjy2J+8=3D?=
X-Exchange-RoutingPolicyChecked: KqCGbNL4bLnksDsE7JpYSNwRCt4LZti0dD9yzRWPbod05+860JZAmZm/vIawFCQ6g/LNbCFJzW+HAoehNbtqjWDkATMW6m/54hvHkUeokBVdP3oiaGltgmg8OFpZBnr+R1vSGWen23Rh6R5RufdGJmcoO2Eh9Dcg1ZP0qkLWI9JhZbyG53lOUQc/nVq2EASC7m6CoZhViOf6pUwwoRJUXJYvFafu/ExGHU0uxSGbC765gQjNzy/7vASLtoAGb71XQS3NHR4cpKYRmtI9TIuIhz4VbSQGFrR3yO993goqWDRs2Qbj5MmsWa/dlorE0AQulmoXD+Kwwlipw6dDOCw4Sg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 80ed93c4-b6ed-47a4-5ef8-08df57ddb610
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB183078.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 23:23:06.4999 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +O/nglmFn2VnaWOtYCpqBWRo8bGA8nqBJLWmow1iSIpWOscEI7kzcSbow7+YmjwBt+E5ZqanKqx1GVLutHHL0m8TKZaH3F35Jy2IIUOPzAI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7613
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


On 12/11/2026 9:13 AM, Balasubramani Vivekanandan wrote:
> CRI and BMG platforms set the mininum frequency to BMG_MIN_FREQ. It is
> possible that rp0 can be set to a value less than BMG_MIN_FREQ.
> In that case, pc_set_min_freq fails to set to frequency to
s/fails to set to frequency/fails to set GT frequency
> BMG_MIN_FREQ leading to driver load failure.
>
> Clamp the minimum frequency to rp0.
>
> While fixing the minimum frequency ensure the max frequency is also
> adjusted.
Nit: no need for new line.
>
> Fixes: 0305271b007d3 ("drm/xe/cri: Drop force_probe requirement")
> Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_guc_pc.c | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
> index 7765b96264f5f..753c0475b7e80 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c
> @@ -944,8 +944,12 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
>   	 * we aren't expecting high power output across board
>   	 *
>   	 */
> -	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
> -		min_freq = BMG_MIN_FREQ;
> +	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ) {
> +		min_freq = min(BMG_MIN_FREQ, pc->rp0_freq);
> +
> +		if (max_freq < BMG_MIN_FREQ)
> +			max_freq = min(BMG_MIN_FREQ, pc->rp0_freq);

We don't need a check for max_freq here. GuC first applies max_freq 
limit and then min_freq second. Technically, we are allowed to have 
min_freq > max_freq.

With that fixed,

Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

Thanks,

Vinay.

> +	}
>   
>   	if (max_freq != pc_get_max_freq(pc)) {
>   		ret = pc_set_max_freq(pc, max_freq);
