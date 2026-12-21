Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8487606A334
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Odo8hXH6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EFAD10E6B2;
	Mon, 21 Dec 2026 09:21:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 126B410E6B2
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 09:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797844864; x=1829380864;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Pot1QM3dhAnhgZiS95Kaosdf3rt8FOtTRkli4iT8juE=;
 b=Odo8hXH6Ctr4cejLJgeOfuzURTuJ3ZdeBym0AwkZ3lGTUafc52xpsz/f
 8h+iXW66CBTNU9QAhH4rP3zZ+E9bvpycsIitcNt0Agel3p8jB+UcTofTs
 MbXPjbL+U2ImHLxVpTzsLMbResNr6UhWV7ELTVJACf20tDxj1j4Yjdrem
 mqusaBLHot6krLWCanHjGFxiRC0VcR2Jhh6bzROs3F/5vd/CSoqLYCFNy
 xlovtYFoinhksMvL5NDQLxk8+0bFq/BQ79876fGm25sSskTlh1D1XWkXp
 xjsFNsUfucEE3057iieXAi5iY12UUGaHHoGQeQE2bq+JEaM8xKkE8a9Uc A==;
X-CSE-ConnectionGUID: 2seELFHBSs29lIvkPRWtCQ==
X-CSE-MsgGUID: TqKRc2ptS0a+1riy1NLARQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6899843"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6899843"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:21:04 -0800
X-CSE-ConnectionGUID: TljcH3ECQ0iQ7559+Sojww==
X-CSE-MsgGUID: WgaEO/2OTGynQhwo1SuMhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18577258"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:21:03 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:21:03 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 01:21:03 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.5) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:21:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pPb4naq9FMle/8aBxFG2yV9H8WtfiojCBbbZkxExC0urw4EA+KBcG/6+BjMYOtJSAfhVt2PE5LvZ98Qvx3mKMDUCzsRH1FGtuJGE9KNxHkod8r4/olflPfJP6gaKKmF4SAmxihITYzRgDLYYJT9ZuMBO/XB2XakLDHMAx+AeVuIDs5fg9QE7XHVf0syQw+ORCFE7vh0UojsqCAhKloWMIO7gj2AWDob/5KGchI7zc0LxAtLQFq9sGsigEcvROL2WSvriLbJhxkBsk7/RLndr6p+sARFIuz2qYwNaCW9nuZavO3OOx+nYdbK/YzEBkimjSyU05Z8xuLaEDKOdTswt3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Pot1QM3dhAnhgZiS95Kaosdf3rt8FOtTRkli4iT8juE=;
 b=Gp6KH96vY05SyjmebtnduEYToxDETQwMuVINuSdBhKAF4HozVaN1RVhg/TEjP2/Rf6VATG1nIemUzX1o7jmA6MukCuJXZDT6Xou98CcbjcNh3MdntmpGOMpdHk1NwqmQ3OlACnKme8JyH7AIufq57JTZ/8B39Ow3i7KYNwyXROxkLGH5d37YtZ8TKUToOxj1RXP7iV4Wkpw1sDaoKPh8Yjq91AQvRNHBa125xuDA1XaPWpBItYI5VeUMoGAmu9V7zQBPK2Y+LufHMEySEBuZb/mFxeDB24ecokycf4N1pvdAB3H3JGK6d9jRCVJbOsmSHLq1SAg14Fi7pjgjnlrArg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CH9PR11MB9902.namprd11.prod.outlook.com (2603:10b6:610:345::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:20:55 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 09:20:55 +0000
Date: Mon, 21 Dec 2026 10:20:51 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v3 06/13] drm/xe/guc: Add PF2VF_OFFLINE_PAGE relay action
 definitions
Message-ID: <20261221092051.xwvybqpdfs2ogk77@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-7-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219153903.359273-7-lukasz.laguna@intel.com>
X-ClientProxiedBy: WA2P291CA0008.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::21) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CH9PR11MB9902:EE_
X-MS-Office365-Filtering-Correlation-Id: dcea0f41-71e4-479a-ad4a-08df5f43b726
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: VCqjgi3l1/Co73gtCBjrSNOfE+UD4vKHurtX0VjHPYjRRDaYQKV36ltTF/Umr4YifoEFN7rV4YWX5a/9etvMWqRH+4SYYw10ByPSXxKbkD0V3QVhdVyXhlVxQNHTwWrJ8TS+bWBMzET+/HjDy3+QhyYi0tvnX34mzJYY4VPugTX9OUX/tgGFIezKDFOBFt2mG2CNlrldxwnBBZkxMEoh2v+0o8z0jrSi89ZpIS+Fr8El1kSe83jTYSqGpaClMrEMoYTMhzepXE1AuGyiKHysaqnlw+kNhXY0HvACEa6VPbvAnncmaeIHsSfVxLg0z54UXxbjPC0ZP5XlTtAPbfMgVuKrEZPdnvfyDFgsosA1vc0PUdlb10AeBcrTztQA8VdaHuLaRU0uLcTUGVzPekVHnz8eoUvpfJdi9kAPHoFTSH4TGzgnJYZMAJ/pwiVndX571X+jvoIZrANjKNxgtSP8esumsdd3hltfICQ/niwy1BPyb2TuVKiiDpQJm5T0onO6gKjRRttllmTh6vpaFQvq+mgDpbfxTYwBwCkDKVSbFVtI0RveLI1UItpKWNuvym2bbfVV943HyX1F8GfpHit9EBcM1wgYR8aXZWo0lGAJnpzy4zxOckMuTXg3V/Ew+HfiOxCC7HSvsHdXfqTbnIfgjOO5g78KOztC7wFM3ZbpyMk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MFlXbmp6WEE1TFJtNE1nVmx5U2JvY0FhYjdnWmdNNkpWWXUrdm1ZQzA3MjJm?=
 =?utf-8?B?a2d3VkNIUFp6L21kb2RrQ3pkWUxSa0RNRlNpR3ZiajdhN1k2NGhaZGt3SjRv?=
 =?utf-8?B?bU9aN3J2QjdYTlpPc0JlNVh0ZHZqT1JnVHE2S3Fyd3JUWllkZERVMWdpc1Y1?=
 =?utf-8?B?VzBEZkVHWTFyVjJmb254bXU4alpPRXhIZ2R1ODN3amp6dlRRVXdnWEhKYTZO?=
 =?utf-8?B?bHdsdFdFYlhuZmtscGZ1ZGVSNnFhOGl4Sjl5TGJRMC9yVXl3RW1tcFkyTWc3?=
 =?utf-8?B?cmFHZVV3SGpGVXJqbWEyS0Q3MjhQMUVubHZ6cmE3UlR0em5EZGIvbktoV3pl?=
 =?utf-8?B?SG1BUDlGVC8rWjU1WnpqUDJudXkxaEJ6YWJ2U3JYdHhxSTZXMkxGTnBSSUha?=
 =?utf-8?B?S1ZsMUE3ekV4SDFtc1lPOTI4dkloQXBQSWZkV2lkekJOU2MyWVdnVWpXUjMv?=
 =?utf-8?B?bXBHY1dPK2tsSXNwbWdNV1RheXpVSnlnWVlXaXBXeE5sdjFkaDg1Q1JaUFVP?=
 =?utf-8?B?eEc0V05uOWpIY1hCaGZOR2VYSFJ0QXg0QWFsR29kOXBPaU11d0F4ODhxd0dV?=
 =?utf-8?B?NXIyNFZvWmRoMGt0STg2ek04SklQQXozWkZVUjdYNzhOdVh4VUJRcWFqNlJ0?=
 =?utf-8?B?ejF1KzJKWmV0eGwvbGpIbTdsVWVObzQ2bmtSejZLdmFxWFRWM1JtdmNjaTRM?=
 =?utf-8?B?SWV3Y1kxUzA0S2dSR0drR2hWSjlya0Y5bXN4SnZNTGlqMDZodElsVEtMMnpk?=
 =?utf-8?B?Nyt2Q0NQVTZ2aVBLNDdUcTVsODFidHo2clFMRDlIZ3NoOGc1eGd4dmxnYnIv?=
 =?utf-8?B?VDhDZklLb0NyMGNhdGRZNzVZZThXeHZTUGg1RjBHeWRiVmlmaHVZQUxBNGtE?=
 =?utf-8?B?STkwU09tL1lSMWVkUkNwOGNpanZQQU5ORHg1Y3pFTmwxMTJnbEV5V2xDV3VM?=
 =?utf-8?B?Wk1qdjFaUG1rNVNHTGVQWi9SK3JIR0poWXV5eWVrT1ZuQ0IzQkR3Skp1SCt5?=
 =?utf-8?B?bGJpWW5TcVVDNlM1TFI1eG9mc256c0RuQ3VVK3BHZjJkYTJ1Tm1jUUdndWZi?=
 =?utf-8?B?M0dRSDJuNVRxdFc5elRKdkExK2RZdUs1RzByMHhSbVUxY0tRWmllMW1RV0NL?=
 =?utf-8?B?d3A3LzlIWXJXN2dnTUxwa1JwZEVic0RmR2tEeW5XWHNYcFI0eWZHUW5PSjVj?=
 =?utf-8?B?aVBaWEJBZTVQSUZCamRERTVoSXZnQzJkK0pRbEovOGpJTGNBRjFVd2pzZGZK?=
 =?utf-8?B?VlQvRzU0UEF4eE5Gb3dMQktJMkJvMTRESHhNQmFiaVhDdWI3dFAxdlQycHg0?=
 =?utf-8?B?TFh6a0FsK1piUGR0ckM4QWRpV0pLa2ErOEhYRDdjR2loZ3UwT1RlWTgrRGgz?=
 =?utf-8?B?MTVtRFkyVFFkV3lEUHpCaWxnTEgrTkgrTmVXWTFjWjR5SGVHelIzbGh4VUxw?=
 =?utf-8?B?bUovcnpwTkVSK0NXZGR5NDd4amFWUXlWTzBqWmNBYmdaWStTOFNMbWxxQTRI?=
 =?utf-8?B?VEc4N09oL29TcDdKS2xOYkdlc2ZSU1dmT0x2VGhURTV5VlFVYmc1WjNrb2hi?=
 =?utf-8?B?bk5Hak1xWFJYOEpGRzVINjhCN0xxWEZKQXBkSmxQYVByMnIvdzVOaldXYXVR?=
 =?utf-8?B?eGJUVWxTWDU1RUtlY3d2dFpsbHhqVFJTUHZCVmVDTEs4Z2xUL1lPNGVxZlRB?=
 =?utf-8?B?dGp6MjlFVjNXNVFQREtpN2ZvT25TMWVYTGpjUVN2WlJxV1I3cDllblI5RGQv?=
 =?utf-8?B?WlZxVU5CRzdHbGYzMHMzVEo5aEhaRXNnZkZNVENnYnRqLzY3Nm1pM1BIQXJQ?=
 =?utf-8?B?S0QyNkxzRkc1OGg3ZHl3b012S0t2TzgvckVyV29tb05kaWlXaXRxUXJ3dkpD?=
 =?utf-8?B?OUJuYkVkMzYxQnYzR01zci9UckZXS2xScXQzSkwvQ25vTi9iVm1lMWlpbDJn?=
 =?utf-8?B?UXB5a2lrc3M0WjkwZE1KTkdWczRXNFJ0cW5NYjhqUG14TllZY3Q4Q3hVWUhY?=
 =?utf-8?B?NVZFUjZqYkd6Z2xLOXBrM2sxRTN5SlZJSmZYcWdZVk9qb3dQV3RaamdJWUZB?=
 =?utf-8?B?WWdyTWt5UHB5UlBCZnJkMVFGa0tpQlJSQ09Xa3k5dzBWdGl5MHZ5RlNSOEJv?=
 =?utf-8?B?M1RmN0xrb2tqZUphcjIzYTIxTCtzSHNvUkl2VGNPM25nZ2hVMnhDalppdk1V?=
 =?utf-8?B?YXpzdm9rYS8xS1pxRXdMaGU5OWN5TjJLZU5ZVlI4UVorWmFVaitMbFZCUWNa?=
 =?utf-8?B?U0dyS3VGejNodG1DeWRXTzdsN1pQaGlkVTV6QWcwTFk4bGJ0aWo4dG91WkFt?=
 =?utf-8?B?NE16akN6RzZ0NitTZ0h3K2lvYkY0c2dUT0tINWEweEVMT2VPSFU3YUdPMkdu?=
 =?utf-8?Q?VUskXwjvnAi4Mwog=3D?=
X-Exchange-RoutingPolicyChecked: WgHh0/C+jCrwtxizh4Qbr/zd8esFdyyFkkahLBWrkMQG1sGHgMwfgfORpqhe8HP8+T4EMxRFUQcEMdhYGQQQHJ6+XJDZ6TdCMziuUKOITagfVlZ1TTEUHDd4NGeDg2XwAveuqMr5KxUZqnax6EqsPkzUIOTfIEPrqaAcgIXiKB7HJfFG5ptjew47xp2N8YubQOYvkpohZbfzUcoeF8Yaecqmy7S65iGAOaLRZaE7aAXHksABaA67UlTInyotOfXFuCDPQJE59tPy1qSJaf2LWIOXccstNVnGZWFvY+vUlHX2ZozFtnhnWHRWGho3YJItLi/PpvN9sdDbok1LuAFy+w==
X-MS-Exchange-CrossTenant-Network-Message-Id: dcea0f41-71e4-479a-ad4a-08df5f43b726
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:20:55.1427 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qK9Acbf4gjV0eHIhDaMJtCQt1+8bogCioVHVBOEWR+yul2iClV0ZCRk9v4ZrT1ISl7Kib1jZanXol1K4auK/yNL0BO4/Y0z2t7vRj6jEpaA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR11MB9902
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

Lukasz Laguna <lukasz.laguna@intel.com> wrote on sob [2026-gru-19 16:38:53 +0100]:
> Add the PF2VF_OFFLINE_PAGE relay request, available from VF/PF ABI
> version 1.1, which allows the PF to ask the VF either to retire a newly
> discovered bad page within its provisioned LMEM range, or to restore a
> page once its soft-offline interval expired. The VF replies with the
> page retirement or restore status.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v2: Change subject prefix from drm/xe/abi to drm/xe/guc (Piotr)
>     Replace enum with macros (Piotr)
> v3: Support page restoring
>     Clarify that the message shall be relayed by the primary GuC (Piotr)
> ---
>  .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 94 +++++++++++++++++++
>  1 file changed, 94 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> index add68a281ca5..055745978a1c 100644
> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> @@ -38,6 +38,7 @@
>   * The following actions are supported from VF/PF ABI version 1.1:
>   *
>   *  * `VF2PF_QUERY_BAD_PAGES`_
> + *  * `PF2VF_OFFLINE_PAGE`_
>   */
>  
>  /**
> @@ -261,6 +262,99 @@
>  #define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn
>  #define VF2PF_QUERY_BAD_PAGES_RESPONSE_DATAn_VF_PFNx	GUC_HXG_RESPONSE_MSG_n_DATAn
>  
> +/**
> + * DOC: PF2VF_OFFLINE_PAGE
> + *
> + * This `Relay Message`_ is used by the PF to ask the VF to retire or restore
> + * a page within the LMEM range assigned to the VF.
> + *
> + * The PF driver shall use @VF_PFN field to indicate the page as a 0-based
> + * page offset within the LMEM range assigned to the VF on the tile associated
> + * with the GuC that relays this message, which shall be the primary GuC of that
> + * tile. The @VF_PFN is always in 4K page units.
> + *
> + * The PF driver shall set exactly one of the following @FLAGS:
> + *
> + *   - _`PF2VF_OFFLINE_PAGE_FLAG_RESERVE` - the page was found to be bad, the
> + *     VF driver shall reserve it in its allocator to retire it,
> + *   - _`PF2VF_OFFLINE_PAGE_FLAG_RESTORE` - the PF's soft-offline interval for
> + *     the page expired, the VF driver shall return the page to its allocator,
> + *     also if its retirement is still pending.
> + *
> + * In the response, the VF driver shall report the immediate @STATUS of the
> + * request, see `GUC_RELAY_OFFLINE_PAGE_STATUS`_:
> + *
> + *   - for `PF2VF_OFFLINE_PAGE_FLAG_RESERVE`_ - the page retirement status,
> + *     either `GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED`_,
> + *     `GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING`_ or
> + *     `GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED`_,
> + *   - for `PF2VF_OFFLINE_PAGE_FLAG_RESTORE`_ - the page restore status, either
> + *     `GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED`_, also if the page was already
> + *     available, or `GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED`_.
> + *
> + * This message definition is supported from ABI version 1.1.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = **FLAGS** - request type                             |
> + *  |   |       |   - bit 0 = `PF2VF_OFFLINE_PAGE_FLAG_RESERVE`_               |
> + *  |   |       |   - bit 1 = `PF2VF_OFFLINE_PAGE_FLAG_RESTORE`_               |
> + *  |   |       |   - other bits are reserved (MBZ)                            |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE` = 0x0201     |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 1 |  31:0 | DATA1 = **VF_PFN** - PFN of the page to retire or restore    |
> + *  |   |       | (0-based offset within the LMEM range assigned to the VF)    |
> + *  +---+-------+--------------------------------------------------------------+
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  27:0 | DATA0 = **STATUS** - page retirement or restore status       |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE		0x0201u
> +
> +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN		2u
> +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS		GUC_HXG_REQUEST_MSG_0_DATA0
> +#define   PF2VF_OFFLINE_PAGE_FLAG_RESERVE		(0x1u << 0)
> +#define   PF2VF_OFFLINE_PAGE_FLAG_RESTORE		(0x1u << 1)
> +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN		GUC_HXG_REQUEST_MSG_n_DATAn
> +
> +#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN		GUC_HXG_MSG_MIN_LEN
> +#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS	GUC_HXG_RESPONSE_MSG_0_DATA0
> +
> +/**
> + * DOC: GUC_RELAY_OFFLINE_PAGE_STATUS
> + *
> + * The page status, as reported by the VF driver in `PF2VF_OFFLINE_PAGE`_:
> + *
> + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED` = 0 - page was retired
> + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING` = 1 - page can't be retired now,
> + *     retirement will be retried later
> + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED` = 2 - page retirement or restore
> + *     failed
> + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED` = 3 - page was restored and is
> + *     available for allocation
> + *
> + * The status is only used by the PF driver for RAS statistics. Since the VF
> + * is not trusted, the PF driver shall not use it to drive any recovery
> + * decisions.
> + */
> +#define GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED		0u
> +#define GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING		1u
> +#define GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED		2u
> +#define GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED		3u
> +
>  /**
>   * DOC: GuC Relay Debug Actions
>   *

LGTM:
Reviewed-by: Piotr Piorkowski <piotr.piorkowski@intel.com>

> -- 
> 2.43.0
> 

-- 
