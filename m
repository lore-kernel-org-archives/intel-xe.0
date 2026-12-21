Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D938A606A336
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 18:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bCTn7tb4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9959510E3E7;
	Mon, 21 Dec 2026 18:57:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFBD810E3E7
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 18:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797879444; x=1829415444;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=PYwfkDc5rNY0zemxoAvhIzSRYGVZZRSzlX5m5L69Mtw=;
 b=bCTn7tb42nJCG0ri4eg11DI/8UQ4eSb3MKp9mNkKRHFVMlbPeMu7+2Du
 /ZrWa+YlDc5pUwHpB6d2Vv/4dDA5toRVnf8WdZYyVRI1Xn4YURM12cfdu
 ha+AoDx5w2pGEIBlVEnjTMDx1PXalIAyuxbz4vyaNDpjLutiVwnRVD+hE
 ujgrazvZplbK0j3q2lRU7H3ZrB3gL08wiw/s8blqQWAZyAfJpMolnpViE
 sX4hVyl2gAkkjSBFzdnnHMhcSkiC7dj2SVBXcnqoATzcm6XCdvnjkIoHS
 92FxwQLYUaiC6pV/lt6r6jTqsi3Kc95frFvwExcjSINQXdLuhu/VSiV/m A==;
X-CSE-ConnectionGUID: VRM5YS7eTHyt1lfAZgoArQ==
X-CSE-MsgGUID: NmhpRuXzQ0yyozr75kPBWw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="220483"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="220483"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 10:57:24 -0800
X-CSE-ConnectionGUID: ojoME0DlRNKMXfstKcI1wQ==
X-CSE-MsgGUID: 83DXUCKBT6aJ4q9R6eb4jg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18714853"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 10:57:24 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 10:57:22 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 10:57:22 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.22) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 10:57:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sdArn5PHAebhTGfcxfV+XJIZ1CqUhuXDeqP27i8EhylyS0xXKUvMspfJeceazGjNoEMa5efU/FUPVIjaYpPY3X+n7Us6P2mkcduSWkICsjIDdai2j7FYW77Ek/EfXcxc6FZ5Clgud+h2Pt2o0sUhFx/BJzN1uRU7D8fUovz0lGB2o9KpecQdo6yqcpkPX5rWaF7X9ipIWHcFI1WSeoVM+GGdPKK/QR9qGVit5lISpXie6rvrAict8EjD4qtIE32k+5MBXpVzu1uyn7OHvG35+rETRsSk4sz9tjpk1ZSiZrMIsLRCKUhYplNECb0NvM728sQWdap56jxus6APWjZmCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iNvBGOkgMGXvn8E31rUpdVIKxFaXmoio4LHRaUeOd+A=;
 b=VvooqKA6sJIdJ4HRt6Deqc4RcE+BgX/8dXxKyLlDukBYSve3mplsnrFQUiPucNUMk6TVmB/zs8x827RcME4CeiWvvXff0o9lIaCMCSU6///YImrtZRoy05WBBAGOozCQ+D7NC5LeLfo5nFNbT9eSvCObvYpZx95qXbMlyKimHNtJPikh6z5EUd8wht1uKDvlPaB2nn/qc8kMue52KTMC6ed+yQCRbr9nDkpXUFO6StkZZ9FvKYHdviMZUDTK9D6j30GAR/l1cSm7CX4AEZW8bmRI7mSAzX17XpBx01f9BmFeoNxxLkPMQi5o87pxscZyocxwetxX6nbqFb77NopXnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by BN7PR11MB087448.namprd11.prod.outlook.com (2603:10b6:406:8d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 18:57:19 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 18:57:19 +0000
Date: Mon, 21 Dec 2026 10:57:16 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Harish Chegondi <harish.chegondi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <matthew.d.roper@intel.com>,
 <sujaritha.sundaresan@intel.com>
Subject: Re: [PATCH v2 3/4] drm/xe/eustall: Apply and revert WA 22016596838
 in open and close
Message-ID: <ayl2jOjsjDymtbAX@soc-5CG1426VCC.clients.intel.com>
References: <cover.1797839857.git.harish.chegondi@intel.com>
 <c173c6bd04b02af02d613d7b6554dac4fc13ae53.1797839857.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <c173c6bd04b02af02d613d7b6554dac4fc13ae53.1797839857.git.harish.chegondi@intel.com>
X-ClientProxiedBy: MW4PR04CA0112.namprd04.prod.outlook.com
 (2603:10b6:303:83::27) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|BN7PR11MB087448:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f1abb3e-f245-4e68-83cd-08df5f943ca3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|4143699003|11063799006|56012099006|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|10067099003|261022105027099003|261021135927099003|261009223327099003|261009221727099003|261009220027099003|261009221227099003|261009223027099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 6MbpNv7hFCU80s5fuCWNoBrVxnfXAkJ/+iQt6VaVakpFI5LBnA0ju/uBmZpGZH+Hj0S75hpSjy7rGWuqJpdqaAD7tu3iEqRjn4516CellPxPr34swQU/wcDW99rFBMHJai1to3Ilhf9WihpQcIqWyRPwki06oYiJZpcHYD0oRZu55jon3YvOYasD3o63l8Vc2/w8lD084A/O3ff3t2McHV6ZLrnG+hliAGV7G/NhyK2juAA2HDEUST14TWSTaN0NODrXnpuo0gqIlUn6zwYbfai+DDDYRcRFqX0L9XjPTMSgaYRhB/XE8iRPQ30U2p++iE1W/OhOIhN1g2Ip5ZNUzOfwUScitxQfut9Rq7TQUcO/dqAnn7PU36suJvQc+L2vASypgZx+2Oe50iqkOaWk1hwZRekb3d3xdosRGVEk1UvZHlch1xqR+I7LP1b2LeQGOWehBCOZ49lbmSw6CXv+E8hltBg/iyJh1tI5GDlFFnjdt++dUvTXgBhvXPwMD6D0QZoUKQWJ4sey4IjmiYXUkQLTIN1luabuRfEAehK00k0LsSL17ro+Delhqm8XbsuwFRUHm7fYwKiKFPzmWxYyzV0Qb85gJFMmvtlDe40v+9CIsIlZ+LpRZqc/bWhZ8CVQQCFaQqRNV35GGnMVDgbn8fIDe8bhsG8W2C5Xrsptb1E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(10067099003)(261022105027099003)(261021135927099003)(261009223327099003)(261009221727099003)(261009220027099003)(261009221227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OFBqU3l3bTdkREE0SDR3VUVNejBhT3NHSVNVS1NNa1F3cW1haTRhcVlSTm84?=
 =?utf-8?B?eGlsRWd6UENYN1haL0ZLV004dTZ1bVFXQUdxK2F1dWs3VzV5NmlhMkZEemtp?=
 =?utf-8?B?cjM0c1lqeXlsa0JGSUprN0c5YVpTeStSbjBXYmVnQytmNzR3UVdGeE1wNTFq?=
 =?utf-8?B?RGxlcEJ5WkdldmxHeHBLNHd1aDBOZ05aNDFlbWs0SmFnY29ZUldhaUJUMGlO?=
 =?utf-8?B?N25ZODhoTWtOcjIwVGlERU5lOHNmZ3dOYWRLR3JkUUtNZzB0M2Q0UXNmaUVp?=
 =?utf-8?B?dml1REhGcGRrWW1WQnJJVWpZWmxVZXVCdFQxS1lxVG1ETHNLSXBpRk51d2xK?=
 =?utf-8?B?TWVjTnozNVFYNDNObW5KM016c2dnMGZ5YTZINmtydlJaZjQrOTZiUlF6c3Mz?=
 =?utf-8?B?V0JrMUNtMEhDRWQvSUFaSXc1TTB4UFFmV05KREdEcHYvYmZYL01KekM1S2Vi?=
 =?utf-8?B?N1dOS2ZHTm02VDR3RlVDVzQycThkWFNaT0VjQXZxTFJrOGErUVhRVVRMMkF1?=
 =?utf-8?B?cVdHelNNdTJwMU9mNjhBQXgvUWJZWnFkdUxQMnE2Z012L21ZdTE1QlByeC94?=
 =?utf-8?B?K2FjWXBnUFhQYXg3STBrd3JuTjVZOGV4eUd5T2RjMHR2M3RwakxIdmFGWEcy?=
 =?utf-8?B?anJsOTRXSXBUNVpGM3VDeDJ4dTNYUkE2VVhUV29ZTkNGMW9kL1g4cDh1dkJ5?=
 =?utf-8?B?TVpQRDZrMDBGRTNTWE1XVW5LOFVja0grd1RxTFFOcnlHdmIwWW1sNnF5Z3J3?=
 =?utf-8?B?TmQvbU5xdkp4YTlkdG1kbnRzRmh2alhUV0RzTTRUTnMwTThUd3RlenEra2Rw?=
 =?utf-8?B?YmpxUFNKeDFWTmFDaGE1M1lGcFpLaC9aM3hJWVBPQ3A2TlpKUnc0RWlrbWx3?=
 =?utf-8?B?aDB6VmZ2SExMM2JkZGRUd3A5ZktVUmo1VGoxdEtzaGZweTBPcmhRaEV6cXBD?=
 =?utf-8?B?Qy9YWnAxMlNOZnQvRUhQU2JJVThHbm1PL1VleEtQbXJMMzNTL3JzYXJsd0Zi?=
 =?utf-8?B?MkpJakgxem5TK0piVkt5Rk1aYmVKZUFkZWdKQ20xc2ZZeWN1amxwQXhEbGgw?=
 =?utf-8?B?d1JNdVJURWdHUDRiVnhRUDFuREU0V29MN0hWZTVwcHNuR0NRWkgyb09PbU1a?=
 =?utf-8?B?N3krWktpeCtwdG8rWFk1RjI2b3E3Qm9HZUtOQnI5SEp3bVZpWU1sNnNGYzlr?=
 =?utf-8?B?V2JLNWxSOWlmaHozNUNmbkN0OGQ2anY2WGM1T2ppNnVqQjBiS1c4YkRwblpS?=
 =?utf-8?B?ZStWNHlyZk8wMGlub01nRXB5MDVZOEF6WmIwd3gvUWpyN2ppUldCcFRtKzVJ?=
 =?utf-8?B?L21pTWpDbEZ2Uzl1aVF5M01nbmo4SXBMa0hhNXRZbVQyYmJ6MkxCYmIwU2dY?=
 =?utf-8?B?ZzkrUHBINFlEWHErV2NxeUNvM3NvVDY2L3RNcmZHZm5CVkQwOTNXVEl4Tk1O?=
 =?utf-8?B?OElSS25oRkZaa0w0SEV1WnNhUnhMRXNZZTJ2OWcyRTNYQjlzQ3hKSlVpZGcx?=
 =?utf-8?B?TVhMc29WRUdsMXF3NWptZjk1WVBUY0tJMEZBaFJMYU5qL0M1akxkQ0J5R1B1?=
 =?utf-8?B?OTM5SmQzNThzbzl1dTBCQzJTQnRhWkpkeWI0UmFRODJqOS90d0MyVGlDNUR1?=
 =?utf-8?B?OEw3NktlQnMwdzJPWDJyQmtYa3F0K3o5cDdSY2dYdjZxZHA1dWtUZWpDR0xi?=
 =?utf-8?B?N1NxdWt5bWs1MDZsejhZT2UxTlFzUitVMWptYklJZ0c1ZWM0RGVkR0xzM1ZP?=
 =?utf-8?B?NTNLK05hWWd1NFBSeG1PMEo4QW4rVXpkazVVeE9kZGtoWm14YVFYcFJaRy9G?=
 =?utf-8?B?MUI4MEszaGtmMUdsVjQrZWhUdk80dXRkWmVOdWxkVGlJSlRYRy9aTlVOY1p3?=
 =?utf-8?B?MVZidlF5S3RYZ0gzNStEUU5FNG9DNkxva2UwK21ya05aOVdaaHhRYlc3eVNR?=
 =?utf-8?B?WGZxNUJnWFBvQW1NcmltZk02c3Q1amQvUlR0U0pCKzVORm5JU3k2bHdPOThy?=
 =?utf-8?B?U2lzTmUyTTlpTFo0UHNJMGNGRWNiQllHRmJtcjZuN2pGWHlpaU9MNU1yL1Zk?=
 =?utf-8?B?em5nK0RmaEhldllFOWJYbXlGOE9JZVlKMWRBazllamtCb0s0V0M2dStRZ0tl?=
 =?utf-8?B?eFdMNzhobVhoZTV2aGhhSDA1OHlhRzlYcE9BUUdacElPMFBoaXczTEdablZR?=
 =?utf-8?B?YUdQZDFVa25OcTlLMGFETFN6RnEwd3IyWGJ1NmNnUStKOE1QR1NtRlpteWFQ?=
 =?utf-8?B?aUdrdWVFV1dUcisxMzBLdWEwNUxuZUhlSENGaHNTem8wdVlmVzZnKzd4VEtk?=
 =?utf-8?B?ZUZibXNPR2RBbHNZeWRRZFBrVFRpWHVlQ3hMR3lwZmJteEI3a2pOV3ZhdmhW?=
 =?utf-8?Q?NmC358tYFVZ3PwM9/NixZeSKsWd4t6JXl9122?=
X-Exchange-RoutingPolicyChecked: gt/7Tmi2E0Msq9E7ZCNlWaDE1pt/zTklOObLyvFowQ5TiNLWw9iD/3e6EUcdohaf/e2kPpL6J17JRs6RO7+iKBlY85hufg0r3YwcOizMQ49jejX7vILvnzCgy9CF3yEQf/CPJieJTIzt8BGHLp9ck8ZHW5171XlETl5cEo3o87Ev1qnsRPxPY+oOXpdjRaWKSXRdzxmLjE0imOc0Key8IK3QjM3i2/9bg1e+7yHxYKRPQMjsbQLj39117V58zOATmP0SkGPUfcV5S7WHoM3OM1Kawx9TqsEAqSMZuguw90Qp57vD6zDBGjX9jd7JQilsSx3YIPir9j/064dD1J6eGQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f1abb3e-f245-4e68-83cd-08df5f943ca3
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 18:57:19.0188 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fhNDV8xBGQybLzq3jkbqvWFa/db6qkeqmbLi/HmibFjS60BM37pTUdPDbHxRSAwayPsPKF9NBdXZZhOM0sHsl/flitxhv1i3nnExuH+37vE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR11MB087448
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 12:19:37AM -0800, Harish Chegondi wrote:
>Apply WA 22016596838 in open() instead of enable() and revert the WA
>in close() instead of disable(). Since PM runtime and forcewake
>reference are acquired in open(), workarounds can be applied in open().
>Similarly, revert the WA in close() before PM runtime and forcewake
>reference are released.
>
>Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
>Fixes: e67a35bc953a ("drm/xe/eustall: Add workaround 22016596838 which applies to PVC.")
>---
>v2: Split changes for WA 22016596838 into a separate patch and added
>    Fixes tag.
>
> drivers/gpu/drm/xe/xe_eu_stall.c | 13 ++++++-------
> 1 file changed, 6 insertions(+), 7 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
>index b687d0168e96..59040a365568 100644
>--- a/drivers/gpu/drm/xe/xe_eu_stall.c
>+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
>@@ -704,10 +704,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
> 			return ret;
> 		}
> 	}
>-	if (XE_GT_WA(gt, 22016596838))
>-		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
>-					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
>-
> 	for_each_dss_steering(xecore, gt, group, instance) {
> 		write_ptr_reg = xe_gt_mcr_unicast_read(gt, XEHPC_EUSTALL_REPORT, group, instance);
> 		/* Clear any drop bits set and not cleared in the previous session. */
>@@ -810,6 +806,9 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
> 		ret = -ETIMEDOUT;
> 		goto err_fw;
> 	}
>+	if (XE_GT_WA(gt, 22016596838))
>+		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
>+					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
> 	return 0;
> err_fw:
> 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>@@ -879,9 +878,6 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
>
> 	cancel_delayed_work_sync(&stream->buf_poll_work);
>
>-	if (XE_GT_WA(gt, 22016596838))
>-		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
>-					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
> 	if (XE_GT_WA(gt, 14027054324)) {
> 		/* Request the firmware to revert the workaround and wait for an ACK */
> 		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_DISABLE);
>@@ -900,6 +896,9 @@ static void xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)
>
> 	xe_eu_stall_disable_locked(stream);
> 	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
>+	if (XE_GT_WA(gt, 22016596838))
>+		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
>+					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));

Both Sashiko's comments are valid here. Please address.

Thanks,
Umesh

>
> 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
> 	xe_pm_runtime_put(gt_to_xe(gt));
>-- 
>2.43.0
>
