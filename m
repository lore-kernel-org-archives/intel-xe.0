Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581E3606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 06:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cW73KnCG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A23E10E51C;
	Tue, 29 Dec 2026 06:32:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BACAB10E6D9;
 Tue, 29 Dec 2026 06:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798525919; x=1830061919;
 h=message-id:date:subject:from:to:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Jpvsog6rGQF3GO4e8b75LTeZTFyd+er1ySnwFTm1rwY=;
 b=cW73KnCGiWOXkYyryOVm8u88pG7r2jcKgY6jgExEKyaSL9t+wFXFMZke
 H4rpDEHqHbUIR8MfkTDJtY0OhT7RlT4pkvLYJTQAEg/ajYPxc8alRYBSm
 R6CpdAzLgcT8ZaQKo49aUAsZPyjDKN6SUkegTICydxXIvi6y1piKYvpah
 HeJYussV92dleDcPCNDgnS+PWJtDPpQIP8J+B8lXxGSTvr3RGogNEmc1s
 58BmtTgvDSuxTegv5Qa/r10waspsMEBq35qFXWeNA8ifY6dPXUHZ0PdCk
 LoH9SEwNpcpAqmemKMbXFlnm7fxbZIr7nkJJXE1LUyVkQNGb9cigCUn9P g==;
X-CSE-ConnectionGUID: H/REsIJDRoa0Vma8uG/cjg==
X-CSE-MsgGUID: wr9s9EIvQWS9t1DQO1H49A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7476153"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7476153"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:31:59 -0800
X-CSE-ConnectionGUID: lQ1oahvASKCipKcF6HAr2g==
X-CSE-MsgGUID: z5MGs5hHQd+1Umk1wi1gyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20162812"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:32:00 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:31:58 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:31:58 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.18) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:31:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RyM+RLZuGIQB1YTm4iMx1ijkmMxERWzFqSaUd1QBr6TrBSmNZuHZ6KJypSvQWMJdq1bWXArfjlZJmiwSa6M8hhrdouIsu8l+DEUbdTURPpou6rUJtk0GYpkq0281UN2lc644OCxXEwlzOPI6po5G+qaDAWPGlNd1H5Hdhs/SYQ5ULqwncMAjcGD74H3eSzfwssI1722ihSEMDZZmYgj+YXkXxk4RcMUIx6xffdlUQWYZtQ1oJwfXQJZmwlLlHVif1+7h12UQpIgOUkU0jiYUcivNopPVDLiif5UHCsjLZB/JTPVvmyLEaA93cGWr5Vi1XsLxnTGLwwA3Q/Eufinoew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jpvsog6rGQF3GO4e8b75LTeZTFyd+er1ySnwFTm1rwY=;
 b=Sbwx4cRv9OdBbyx0B9ERNrFewwhpSeDFzV+/I72lWtLMWcL9BvYI8vV5Z6m7GaCQjtEhllO9oXQZhBo13X4vWBNd/SqLtcIiJzUr04OHYRLWMe7nDmekkXVhJjOn6jW7Psr6HYvFLWPECWjkgzbIlt80RFQGJJ+r3vsiIqXgdbgsINNpZr7bctLFJ5ojf0L5XE26HfqUCEWKxGdK7kSYBQlOrG9LlSScv1A5VOEOuRAm9MdSuOb4A1ZTMqcf8nZfMRbiXcCqvJtGt4sWm6sHPykn6dXcDRl2WpvW7nJXwJvBQR+HRn5EiBa4wiNGRS6jj7LWepDRs+jfBXgkM3k9OA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by PH8PR11MB6925.namprd11.prod.outlook.com
 (2603:10b6:510:227::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Tue, 29 Dec
 2026 06:31:55 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:31:55 +0000
Message-ID: <58a1a8d8-376f-4ca7-94c6-7da85d2306ea@intel.com>
Date: Tue, 29 Dec 2026 12:01:47 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/16] drm/i915/dp: Account for the MSA WA in SST link
 config selection
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-11-chaitanya.kumar.borah@intel.com>
 <fa5c2a12-9ad9-436a-bea9-220fc52743b5@intel.com>
Content-Language: en-US
In-Reply-To: <fa5c2a12-9ad9-436a-bea9-220fc52743b5@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0014.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:80::21) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|PH8PR11MB6925:EE_
X-MS-Office365-Filtering-Correlation-Id: 91280a94-2d9c-482e-a723-08df65756eb0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|261223233116899003|376014|18002099003|22082099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261021121427099003|261028144727099003|261021123027099003|261022105027099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261102123227099003|6133799003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: LvHY6uifKPkIfvd0uXLzZAdGkkmFtiWUAC/coBclHSK8hSVGWfKPVGCtTocWR36+EmbcEYwws+01JFoppURkb/NoUk0EgVf0mIhvxb0Ie8H5BjmP9fgYEoZ88E9sBi40H3/tLc+TKkkMa8AcP8fPVYev+AGBVgyAsvbfU+QB98m1rc0G0/6ZcC1NR/SAKY9ugeZqxZ8trI7IDGjW1kNQ9iVn5tQx6Gshe7RbXgmijMDI5p3t5PidEugiT/bqMl0j5ctTQj0wzSHhTo/u7yQVPezxvKMvAFacrMYLf2hzZJAvE3GyRGzlFBJPZCbyO5NabozgPsMtxiJB+fWmGqfy5nYpuQ5CFGmWxFp/nZKik9nd4SjLdOgjF5AN+os0lFZx7gkQBBreZpfZhIyaod0sBIwpb8R/RVIPVwzB2nIQLsPCkZhSaDn0tmjP+OGVlI2tYAXjEmTLdExuEkvXNe38W9qcxieZd2VpDqay+KFTXvoK6QDVL5XCfegVPPhtKggtuivqP683ijHYInb9HfsFELwrEVy1vrfwqLpA3myOTcbfs2PGjp+P2Jz1UGobGT6j+ZWqH5qtcPsyqOk+xCHoiXSLv+6axniPA+bHvaiMtHMkhoY+I3JHT2OONeISecEEZHlCrRbYjfbon0HoKKmf9cyj5+Isr21+Ta8suZBux4k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(261223233116899003)(376014)(18002099003)(22082099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021121427099003)(261028144727099003)(261021123027099003)(261022105027099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261102123227099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WWN6ZkQ4dFNoYWxNNkd1bFFtdlF6VTJOTEhzU1VnWGFxaEExK1doWkwzNXZH?=
 =?utf-8?B?N1Z0dEhOS1VrdDRCcms1RjlWNFl4OEVUSVczU1hXNm9TQUNqeXpZK2dsUUF1?=
 =?utf-8?B?MXpOaVp4N2tBVG5vUnVuSi9xOXhzdFZKRWRkdmp6RGlXNGpVS2xQbmZsYlNv?=
 =?utf-8?B?NFpyY05PbDRhbzBwUWNoY2VJZWJac3NhMUtzUEVSYnhMV3lSM3BJMkNLOHpL?=
 =?utf-8?B?ZVRwdW42ekRrKzFjOUg5Y3NxTlFUYjF5MEhsQndUOUkraFQ1b3g5ekJpS3FP?=
 =?utf-8?B?K0tqQmdpVTJaRm9Fb1V4Ry9rV1FrTXN5RzBtOEc5SW5TNGxURUxURnpDYk9E?=
 =?utf-8?B?RDF5a3lpdkxlMXFSTjNyN1MyL3ZTT095dGZneWV2eHZQRXZHN2R6c0M2Skt1?=
 =?utf-8?B?U3NVYjhRd2VwNzJlaHc4MlV0QkNaL1FRbzNrUkxQemlnb0d6MFMvTFQvcjdD?=
 =?utf-8?B?NzFiVjl6TFRUVkpVemoweWFTWG5SVkJnK3V6SXMzSnY0Z2o2UUQ0VERGN0RQ?=
 =?utf-8?B?bTF5NmViWVZEeFpXak9WYkhMMzlNbVB6a0E1SitQRHNXellmaWVhUFNMOS9X?=
 =?utf-8?B?Q3g2ZkprMEQ0bGR5OTZCUmpWb3phOEVUSEV6VmsxYTBleDJZbElLcXhkRjBi?=
 =?utf-8?B?SVdJaGVTTjNISnBIYXY4eDJ6STUvWXJqY3NSbmRSSFZ4YVBtQXZFTkFjd0tt?=
 =?utf-8?B?VWtvVEVjZHlSNUtoMGNoTGlWRE00UEZsVkpjdCtNWGFFMno0N3JFUDJmUjJZ?=
 =?utf-8?B?WEl4Z2VKUVJONFVqbUhqOXdtYVdwYmd0TC81bkFuaHBMOStWN1JTWnJERFZQ?=
 =?utf-8?B?eFkzQVFERDVGTzEwbVZYVmdUNDBDd0JNWGxmVndJWlZESkkyLzlhY2VrUTBu?=
 =?utf-8?B?bmVLaWFURkdkTmMwSlkxRHlUSDB5YXZqVlJYMVVOeG03MzZBNGpzOXhsMlBo?=
 =?utf-8?B?RzRES3czVlZpSTRtL01HczFPWmdPbFJpQU8vaEQ1VzMyWlZYUDhxSitBb3VF?=
 =?utf-8?B?SUtIdHBFYkJONGU5a203a1pVUWRjbkdDT1FpcnRkelhQSmZ3clptdTA1aTNu?=
 =?utf-8?B?SW1EV2x3eGJmdDY5WVc5TmU0OFU1bHpabjRiaUc4Rm5vRzJZQzB5ZjcyWUJn?=
 =?utf-8?B?ZkxGTTVVNEdFbFNKK0JlTVN3Ylc3ckVndVN0SHA2WU1Bb0l0NGFMQ2duZTdw?=
 =?utf-8?B?VHpIMUhpS1dJakNTSVJXZlN0SXVhN0x1Wk4wbzJnR2xqb0VoTTU5bWt3REU5?=
 =?utf-8?B?bW1kUkhxOE9yRXVTcktpYTlKYUN4Z0p0MlFibXc0dW8zR2xrMWZGMG9SQ1Ry?=
 =?utf-8?B?ZXo0TnZaWlJ0SEhqTjRCNG5LQXhuYWR5UUlCZFFjMnBjdG9GaVoreHdSK25H?=
 =?utf-8?B?bVpnVndaY0ZGekQ4WnBnMWQrMzJEYmE1MWtDVzFxellma0lROFloejZ3ZzUx?=
 =?utf-8?B?WjF2Sitya3dyWFFoSVR0cVUyYXNtNWsrU0UwSzM5M3RoMW1BM1YvTkgwbkl4?=
 =?utf-8?B?dGtHcDFlU0hxTG8vRjZIa01HQjVsQnkvQ0lKaGk1ZTFTaWozR2dGKzFyaDUw?=
 =?utf-8?B?eG8xMStaTytvTlpCcjNENENjTW1wOGRCbFRmd1h4NDQ3YWhmR2NGczZ6cHpp?=
 =?utf-8?B?NjhyZ25NdjUxa1ZDS2lDSWIwSWJqSzc1OWNrOEhGL3RiS3lNa0syaWRraHM4?=
 =?utf-8?B?L2JPdXV2S1UxWXhOblpDRTJqK2pnSTJkSExFTXNUUExtcERlU1VPQkVZZ1R4?=
 =?utf-8?B?YnhiblRCb1JFMXlpZUN1ODhIajFzVXBzOWl6WTgxN1AvdjRQMnFEaG5SeEVU?=
 =?utf-8?B?Z1hEVDB5eEljSmhkd3hkUEVVRzhYTlN5aS81Rk9TS0lBRG44K3g1d05QZUZa?=
 =?utf-8?B?ZHJ4VVVaU2JEQS8rNXU2MmU5ZVU3NEtaRklqV3VDaDJGZkZ1RS9UYk45a3Nn?=
 =?utf-8?B?OXZFQVNtZ1FyVFh0R1p0anBvd2JJcTlOTkpXUTJENTZNM0p3aTErcWZTWUdp?=
 =?utf-8?B?SHFzVG9EdkIxTDlkbklZT3BCdUhLZnpBWkdNQldQT0poWU9EdTM0dURXRjdk?=
 =?utf-8?B?OUxROEJzdzI0VW9qWGFicGJTY3hhWEZUZ1JTSzlPNGMrU3NPc2VRRmR5ZUh5?=
 =?utf-8?B?SFdkeEF3VXZZam43S01uWmNlMTFNVWJGcTVuMVZuUHRaME9rUlNKaTV6L2FY?=
 =?utf-8?B?RHAwUTc0Zm9xRWE5c0F6U2lTODY3NWliL0gzaWs5QkRCaVhxUHkyR2JiUHBk?=
 =?utf-8?B?dG4yaEg5UUdPa0daMWxLN0JNSWFBYlFvYkRMeUY1UWtGRU03Mm1pMGloZ2Rk?=
 =?utf-8?B?cWpQQldpdGRYbWRwaVRuRzVGWlJKSXltOFZHdENkUDBYNksvajBJdlFpYkEx?=
 =?utf-8?Q?w7SRbmNuZDZqZKe8=3D?=
X-Exchange-RoutingPolicyChecked: YExWHsV3otYTk9ZkqRBk0deY8vSQrND9G54PdvZEcgysh1HEel3TreEHnzJtB5YzlgxvU4K1Fixekez4EHtVmh1VdbwDF5oJ+AAtcbOaBNzhtFIgx1bcqiLYNkK6YvExUJyVF/w8p0XJ9lAucSZ7f1zVcforTm3hZ+GpPXUEPXfsX8X+vP2fednrK2rNWTt3Pn/CJviyv+n6APuDwHPnTURmFtDgWJzziTBhnb3w/N2XeUlSooxCyRr4xbdTHneQ+UW3OdfjXh+mC8FyWukH4kUaMUCmHS12IsHQ6iV80TzRrmgSE6NYyvPCq8wAr8vxTWnoUQDDt1T/Yse0l/w8ZQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 91280a94-2d9c-482e-a723-08df65756eb0
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:31:55.5323 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K15u5Rz77AuZyTvobBpVQMns0yV8w94CLcpG7E9eRaNrojkj5YXi6eRUeIPGCNtemRM3Dc71/EUzs6Eopmaie5ZfeEr/Stvk5uQ+H7rZSr4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6925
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/29/2026 11:53 AM, Nautiyal, Ankit K wrote:
>
> On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
>> Shifting the data end of line left for the MSA placement WA raises the
>> Data M/N, which may exceed 1.0 for a link configuration that has
>> otherwise enough bandwidth for the mode. Skip such link configurations
>> while selecting the link configuration, for both the uncompressed and
>> compressed cases.
>>
>> The WA also fails if a shift left is needed with an H. Active too small
>> for the Audio Hblank Early programming. That doesn't depend on the link
>> configuration, so no link configuration passes then.
>>
>> Add a helper determining whether the WA applies, returning false for 
>> now,
>> the WA being enabled by a follow-up change.
>>
>> No functional changes.
>>
>> Bspec: 68922
>> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
>> ---
>>   drivers/gpu/drm/i915/display/intel_dp.c | 44 ++++++++++++++++++++++++-
>>   1 file changed, 43 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c 
>> b/drivers/gpu/drm/i915/display/intel_dp.c
>> index 6e6298bd1193..6cbb7af98521 100644
>> --- a/drivers/gpu/drm/i915/display/intel_dp.c
>> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
>> @@ -1859,6 +1859,36 @@ int intel_dp_msa_wa_compute_m_n(const struct 
>> intel_crtc_state *crtc_state,
>>                            crtc_state->fec_enable, m_n);
>>   }
>>   +/*
>> + * The MSA placement WA applies only to 8b/10b SST streams. Callers 
>> must check
>> + * separately that the stream has audio.
>> + */
>> +static bool intel_dp_msa_wa_needed(struct intel_dp *intel_dp, bool 
>> is_mst,
>> +                   int link_rate)
>> +{
>> +    /* Wa_14027342164: Enabled by a follow-up change. */
>> +    return false;
>> +}
>> +
>> +static bool intel_dp_msa_wa_link_config_valid(struct intel_dp 
>> *intel_dp,
>> +                          const struct intel_crtc_state *crtc_state,
>> +                          const struct drm_connector_state *conn_state,
>> +                          int link_rate, int lane_count,
>> +                          int link_bpp_x16, bool dsc)
>> +{
>> +    struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
>> +    struct intel_link_m_n m_n = {};
>> +
>> +    if (!intel_dp_msa_wa_needed(intel_dp,
>> +                    intel_crtc_has_type(crtc_state, 
>> INTEL_OUTPUT_DP_MST),
>> +                    link_rate) ||
>> +        !intel_dp_has_audio(encoder, conn_state))
>> +        return true;
>> +
>> +    return intel_dp_msa_wa_compute_m_n(crtc_state, link_rate, 
>> lane_count,
>> +                       link_bpp_x16, dsc, &m_n) == 0;
>
> Instead of the dummy m_n in the link config maybe split 
> __intel_dp_msa_wa_compute_m_n():
>
> - a core function that returns the Data M (or an error) and optionally 
> the shift direction
>
> - a _valid() helper for link config selection and 
> intel_dp_msa_wa_compute_m_n() filling m_n only for compute_config.


  I meant:

- a core function that returns the Data M (or an error) and optionally 
the shift direction

- a _valid() helper for link config selection, and

- an intel_dp_msa_wa_compute_m_n() filling m_n only for compute_config.


Also, for next patch (patch#11) the _valid() helper will be useful for 
mode valid too.


Regards,

Ankit

>
>
> Regards,
>
> Ankit
>
>
>> +}
>> +
>>   static int intel_dp_mso_pixel_clock(struct intel_dp *intel_dp, int 
>> pixel_clock)
>>   {
>>       if (!intel_dp->mso_link_count)
>> @@ -2365,7 +2395,12 @@ intel_dp_compute_link_config_wide(struct 
>> intel_dp *intel_dp,
>>                                    link_config.rate,
>>                                    link_config.lane_count);
>>   -            if (mode_rate <= link_avail) {
>> +            if (mode_rate <= link_avail &&
>> +                intel_dp_msa_wa_link_config_valid(intel_dp, 
>> pipe_config,
>> +                                  conn_state,
>> +                                  link_config.rate,
>> +                                  link_config.lane_count,
>> +                                  link_bpp_x16, false)) {
>>                   pipe_config->lane_count = link_config.lane_count;
>>                   pipe_config->pipe_bpp = bpp;
>>                   pipe_config->port_clock = link_config.rate;
>> @@ -2625,6 +2660,13 @@ static int dsc_compute_link_config(struct 
>> intel_atomic_state *state,
>>                                    dsc_bpp_x16,
>>                                    bw_overhead_flags))
>>                   continue;
>> +
>> +            if (!intel_dp_msa_wa_link_config_valid(intel_dp, 
>> pipe_config,
>> +                                   conn_state,
>> +                                   link_config.rate,
>> +                                   link_config.lane_count,
>> +                                   dsc_bpp_x16, true))
>> +                continue;
>>           }
>>             err = 0;
