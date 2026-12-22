Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7B8606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 09:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hb4YzyeW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D642010E0A0;
	Tue, 22 Dec 2026 09:04:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CC6B10E0A0
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 09:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797930252; x=1829466252;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=XGEeo1ipPydj8xez1+OV70RkgjtuDFG6BX3LxEq61lQ=;
 b=Hb4YzyeW29YWbl6jELso4Fad+Aqwa+xRwEFdsb+faznmrtcuU0n/8Ckt
 hMqO7k4V6LSXUaOuq9GpQ04dt0yN6MBW5pmqib4W8ws5aMtvuaVtrMVnd
 zDe87YzkNbFif+mOxg05gDyN5N9Js+el31OqDe0TquB/HPAok3ZdLRgcH
 PYzdEiDHBcC7SL8VApi2hSRqFd7uBHx4LhElq9l9Kwj7vm8Qdm7GsYCLT
 TUMVT401cMhOcXqWD3N9G9EclHvaoL3WnWF5qtpw9bSjuZWpGmyDj7G5j
 06lAxGyFeRAE2SbfFaRg0+H8zFCpFcgqZJOuxGAU5JgJ0Qbc2J1gjWXD+ Q==;
X-CSE-ConnectionGUID: wc/bk9V2RIGoymfX9RAKwg==
X-CSE-MsgGUID: oO5s3cmVQq6XHFWzSddbtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7034859"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7034859"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:03:57 -0800
X-CSE-ConnectionGUID: 5A94645ARX2GVM+6aQdLVQ==
X-CSE-MsgGUID: 4CuJdY12SKe9LqV//v3BNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20701968"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:03:49 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:03:47 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 01:03:47 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.52) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:03:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vun/AwuTwYHyvK9wrk3Si6fEw9kwrVsFuir/D1LuKMYFs/kM0h4SBo8vX9InK1VvLZfR0Fb4+BEvUBuEWqym6/uwL48Tyqu3cjqleECTGuhpCt0aPLt2hMPhWHKbEV+ve9yU2ezHkwDxbL4ehfr4C46l4SvvwkxdjQBKhtsMJUI+tjh0k8ARaweAka+neE5zVS1wZk9iv3j3+GrV3zvZPVLPlWxp8toOHhNbJINlAyjjLlHG7rA+1sZjzoIEn0pEwIuaYCoTIB0+Y7kknXPeVvbjMv++igrf3xgDn2d3OHC7+O+05JngEpiEZyvQvy92nmGB1p8e8uhiGOCKSmbj6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XGEeo1ipPydj8xez1+OV70RkgjtuDFG6BX3LxEq61lQ=;
 b=ODdEtZm/ogVZUI/u7gsydMM852RxIhhvLV5ztz7N3pYWZ+adRHDRnSOhUzV0rRHE9zrEF8WEVtnXYbTCqk8FPYMVhUfp2QgZx5u12IqNEiIRKz18+u3cy/xjdPVXiW9N/KU61K9vP4xFzc69LXHQN5NeCHjVBoa+QvIn0wdEcSGb4vSW6Vc+mEy74Izyb7J7w8V7qnGMJZ/HMGDxgOwu0VUUoKQuZEPyW7nr3vVdZoMw8UF2ZA+dYs1jJpL/3b3Q9At1vTLMGPEogV6reXrY3mZUvLuYAPBQqFdTneHYUdWzgGxPpJ1IMHDBsHSjyLk11N6rNdizn3gFvez/xRqTJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SACPR11MB967231.namprd11.prod.outlook.com (2603:10b6:806:548::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:03:30 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 09:03:30 +0000
Date: Tue, 22 Dec 2026 10:03:26 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
CC: "Laguna, Lukasz" <lukasz.laguna@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v4 05/13] drm/xe/vf: Document that page offlining
 configfs is ignored
Message-ID: <20261222090326.wbkysexmsqvp4zy4@intel.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-6-lukasz.laguna@intel.com>
 <SJ5PPF33E90C8BE576A508FA498038A4CED8158A@SJ5PPF33E90C8BE.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <SJ5PPF33E90C8BE576A508FA498038A4CED8158A@SJ5PPF33E90C8BE.namprd11.prod.outlook.com>
X-ClientProxiedBy: WA2P291CA0039.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::25) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SACPR11MB967231:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a4b4018-36ec-48cd-0d73-08df600a72b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|4143699003|11063799006|56012099006|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261021123027099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261009221227099003|261102123227099003|261009223327099003|261009220027099003|261009223027099003|261009221727099003|10067099003;
X-Microsoft-Antispam-Message-Info: PQf92fRdnxtkvnHcCsbs3mK85Md0Vmb4ucSUlKjGbOM7J/TR0a+G00YMS0XXy4bavZS6zPcahAfDQK6cVx8qQNQItujOXJdMFbxvo+IOX/a7QsUShlPAkH5g7zlmYEJDgeg22dB4HyJXF0yV3hG42d2/Jz3ih/87HXNHGqjOb4oc4x4a+Tdds88UOBkgvQXTAgnNvodq9EZM8bQo5mmhbVsMfrfcYZX4ju0mwXsGI3xCpyHQ5rQpx40flNgD5kiQIOGlMbfiCGlnPIR3xKHX4lm0YJPnYWpw2pYx7r2ojDcW+N7sAU4RqHZUirrNC9tCukLL/ssxikTNBC0xfU2AxOkZ6/PiT//zBi04qdOhE+edMzzmcdzdjzmr/xX8S0Xaz9W5m2Ox/bTNrDlkfxh9XGx+7/kEgH4FcZHLVRUUyCuXmeAeOR6+BYRh8ygypmoWYPZm42dU9nzMzrTV+RC0JNutfR4/ucuIYEq21fB4TwXBaT1hAarXUMvFO4ZjKGktexzT8J9zs9bAwVZWd+2Ws0EamZAjngz96griILzDHC6uG1TB+nDsaxb1LZYfNdJ1WX96+XlM+pHX1P43UXJhhcWYjEGs8fwOhZUGEU3zkyqIwhYjMJSUj5ssFGu4GUS7RzDQk+mbuWH/qHfAyzsQC4XwyUErbhED2ZYeHSxk9SM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(4143699003)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009221227099003)(261102123227099003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aU82d3FDZTE2OFpLVnJKTkFSdUxMN3R3K1YveGlsZTlseXNiZW5KeFRySTVE?=
 =?utf-8?B?VGl1TXpQa1hVVkpTVEE1SUhuUW5OcVpVNDYyVWV1aUZUKzZQRmJMZ3F4YlBv?=
 =?utf-8?B?RFZUdzRUWjRqeEJPR2kwSTBhM3YwcnVPbnNUMExMc0k4UmJGSnZPQmVyZWdq?=
 =?utf-8?B?ZkoyRVlIVERmQk04M1dNZmdYZldudlZKMGR6Y1pSNWJFWU15N2RHN2NLTkda?=
 =?utf-8?B?a0Y5U1FJU285ck43QnVZNDB4ZTgyR1BhY0xnVXplMmNINTUrOXBNZVY4WlNa?=
 =?utf-8?B?ZGdjZXNEaElTdGtlakZINVVUMzdXZEpnRFluQ01VdTZlWmZvQ0pZay9IcW51?=
 =?utf-8?B?VmNpYW5CeGpHLzM0MERtK3dRRVFsZDM3U2ZmYnFzSzlHZUhXSTdkUTRyV3Ny?=
 =?utf-8?B?K1J6cXoydmZQT0x6T1dlS0EzVVVZWnI0dVdPS1ZJRW5yTzloN1h0RitScEZ4?=
 =?utf-8?B?b1djVWw3QmR6ZkREd3dQL29DWGhkd3RNbFU5RmkrOHRCZkg0UUNWR3l2SXBh?=
 =?utf-8?B?Si9HSVZqdlhYbEdHTDQxdW5qN2hoa2NWM0ROdnEvd054dmVOZTM2Mzc1VzZv?=
 =?utf-8?B?cWV1dWxLR3E1RVc0R0oxVXgyRDZJbjNNait0N2d4dmg2R0RJbm9BNXVEN3ls?=
 =?utf-8?B?MEFBTjVQdWdzYnBLOEQ2V25KcjNhdDV1djQxWHpiQlQwL1NJdXFReHBUYXkx?=
 =?utf-8?B?S0UxNndRUU5QSGREZEt3Z2J3WjRYd25wak1CbzdRZ0tyQ1lvc2UyalgrMCts?=
 =?utf-8?B?YzdVb1V0cjFpeGdVOUdiMEVlRi9VWHBRMTZjZ0lUQWhNektsdXdSMFJLbyti?=
 =?utf-8?B?NEhFcXk4VndMSEFCS3RnVExwbFd2NkZCbmh2VElSVEx4cXFJanZkQ0dCdTNK?=
 =?utf-8?B?VmJqdDhkdU1WbXFXVSttOW0wTGgxbVhCQWRVK1VWR0tQcDcrZVhnMmRmM3dO?=
 =?utf-8?B?d3lUZllPY3BVYUlqNFNob1M1aG9jL1RTSnJqQnA1dG1CMHJRZkhTbW1OQ2cv?=
 =?utf-8?B?RHVUdzFTdjR5eTBxVDRIb1FPUzJjK0xZSXlYblNFZ01QUWtuQmRVMHp0N0cx?=
 =?utf-8?B?UDI4b3cwU1hvY3JSS2VMWWFjWGVqVzdqL3B6UWpVdmlxR1hBNDdjU0hGMTU4?=
 =?utf-8?B?cWE3bmZDUUdoY1gyM2thOEJBM0FUWEtKb3d1Nkc2MDA5ZjVQYUtteEJWcXY1?=
 =?utf-8?B?aTlkb1VEQnRMdDl3UVA5bnppdXpHMlE3MDZ1V21FVFpPOUlrR0EvNjN5NHVl?=
 =?utf-8?B?NGFydmZEYTV2U3NoT3hycmQyM0w1VUJqL2w0V3paNlB5QmF0NUd1bGlFcjgw?=
 =?utf-8?B?S203R2p1TVU0VzFpeE12enNYZHlkVlVpN3lpQ2ZVYmRJRXpTTGhhWit6WVpl?=
 =?utf-8?B?dlRVZndSWnIxeUdYTlpTM3lhaEFxVEdnSGdlQXRqNVQzVXd6aEM5ek5uM05a?=
 =?utf-8?B?Z2U4MTBlTlFoaThPWTNOc3U4MUhodGlUZHF4cFNBQjVPdy9BdURNTkxLZ3hK?=
 =?utf-8?B?UFpOblp2YWNkNUNJeE1oQTRJdGNSZEsxRkRUcEMvYlV6MkF0cEVNY05kaWxF?=
 =?utf-8?B?Z0FJMlNITmRuVWlKTjltV3RrOEd4cnZaWWFIVnBXTEtHY1BuVitKajdBd2dU?=
 =?utf-8?B?aGFmbVNIeFBPbEFXenN0QThGYTdLZEtORTBZTjJydnREUmhZL205M3NaQk1D?=
 =?utf-8?B?ZCtYQk9FQldtelNmdmpPMDFtQWwrVE5DdjlLUnpYV1JpbXFZM09HcHdWamI5?=
 =?utf-8?B?MzFvR0pmZnFvUm1BdHA5cUNOL1BCbGxzYVgyR0xMbXNxaW96WEhMZjVDUGg4?=
 =?utf-8?B?YldveHhSWHBpTllpZXo4UlBhV3c0cGpGWGlMcHVIazBYQ3B0ODZjeUlpZFJy?=
 =?utf-8?B?Rmw1YkdrakNLWUFFMzFNUm1HeGt5M2Y3aU5mYlp0dFBNajZhakFqRy9IOGh6?=
 =?utf-8?B?ZHg1RTdNeGl6eXJOZnl0c1dDOVpuSVdQWVBKTU43czd2dmtoaHMyckdkRWNh?=
 =?utf-8?B?NXpWU3paVmNaMGxsWmZQNkU3bEVjVTJFQWFpSEpFUEhlc3c4dDVDQ0l3L3kz?=
 =?utf-8?B?RGNZeThBUlYrRG1mSDdJWGgyT1VKQjJZZzJzTENuTHEybzlPYmcrMEZrb3kz?=
 =?utf-8?B?Wm5OQy9Hc2hnQ3FWd1hDSmljc2dpWTdDNm4zTEJhalpITEw3WE5BUnBhcTh6?=
 =?utf-8?B?Y1V1aEZlenQ5Tm1LR2RuMDBRekVCM2xpdnpuSitnUEtXNU1ma2tIc2R2NkV0?=
 =?utf-8?B?bDRiSEdYMGxSZVZWQlRUM2o1ZThoeldhbURYNDNGZ3RodytraVl4Rnhwb1hY?=
 =?utf-8?B?ZnJhQnlYVUFWNTlDU0xEUXAxOEg4WFNhMGxpVnlTcjdURmtLaUU4Z2FucExW?=
 =?utf-8?Q?BDThlK2ojIr/6n/k=3D?=
X-Exchange-RoutingPolicyChecked: hFXjlwFAxa8+JI2FMPh56hmu0MSMTDsrmwBCcWabO7/50zc9XQC6IQSlFDmYOINJGnqmAX/FhQM3TgiqPztTI+H6i6wcefcSqOE5X1SUoqqH7h1NRgzDls8IPz2ueVcJVZnSwuXfIZuCRSEbU86W1C3yJXOgsi26/Oj7puWPE4AYwzgNdy+A85SfVS0ZW+P16dB0oveGIrlya++B8zIAjVq/yajyqnDqKpA5LhMUM2DMhsJWHpdhv+MWW9SM0X9tXAxOOfhi57l4xn0/9JLTLpIXJJTPj/K4BS+JQQgSeHMqQcY5XFpgaIth44mlWy/ok/D41reOsxMFA7GSHIGDJQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a4b4018-36ec-48cd-0d73-08df600a72b8
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:03:30.2049 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iTX3PcKH1Bzl3GYK+3K6u353Wz+yOqpUJuGqDy1Ze9xS07CPn+ENGNZdmmJfuBnV6Tj9WllmfweVdqT7Ns24EWB+e85vBY4mvTDdZoz28hs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR11MB967231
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upadhyay, Tejas <tejas.upadhyay@intel.com> wrote on wto [2026-gru-22 06:28:22 +0100]:
> 
> 
> > -----Original Message-----
> > From: Laguna, Lukasz <lukasz.laguna@intel.com>
> > Sent: 22 December 2026 01:45
> > To: intel-xe@lists.freedesktop.org
> > Cc: Piorkowski, Piotr <piotr.piorkowski@intel.com>; Upadhyay, Tejas
> > <tejas.upadhyay@intel.com>; Laguna, Lukasz <lukasz.laguna@intel.com>
> > Subject: [PATCH v4 05/13] drm/xe/vf: Document that page offlining configfs is
> > ignored
> > 
> > On VFs, page offlining is controlled by the PF, which tracks the bad pages and
> > reports them to the VF. The enable_vram_page_offline and
> > bad_page_decay_secs configfs attributes are ignored there, but configfs can't
> > reliably hide them for VFs, as a VF assigned to a VM can't be identified before
> > probe.
> > 
> > Document that these attributes are ignored on VFs. Resolve the page offlining
> > policy in a single helper at the beginning of RAS init, so it no longer depends on
> > the has_sysctrl early return, and log there that the configfs policy is ignored on
> > VFs.
> > 
> > Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> > ---
> > v4: Resolve the page offlining policy at the RAS init (Piotr)
> > ---
> >  drivers/gpu/drm/xe/xe_configfs.c |  6 ++++--
> >  drivers/gpu/drm/xe/xe_ras.c      | 28 ++++++++++++++++++++--------
> >  2 files changed, 24 insertions(+), 10 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_configfs.c
> > b/drivers/gpu/drm/xe/xe_configfs.c
> > index 3a05e1cd9dda..f2267eb1a9b7 100644
> > --- a/drivers/gpu/drm/xe/xe_configfs.c
> > +++ b/drivers/gpu/drm/xe/xe_configfs.c
> > @@ -163,7 +163,8 @@
> >   *
> >   *      # echo 0 >
> > /sys/kernel/config/xe/0000:03:00.0/enable_vram_page_offline
> >   *
> > - * This attribute can only be set on CRI before binding to the device.
> > + * This attribute can only be set on CRI before binding to the device.
> > + It is
> > + * ignored on VFs, where page offlining is controlled by the PF.
> >   *
> >   * Bad page decay:
> >   * ---------------
> > @@ -174,7 +175,8 @@
> >   *
> >   *      # echo 3600 >
> > /sys/kernel/config/xe/0000:03:00.0/bad_page_decay_secs
> >   *
> > - * This attribute can only be set on CRI before binding to the device.
> > + * This attribute can only be set on CRI before binding to the device.
> > + It is
> > + * ignored on VFs, where page offlining is controlled by the PF.
> >   *
> >   * Allowed engines:
> >   * ----------------
> > diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c index
> > b759fb11de6d..10fa6c464e39 100644
> > --- a/drivers/gpu/drm/xe/xe_ras.c
> > +++ b/drivers/gpu/drm/xe/xe_ras.c
> > @@ -19,6 +19,8 @@
> >  #include "xe_pm.h"
> >  #include "xe_printk.h"
> >  #include "xe_ras.h"
> > +#include "xe_sriov.h"
> > +#include "xe_sriov_printk.h"
> >  #include "xe_survivability_mode.h"
> >  #include "xe_sysctrl.h"
> >  #include "xe_sysctrl_event_types.h"
> > @@ -1557,6 +1559,23 @@ void xe_ras_set_aer_internal_error(struct
> > xe_device *xe)
> >  	xe->ras.state.aer_internal_error = true;  }
> > 
> > +static bool resolve_enable_vram_page_offline(struct xe_device *xe) {
> > +	/*
> > +	 * TODO: Replace with xe->info.has_vram_page_offline once the
> > feature flag is
> > +	 * plumbed through device info.
> > +	 */
> > +	if (xe->info.platform != XE_CRESCENTISLAND)
> > +		return false;
> > +
> > +	if (IS_SRIOV_VF(xe)) {
> > +		xe_sriov_dbg(xe, "page offlining is controlled by the PF,
> > configfs policy is ignored\n");
> > +		return true;
> > +	}
> > +
> > +	return
> > +xe_configfs_get_enable_vram_page_offline(to_pci_dev(xe->drm.dev));
> > +}
> > +
> >  /**
> >   * xe_ras_init - Initialize Xe RAS
> >   * @xe: xe device instance
> > @@ -1570,20 +1589,13 @@ int xe_ras_init(struct xe_device *xe)
> >  	struct xe_ras_state *state = &xe->ras.state;
> >  	int ret;
> > 
> > -	state->enable_vram_page_offline = true;
> > +	state->enable_vram_page_offline =
> > +resolve_enable_vram_page_offline(xe);
> 
> Please move this below has_sysctl, earlier we had same CRI check, but RAS prefers this way. Also defaulting true was wrong thing to do introduced by commit a6276b686dd3607638d8d24049253ff62def784d
> Author: Stuart Summers <stuart.summers@intel.com> 
> 
> With moving it, 
> Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>

@Tejas
We can't move this below has_sysctrl, that will break VFs.

VFs have info.has_sysctrl cleared in xe_info_init(), so they return
early there. Previously it only worked on VFs because
enable_vram_page_offline was hardcoded to true at the top of
xe_ras_init(). If we drop that default and move
resolve_enable_vram_page_offline() past the has_sysctrl check,
enable_vram_page_offline will stay false on VFs and
xe_ttm_vram_handle_addr_fault() will fail with -EOPNOTSUPP.

So the call needs to stay before the early return, and we can just check
has_sysctrl inside resolve_enable_vram_page_offline() for the non-VF
path.

While at it, instead of open-coding XE_CRESCENTISLAND here while the VF
bad pages code only checks IS_DGFX(), maybe we could add a small helper
in xe_device.h for now (until the device info flag lands):

static inline bool xe_device_has_vram_page_offline(const struct xe_device *xe)
{
    return xe->info.platform == XE_CRESCENTISLAND;
}

and use it in both places so they don't get out of sync. Then
resolve_enable_vram_page_offline() becomes:

static bool resolve_enable_vram_page_offline(struct xe_device *xe)
{
    if (!xe_device_has_vram_page_offline(xe))
        return false;

    if (IS_SRIOV_VF(xe)) {
        xe_sriov_dbg(xe, "page offlining is controlled by the PF, configfs policy is ignored\n");
        return true;
    }

    if (!xe->info.has_sysctrl)
        return false;

    return xe_configfs_get_enable_vram_page_offline(to_pci_dev(xe->drm.dev));
}

Also, @Lukasz, since this patch documents bad_page_decay_secs as ignored
on VFs, __xe_ttm_vram_mgr_init() still reads it from configfs on VFs. It
doesn't trigger today only because vf_reserve_bad_page() passes
permanent = true, but e.g. xe_ttm_vram_inject_fault() uses
permanent = false and would still arm the VF's local decay worker with
whatever was in configfs. Maybe add a similar helper in
xe_ttm_vram_mgr.c:

static u32 resolve_bad_page_decay_secs(struct xe_device *xe)
{
    if (!xe_device_has_vram_page_offline(xe) || IS_SRIOV_VF(xe))
        return 0;

    return xe_configfs_get_bad_page_decay_secs(to_pci_dev(xe->drm.dev));
}

Thanks,
Piotr


> 
> Tejas
> > 
> >  	xe_drm_ras_init(xe);
> > 
> >  	if (!xe->info.has_sysctrl)
> >  		return 0;
> > 
> > -	/*
> > -	 * TODO: Replace with xe->info.has_vram_page_offline once the
> > feature flag is
> > -	 * plumbed through device info.
> > -	 */
> > -	xe->ras.state.enable_vram_page_offline =
> > -		xe_configfs_get_enable_vram_page_offline(to_pci_dev(xe-
> > >drm.dev));
> > -
> >  	if (IS_ENABLED(CONFIG_PCIEAER))
> >  		ras_usp_aer_init(xe);
> > 
> > --
> > 2.43.0
> 

-- 
