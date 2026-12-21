Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B83606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 08:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C14N2xsa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAD3C10EE00;
	Mon, 21 Dec 2026 08:51:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 805DB10EDF2
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 08:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797843078; x=1829379078;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=MgipuT7WjeI533WYxm+/Qllvd7+NQjqDHfDRsjae5Oc=;
 b=C14N2xsa9NbK14YOTI0KPIc1hJkYWk15nAzTwlsOJGY9SkBg3+lU2NJM
 SNnG1gohpgowATT/m95EP64hNjOQBht1EF/p1kU+CoWDhfLgeyJzv7kEn
 QqHXU8RCOrb8tuLDb2cc5vnORRE5k3OUCsShVrvxKdfBZ/lH2VKDwx6y0
 oseshqBRL9glMHgWq0A58KzeZqcNELDAj/4KxB2wtHXdMpX1ySr9txv0S
 Qgu8WMfomt/gjzyfq12DGu0TEtAj41jT1PjPheln8wkdyY1v/iiN2yEXN
 KC/iljEDvPA99p9Hx1yWgijupwuij9IGgqEsShxfu7gT3Uohm2e4OYccr w==;
X-CSE-ConnectionGUID: jXTxnEsvQpKwD2wHH+sW7g==
X-CSE-MsgGUID: qSwnv++AQUO86IlNlEB3dA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6804497"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6804497"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:50:55 -0800
X-CSE-ConnectionGUID: EgojhuVATDytwX3evGoVCw==
X-CSE-MsgGUID: hjAb4N++TSG7/8VUC/fj1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18582196"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:50:56 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 00:50:54 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 00:50:54 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.30) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 00:50:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CeDH6CtW/19G3X0fydCT9AT8NUdJRMv7qxFSHbcmPHKz6NeNG5nIvWkaPN124oP0BDMHIZfZyavMmiIsj6qfMsJLq8wl1D0nUiVfNQ6T6Iq62tquu0nQTRNsxBFqWm64GZhol+fmXDhvxnpI+im4p3yto930eVXUlpFWzLs0t3el64fSTMMrXA6k0eZdWPNAIGrny7WMJwyDc54Xlpw/rTcIgsIco/1tlKm/xnfoU7jlqPHvxIPL9cQXQ6l6Maa1FVBCWV09oKXc48JiMcZl3fhiPHKZXMZinMWZgiRclsq4k5HII9IDOZMq6A4l4CilRhUrg3tsKZ49Fpvhr8PLpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MgipuT7WjeI533WYxm+/Qllvd7+NQjqDHfDRsjae5Oc=;
 b=lhL7ie30BnvkczwclalSjJsLInJ9Xu6mwWlk7SJoliD6WBDc/wJrB7nDggTuQZG7+ENzfd9eaqIT6Y/rByNB7qCqTm8PuT46rDOcNlVvdRllOqYfVnC/S4LoeInukS1G7J6ZVGfhr6FLly0iL7Dav9IYqW5WcZJrHZvCWu9Nngnf7PgUspmNIUh48tgSzRXcEP+pejY8zDb3g3iv3jYTl+WskGngNKUw+8m+FKYdTgocW24qb8h0qniafhL+h8D4pVG8/LmfpyxcEL2E+8X6TyE2Mz5Z5bwGD/ssbmbu3k/h9h5KG55Jv6+OXyQu/WuJtZTeizQ1u62AlbuZs92Ygw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV1PR11MB744206.namprd11.prod.outlook.com (2603:10b6:408:50b::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 08:50:51 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 08:50:51 +0000
Date: Mon, 21 Dec 2026 09:50:47 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v3 04/13] drm/xe/vf: Query and reserve bad LMEM pages at
 init
Message-ID: <20261221085047.so4jb6wzibfczilp@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-5-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219153903.359273-5-lukasz.laguna@intel.com>
X-ClientProxiedBy: VI1PR07CA0157.eurprd07.prod.outlook.com
 (2603:10a6:802:16::44) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV1PR11MB744206:EE_
X-MS-Office365-Filtering-Correlation-Id: e7e0ec5a-b8de-4e49-2e2d-08df5f3f83f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261021121427099003|261102123227099003|261028144727099003|261022113327099003|261022105027099003|261026121527099003|261009223027099003|261009221227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1ysegxZ3U0LItZIkd/B0+3eurVBYZfQwYllGdbs1d7ewit4vhnV6FnLi9lWfZywrKtjw2rL7gtcl15KJa0tElIPZ3/gjKImq6t4TiT7uItgwqQfEIRQCyJn3g5L5XKc0g2EmXDHCQiF0cyFkFSJuhLfMD2TEj2XlWABdzy/EXfyOorFsSLr6DIUMsahaWP81oL2WwMEnA2vBQOnuPD5GvHEuYECOcdyOr26kHUCrcBvFq5TDMsmEzh+rXN2bbTlp38aP+4KfbeDp4KLp+19fw5FQct+uRBNzfuQZAs+eD2v4sfYkpRI4hL+VuNH9RcEh4rTL7f3e7Fue2rK86le1MoSEDKvMFTnF5zdnDFuNIycK6GaTquAv7ZxF/BsOmm2vrKygTXMWgzWHFi8RJAA+tX2cvXCRdvP1RPTTbnCXamE++LSxkh7+EfBTf0aWR3CgzBZmwcFTNMFXtKIw+1rhZz6FUee8bMHoFdDhGO2jtC7+A+Ot1o4HP72pXaAML+yWsyxeTL1aVH3JEXfWmlnlwTtaSrQYCyjUEygtxn38QWPgblKz1048sZLWL5vECwiFqiFa+dCSJ0A+kL9CKNdlWgxpFNcJPFPvKx8NXPlDAhXiDhmY3j8OCLlxmHFA9/xaVd8WbtMWlfCyq8oViCiiEpkAjByLOZZ/OKEMcXz4KZI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026121527099003)(261009223027099003)(261009221227099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L3dFczBuYTZRT1lMdXBQVUFTUUI1VW1SVllmREt1M0xDNTFVd01IWXBhQkdL?=
 =?utf-8?B?RkcwbHNCSFluVlFkUHBZR1pHdUV6SWQ3TGlZTXYzSExoQXVlZDdDRmh4MzFL?=
 =?utf-8?B?NW5mRFRNd3FwdTIxZmFaSXA1KzFjeDVNeVc1WS9HcXZnbVZEYW9lUWZkUWlK?=
 =?utf-8?B?WUFsQmxCMUd0aXdOcitVVW4yZ3ZuRXlyMmdLU2JpazRleFJxQWdmN3NWMmZs?=
 =?utf-8?B?L2h0VmJHZlJaaTFaaDE3ek5VL1dxQmVMQkNYZzhTR1dUYlJCSUttTmN5WW01?=
 =?utf-8?B?anRGbVFPMkJJTWlLeFRYNC9Vd1ZFSU1YWFRCUUIxUEFWcWNmbFJGNU9SanFx?=
 =?utf-8?B?UVM5QTdNQ1VXZWNOUnVWbEFrYzN3eEVFTUcrVVpGT2xJUmxxbkQrQlgrQnNh?=
 =?utf-8?B?NmR1S0g5c25Qb1dIQmdmd256Qm1yRndDZ3B0bzNNVkR3OFc1UVE4UFJxS0ln?=
 =?utf-8?B?cy9wVVEyeDZiZHBNcFBpZU05Nk15V3ArdnE5UjU4dGJjand5dVpTVGNVS0V6?=
 =?utf-8?B?VnFCSThVNGpLVWg2R2pBZnRqL0VEKzNhL1U0QzAveTRSbUtYellOaHNyNEJr?=
 =?utf-8?B?b3IwSDJCTWFUbWxXbURMOUhvcU01U0h5L281RjVCa2tkS2QvR2xEV2kvc280?=
 =?utf-8?B?cFlVVStuZGNKMzRGbmVrV1lxTldDWWVOYW1ac1NJcXowRlRNaW4zMWxZVVhJ?=
 =?utf-8?B?SnNoVmh3em1SckxhZ2YwdUppd0xCZlRLRDJKM1lsalloV2RhZG5reWw1NDgx?=
 =?utf-8?B?TWVMN2puUjR6MGpuUHRnelRSNTRmaXdBRkhJRHdFdSt4SjJ2QnFESGJrRTUz?=
 =?utf-8?B?eEtMV1hDNGtDSlRaT2VVQVE4ZWNPWENLY0ZRZ3RCTzErYTlpK201MmMxWits?=
 =?utf-8?B?dXNEZUQraE1WTHo4L1NQNit0enQ1R21OcFN3MGY4b1hOb0UwWERYN08ydnVm?=
 =?utf-8?B?UGhnVVpyK2w4YllFNFFNM0NkbVlOZ01PUnVMRW9FWW9yRmtYNGVzb0tOUm56?=
 =?utf-8?B?eXlOc1NsUTZNZHZSNzFaYnowVk1qUC93bGxOVjdmME5GSlJBcnZNZ1ZsU0dV?=
 =?utf-8?B?Vmg3VVNuVU5lMGkzNVU3YlRkUnQxQzY1WGh2UG8raU1Pd1ZIL2RORGd3SFcx?=
 =?utf-8?B?K2dWelcyWXJobmptNWhGYkhwRXJBT3BSZExGOW9HemgzM2h0R3NvS0NvRVNB?=
 =?utf-8?B?T3YzcFp2YVpYMUtVenBwTDJ4cVltVFU1VVVyK1AvZ1pubFN2RjJGM1NiT3RE?=
 =?utf-8?B?bWtmY1JjNzB4MGF2bjVNVVRaVWdXeGUyaS83aWZTME0rWjdMRjRVdXVST1o3?=
 =?utf-8?B?QmlaaVdmRy81R1pFN3JKK2xSOWJhVGlWYk1UUmNyY3JOY08wUldnTk91MzFi?=
 =?utf-8?B?V2U1S2hhZ2pDZ3FmenZidTZteXYxNHNHNWtmZ1orS0h1SU0rdmEzZ2hiR1lp?=
 =?utf-8?B?WXlYL2w4UHE1RWgrMGhpYWVOdzZQTDM2NGw3T3R2b2VhRmtacGxNMjduRFNF?=
 =?utf-8?B?T1VoV3h1TmkrWHdicktrdkF5QXpscTdRMkVoeEJFdFJoQ3F3UGpsM2FSV2cz?=
 =?utf-8?B?VzV1b0FHcmZGbEI3ZFpia0s5QXEvd1RwbTBRNTVwc0RBMG1WdEpHSmp3ZUNK?=
 =?utf-8?B?a2VUSS9pZzJtNDk1c1FHUEdPbHpRYUowUWJjSUFoYktrRlpVdEpURVAwbEZE?=
 =?utf-8?B?aVpDS016WFk3dGlUUEIvMVBJaVBEclY5Rkk5K2w3eERzZnh3RUQ3azZGcU5l?=
 =?utf-8?B?K3BCQm5wNWlRNVo4MDFzbXhwUlI3WlFmelIrTldnRnVybWNxYUZuQ2tPM3k0?=
 =?utf-8?B?VWt6VXZaaUJtLzVCZUdSTWlCbWVlV0w2THV2YlpIeklwREptWkEwc0NrMmdW?=
 =?utf-8?B?UytKVEM5dlYrdThlbEFyTlBvUmVhQ0dPbWY0TzFmZjh3SDRkb0JuTDhNT2cv?=
 =?utf-8?B?WjVrNUI5eGJCQ0p4cjRvSllud3pDVzYzQTFnOXNZY2dwN2NvMUE5ME1BVEVk?=
 =?utf-8?B?TVZvYzRUWW8rWU5CYTZpL296VmhSM1QwU3VyNFdteE5rc0t6cDM3SGdIOFNt?=
 =?utf-8?B?ZGJQZkJkSkJsSlRBZk1KK1dWY3RReUE4RzdncUZVYno2Sm1yWVVZbWNnTysz?=
 =?utf-8?B?RU1EdStUVkxKS1BjWGZFUFBqeEhKL04wZWROM1VPRm0yZ2tyd2hDTml5eGJp?=
 =?utf-8?B?LzNzWlBsUEViVUtoQlhOUHlCR1ZZV2p1SHZJVkdvQ0E5NHhiZk1nY0FXaGlI?=
 =?utf-8?B?dG0vUjBmQmZmbXdjOWE1U21yaGsrVEkyK093bWZQc3UvQnZabGMwMEZSQ3hq?=
 =?utf-8?B?dHpZd09mdTJhN1VabDY1amw1UHhzR2M5a2lTNmVhSXcrTGx3M0ZER2JlWDUv?=
 =?utf-8?Q?yIH1jMzg5qzRoGic=3D?=
X-Exchange-RoutingPolicyChecked: SJrvcPWudFvfqJMXq0A8nhdqMk/ArfqFB3yT3J6uWKwwttmH/NTfkxIOaKEAA5klDX2mIvW0g/WdXZxjMUGwFRhNDnwGRqcgb6ah2efaN2m2Gc3qXF++E4UDRAx/1A+SrswUpSH3JkfxAOkxHqLbGrEuJIbq+4gxWEVktUUrA8htQ+VJtHFs2NrST00U0QBteQJ14dmdIcn0mC7Yu2tW+KFsqB9H/mkTp4jS62g321d/ZAlxkCImmP47hakPuBa3qG5usAIbfy2mlNu/p+/Umt0U/xxPTnmS0inGHshkFax6VRXWR/k9YzRfB95wncV0UsFPT4PY86xH1BTwRRVgjw==
X-MS-Exchange-CrossTenant-Network-Message-Id: e7e0ec5a-b8de-4e49-2e2d-08df5f3f83f6
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:50:51.5636 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HYFGqDCucaYjgocZQ/7sT/8JjM8maiOdiCvuK8iF8JoQIpd0d1kXQGdgFsXmFqvsI16a740TGE4PDhK4sp3hE3sun978/rsD14poC8SsRxg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB744206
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

Lukasz Laguna <lukasz.laguna@intel.com> wrote on sob [2026-gru-19 16:38:51 +0100]:
> Use the VF2PF_QUERY_BAD_PAGES relay action to fetch the bad LMEM pages
> from the PF and reserve them in the VRAM manager, so they are excluded
> from further allocations.
> 
> Retiring the bad pages is best effort. The query is only possible once
> the VF/PF relay is available, so a bad page may already be used by a
> pinned kernel BO and can't be reserved. A failure to query or reserve
> them does not prevent the VF from initializing.
> 
> Re-querying the bad pages after a GT reset, VF FLR or VF migration will
> be added in a follow-up series.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v2: Make vf_reserve_bad_page() take xe_tile instead of xe_gt (Piotr)
>     Protect against buggy PF (Piotr, Sashiko)
> v3: Treat wrong PFN as a malformed reply
>     Mention re-querying after migration as follow-up in commit message (Piotr)
> ---
>  drivers/gpu/drm/xe/Makefile                   |   1 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 145 ++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  13 ++
>  drivers/gpu/drm/xe/xe_guc.c                   |   3 +
>  4 files changed, 162 insertions(+)
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> 
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index 3bfffdf5cbf6..b669cdb4c976 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -175,6 +175,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \
>  # graphics virtualization (SR-IOV) support
>  xe-y += \
>  	xe_gt_sriov_vf.o \
> +	xe_gt_sriov_vf_bad_pages.o \
>  	xe_guc_relay.o \
>  	xe_memirq.o \
>  	xe_sriov.o \
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> new file mode 100644
> index 000000000000..fadde0fa1eca
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -0,0 +1,145 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <linux/bitfield.h>
> +
> +#include "abi/guc_relay_actions_abi.h"
> +
> +#include "xe_assert.h"
> +#include "xe_bo.h"
> +#include "xe_device.h"
> +#include "xe_gt.h"
> +#include "xe_gt_sriov_printk.h"
> +#include "xe_gt_sriov_vf.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
> +#include "xe_guc_relay.h"
> +#include "xe_sriov.h"
> +#include "xe_sriov_vf.h"
> +#include "xe_tile_sriov_printk.h"
> +#include "xe_ttm_vram_mgr.h"
> +#include "xe_vram_types.h"
> +
> +static bool vf_is_valid_pfn(struct xe_tile *tile, u32 pfn)
> +{
> +	return ((u64)pfn << XE_PTE_SHIFT) < tile->mem.vram->usable_size;
> +}
> +
> +/* Return: 0 on success, also if the page was already reserved, or a negative error code. */
> +static int vf_reserve_bad_page(struct xe_tile *tile, u32 pfn)
> +{
> +	struct xe_vram_region *vram = tile->mem.vram;
> +	u64 offset = (u64)pfn << XE_PTE_SHIFT;
> +	int err;
> +
> +	xe_tile_assert(tile, vf_is_valid_pfn(tile, pfn));
> +	xe_tile_sriov_dbg_verbose(tile, "Reserving bad page %#x\n", pfn);
> +
> +	err = xe_ttm_vram_handle_addr_fault(tile_to_xe(tile),
> +					    vram->dpa_base + ALIGN_DOWN(offset, PAGE_SIZE), true);
> +	if (!err || err == -EEXIST)
> +		return 0;
> +
> +	/*
> +	 * TODO: on -EIO or -ENOMEM trigger VF reset and reserve the known
> +	 * bad pages on reinit, before any allocation
> +	 */
> +	xe_tile_sriov_notice(tile, "Failed to reserve bad page %#x (%pe)\n",
> +			     pfn, ERR_PTR(err));
> +	return err;
> +}
> +
> +/* Return: 0 on success or a negative error code on failure. */
> +static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
> +{
> +	struct xe_tile *tile = gt_to_tile(gt);
> +	u64 max_pages = tile->mem.vram->usable_size >> XE_PTE_SHIFT;
> +	u32 request[VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN];
> +	u32 response[VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + 32];
> +	u32 limit = ARRAY_SIZE(response) - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	u32 count, remaining, num, i;
> +	u32 start = 0;
> +	int ret;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_assert(gt, limit);
> +
> +	/* this is part of the 1.1 PF/VF ABI */
> +	if (!xe_sriov_vf_is_negotiated(gt_to_xe(gt), 1, 1))
> +		return -ENOPKG;
> +
> +	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
> +		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
> +				GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES) |
> +		     FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT, limit);
> +
> +repeat:
> +	request[1] = FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, start);
> +	ret = xe_guc_relay_send_to_pf(&gt->uc.guc.relay,
> +				      request, ARRAY_SIZE(request),
> +				      response, ARRAY_SIZE(response));
> +	if (unlikely(ret < 0))
> +		return ret;
> +
> +	if (unlikely(ret < VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN))
> +		return -EPROTO;
> +
> +	num = ret - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	count = FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT, response[0]);
> +	remaining = FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING, response[1]);
> +
> +	xe_gt_sriov_dbg_verbose(gt, "bad pages count=%u start=%u remaining=%u\n",
> +				count, start, remaining);
> +
> +	if (unlikely(count != num))
> +		return -EPROTO;
> +
> +	if (unlikely((u64)start + num + remaining > max_pages))
> +		return -EPROTO;
> +
> +	for (i = 0; i < num; i++)
> +		if (unlikely(!vf_is_valid_pfn(tile, pfns[i])))
> +			return -ERANGE;
> +
> +	for (i = 0; i < num; i++)
> +		vf_reserve_bad_page(tile, pfns[i]);
> +
> +	if (remaining) {
> +		/* PF must make progress, otherwise we would loop forever */
> +		if (unlikely(!num))
> +			return -EPROTO;
> +		start += num;
> +		goto repeat;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_gt_sriov_vf_bad_pages_query_and_reserve() - Query and reserve bad LMEM pages.
> + * @gt: the &xe_gt
> + *
> + * Query the PF for the bad pages of the VF's LMEM on the tile associated with
> + * the @gt and reserve them in the VRAM manager to prevent the VF from
> + * allocating them. This is best effort, any failure is only logged.
> + *
> + * This function is for VF use only.
> + */
> +void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
> +{
> +	struct xe_device *xe = gt_to_xe(gt);
> +	int err;
> +
> +	if (!IS_DGFX(xe) || !xe_gt_is_main_type(gt))
> +		return;
> +
> +	err = vf_query_and_reserve_bad_pages(gt);
> +	if (err == -ENOPKG)
> +		xe_gt_sriov_dbg(gt, "Bad pages query not supported by negotiated VF/PF ABI\n");
> +	else if (unlikely(err))
> +		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe), continuing without it\n",
> +				ERR_PTR(err));
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> new file mode 100644
> index 000000000000..c62ab3e880ad
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> @@ -0,0 +1,13 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
> +#define _XE_GT_SRIOV_VF_BAD_PAGES_H_
> +
> +struct xe_gt;
> +
> +void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 0e7c78092339..f61b78802d28 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -25,6 +25,7 @@
>  #include "xe_gt.h"
>  #include "xe_gt_printk.h"
>  #include "xe_gt_sriov_vf.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
>  #include "xe_gt_throttle.h"
>  #include "xe_gt_sriov_pf_migration.h"
>  #include "xe_guc_ads.h"
> @@ -1356,6 +1357,8 @@ static int vf_guc_min_load_for_hwconfig(struct xe_guc *guc)
>  	if (ret)
>  		goto err_out;
>  
> +	xe_gt_sriov_vf_bad_pages_query_and_reserve(gt);
> +
>  	return 0;
>  
>  err_out:

LGTM:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

> -- 
> 2.43.0
> 

-- 
