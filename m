Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F477606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 16:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pi2Ew5AT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A68A10E1E1;
	Mon, 30 Nov 2026 16:31:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B65E10E04D
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 16:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796056308; x=1827592308;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=nPzE1EnoTxxM2YxBsRmF0IutC/+iCinBySDaPwsl4HU=;
 b=Pi2Ew5ATnV87/CD612YdlA40fBxPYs8IZQv39fkVicCBUm+rPUE8szTZ
 YCLzAl03OqvAZQxmABvQQTYKW7lT1w+rl6Q5oXyJg5rKog7ShVs3Z7o08
 WgMpqHeIdT6JkRAGPQwSrWXRkmLmasVTYGBlwVTu4Ar38OWHFA1pE8YhB
 YYH5BezzaPJamrYP007GioKwyYGL+wnjJctnkZODsHceUWUTbjvogzCkM
 N8S3vWssqERVFdxAB1oo84M7xPIYRos0zZ/tyMEp0e1QDiHXUOuOMkvDe
 7LTsAWH69gybUFNqBwkn8Cvc7iogc+5y/AV3KkDK4ukZvKXvLcE/O5R9t w==;
X-CSE-ConnectionGUID: V+jxHytKRPStePWlFAtTRg==
X-CSE-MsgGUID: 9c0SUXpPRvClZcqyYunEOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4801525"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4801525"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:31:48 -0800
X-CSE-ConnectionGUID: gAZ8TDSYQhCRjxcWYUwrOg==
X-CSE-MsgGUID: 2kvgHymtQq65eM9sBCpObA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="14649327"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:31:47 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:31:47 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 08:31:47 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.69) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:31:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZNDXqf1b27BXx2jdSzbU6fzkEpr3gowWCNWNSaGg9oNNB3kHu+0/GzlZmxr2g+GGDLoEIMrjrYNGkm7/1hfuS0Yni1lKSfPUYM18mR98hN/czQV59A7AN7VGtqfKa6lEz+uofcGG792LNJG84bwyHmCCt2b3QaXBLu83XoLRbsMT1XqrtDsCTzdDEWqNW1iGBFEZgwYjwgRYQS1bs4+iDVkFtJZSxWNjXQKBiGLf1QkX+3q/Sblruv6waO+GvVsOqy1pNRxkvAgFoKzhie9Fo+WXvfEqXF3eyTSoY7b0tRoN0ljEjQYwDUthFj1CK7pBwH44Yo2526jGS56jMbz9/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nPzE1EnoTxxM2YxBsRmF0IutC/+iCinBySDaPwsl4HU=;
 b=JLLlRMEBKE/DSkIw2Rhj9+12eNFRJytwK8eOg7OHLgPCCYznrmdsouuEwVQPYNfOswJTRhspG4HQyW191EBlJHTBqOhZR4hZo6M+Wy4XeDXyDvZJh62PXr4CmkvMWg631gY72QjKBfxpF0Pk2Jh1LbiwdczqnDBEPYye6kDSYLLOaeEBoorKLJntbJZd2ad4wmVbSGbe+tpgGeXJBheAWQRsg39ZjrgHV5dKhBhb2UzML1/TGU6UT3RxLUGlCa+8DOHZ9DIoNmcSM+B4pkuqAYh9eYr3XgVcWDZptVZFsz2ePk33XxvrKQgDl8UjUBR6pO3dwdamypf049UkiUTgZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by CO1PR11MB4996.namprd11.prod.outlook.com (2603:10b6:303:90::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:31:44 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:31:44 +0000
Message-ID: <0e796fd5-f8d7-437a-be8f-f2cd054499f6@intel.com>
Date: Mon, 30 Nov 2026 22:01:34 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 09/10] drm/xe: Expose tjmax_fan_control_enable device
 sysfs
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261128055923.3316956-1-karthik.poosa@intel.com>
 <20261128055923.3316956-10-karthik.poosa@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261128055923.3316956-10-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0328.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:222::15) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|CO1PR11MB4996:EE_
X-MS-Office365-Filtering-Correlation-Id: 1749b103-cdf9-485f-797c-08df4eff6bf5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 8QEFYdzYp2yxIItm55OuCeQiREys7a3Sq69M2IZi1ErwFNYWmg1Hnpa3h3bdcRgT2F/5Wq6Da3zhsaTP39nyjq6oedroj8E6DWGtb7xMrAMuQ6wel9bfHTPiAzMMoLMUR30A59xVmTEcVKbh/kjt9FtKDXEsQWxXLWak45ZbHxiaFqAsnOl30xKI0fB+BDug1v6gSuIBH2O0/m/KcSHb9G2PYG7RoHq/LAMUlGdiLMT+tDyNLCEDtGe6+JATFafxwLvLwufIkI2Dro5GW4N7Tpcami+6rMrOzLDCYsBthMJrvnon49APmK1odHfInc+zapWeqgvxf2hipCgY3Qw27SWK0LDDz/y+w+INjwf/2Out0AYM5F/XMG+gvk5VNIeCTq/S4mJ0NHYibOpYNmC8LM1063jSungVCi0IWXdnNKCfxDvsXTLgHP3ltBi3C61ipHiNAb+6tlgbRJIqfDEFDgLAnSz+NyKt2dGwL3tOkU9dENU6JPcpFFDq5KfMjIY4/Vov3Havg9lCZS2UPIjXnxEWtgca5FD5F5SXKvc0CiYF7Kud/mgcoc6KLxCgjyKaUVVTtErVcmzKYe1jyPBdHh2Ia80tTG8DfBqtAk8b3bk7QZwixKurIsez3wtS34l8CIkyUBZ5zSc1SAz8qd5KofdmUTpo8DpWlWzWANSspL4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SzlJZGljdG00N2pVd0pucVJOVDlpN29JOTVlTE1BT0pBNTZGeWdUaSs0bGtN?=
 =?utf-8?B?cUdTdUpPOVRSRVVYVW11SFNRYmgzc25jVnFSaGl1a3laSUtQenhPb1FiRFZO?=
 =?utf-8?B?NHJjWjVKQUp6Z3pvR2J4R3JqdUs3SVdvRThpT292QmYvR3pGYmpwWlJKWFBW?=
 =?utf-8?B?ZGxEUStsdFE3bk54Z0FxZklMRXJKbU5VbnpySm81TThzNTBic0hweHhkU1lF?=
 =?utf-8?B?UEd4L0RzVGVuR3MwQ3Q1QndNMDVQR3ZEZ2ZEVkpiNmUvRTZpdFVZdEtzQ3lF?=
 =?utf-8?B?OVBHTkVaZGZWdVJYd2hPTFY2Vjk2VVQ5VFpJdXhvQldJVExHYU8vMHFkRUkz?=
 =?utf-8?B?NlcxY0pyMW9Id3VIZ0NCY2FSQVkyZHVHdll1RHFkWDdCZDJRM0NZSW1CZlo2?=
 =?utf-8?B?STNraWFIbkVDWUNVd2pEL09NTzRINHBqOXVzVi9XWVZjQWZkMU5JOVhDcU80?=
 =?utf-8?B?R3RWK2NvOUdNU3dDdmY4ZUxQdElKWU5ldzVUbG1XRmEvYmFmWmt3UHJiQzVE?=
 =?utf-8?B?RUhsY1FnUUREQXlZY2xjMzhMR1hIVXp5ajFFU0t5V1JjSTZwdVVJZnRkbURD?=
 =?utf-8?B?MDZNU0FydCt2REhPaHZSdlhCN09ROGloelp2clYzMjVrNTZ2RmxVRXgwc3Zm?=
 =?utf-8?B?QjFmN2ZGRVpndVdYNFAzTzNNOGQrb255SWJDcW10LzViWjFEeGpJbTlqRWwr?=
 =?utf-8?B?cDJJY3B3QlNEQU81M0E1ZXM3d1VFNjN6UjZzR21PWXBCd3M5T3FHL29PbTl3?=
 =?utf-8?B?K1dVbEQ5c1RBVm1VTURlUXM0c2Vkb01pY29IRjA2WG5DMjM2Uk40M0o3S00w?=
 =?utf-8?B?SmtXYTdnK3o4MklYbGFhUHlRclBUY2YySkR5cm9zN04vd1M2UDdpZjZvSlpr?=
 =?utf-8?B?ZXdVdHVJZWUrQjZaQ1UxZTdSQTh3Vjd1OTFWeklhMExtWWJFQ0FHaHBHVWRz?=
 =?utf-8?B?b2Yvei8za2tOSTg1NEpoVDF1NmpTK3V4Q1Uyc2FwZXVCTHQwY1p1YlVuTmRG?=
 =?utf-8?B?MVdRUFNYdWhyb0huUTM2TFh4SnNUb1VBNHhjdXBYbUh5TlFNaGhoU2hNcmY3?=
 =?utf-8?B?WXdZRWc5ZlhIcFlDM2xMRXhrNk1vcHhPcWFKYm02Y091cDYwN21iWlFVQXh6?=
 =?utf-8?B?ZnVJNTBKQ0RUcTB1TFBDVDEzNWU3ODZJZVRaTjUvT3V0MTFkdUx3aXJWbEpz?=
 =?utf-8?B?anA3djRBQklIQm5uZ3lMOVA2NEJ2c1l5ZjJXdG5MTElQTmplOEpBKzFHS1NN?=
 =?utf-8?B?RElwV1oxZ2l4NTJSejhSZ2I0c3prN3ZCOThmc1ZpMmhwTW4rcVArOEp0K29k?=
 =?utf-8?B?eVlQcDlqYjRZM1kwWlI5N1lST05FaHV1TVlvNzd2MUdPTXByUEZMVkxpNnlw?=
 =?utf-8?B?Y1RlZTI5UTlsT3M5OFRwVmlqZTg2MVliU0NHemR1dWNrS2l0SFpKVFM2c0ha?=
 =?utf-8?B?WU5HUmZubm5vbnZFamdWZWp6bjR6UXVtSHZpSkcwUDJVTWQwblJwQVZJR3NV?=
 =?utf-8?B?TjZ4M3B4NElsWWJxbWtqSXdSeUJONkVMNkZyZlRaamVvYklHbmh5Y0UwZU5T?=
 =?utf-8?B?eGJJcmw3Y3FLOW0rcG8yWUFPSFZRTk14OVNobUxtcENXVHA0SGpld0FKb3pM?=
 =?utf-8?B?a1ZZVmNjdEJLS05aK3cyOThCaXYvb0p5d2d6bmt0alQzaDlJVlhmY0JUSjFy?=
 =?utf-8?B?dkdYWVRYYUx1SGxGQXdFUGhCY2w2MDM4cEljRWlhWGw0OUpDanZsSG1pQzli?=
 =?utf-8?B?aDNNMlEzeTBpWnlGSkZoYS96ZGhEWjlvc3phMlgxVmxCYVQrTXFBYkhVYmxl?=
 =?utf-8?B?akt6dUYxcWRQb2FNQWlscFpBRmQ0U1NQN3F2b3pvQ0NNK1dnK21qcFk5TG90?=
 =?utf-8?B?V0V4WmtCZ2pGUHBnTWova1p2MXl2enY2NXAzQzNUak1XZTAxTGM3S1A0Qndt?=
 =?utf-8?B?OVhaaFpHMSs4UTR0cUp4Y2dZb1NaVnhKcXJ2M0lYdDU0emU2QmNFTDA2UXdh?=
 =?utf-8?B?bHVvblNDV2xxV3VCOXBpeW5pSlBYTmpoWEJpNnpJSnZVMlRkckhybEFZWFgv?=
 =?utf-8?B?aWhWRnZrd05LNldnNjhVTDk3WWllQktaZHR5WCs5cWNlM29XUkN4S0pRcitm?=
 =?utf-8?B?TEt5TWFXZ0l2b0ZpRWxGWkt6OFhjSG1qQkovVjhoeFpnNGVCOWhKM1pmU0Zq?=
 =?utf-8?B?aGpkbDdFY2dteXB0Yy9oU0FoczIweDlqWDQ2TjF2SUJkQ1MvNFJIRHVPRk1J?=
 =?utf-8?B?bHJ1ZEZZSWlSeVdvN0Q0S3FpSzh6anNPYU5GdU44blI3T2hvZWEwQUNPYnND?=
 =?utf-8?B?T0dKZWNvdmpYcVU2NEkveVA5T3JZbjRuWUZyK3ljcTl2T3VXbHJReVc5TTZN?=
 =?utf-8?Q?ogXTIGZmExwv2Vho=3D?=
X-Exchange-RoutingPolicyChecked: e3HbQXOWLdT2ZZ6hJV9Pk5I58ZIVbvNbIriwZBHRPo5ujuOi/v/AjAb178I3Tcfh0KJ352Znuc1bemfWi9nAHt2VDhTcUBMWGcmc4IdzQvjSW1BFUcEKDcXngQkhFgLYPlZuP5PVo2p8hQB1aBRGjSBeilyRtSeFdzTPHLjjWfcEqE57rwg0+MO4kb7N5alOKUkLzU9dVcP4+ef3bpLhU1p60QgTkGf6GSYdVgUXwdFsT6x7IAimohQ3REB0yeCxVhqpuS3APLxsJ5Y0aOX8P4ykEY+K9pdeTwY6tYWvvdKrWv3qgVp17PpWGLP/iqDvBdArKG3GHUGl1HTnCMKbgQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1749b103-cdf9-485f-797c-08df4eff6bf5
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:31:44.6104 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QPIZsUPNvbhiGUq5iNbt2nWwVDkLhJOQR3mUQ8vWGUBuNvkyfoJbmZry3RjrNzSisOmL8o11dc32hy71O2T2ZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4996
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

Hi Karthik,

On 28-11-2026 11:29, Karthik Poosa wrote:
> Add a device attribute to read and configure firmware fan control,
> which forces maximum acoustic PWM as SoC VR temperatures
> approach their critical thresholds.
The commit message says "SoC VR temperatures", the ABI doc says "SoC 
temperature ... or GDDR/VR temperature", and the DOC comment says 
"TjMax". Since this is ABI, could one wording be used in all three places?
>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>   .../ABI/testing/sysfs-driver-intel-xe-gpu     | 15 ++++
>   drivers/gpu/drm/xe/xe_device_sysfs.c          | 76 +++++++++++++++++++
>   drivers/gpu/drm/xe/xe_pcode_api.h             |  2 +
>   3 files changed, 93 insertions(+)
>
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> index b563b7e8a9d9..b644a100dd6b 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> @@ -21,6 +21,21 @@ Description:
>   		This sysfs file is present only on Crescent Island devices.
>   		It is readable by all users.
>   
> +What:		/sys/bus/pci/drivers/xe/.../tjmax_fan_control_enable
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:
> +		RW. Firmware thermal fan control mode.
> +
> +		Write 1 to enable or 0 to disable the mode that forces maximum
> +		acoustic PWM as SoC temperature approaches shutdown or GDDR/VR
> +		temperature approaches its thermal maximum. Reads return the
> +		status reported by firmware.
> +
> +		This sysfs file is present only on devices that support
> +		this command.
> +
>   What:		/sys/bus/pci/drivers/xe/.../tile<N>/memory/max_freq
>   Date:		October 2026
>   KernelVersion:	7.5
> diff --git a/drivers/gpu/drm/xe/xe_device_sysfs.c b/drivers/gpu/drm/xe/xe_device_sysfs.c
> index f6275e74eb31..3a4861b82548 100644
> --- a/drivers/gpu/drm/xe/xe_device_sysfs.c
> +++ b/drivers/gpu/drm/xe/xe_device_sysfs.c
> @@ -35,6 +35,9 @@
>    * lb_voltage_regulator_version - Voltage regulator version provisioned by late
>    * binding. Exposed only if supported by the device.
>    *
> + * tjmax_fan_control_enable - Report/change firmware TjMax fan control mode.
> + * Exposed only if supported by the device.
> + *
>    * shrinker_non_purgeable_seeks - Report/change the cost, relative to
>    * purgeable buffer objects, of recreating non-purgeable buffer objects
>    * reclaimed by the shrinker. Higher values reduce reclaim pressure on
> @@ -203,6 +206,73 @@ static const struct attribute_group late_bind_attr_group = {
>   	.is_visible = late_bind_attr_is_visible,
>   };
>   
> +static ssize_t
> +tjmax_fan_control_enable_show(struct device *dev, struct device_attribute *attr, char *buf)
> +{
> +	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
> +	u32 val = 0;
> +	int ret;
> +
> +	guard(xe_pm_runtime)(xe);
> +	ret = xe_pcode_read(xe_device_get_root_tile(xe),
> +			    PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_TJMAX_FAN_CONTROL_MODE, 0),
> +			    &val, NULL);
> +	drm_dbg(&xe->drm, "pcode READ_TJMAX_FAN_CONTROL_MODE: val %#x, ret %d\n",
> +		ret ? 0 : val, ret);
> +
> +	return ret ?: sysfs_emit(buf, "%u\n", val);
The raw firmware value is printed as is. Can firmware set any bits other 
than bit 0? If so, should a mask be applied, so that the ABI reports 
only 0 or 1 ?
> +}
> +
> +static ssize_t
> +tjmax_fan_control_enable_store(struct device *dev, struct device_attribute *attr,
> +			       const char *buf, size_t count)
> +{
> +	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
> +	u32 val;
> +	int ret;
> +
> +	ret = kstrtou32(buf, 0, &val);
> +	if (ret)
> +		return ret;
> +	if (val > 1)
> +		return -EINVAL;
> +
> +	guard(xe_pm_runtime)(xe);
> +	ret = xe_pcode_write(xe_device_get_root_tile(xe),
> +			     PCODE_MBOX(FAN_SPEED_CONTROL, FSC_WRITE_TJMAX_FAN_CONTROL_MODE, 0),
> +			     val);
> +	drm_dbg(&xe->drm, "pcode WRITE_TJMAX_FAN_CONTROL_MODE: val %u, ret %d\n", val, ret);
> +
> +	return ret ?: count;
> +}
> +static DEVICE_ATTR_RW(tjmax_fan_control_enable);
> +
> +static struct attribute *fan_control_attrs[] = {
> +	&dev_attr_tjmax_fan_control_enable.attr,
> +	NULL
> +};
> +
> +static umode_t fan_control_attr_is_visible(struct kobject *kobj,
> +					   struct attribute *attr, int n)
> +{
> +	struct device *dev = kobj_to_dev(kobj);
> +	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
> +	u32 val;
> +	int ret;
> +
> +	guard(xe_pm_runtime)(xe);
> +	ret = xe_pcode_read(xe_device_get_root_tile(xe),
> +			    PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_TJMAX_FAN_CONTROL_MODE, 0),
> +			    &val, NULL);
> +
> +	return ret ? 0 : attr->mode;
Only support for the read command is checked here. Does a working read 
also mean that the write command is supported? If not, the attribute 
would show as writable, but writes would fail.

Regards,
Soham
> +}
> +
> +static const struct attribute_group fan_control_attr_group = {
> +	.attrs = fan_control_attrs,
> +	.is_visible = fan_control_attr_is_visible,
> +};
> +
>   /**
>    * DOC: PCIe Gen5 Limitations
>    *
> @@ -428,5 +498,11 @@ int xe_device_sysfs_init(struct xe_device *xe)
>   			return ret;
>   	}
>   
> +	if (xe->info.has_fan_control) {
> +		ret = devm_device_add_group(dev, &fan_control_attr_group);
> +		if (ret)
> +			return ret;
> +	}
> +
>   	return 0;
>   }
> diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h b/drivers/gpu/drm/xe/xe_pcode_api.h
> index bf321ed19251..89dd5fba63c3 100644
> --- a/drivers/gpu/drm/xe/xe_pcode_api.h
> +++ b/drivers/gpu/drm/xe/xe_pcode_api.h
> @@ -95,6 +95,8 @@
>   #define     FSC_READ_FAN_TABLE			0x7
>   #define     FAN_CONTROL_POINT_TEMP_MASK		REG_GENMASK(7, 0)
>   #define     FAN_CONTROL_POINT_SPEED_MASK	REG_GENMASK(15, 8)
> +#define     FSC_WRITE_TJMAX_FAN_CONTROL_MODE	0x8
> +#define     FSC_READ_TJMAX_FAN_CONTROL_MODE	0x9
>   
>   #define PCODE_SCRATCH(x)		XE_REG(0x138320 + ((x) * 4))
>   /* PCODE_SCRATCH0 */
