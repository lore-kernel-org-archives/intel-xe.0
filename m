Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B91606A684
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 11:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ecgibdqm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF1FD10E31A;
	Fri, 18 Dec 2026 11:23:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5351710E31A
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 11:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797593021; x=1829129021;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=QJ+QEZPCyeA24StAbIcrrroHSMa3HrjBh3cM9v30yaQ=;
 b=EcgibdqmQeTLV8lq/sqE9Xyt0XQWaJlx0xOZIf2ICOaa3ThLKybaFKj/
 B+X6o6dOa4YfNtSkUCkmHMxJooX4xUQU+gi39fnyZwJI7oO7qgy8S9GpY
 tTFIrrlVsiDixJWvNwisQdEV+WpcxRTfwAhapNoJveSsARWR1sva6XXB2
 2MP+g7OHemgn1u9VBgmgkpEAOOZ0FdTZWir4lelaWh908dkqcftzWlPXT
 z270WAIQeCIVXJCpIT9Pif7p4vCjexnprIk43hWDc+DFzWYwpOOQ3+Tjf
 Jsw0yHOgTduPAkKyO4J2F4xKIDU62Z7GOdMROX/5CzVy0I/dSfuiQGRm7 Q==;
X-CSE-ConnectionGUID: PwNMgsC+TMSWAt60Qa3n9Q==
X-CSE-MsgGUID: SyKJsM5GQj6MJTZSr66BrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6705742"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6705742"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 03:23:41 -0800
X-CSE-ConnectionGUID: P+hV7FpTSeCQdPnYyYlZJQ==
X-CSE-MsgGUID: lsAVHLwwQBmKCwhzwwqhtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18147940"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 03:23:41 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:23:40 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 03:23:40 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.26) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:23:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hloZQGY05/dPOtDG9MW/w4almXmkMDUaFw+S/XagIL29v2ldjfMumUhQejZtGKkxvpdKNx09ybpFY/zxsBc8qmJsGXrP3ypsye+Zp7zk9/6+QJCwNJka1w6s6CZ5dXZvabVeI/13/o4YegP7F4rALAbu2E7CBuEkqKq2RUT+wqBexrHp8DMhM+4JNRSvEIkYJA96s1XTXblkRAZoasu0JYS7PFr22z13Jn9c9T8G3CFAYsVkdtWLJUa1pyMMtmlS3JSdpYaStTzx/01ORQmyZgDtHWr39rltN44E9S14EMkJQYrdQF20EXhS6lutqxmtPHgAAVuQyI/2QOK1/Ounkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QJ+QEZPCyeA24StAbIcrrroHSMa3HrjBh3cM9v30yaQ=;
 b=P+V2FDM0SBRabtNAz2OBiR3Qw0CHN5mXbvfhAS01WQrc0+7MaxWytTS4HVsGqJLpVcLpkkHHtrKKWIk5pLVc/q9MujBlsscrFxRUZXPF36Feel8EhGSd4L8QTGvWyzS8lzEuOlOQwZbOtAaHja7vQM5YiYy5u4PdqNVdgA91ZmfJm3nha7imWDItxvGJx2tCUXTT3vX/kBz2CelQJ0aPre/60mAXY0ADLyiehHPWOL1ckgXETxg04g5gzzxOYn0JMPWC9rJqcvgiTEHs3oSBT9okqui2ZuffX6/kzy0Oi7tiU7/2d3RnNvmpTabg9iO3e3iMFeF3lNx6cC8CiDNwAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB6974.namprd11.prod.outlook.com (2603:10b6:510:225::16)
 by SA3PR11MB7555.namprd11.prod.outlook.com (2603:10b6:806:311::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Fri, 18 Dec
 2026 11:23:37 +0000
Received: from PH8PR11MB6974.namprd11.prod.outlook.com
 ([fe80::44a4:1ecf:f303:d08f]) by PH8PR11MB6974.namprd11.prod.outlook.com
 ([fe80::44a4:1ecf:f303:d08f%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:23:37 +0000
Date: Fri, 18 Dec 2026 16:53:29 +0530
From: "Vivekanandan, Balasubramani" <balasubramani.vivekanandan@intel.com>
To: Matt Roper <matthew.d.roper@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <vinay.belgaumkar@intel.com>
Subject: Re: [PATCH v2 3/3] drm/xe/guc_pc: Clamp the minimum frequency to RP0
Message-ID: <ayUXsZykRYUt0xs_@bvivekan-mobl1>
References: <20261214083146.2454582-5-balasubramani.vivekanandan@intel.com>
 <20261214083146.2454582-8-balasubramani.vivekanandan@intel.com>
 <20261216175232.GC6134@mdroper-desk1>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216175232.GC6134@mdroper-desk1>
X-ClientProxiedBy: MA5PR01CA0010.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:174::12) To PH8PR11MB6974.namprd11.prod.outlook.com
 (2603:10b6:510:225::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB6974:EE_|SA3PR11MB7555:EE_
X-MS-Office365-Filtering-Correlation-Id: c9f997b5-fbe4-451e-b6c1-08df5cf95bd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|56012099006|11063799006|4143699003|3023799007|22082099003|18002099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: tx6Y4aklgSBNFO05cm1JX4XwC13lmtK90+5vEs1EA7oWi3byKoqXfAtq8KVXNB9BjS4oa11higPa6AUYtCwo+uV7+lp75M95zNKiXKPU63qkBL/Cnb1AhOA6iKYiApkTL793nzF6ixTtuPwjVJ/GgOcuFKc4/GivzEOEm4wjuxsLO2GnjboXMTDJLjEHkicH23qMMLPjCuqYl9w3L9FDYMgv2moAtXyx+7CB+Z40UxLcMJT0ivACvIDhRWOMKk/ILKTiK73JXsmwxl1MHasPRgBTXspd6InsRET3O/cqUOYiZbx071JZDd4RXEz6vAsGOu6BqhgaFUI5CxbXog6R1cCYaUtnH7RdJQvCQn1gGSKjj2/JIPbWUmWHBsxAd53JY0zcgRmXCStokvlYM9gvASPMqVhohBTjuv1vK/i+DOS4oNymhuVHPa5BDlNK8t20gvcbQ0BykfGozZ5WvVJ+kChiPmM842hWUqES6LQ8Zec6XexS8ncV9Lybv1hNmnM3Z54QF2Nr9UaWaICVp5QwHjrOT9ZU0FBk/40BA0WdRE1VgcnQRNT6fAlSRFiC+cxM5ycijfS+ynD9UHBP7Ht4lN6nChANOjtg7maeCxQy42YsevrV8Ro/4kvHeFzsO4FEWoYv1+Z2lkhjYh5FX6xgVV+RQ9PLrsKZcbHKqm227Jw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB6974.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(3023799007)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SUF0YjIwbDc0WXBlTEFHYndTNVVkVnIyUW8wQWo1TU85T3F4R0RyNGovVW5Y?=
 =?utf-8?B?allPUktEYVQxNDNiNVNnWkdvdmZqVzAwc0ZPbWpGNVVKOW5sUk1vem1VYWZI?=
 =?utf-8?B?NXBFdWJseTZJK0xVUWw3REphNWlaQXFqbGUrZlJ6VUEvWTVJNXNrRDBLazZT?=
 =?utf-8?B?KzAvTDNIMTd6VkVtVjVadWtvNWFvR204T3lCZkpVY0h6UmRoQjc5dWd2MkFH?=
 =?utf-8?B?UDBWc2dPQWQvaVJLcWkyOVdSamZmUFBHbGttL05taGhjZ2ZMSzM2VFIydi9V?=
 =?utf-8?B?SEZvOEpHUys2REV2d29UN2ZlSUVIOGtBeWJ4Rk5DSGIzeU1JakpRbE54UGRZ?=
 =?utf-8?B?WWcyVGtyMG9EMXJkNG55ejY3MThpalZ2NDJkZGowSWo0dXcwTVpZSUVNeEd4?=
 =?utf-8?B?bUNsMThOQ3dWOWZCcWhvVjB6Qi9KMnQvTktlTXFQNkMraW5Eek1sOHFGZE1a?=
 =?utf-8?B?a09UT25FRURYdlh0SFpNOFhFcVdISUhGNEFjditDSDJTeWcyWktQSnNYZzJ5?=
 =?utf-8?B?Z3hNU0pxYmtBbVBPU3dtYmt4Mi81K2J4UGtEUXhwRXBQVHhlY1dwNTlGbWpo?=
 =?utf-8?B?aVM2MkpLeFJRa1h4NWUzUElqbnl3K2ZhVC81L3pQMW9Xa2RsZFlmQXQvcUhK?=
 =?utf-8?B?NGZlb0VCKzNMUlA1cHM4ZGplRDM2OWFpTjVhL0I4MjMxR2JiUFZoU3MzZHhJ?=
 =?utf-8?B?eXcvN0k2aFBPTnVsWTl1N3dGWkJhTTFKUDNHN1hxQlNSRDBTelFEWDhPSXQr?=
 =?utf-8?B?TlhjdldGdWwxUVBQZWFUOG93V0JjTUgzUmM2L090enhjeEZnaEJSejkxSGd5?=
 =?utf-8?B?ZFhWd0RmTmVOOUh3R0tsWDgybjNGTi9qaHBNdGloSDhqallvaEsza3JjcDh5?=
 =?utf-8?B?Tlh3QmpMUERpVk1UM3RVNmVFKzE0dlV1a3lEV2JjckY3UEZ6TDlta1poOTc1?=
 =?utf-8?B?YmwrOGVQbzFETXoxWVBnaHNlSDUybE9SQXV1TzZyQTlVdG1hMTJBY3gzUVIz?=
 =?utf-8?B?V1NFVWlpbTFYWEUwbEVyQWw1bDdCdGtJVjU5dWRjK0RlYTVFcHVHMHVZZUd2?=
 =?utf-8?B?LzNtcjBTS1VaK2tUOForUE4yVERLQmVMWUkvRm1iZmRVSHBNNi9jYWU4WTR2?=
 =?utf-8?B?d0d6RG9VdlZ2a1Y3ZFJtRnZlNkFKc1AzWEVucW12TU9PLzdVRm43OVBGVjBs?=
 =?utf-8?B?S3kxaWpma1psbWRjUXBRbHFJOXhaTXdwZHlzQWU5TDRiNW5rUzVWbE8xNXd6?=
 =?utf-8?B?T1lQN2FNZDg5N3d6Ty9TZjBJRTFGWnUyRE1nMlc2a1ZxK0VZVExiOTZrNDA4?=
 =?utf-8?B?SUYzS3krTjMzM1BmR0xiTlc1dEtPTUxGMWpiTDFZQzdxT2tEUDM1YXd1OUpD?=
 =?utf-8?B?aUNwSE9seGtsUEFGOHh0cXUrR05HVjc0Yjd5SmZaT2NQNXlFUkRvaTRkdy92?=
 =?utf-8?B?aklGcENHamRqWERtVkFSRGY5ZHE5bWgydEl6bmJBZUl6ZjM2eEtpL0tpSkMr?=
 =?utf-8?B?M0ZFZkEwcU9lcldDeDBQandpSnpYQXRtQ0dLa0VqRWxWOUR6SysrMkI1T0R4?=
 =?utf-8?B?YVNvaUhjc2hKMFgyMzVuME5NYTg5L0M1djVTSHk0Snd2dXZkKzFhQm5OQVVT?=
 =?utf-8?B?cFRzbmNOLzZDZXdXL0NmV0Q0LzVXT1QzdlhhM2ZKemlhbTM2ejA4WUdWMU9P?=
 =?utf-8?B?eXh3OGtTcUNsTkNUdnhyVERlTWNjVVR1NDBrTlJ2MnFyM2t2cVlseUVGSFNX?=
 =?utf-8?B?WlRnUXdrZ0RWQU5OOFB5aldackF4R3FQVzRTbmZ0b0YyZkZhcmZlK3A3RTFC?=
 =?utf-8?B?VkVHSC9aNDArZ1B5WmRrNngwZnlOdnVPTWNDZkN6SDJIZnNpYXJqcDlXOUVj?=
 =?utf-8?B?RzZ5dkp3YU40amtIMEJhNXpTNzd6UC9wWDZqQzRZYTJ5Wm10L2htY3R5ZktY?=
 =?utf-8?B?dTNCZGhhajdnL1J4dzd6dGRIajBBWE4wUUhSMGY1Z29lTnRvM1huNTQ4Vi9y?=
 =?utf-8?B?Nkc4aTZuZjZhdjJUZ0FOcVdqVlFibDVvcnBwNDA3UFF3SHJHMy9ZUEh0VDBU?=
 =?utf-8?B?M1Z5ZEw5STZ1Q2VXK215OVltaEdEcERiSHJ6azBycitqaUx5bE83VFRudHVP?=
 =?utf-8?B?TW1hYmtleVliMnZTVVJmRk5qREpDOG9MKzVBOWluYjdFN3hpeEpPZTJZRm4z?=
 =?utf-8?B?OWJ3L3cwSU9LQisyaElaZDhabVFCRHh6VUhrTlhYRjRvUVpzZ09YNVIxcnNn?=
 =?utf-8?B?ZXp3WmFsbFVlU1lrZ2VuVUtjbmM2NFViUnpuaVpsWkhrUU9VQVJDd0RRYlM3?=
 =?utf-8?B?alo4SHNKVHA3bW1SalZPandNMURoQVJwcDN2RTZsdjc2SkhOMWROREpIdTB5?=
 =?utf-8?Q?/1K+Z4ULIuI1ve36fyMqwX4fWQSi8SLvFuIF6?=
X-Exchange-RoutingPolicyChecked: pCu3iJPLC8o7GSvpKx6++qTmog03xsOS+wECGFI1BudScYENyejRR5KPLW5YgsYLx8bQbkvINM/gL4PUUw9aNMvk8Cm6AiXfo/9OUj88N+wIUpsOMrsTxYOce3CDT75quiuzxYObGRCDPfunS79D4bv7885P+8rnUS6nPg9fUCJHgGEsd9MS1oYd6ImfGYfLFfsC6e2UPRtRCJncCea+5aAcb6fNABMn+ALdxCtLpbLHL0f0z+n4qm1GglwBRhSbFSsQonGNipQMufv4C+nR9dEaBcvYaO4i8ST521MP1tPDLxoaa5OB9se6emF06Uh12npA+ly4iD4yJAPZXmyGCg==
X-MS-Exchange-CrossTenant-Network-Message-Id: c9f997b5-fbe4-451e-b6c1-08df5cf95bd0
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB6974.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:23:37.0441 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oYjIOh0k5j7bOCcpge1UJZW19MXgqqnGwnJmRmEYtXboMkvpOTLBzUIphu5GfKl5i6exKz1baLuRPG2BgfQdwolBcm79lkY6BwhU8WuFVO77gdvK7duW2hrqAvtz6PrQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7555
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16.12.2026 09:52, Matt Roper wrote:
> On Mon, Dec 14, 2026 at 02:01:50PM +0530, Balasubramani Vivekanandan wrote:
> > CRI and BMG platforms set the minimum frequency to BMG_MIN_FREQ. The
> > fused RP0 can be lower than BMG_MIN_FREQ. In that case, pc_set_min_freq
> > fails to set the frequency to BMG_MIN_FREQ leading to driver load
> > failure.
> > Clamp the minimum frequency to RP0.
> > 
> > Fixes: 0305271b007d3 ("drm/xe/cri: Drop force_probe requirement")
> 
> Since this fix applies to both BMG and CRI, we probably want a Fixes:
> that targets the actual commit that introduced the problem, rather than
> one targeting CRI's force_probe removal.  Otherwise this fix won't get
> picked up by older kernels that supported BMG but not CRI.

This patch is fixing a problem which is seen only when the max frequency
is limited below 1200 in the fuse register via IFWI.
This is a usecase which is not expected on a platform like BMG which is
already in the market.
Also this part of the code has gone through some refactoring since the
original commit. So applying this fix will require pulling some
dependencies. Considering all these I kept the fixes only to CRI.

Regards,
Bala

> 
> 
> Matt
> 
> > Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
> > Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
> > ---
> > 
> > v2:
> > Remove the check for max_freq (Vinay)
> > Add a debug print if min frequency gets clamped by RP0.
> > 
> > ---
> >  drivers/gpu/drm/xe/xe_guc_pc.c | 10 ++++++++--
> >  1 file changed, 8 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
> > index 77defd820dde1..9637528a297ad 100644
> > --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> > +++ b/drivers/gpu/drm/xe/xe_guc_pc.c
> > @@ -944,8 +944,14 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
> >  	 * we aren't expecting high power output across board
> >  	 *
> >  	 */
> > -	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
> > -		min_freq = BMG_MIN_FREQ;
> > +	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ) {
> > +		min_freq = min(BMG_MIN_FREQ, pc->rp0_freq);
> > +
> > +		if (pc->rp0_freq < BMG_MIN_FREQ)
> > +			xe_gt_info(pc_to_gt(pc),
> > +				   "Minimum frequency is clamped by RP0 to %u MHz\n",
> > +				   pc->rp0_freq);
> > +	}
> >  
> >  	if (max_freq != pc_get_max_freq(pc)) {
> >  		ret = pc_set_max_freq(pc, max_freq);
> > -- 
> > 2.53.0
> > 
> 
> -- 
> Matt Roper
> Graphics Software Engineer
> Linux GPU Platform Enablement
> Intel Corporation
