Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2446606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 16:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BTGTK4Zx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B6BA10FCC1;
	Tue,  8 Dec 2026 16:18:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 056F910FCC1
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 16:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796746732; x=1828282732;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=LCfGYMusfLKJOyYK3Z0BonL3HF63WADqkAczZ1lUztM=;
 b=BTGTK4ZxjT/N5qh14i4edhaX66bwCvtpE3E8SG0gy1u8dA34QtQ0kJuv
 WFWaUSUT0lkraQK9IH+qJJcT5KGUwmpT9OCLePdzlcEh1EPVHug1efvX+
 umlYMSXA524GCO0OH/FDx2uvdeFRMfLOs6qtGfmj7O0Hnjf32QNhI/d3g
 RdxasVwrfAFU21Jndub05kibyXT1753VZVT1CiBlnTNQk6U16n7co05AS
 GMG1EXiuqPoy8A2vCWm1KNJHOhoCA3efCGcc9QuvV4wOR4+kSEKWrwRrc
 kkhCIEIbVEGor5+mfJuTEtIGJDzR+qJk0Fe31PRQZdsFeckUrAkpkrgIX g==;
X-CSE-ConnectionGUID: MoQ/mYdyT7Ox4eEqrkxD7g==
X-CSE-MsgGUID: fb0i1FOPSn+bP3qcHcs2lA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5700881"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5700881"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:18:51 -0800
X-CSE-ConnectionGUID: 89q7hBaPTreFMkeaaUOeSw==
X-CSE-MsgGUID: JfAtAblXTJmsu5HBzqCmWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15626990"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:18:51 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:18:50 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 08:18:50 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.71) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:18:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eWDLT9W3XaxWTXVM3M04gnZ32Qan3dyQFf76PMIcoZAaXGzxI6y/o6kFRrJqq1p+oc5gsSZwEgisk1MoXNvLbAzm2Nqn2Olw8WavtD6HfDJHweuFJLdgq7VAVgiPeT+Kd7j6BRPwb7IpTzxN6bpRh6IKE35ChHpYIveJ2aSFSAJX4Vv6i9+xP7wPj70tFxaOUen/Q8ZXcZ7glOekMhX4Kmqtp8KuNTFurc1uJCbWZBfRKIWJJyE7RRgbdScCmcsp8EXmeY6xsy3SVdaNbdH5yFkthj7J7CyqcnlsOKueiPXw3wqJmTz/RSY5Mycw0H0/5BHei8fA8iIhv6/jd74vjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LCfGYMusfLKJOyYK3Z0BonL3HF63WADqkAczZ1lUztM=;
 b=EXRGGGCNvp4RLiVKlOqqbuE4rrVTzndrJ0VPqhO8Ug3mco8HwsTpR/K8TMcBVYaXoMjLDUdsLy9lw5vbqD3r9LKVnJSqGvl0i8mc0K8krrEwqfeVf5H7Y4j4nS/LTgcXh9/6ArQrT04f2ypt0eMzijgISCdlIUvRX1B+DSfEsdoMCSjXVTvCa9Kn2kcg9J29B3z5aOL+5QVkSq79UjGtL1tVUI/vSLOdtOidoLzHSaukO8C5y0twXbQQZmGT+GaqCQGhtDs+sEhYBuv+NlNUJeUzDrxsCQOfuedvBf3IN1mb3pRCZCKtOoS8wRrvLnwSTF0XIo+sYnadVj3Oko6jaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by PH8PR11MB6831.namprd11.prod.outlook.com
 (2603:10b6:510:22d::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:18:47 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:18:46 +0000
Message-ID: <eeacb651-9a1c-444f-a17e-d8c77b2b8546@intel.com>
Date: Tue, 8 Dec 2026 21:48:38 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/15] drm/xe/hwmon: Do not read the BMG energy where the
 PMT telemetry has none
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <michael.j.ruhl@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-29-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261203201003.2301159-29-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0351.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:219::9) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|PH8PR11MB6831:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e2244ea-bedc-443a-7e05-08df5546ef8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|11063799006|4143699003|5023799004|22082099003|18002099003|10067099003|261026140227099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261026121527099003|261021121427099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: t3ma0evmkpJW1DKo0h9Iuk51mNkkEpIlZS3NaPCJX/Lv7BkCKsGfxZyebrXKXY2KC7fpG94noPAXmfBySL+6oWDxnS3ZN2ZWRW7NBoFByGS0r1EJQsiXvid9qF7BOhUjaIdX25YOZgl2IW+QHcglfqLjpwrM8Wrj8ZsYCK9EDz05ZbatQPmRw4L0uJ+zjZ9dkJGKucMPxJowljwCaGQQD1IutXAu64kHan4gbpQg5N1cgHqw1LUKhR98zwdrMBCzRcbd99PUDhXAyxZcC2e7AjalCRVZHRx3nSZsSklbQRAvZ6ISeKQJr6gHKTLr1Q8FVtY26b+ZOpwDEcQCGYmXh89NC21oqfyOt+4+2UpINtb4Eby484VpUQMZZpNuk6jiN9E06IlX8vXNcsNO9i5mErXijErJobDVySdL0DNuQMFHA9DbloH8Tz3/ilVt1tSrvfxj7CmikpfDy6ceVMjF+WFFR38a/L18ZBto7evK8vNSIE9p2epaYUlNPprasLJAa6Rk+0fW2mOs44e4fxXeQNLCd79/qxXgJ+0kc4ijaj/Qc3LVjtrI6v6aF2QIZ5iXmA1IsZewSviMoA/UaUG/5Ze3qlFvcA2PLXaGqmNjusQuv9TMyqsSqVz1EmqWv9blsh9QF63HCxJPHurbDrmgawQ6L/am7NYBRFuNP4iPl0Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(4143699003)(5023799004)(22082099003)(18002099003)(10067099003)(261026140227099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y090T0dCR05rajRZeEZWNmlmdFUxVEp0ZWdrUDUyM0E5elhkSVZHUS9hTndP?=
 =?utf-8?B?OFRyWVZHK0k0ZEZhYjZtZ0MzMlpjUHRESGNGREFxVVV4dzNqdXhGdUh0cjEr?=
 =?utf-8?B?Y0p1d2svdDNiSVRzRGU4RWtZMkVJY2FNZ3p6Y3kxSFE3WTlYNW1yMkxmd25I?=
 =?utf-8?B?a0RjUzlJeGlUQmJQZDYwb3FYMHhhT1JvRWhVTWhONjRTb2tOYWdMWGdkcml4?=
 =?utf-8?B?ZUI3ZjBGWDBzQWFwSjBUa21pQStkbzA5N3R0MnJVOEdvUTlCR1YxUnJUSlI3?=
 =?utf-8?B?OCtkZTRmV3Y3c2xOdmJEU2lhNWdBaEtVcDVHMDNmTkFzaFFVRG1RY3dKeFlt?=
 =?utf-8?B?YVQ3aVk1a1IyY1ZGTmF2QXc4REpWQldEejZiNysxVnhzWDVHMHpwZVRwV2pr?=
 =?utf-8?B?cDVXRmUrOXArdnBHYloxVUc0aXZFUjQyUFlHRXJBQlJmR1AzWUZKZjlTRi9i?=
 =?utf-8?B?OFAwZWFabHNoZ0tWVExxL2pkOXRNOXIxYWZjWDkwK1QwMDluZHdSbUR4Kzlr?=
 =?utf-8?B?T0NpcWtVV1hQUDdTbEM4amRDWDZwblR0eG1nY0JMSUVvM0k3ampkQkdlN1hU?=
 =?utf-8?B?LzUyZzdoTFJEVG5halJoaTR0MCtaaU90RzRLZjc5WVZHN25VcGlOQzZoUjh0?=
 =?utf-8?B?cVM2WkNqZzEwUUJtL080YkM1Q3Y5ZWtNaVIrOXZWZ3JncnN6YTYzUkJ1ZnpW?=
 =?utf-8?B?QXVvMkY3TUJOLy85cWo3U1lQenZDTENiakFWdmVMb05uZVE4UHZKdklibCtJ?=
 =?utf-8?B?d1VLd2lSaGFaY0ZsaUxhRy8xZTlGTElyZ2lQazJselQxek95SHRjS0RrUkND?=
 =?utf-8?B?ZE5SOXBSQ0pnTzFRMmR2YjVJb0VTbXlGWm1tb0hEN3JDODIzT3BoSHZaVzlH?=
 =?utf-8?B?VllsNEszWWMxdThEZE1RTXpIeG5IdVdOV2RiSEpsYzg3UitRS0h4a1Z3a3NX?=
 =?utf-8?B?UDE4eEJzTXl3dGdralI4MHNSOFoza1Y3NnBaUWNnck91NkJxSDUwTmRvMFZy?=
 =?utf-8?B?TmNPQmd2Y1RRUEFGbzk1UUVOUCtWcUswL0RPMlNwbDAxc1FmdmVHWVd5OWlR?=
 =?utf-8?B?RzE0TnVtUlhWeldGNTFPcU5LSjRwLzRVNFNoTGVHa2o2dnVuQ25FUTJhNXgv?=
 =?utf-8?B?M1BrOGdZVXZxRmFhWnYyeEVJaWJxamFUam5VNlhsaEg0Yy9FeUc1aUxQdmxh?=
 =?utf-8?B?UUtXKzhjMysrVUEvWUkzL0NBeUUwV3RWQzh4SFRZSDlITDhHbStEUktRNVRL?=
 =?utf-8?B?Q2RPK01OTUtiOFZwaGcvM2owOHlWYkJyY2o1UmRpMVNQYmlKQTU5QjVOWWdQ?=
 =?utf-8?B?TC9sZXhKOVRZd0ptWGRnNWxpa1o2Y3QyOXJqVUl1ZFJHUk9pUUhPbUYxS1hz?=
 =?utf-8?B?QVExOTJYSDhEVTFFM2t0aEFVQ2g1YUxVdmN6Y3owSHZXZUU0cm5qbjh5bmhF?=
 =?utf-8?B?Y1ZzVEM4Mlg5VDdITjZ2bGo3Zk1VSTVsSDBZZ2llSVBNLzkyc0NBelhMdXlX?=
 =?utf-8?B?YWRTVkVkcEIzWHBjK21iNXN4Q2lCekVMU013RTJSK3JTRTRENSsyZkJkOC95?=
 =?utf-8?B?SUt2d0RZN3g0aHoyV1FMZUU4OE5xM29nMHBJeWRtbForRkMwTWN6VXoyaDY3?=
 =?utf-8?B?eWFhcE5kQW1rVkkzOUZEbllwUXZzNzhrcklpclFQOHlYckpxSkcySXNzTXFM?=
 =?utf-8?B?TGxxZVc3eWVVUG95SUlPcFZmZXV0aGFoMXp6VHVQMDRVK1dsZE5uV3hyQmpU?=
 =?utf-8?B?d3dMVDVVd3JXYUlEY3lzNDFKMDczT0d6ZURHMmFOdFNhYVU3VWZNc3RxYmEr?=
 =?utf-8?B?aHdyUis0TWowWTllSUE3WHNqblYyQ3lOYWR0ZkI5UkJxUTZnekhTVUs0R0Zw?=
 =?utf-8?B?NksxUmVTWWVkK3FWcXgwR1l1Q29LT01PVEtGVXlRcXcvU3dwUnB4NThSVURF?=
 =?utf-8?B?RXFRU3VwR3NrNGc0Zkc4ZHQ5V0FwUlQ0Tjl1OEpnSFc1ejI1R3F0ZkVIaTF4?=
 =?utf-8?B?MHNTMktGSTlPTm9VYzN1cnZMMzZpY3BkTklUR05sTHpGd2hjd0hBOFZYK1Vo?=
 =?utf-8?B?U2k2em1mYmt5bC81ekhuSDBMbWN3K0NLVnFSVG9pSEZWSS9jSncrYzNRaW5B?=
 =?utf-8?B?NUN6aVFQdEliekgvWE9BVlhXTitFQ1R5dkx1VGkwVnlpd29ldk1ZNkdmMmYz?=
 =?utf-8?B?NlFVcWVUSG5FUzNVaEE3WmgzQTRsZUtHdFFNZjlERXhTSERVM3ZDRDkydDhS?=
 =?utf-8?B?b0RpYkg2V1hrYnBlZ2dZelovVUxqV3Rhd1grYjZCRjdLRmZDbDB0bEdzR05M?=
 =?utf-8?B?MGd5RExySWx1WFE1b3Z6WnhyNkJMNkRnQnBXajZ5M3gzeEFWUHl5UT09?=
X-Exchange-RoutingPolicyChecked: Okyn987P+f1/HfTuMf8KFBWf3on/ZVeBOfyE/ihToFvZojT8w/sWhqpiKLfx29kqkvKfOlOFPuF7D8ZNgulNqGrwdiJAL1uMD2UqC8HiyYp4EPU+TqWeXAK7klEeX5h0JXxeuzP+9i/nXqASTX7T7zi51s4hd516N8VV2KTGShgX2mwvOtuc8Fl3vLKI/8UUhCta/AhHLUj8yRcq4QUmIH4OTJUUNSQnlokP98xagOq6Jhc+ELaBJo52jr8FUX+TF+Cms5iuNCgf1Z1LtdSDidOYpHRTvbJfScZUe/oRn8xkinIFKLTPEATbd60QQYzxB90zR+kQ8SBM2q1Z+5z9rA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e2244ea-bedc-443a-7e05-08df5546ef8c
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:18:46.7995 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yF3Zs7TtAhwqI1Oxwc3khvDU2P6h9u95CoStqh/qIcg52o54wZkjl9fozDPr+AtMubbv0DZ3ezHDaayKYBRPOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6831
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
> The first BMG PUNIT telemetry, GUIDs 0x1e2f8200 and 0x1e2f8300, has no
> energy samples: where the energy is read, it has ADM_FREQUENCY and other
> ADM samples. The energy attributes are only hidden there because those
> samples happen to read as 0 at probe, and would show them otherwise.
>
> Leave the energy out of the definition of that telemetry, so the energy
> read returns -ENOENT there, and do not warn about it.
>
> Behavior change: on BMG with the first PUNIT telemetry, the energy
> attributes are never shown, instead of being shown if the ADM samples
> read as other than 0 at probe. Nothing changes on the other BMG GUIDs,
> where the energy is defined.
>
> Cc: Karthik Poosa <karthik.poosa@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_hwmon.c | 5 ++++-
>   drivers/gpu/drm/xe/xe_vsec.c  | 3 ---
>   2 files changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 620e1c59c55b..81d8305f4866 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -810,7 +810,10 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
>   					 XE_PMT_ACCUM_PACKAGE_ENERGY :
>   					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);
>   		if (ret) {
> -			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
> +			/* -ENOENT: the PMT telemetry of the device has no energy */
> +			if (ret != -ENOENT)
> +				drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n",
> +					 ret);
  Can you add a debug log for -ENOENT case. we'd know why energy was not 
there.
>   			*energy = 0;
>   			return ret;
>   		}
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 2d3e05527f30..119a8194548c 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -788,9 +788,6 @@ struct xe_pmt_sample_def {
>   
>   /* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G2{1,3}/rev1/bmg_punit_aggregator.xml */

I think this should be like below

/* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
similarly in other places

>   static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
> -	/* Not in this revision, which has the ADM_* samples there */
> -	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
> -	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
>   	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
>   	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
