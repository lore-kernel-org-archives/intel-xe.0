Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A42606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 11:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mcXuaiGb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE68010E515;
	Mon,  7 Dec 2026 11:15:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0600310E515
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 11:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796642138; x=1828178138;
 h=message-id:date:subject:to:references:from:in-reply-to:
 mime-version; bh=0ULoPjG9Ibnf1zaljgVWDkDiDt6LnhpFxgfkPfJvPYs=;
 b=mcXuaiGbBCGHgjqhB2lLz1fyI1hgJpuxrw5mKbPAzbUfgYq9TJ4LLIhS
 EVolbNn9rs8IRLMKnS8H5ipJS+99lmq4Mbi/kZaAG0cwKq8GV3ws+ocGv
 H/57pf7Gy/7aMcmiSNy8uClMMmJsMb//VnE3KgARiVUUNTuyEqqVxk8HN
 t1M9WlvwvotfKudktLpSpHyh6xt9iGv/m22d9gQk/QULkmCLtJaXH/3r/
 84Ft4fJz+5wvq0poUxGR9fczUXil3FblgIZK01/lTVoXK3IjTTh8AoSEO
 ctCEyh+g8eXbdDdKi2ceaK5pyfBluDT0ja+fEil9St45MGjl818WnC8t8 A==;
X-CSE-ConnectionGUID: TAsA75XnR6+gQ+whWABsig==
X-CSE-MsgGUID: BYeavZiFSLSMpG3BXICuXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5568566"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; d="scan'208,217";a="5568566"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 03:15:38 -0800
X-CSE-ConnectionGUID: hD8hXlL4T0GfyvEx23Xpzg==
X-CSE-MsgGUID: Aiv9gBZAS2WBOZ8c6+U1Wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; d="scan'208,217";a="16310439"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 03:15:38 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:15:37 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 03:15:37 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.70) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:15:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lqq3JDqDiuoYc7cePgpjhBRkqdDpQCiNpzdPX9sNMFQdu18n29ocvmITcarguTdyabtFBFwLYFZYY3A4c63gdW4xskFEL4gT6U8oqCcvIGvzF71DjlyCEcMgAMIrD16/70cS8NDsqlS86IlbAQRqyN5FDy1kZR95dkF1RubEfI+n6HDE8+y564acGUpmXc8iACB29BifOJadAZ47IEBdfmPgnpu22xfkeKexKqUtLHCnwIZxxJewyMTwlAooX5fXQMk10YEu3cdQI9Tg6KmJr0U2n9JNaSeFtBMZMs3/UfLKTonz9kgvWGPYsLGC7NYZfDyZLfO+NyaVOe0nOaUFOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0ULoPjG9Ibnf1zaljgVWDkDiDt6LnhpFxgfkPfJvPYs=;
 b=mEMGNbMcrttSIphnQUdqzCo6hy+T4HcHGJHZS4xYN01oZwvNgJplqrMcYCXfksk9NbDcH911Re7OkzignInJGHcwwHGd0fvK7Z6cb2Jis40tv+JpDkZ9PI07DxefXU41bgwPHIW9C8J4mZHIVspVRIMX45ihSFQUWSl6J6aLMSCXIfCh2SQCL6w+AcMjsi1xtKbXTb9aOHjoI7xJoh0J4+lc4qFn/VFFFa8+v6nOBvXDx+R4d/b7fD5g1avSnuewh4HYT61CyFujpp4z7fMJaWz1/wwJ6T1Edbh5G9M10o0gH8fEA0Rfw3BwYaQwNLNcu1mmQNmq5NdaKAtz7vZD2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6463.namprd11.prod.outlook.com (2603:10b6:930:31::7)
 by MN2PR11MB4616.namprd11.prod.outlook.com (2603:10b6:208:26f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:15:31 +0000
Received: from CY5PR11MB6463.namprd11.prod.outlook.com
 ([fe80::a436:8f7d:41f2:329]) by CY5PR11MB6463.namprd11.prod.outlook.com
 ([fe80::a436:8f7d:41f2:329%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:15:30 +0000
Content-Type: multipart/alternative;
 boundary="------------mL1DmdICVBKUOQWA0bjvEZqg"
Message-ID: <14665620-c410-43c4-bcab-a44a8a49e418@intel.com>
Date: Mon, 7 Dec 2026 16:45:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/4] drm/xe/kunit: Extend GuC doorbells manager
 split-pool coverage
To: <intel-xe@lists.freedesktop.org>
References: <20261026104224.1018993-1-piotr.piorkowski@intel.com>
 <20261026104224.1018993-3-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "K V P, Satyanarayana" <satyanarayana.k.v.p@intel.com>
In-Reply-To: <20261026104224.1018993-3-piotr.piorkowski@intel.com>
X-ClientProxiedBy: MA5P287CA0324.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:222::19) To CY5PR11MB6463.namprd11.prod.outlook.com
 (2603:10b6:930:31::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6463:EE_|MN2PR11MB4616:EE_
X-MS-Office365-Filtering-Correlation-Id: 7699bdef-9828-4b8f-14c4-08df5453677f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|261021121427099003|261021123027099003|8096899003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: MYzv3AOc+BCVDirlCK01wfAUDMzefN4edgs1CEV/L7d0pGXXIgNRHwt4ffLHzCzg9qqEmD9sdpzpTVF3XPTKSMDf+xdz95/LTnyJ1Fuko+ptq5n3dk/8d10Uqv9hctbHC3MyAlF7mjbMyVThpDNsr25Hv+fnqyN3cQim1M5IJ64kCaO56NI/lTjrn0Vg0vA2jA41ssebl/yOn81lQsEODpiGT5cVfe3T1V3RRcNjYIK4bhhjJnQ5c2SHoCejYpNVpvXIooE6WM+8d4up9ceKRWLY4OUKtaS+T//FwztG5VnzbjrrKJ+qOTdUrmfsfx+g2hwb/fsZKr+ppSnU29S0lVjpUeqX4Nucod3xdsdXoJw76MW6AQdROBU352W1AmdSLM78GZJW0O4YAmCzq1nZm4RqQlkMY39zdN1oWgUe5m4+u1WvhC1M7fvDy3XFhvw82vWmJNPazupJgL3SSHthjLnPu9RvIGqSpHu5diguFARpyqv6veGDjsKRzEE08WwNxS2aW+ERMrcA5MujhCtH6TOXm9mvS/8mjFCAe5FijRgliBxsd1NwCdKYZX3/7L5BxbH208kejZbXRj/BqJOjviO7WMLRGZTnWCSM/n58ulOH2d8ay8ypZtTiqsyH7WtIoA2JrlLWbYKZ70NwqwDMtPPj/yG1ruo1wZJD3ScK7cA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6463.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(261021123027099003)(8096899003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OUw1ajZMZUk2akdJNkttZCt0Sis0UHlDSTk5NXlLWXJWeU1DVGVYQkNGbzBX?=
 =?utf-8?B?RllUdUIvNTd5ZklZWTJWZFVmdVpUZ1h2VkN4T3pnOW1SMWpXd0krd0FCMXpF?=
 =?utf-8?B?L0RwcXpLaDcxREYvSmlpYjRuTWNFRm4vWHc2NCs5ckFFaHRJOGV2WEswV1pJ?=
 =?utf-8?B?WUpaeUpuVUE1aHpTc0dTZnlBeUZLckdjK1VEUk5ydmxQV3FZa0lKRXFObGlU?=
 =?utf-8?B?dkJrSWg1K0pzNlR4cDBBN3k1TGVYSHMrYzlIUWc2MVhCRS94K2orUE8vcnBr?=
 =?utf-8?B?MGpQVHh1ZEFkenF5emdQWXR2bE1uYjVucjRrU1BCNnNPWERMTHloTnV3K0Ry?=
 =?utf-8?B?a0IxVEgxdWxJZlFqd1VoN0xWWldFdStlY245aGgxZ1RiNGZuSEIzcFpCQzl5?=
 =?utf-8?B?ZnJQTXJFTk01Zm5zbC9IOE9Odm90RjhLSmk1K2dQWElxYzVPV2tyaDgwbUk4?=
 =?utf-8?B?RnZqam81OHQ5MVJjVXZTQjhsWHUxVUZoWDVGeG1xazVzQ2QyUE5pRXdadEl4?=
 =?utf-8?B?MTBWT3pDeFZzbnhyc0NCL04rQk13eXFLSkNFbis4SUpUcHNHRGdubUdJMzRP?=
 =?utf-8?B?VXozNGpGQ1NZanlEVmM1MGlncDBBeHNzb3RZRTVwMHJieW1SbVpoU2Q3cGlu?=
 =?utf-8?B?aHo4dENScEsrN1NBekUyRUpqbmN6OGlRVndGaC92VmdpYW1OUkdySDd3czk3?=
 =?utf-8?B?V25rQU9odmRyd3NEM2Q0RlJOQmpvcWlLaFFFaFZ6U285ODUrTmIxSzZsa1Yr?=
 =?utf-8?B?TXNWMFNlU3NyYVhWcU4xZFVHbzVkSWJ4elBTQzc1Y25LZnVuWTB3SDUyRlEx?=
 =?utf-8?B?YlFGNFN2TGZWbElQTE1mRXZiaHBwL2FabGEzWXoyNmVTdDBiaytKM2lLTzBl?=
 =?utf-8?B?VU1HN2NaR1hRRTd5N1JzSWlSdmxzdXBmQ3dCMTBEejczcCt3eFZpZzNXOWQ1?=
 =?utf-8?B?OXlCQkZtRk1YdzdXWXA4UVI1K0RsbHJoWlpzQTE3LzF6ME83MHZpSzRxRThR?=
 =?utf-8?B?S3ZzL0hMaUdBWVJCYmxlMUE0WXZ3VTdUdVNxbkpGY2tXVXRpNkhvL1VGYnRU?=
 =?utf-8?B?T0dKZG4ydm9oL2M3VFB4ZFpmMElEVk5GbDV3dEwyTWhBK3RIUmpscjVVNDla?=
 =?utf-8?B?b1YzekpDZ0oxa0ZKalV1MFBSVWpDN3N4ZEJoWGUzOEl6T04yYlBRazQwRDIx?=
 =?utf-8?B?bWRxendkTGNkcFFHa01UWHZKaHk5c2ZsbG1wYis0MytRaEd6TWJadnZHNjRU?=
 =?utf-8?B?V1RkRXRvdFJweVZCRTRUY0FMZlNSSWYwZzVrRXB3RjFySFR5cnRUdFhUNm1R?=
 =?utf-8?B?OER2bHBCQnhNY1dWMDhRK1VRY0hFNmpJcVlnWDVsVitjdlVqRHFyc2s1aFVp?=
 =?utf-8?B?SjZQck93SXNQWDU4azdiWlpsVGtYNlRHVUM5TXNDNnQ1cGJNd0FYUTZxSkMy?=
 =?utf-8?B?cDc4QVpwSzlOZXBRVWQ2REErNlYwQzhNa3hVc0JiSlRhc3ZjMk9UTGJqV05L?=
 =?utf-8?B?Wkl4R1BueENQWS9iNXJITjcxcFd3aUZoUFdUMWo2amhaM1NNaGFkZEtINy9I?=
 =?utf-8?B?TktEV0J3VXNKWWZzMmZiWlVFMjRXM1N0UExyNW5ISDFGaEV2VFAyMXdkTGdw?=
 =?utf-8?B?Mnp5OHQ3N1NEVkhDc3l2elY1V0NKS09pK0Q5aWoxVTQreE4rMXBnOERmdmlh?=
 =?utf-8?B?cVdOOWlmUFlyY1lFUGh2MXFXdDRPUnh4amNMcUhQTWJvSE5FYWJKMzBaT0Jw?=
 =?utf-8?B?R0lJMjJ3UncrY2kyMURaZ2VJL3FoRit5aFdVZTdsYjhsYWpHWUQvZHN5enAw?=
 =?utf-8?B?Rmo5a1k2cjNoeWh3L3lyM2YyY2pVWDNyaXBTVlB1czJXaTZuY2FVL2RqWTZX?=
 =?utf-8?B?L2cvd2x1dWJ5b3E2bG1qN0lQa2RuT0xmWFZpU2cwMGdEYk5SQ3laM0VsSUhI?=
 =?utf-8?B?RmhSMHBFYnZiRjBVVSt1QW1MMkcxYWFCMmF2Ui91blBhdVJSN3VOL3FvZVg0?=
 =?utf-8?B?QWdoc1lJQTdDK3JGMzF1S2ZIQU1ITEJ2TnlyNE5mTDVXeWxXNndqYTNCV09M?=
 =?utf-8?B?SjVENUxneW0vcGJSYkdHakNVc2JSMFhvTDFVUi9BR3pvbEJDL0gvQmZudjMx?=
 =?utf-8?B?ZWU1WStVU2huZzVrV1pLd1ZBamp1RXZ2M0VpWVBScE1xeFF3WlY0RUxUUjhW?=
 =?utf-8?B?blhtR2ZBYi9jWHFEQ01BUURPREJHVzVySFB1QU5hZ3AvUXpLZDRFalR5cnN5?=
 =?utf-8?B?K084R09KR05pbU5iUXBkYk11ZkpkZkh2c3JBM0NDRGlPWHJKRjlSYTkwM1pX?=
 =?utf-8?B?clhuVE42VmdraDdmeHYvcDZvL0M0REtpQXlMQzloUW5jMzlxV29MejdrblNZ?=
 =?utf-8?Q?AWXiZ+MmsiHICH+o=3D?=
X-Exchange-RoutingPolicyChecked: INr5X/enV3UgFS54a/wIvUUBu9tZPo3DeLVscZzviWY856cliY3P/UaVdfbBZHugD1/R8cjI6y6R1D1jkjURzwAO36XKbpFlqQdTbR1vGyVF9SC6Occ4PotnPsyN56t7dq50r5J4wCO4KAydfKj5BDG1XSVbHwLSd9ncldGIYsUIJMjjI4hfs+Cr2QhLBYGVwjt7VB5sdsSM0gUBVkgGLpVrigtIeJGUbQTFiYpQiAtSV8ERclLEALNRv5JdNIyG+J2ntUOK2NKbovR8Jsy+iDS6q2UO7tstHcYwSPil+1ptporvrc1Fji/VyK0sh5Zzs98SxXiZbjJHcdb2z7yeZQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7699bdef-9828-4b8f-14c4-08df5453677f
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6463.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:15:30.9005 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hBzIc+mb4NJUzbx5bI9L+Yj3t8mChDMKQD2xk0uWxyre+EeI2MUyBIbcrTOsz+MJt+/FEMh3tTnp6F9Y6js6Ifz6Ikw+9kyuScr4sURZhL0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4616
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------mL1DmdICVBKUOQWA0bjvEZqg
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 26-Oct-26 4:12 PM, Piórkowski, Piotr wrote:
> From: Piotr Piórkowski<piotr.piorkowski@intel.com>
>
> Expand the GuC doorbells manager KUnit coverage to exercise the new
> usable/shareable pool model.
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Piotr Piórkowski<piotr.piorkowski@intel.com>
> ---
>   drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c | 773 ++++++++++++++++--
>   1 file changed, 720 insertions(+), 53 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
> index 014f2dd6f3cc3..df882c5b4e698 100644
> --- a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
> +++ b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
> @@ -7,31 +7,116 @@
>   
>   #include "xe_device.h"
>   #include "xe_kunit_helpers.h"
> +#include "xe_pci_test.h"
> +
> +#define DBM_TEST_POOL_SIZE		8
> +#define DBM_TEST_PARTIAL_POOL_SIZE	((GUC_NUM_DOORBELLS / 4) * 3)

When DBM_TEST_POOL_SIZE = 8, then why DBM_TEST_PARTIAL_POOL_SIZE is 
based on DBs?

We may need to rename these macros if these are used for different purposes.

>   
>   static int guc_dbm_test_init(struct kunit *test)
>   {
> +	struct xe_pci_fake_data *fake;
>   	struct xe_guc_db_mgr *dbm;
>   
> +	/* Use PF fixture, so the shareable pool can be tested. */
> +	fake = kunit_kzalloc(test, sizeof(*fake), GFP_KERNEL);
> +	if (!fake)
> +		return -ENOMEM;
> +
> +	*fake = (struct xe_pci_fake_data) {
> +		.sriov_mode = XE_SRIOV_MODE_PF,
> +		.platform = XE_TIGERLAKE, /* some random platform */
> +		.subplatform = XE_SUBPLATFORM_NONE,
> +	};
> +	test->priv = fake;
> +
>   	xe_kunit_helper_xe_device_test_init(test);
> -	dbm = &xe_device_get_gt(test->priv, 0)->uc.guc.dbm;
> +	dbm = &xe_root_mmio_gt(test->priv)->uc.guc.dbm;
>   
>   	mutex_init(dbm_mutex(dbm));
>   	test->priv = dbm;
>   	return 0;
>   }
>   
> +static void require_iov_config_or_skip(struct kunit *test)
> +{
> +	if (!IS_ENABLED(CONFIG_PCI_IOV))
> +		kunit_skip(test, "requires CONFIG_PCI_IOV");
> +}
> +
> +static unsigned int test_dbm_used_total(struct xe_guc_db_mgr *dbm)
> +{
> +	lockdep_assert_held(dbm_mutex(dbm));
> +
> +	return bitmap_weight(dbm->bitmap, dbm_total(dbm));
> +}
> +
> +/* There is no allocator for usable doorbells yet, simulate PF use of them. */
> +static int test_dbm_reserve_usable_locked(struct xe_guc_db_mgr *dbm, unsigned int count)
> +{
> +	int id;
> +
> +	lockdep_assert_held(dbm_mutex(dbm));
> +
> +	if (!dbm->usable)
> +		return -ENODATA;
> +
> +	id = bitmap_find_next_zero_area(dbm->bitmap, dbm->usable, 0, count, 0);
> +	if (id >= dbm->usable)
> +		return -ENOSPC;
> +
> +	bitmap_set(dbm->bitmap, id, count);
> +
> +	return id;
> +}
> +
> +static int test_dbm_reserve_usable(struct xe_guc_db_mgr *dbm, unsigned int count)
> +{
> +	guard(mutex)(dbm_mutex(dbm));
> +
> +	return test_dbm_reserve_usable_locked(dbm, count);
> +}
> +
> +static int test_dbm_release_usable_locked(struct xe_guc_db_mgr *dbm, unsigned int id,
> +					  unsigned int count)
> +{
> +	return dbm_release_chunk_in_range_locked(dbm, id, count, 0, dbm->usable);
> +}
> +
> +static int test_dbm_release_usable(struct xe_guc_db_mgr *dbm, unsigned int id,
> +				   unsigned int count)
> +{
> +	guard(mutex)(dbm_mutex(dbm));
> +
> +	return test_dbm_release_usable_locked(dbm, id, count);
> +}
> +
> +static int test_dbm_release_shareable_locked(struct xe_guc_db_mgr *dbm, unsigned int id,
> +					     unsigned int count)
> +{
> +	return dbm_release_chunk_in_range_locked(dbm, id, count,
> +						 dbm_shareable_start(dbm), dbm_total(dbm));
> +}
> +
> +static void test_bad_init(struct kunit *test)
Instead of test_bad_init, can we have some meaningful name like 
test_dbs_overflow or something else?
> +{
> +	struct xe_guc_db_mgr *dbm = test->priv;
> +
> +	KUNIT_EXPECT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS + 1, 0), -ERANGE);
> +	KUNIT_EXPECT_EQ(test, dbm_init(dbm, 0, GUC_NUM_DOORBELLS + 1), -ERANGE);
> +	KUNIT_EXPECT_NULL(test, dbm->bitmap);
> +}
> +
>   static void test_empty(struct kunit *test)
>   {
>   	struct xe_guc_db_mgr *dbm = test->priv;
>   
> -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, 0), 0);
> +	KUNIT_ASSERT_EQ(test, dbm_init(dbm, 0, 0), 0);
>   	KUNIT_ASSERT_EQ(test, dbm_total(dbm), 0);
>   
> -	mutex_lock(dbm_mutex(dbm));
> -	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
> -	mutex_unlock(dbm_mutex(dbm));
> +	scoped_guard(mutex, dbm_mutex(dbm))
> +		KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENODATA);
>   
> -	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> +	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_reserve_shareable(dbm, 1, 0), -ENODATA);
>   }
>   
>   static void test_default(struct kunit *test)
> @@ -39,7 +124,9 @@ static void test_default(struct kunit *test)
>   	struct xe_guc_db_mgr *dbm = test->priv;
>   
>   	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
> -	KUNIT_ASSERT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
> +	KUNIT_EXPECT_EQ(test, dbm->usable, GUC_NUM_DOORBELLS);
> +	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_max_shareable(dbm), 0);
> +	KUNIT_EXPECT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
>   }
>   
>   static const unsigned int guc_dbm_params[] = {
> @@ -63,21 +150,23 @@ static void test_size(struct kunit *test)
>   	unsigned int n;
>   	int id;
>   
> -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, *p), 0);
> +	KUNIT_ASSERT_EQ(test, dbm_init(dbm, *p, 0), 0);
>   	KUNIT_ASSERT_EQ(test, dbm_total(dbm), *p);
>   
> -	mutex_lock(dbm_mutex(dbm));
> +	guard(mutex)(dbm_mutex(dbm));
> +
>   	for (n = 0; n < *p; n++) {
> -		KUNIT_EXPECT_GE(test, id = xe_guc_db_mgr_reserve_id_locked(dbm), 0);
> +		id = test_dbm_reserve_usable_locked(dbm, 1);
> +		KUNIT_EXPECT_GE(test, id, 0);
> +		if (id < 0)
> +			break;
>   		KUNIT_EXPECT_LT(test, id, dbm_total(dbm));
>   	}
> -	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
> -	mutex_unlock(dbm_mutex(dbm));
> +	if (n == *p)
> +		KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
>   
> -	mutex_lock(dbm_mutex(dbm));
> -	for (n = 0; n < *p; n++)
> -		xe_guc_db_mgr_release_id_locked(dbm, n);
> -	mutex_unlock(dbm_mutex(dbm));
> +	if (n)
> +		KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, 0, n), 0);
>   }
>   
>   static void test_reuse(struct kunit *test)
> @@ -85,27 +174,40 @@ static void test_reuse(struct kunit *test)
>   	const unsigned int *p = test->param_value;
>   	struct xe_guc_db_mgr *dbm = test->priv;
>   	unsigned int n;
> +	int id;
>   
> -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, *p), 0);
> +	KUNIT_ASSERT_EQ(test, dbm_init(dbm, *p, 0), 0);
>   
> -	mutex_lock(dbm_mutex(dbm));
> -	for (n = 0; n < *p; n++)
> -		KUNIT_EXPECT_GE(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
> -	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
> -	mutex_unlock(dbm_mutex(dbm));
> +	guard(mutex)(dbm_mutex(dbm));
>   
> -	mutex_lock(dbm_mutex(dbm));
>   	for (n = 0; n < *p; n++) {
> -		xe_guc_db_mgr_release_id_locked(dbm, n);
> -		KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_reserve_id_locked(dbm), n);
> +		id = test_dbm_reserve_usable_locked(dbm, 1);
> +		KUNIT_EXPECT_EQ(test, id, n);
> +		if (id < 0)
> +			break;
> +	}
> +	if (n < *p) {
> +		if (n)
> +			dbm_release_chunk_locked(dbm, 0, n);
> +		return;
>   	}
> -	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
> -	mutex_unlock(dbm_mutex(dbm));
> +	KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
>   
> -	mutex_lock(dbm_mutex(dbm));
> -	for (n = 0; n < *p; n++)
> -		xe_guc_db_mgr_release_id_locked(dbm, n);
> -	mutex_unlock(dbm_mutex(dbm));
> +	for (n = 0; n < *p; n++) {
> +		KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, n, 1), 0);
> +		id = test_dbm_reserve_usable_locked(dbm, 1);
> +		KUNIT_EXPECT_EQ(test, id, n);
> +		if (id < 0) {
> +			if (n)
> +				dbm_release_chunk_locked(dbm, 0, n);
> +			if (n + 1 < *p)
> +				dbm_release_chunk_locked(dbm, n + 1, *p - n - 1);
> +			return;
> +		}
> +	}
> +	KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
> +
> +	KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, 0, *p), 0);
>   }
>   
>   static void test_range_overlap(struct kunit *test)
> @@ -115,34 +217,34 @@ static void test_range_overlap(struct kunit *test)
>   	int id1, id2, id3;
>   	unsigned int n;
>   
> -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
> +	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, 0), 0);
>   	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
>   
> -	KUNIT_ASSERT_GE(test, id1 = xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
> +	KUNIT_ASSERT_GE(test, id1 = test_dbm_reserve_usable(dbm, *p), 0);
>   	for (n = 0; n < dbm_total(dbm) - *p; n++) {
> -		KUNIT_ASSERT_GE(test, id2 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> +		KUNIT_ASSERT_GE(test, id2 = test_dbm_reserve_usable(dbm, 1), 0);
>   		KUNIT_ASSERT_NE(test, id2, id1);
>   		KUNIT_ASSERT_NE_MSG(test, id2 < id1, id2 > id1 + *p - 1,
>   				    "id1=%d id2=%d", id1, id2);
>   	}
> -	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> -	xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
> +	KUNIT_ASSERT_LT(test, test_dbm_reserve_usable(dbm, 1), 0);
> +	KUNIT_ASSERT_EQ(test, test_dbm_release_usable(dbm, 0, dbm_total(dbm)), 0);
>   
>   	if (*p >= 1) {
> -		KUNIT_ASSERT_GE(test, id1 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> -		KUNIT_ASSERT_GE(test, id2 = xe_guc_db_mgr_reserve_range(dbm, *p - 1, 0), 0);
> +		KUNIT_ASSERT_GE(test, id1 = test_dbm_reserve_usable(dbm, 1), 0);
> +		KUNIT_ASSERT_GE(test, id2 = test_dbm_reserve_usable(dbm, *p - 1), 0);
>   		KUNIT_ASSERT_NE(test, id2, id1);
>   		KUNIT_ASSERT_NE_MSG(test, id1 < id2, id1 > id2 + *p - 2,
>   				    "id1=%d id2=%d", id1, id2);
>   		for (n = 0; n < dbm_total(dbm) - *p; n++) {
> -			KUNIT_ASSERT_GE(test, id3 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> +			KUNIT_ASSERT_GE(test, id3 = test_dbm_reserve_usable(dbm, 1), 0);
>   			KUNIT_ASSERT_NE(test, id3, id1);
>   			KUNIT_ASSERT_NE(test, id3, id2);
>   			KUNIT_ASSERT_NE_MSG(test, id3 < id2, id3 > id2 + *p - 2,
>   					    "id3=%d id2=%d", id3, id2);
>   		}
> -		KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> -		xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
> +		KUNIT_ASSERT_LT(test, test_dbm_reserve_usable(dbm, 1), 0);
> +		KUNIT_ASSERT_EQ(test, test_dbm_release_usable(dbm, 0, dbm_total(dbm)), 0);
>   	}
>   }
>   
> @@ -152,36 +254,586 @@ static void test_range_compact(struct kunit *test)
>   	struct xe_guc_db_mgr *dbm = test->priv;
>   	unsigned int n;
>   
> -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
> +	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, 0), 0);
>   	KUNIT_ASSERT_NE(test, *p, 0);
>   	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
>   	if (dbm_total(dbm) % *p)
>   		kunit_skip(test, "must be divisible");
>   
> -	KUNIT_ASSERT_GE(test, xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
> +	KUNIT_ASSERT_GE(test, test_dbm_reserve_usable(dbm, *p), 0);
>   	for (n = 1; n < dbm_total(dbm) / *p; n++)
> -		KUNIT_ASSERT_GE(test, xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
> -	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
> -	xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
> +		KUNIT_ASSERT_GE(test, test_dbm_reserve_usable(dbm, *p), 0);
> +	KUNIT_ASSERT_LT(test, test_dbm_reserve_usable(dbm, 1), 0);
> +	KUNIT_ASSERT_EQ(test, test_dbm_release_usable(dbm, 0, dbm_total(dbm)), 0);
>   }
>   
>   static void test_range_spare(struct kunit *test)
>   {
>   	const unsigned int *p = test->param_value;
>   	struct xe_guc_db_mgr *dbm = test->priv;
> +	unsigned int total;
>   	int id;
>   
> -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
> -	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
> +	require_iov_config_or_skip(test);
Can we add this as part of test_init instead of adding part of every test?
> -Satya.
--------------mL1DmdICVBKUOQWA0bjvEZqg
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 26-Oct-26 4:12 PM, Piórkowski, Piotr
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261026104224.1018993-3-piotr.piorkowski@intel.com">
      <pre wrap="" class="moz-quote-pre">From: Piotr Piórkowski <a class="moz-txt-link-rfc2396E" href="mailto:piotr.piorkowski@intel.com">&lt;piotr.piorkowski@intel.com&gt;</a>

Expand the GuC doorbells manager KUnit coverage to exercise the new
usable/shareable pool model.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Piotr Piórkowski <a class="moz-txt-link-rfc2396E" href="mailto:piotr.piorkowski@intel.com">&lt;piotr.piorkowski@intel.com&gt;</a>
---
 drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c | 773 ++++++++++++++++--
 1 file changed, 720 insertions(+), 53 deletions(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
index 014f2dd6f3cc3..df882c5b4e698 100644
--- a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
+++ b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
@@ -7,31 +7,116 @@
 
 #include &quot;xe_device.h&quot;
 #include &quot;xe_kunit_helpers.h&quot;
+#include &quot;xe_pci_test.h&quot;
+
+#define DBM_TEST_POOL_SIZE		8
+#define DBM_TEST_PARTIAL_POOL_SIZE	((GUC_NUM_DOORBELLS / 4) * 3)</pre>
    </blockquote>
    <p>When&nbsp;<span style="white-space: pre-wrap">DBM_TEST_POOL_SIZE = 8, then why </span><span style="white-space: pre-wrap">DBM_TEST_PARTIAL_POOL_SIZE</span>&nbsp;is
      based on DBs?</p>
    <p>We may need to rename these macros if these are used for
      different purposes.</p>
    <blockquote type="cite" cite="mid:20261026104224.1018993-3-piotr.piorkowski@intel.com">
      <pre wrap="" class="moz-quote-pre">
 
 static int guc_dbm_test_init(struct kunit *test)
 {
+	struct xe_pci_fake_data *fake;
 	struct xe_guc_db_mgr *dbm;
 
+	/* Use PF fixture, so the shareable pool can be tested. */
+	fake = kunit_kzalloc(test, sizeof(*fake), GFP_KERNEL);
+	if (!fake)
+		return -ENOMEM;
+
+	*fake = (struct xe_pci_fake_data) {
+		.sriov_mode = XE_SRIOV_MODE_PF,
+		.platform = XE_TIGERLAKE, /* some random platform */
+		.subplatform = XE_SUBPLATFORM_NONE,
+	};
+	test-&gt;priv = fake;
+
 	xe_kunit_helper_xe_device_test_init(test);
-	dbm = &amp;xe_device_get_gt(test-&gt;priv, 0)-&gt;uc.guc.dbm;
+	dbm = &amp;xe_root_mmio_gt(test-&gt;priv)-&gt;uc.guc.dbm;
 
 	mutex_init(dbm_mutex(dbm));
 	test-&gt;priv = dbm;
 	return 0;
 }
 
+static void require_iov_config_or_skip(struct kunit *test)
+{
+	if (!IS_ENABLED(CONFIG_PCI_IOV))
+		kunit_skip(test, &quot;requires CONFIG_PCI_IOV&quot;);
+}
+
+static unsigned int test_dbm_used_total(struct xe_guc_db_mgr *dbm)
+{
+	lockdep_assert_held(dbm_mutex(dbm));
+
+	return bitmap_weight(dbm-&gt;bitmap, dbm_total(dbm));
+}
+
+/* There is no allocator for usable doorbells yet, simulate PF use of them. */
+static int test_dbm_reserve_usable_locked(struct xe_guc_db_mgr *dbm, unsigned int count)
+{
+	int id;
+
+	lockdep_assert_held(dbm_mutex(dbm));
+
+	if (!dbm-&gt;usable)
+		return -ENODATA;
+
+	id = bitmap_find_next_zero_area(dbm-&gt;bitmap, dbm-&gt;usable, 0, count, 0);
+	if (id &gt;= dbm-&gt;usable)
+		return -ENOSPC;
+
+	bitmap_set(dbm-&gt;bitmap, id, count);
+
+	return id;
+}
+
+static int test_dbm_reserve_usable(struct xe_guc_db_mgr *dbm, unsigned int count)
+{
+	guard(mutex)(dbm_mutex(dbm));
+
+	return test_dbm_reserve_usable_locked(dbm, count);
+}
+
+static int test_dbm_release_usable_locked(struct xe_guc_db_mgr *dbm, unsigned int id,
+					  unsigned int count)
+{
+	return dbm_release_chunk_in_range_locked(dbm, id, count, 0, dbm-&gt;usable);
+}
+
+static int test_dbm_release_usable(struct xe_guc_db_mgr *dbm, unsigned int id,
+				   unsigned int count)
+{
+	guard(mutex)(dbm_mutex(dbm));
+
+	return test_dbm_release_usable_locked(dbm, id, count);
+}
+
+static int test_dbm_release_shareable_locked(struct xe_guc_db_mgr *dbm, unsigned int id,
+					     unsigned int count)
+{
+	return dbm_release_chunk_in_range_locked(dbm, id, count,
+						 dbm_shareable_start(dbm), dbm_total(dbm));
+}
+
+static void test_bad_init(struct kunit *test)</pre>
    </blockquote>
    Instead of test_bad_init, can we have some meaningful name like
    test_dbs_overflow or something else?
    <blockquote type="cite" cite="mid:20261026104224.1018993-3-piotr.piorkowski@intel.com">
      <pre wrap="" class="moz-quote-pre">
+{
+	struct xe_guc_db_mgr *dbm = test-&gt;priv;
+
+	KUNIT_EXPECT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS + 1, 0), -ERANGE);
+	KUNIT_EXPECT_EQ(test, dbm_init(dbm, 0, GUC_NUM_DOORBELLS + 1), -ERANGE);
+	KUNIT_EXPECT_NULL(test, dbm-&gt;bitmap);
+}
+
 static void test_empty(struct kunit *test)
 {
 	struct xe_guc_db_mgr *dbm = test-&gt;priv;
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, 0), 0);
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, 0, 0), 0);
 	KUNIT_ASSERT_EQ(test, dbm_total(dbm), 0);
 
-	mutex_lock(dbm_mutex(dbm));
-	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
-	mutex_unlock(dbm_mutex(dbm));
+	scoped_guard(mutex, dbm_mutex(dbm))
+		KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENODATA);
 
-	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
+	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_reserve_shareable(dbm, 1, 0), -ENODATA);
 }
 
 static void test_default(struct kunit *test)
@@ -39,7 +124,9 @@ static void test_default(struct kunit *test)
 	struct xe_guc_db_mgr *dbm = test-&gt;priv;
 
 	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
-	KUNIT_ASSERT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
+	KUNIT_EXPECT_EQ(test, dbm-&gt;usable, GUC_NUM_DOORBELLS);
+	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_max_shareable(dbm), 0);
+	KUNIT_EXPECT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
 }
 
 static const unsigned int guc_dbm_params[] = {
@@ -63,21 +150,23 @@ static void test_size(struct kunit *test)
 	unsigned int n;
 	int id;
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, *p), 0);
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, *p, 0), 0);
 	KUNIT_ASSERT_EQ(test, dbm_total(dbm), *p);
 
-	mutex_lock(dbm_mutex(dbm));
+	guard(mutex)(dbm_mutex(dbm));
+
 	for (n = 0; n &lt; *p; n++) {
-		KUNIT_EXPECT_GE(test, id = xe_guc_db_mgr_reserve_id_locked(dbm), 0);
+		id = test_dbm_reserve_usable_locked(dbm, 1);
+		KUNIT_EXPECT_GE(test, id, 0);
+		if (id &lt; 0)
+			break;
 		KUNIT_EXPECT_LT(test, id, dbm_total(dbm));
 	}
-	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
-	mutex_unlock(dbm_mutex(dbm));
+	if (n == *p)
+		KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
 
-	mutex_lock(dbm_mutex(dbm));
-	for (n = 0; n &lt; *p; n++)
-		xe_guc_db_mgr_release_id_locked(dbm, n);
-	mutex_unlock(dbm_mutex(dbm));
+	if (n)
+		KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, 0, n), 0);
 }
 
 static void test_reuse(struct kunit *test)
@@ -85,27 +174,40 @@ static void test_reuse(struct kunit *test)
 	const unsigned int *p = test-&gt;param_value;
 	struct xe_guc_db_mgr *dbm = test-&gt;priv;
 	unsigned int n;
+	int id;
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, *p), 0);
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, *p, 0), 0);
 
-	mutex_lock(dbm_mutex(dbm));
-	for (n = 0; n &lt; *p; n++)
-		KUNIT_EXPECT_GE(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
-	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
-	mutex_unlock(dbm_mutex(dbm));
+	guard(mutex)(dbm_mutex(dbm));
 
-	mutex_lock(dbm_mutex(dbm));
 	for (n = 0; n &lt; *p; n++) {
-		xe_guc_db_mgr_release_id_locked(dbm, n);
-		KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_reserve_id_locked(dbm), n);
+		id = test_dbm_reserve_usable_locked(dbm, 1);
+		KUNIT_EXPECT_EQ(test, id, n);
+		if (id &lt; 0)
+			break;
+	}
+	if (n &lt; *p) {
+		if (n)
+			dbm_release_chunk_locked(dbm, 0, n);
+		return;
 	}
-	KUNIT_EXPECT_LT(test, xe_guc_db_mgr_reserve_id_locked(dbm), 0);
-	mutex_unlock(dbm_mutex(dbm));
+	KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
 
-	mutex_lock(dbm_mutex(dbm));
-	for (n = 0; n &lt; *p; n++)
-		xe_guc_db_mgr_release_id_locked(dbm, n);
-	mutex_unlock(dbm_mutex(dbm));
+	for (n = 0; n &lt; *p; n++) {
+		KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, n, 1), 0);
+		id = test_dbm_reserve_usable_locked(dbm, 1);
+		KUNIT_EXPECT_EQ(test, id, n);
+		if (id &lt; 0) {
+			if (n)
+				dbm_release_chunk_locked(dbm, 0, n);
+			if (n + 1 &lt; *p)
+				dbm_release_chunk_locked(dbm, n + 1, *p - n - 1);
+			return;
+		}
+	}
+	KUNIT_EXPECT_EQ(test, test_dbm_reserve_usable_locked(dbm, 1), -ENOSPC);
+
+	KUNIT_EXPECT_EQ(test, test_dbm_release_usable_locked(dbm, 0, *p), 0);
 }
 
 static void test_range_overlap(struct kunit *test)
@@ -115,34 +217,34 @@ static void test_range_overlap(struct kunit *test)
 	int id1, id2, id3;
 	unsigned int n;
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, 0), 0);
 	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
 
-	KUNIT_ASSERT_GE(test, id1 = xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
+	KUNIT_ASSERT_GE(test, id1 = test_dbm_reserve_usable(dbm, *p), 0);
 	for (n = 0; n &lt; dbm_total(dbm) - *p; n++) {
-		KUNIT_ASSERT_GE(test, id2 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
+		KUNIT_ASSERT_GE(test, id2 = test_dbm_reserve_usable(dbm, 1), 0);
 		KUNIT_ASSERT_NE(test, id2, id1);
 		KUNIT_ASSERT_NE_MSG(test, id2 &lt; id1, id2 &gt; id1 + *p - 1,
 				    &quot;id1=%d id2=%d&quot;, id1, id2);
 	}
-	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
-	xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
+	KUNIT_ASSERT_LT(test, test_dbm_reserve_usable(dbm, 1), 0);
+	KUNIT_ASSERT_EQ(test, test_dbm_release_usable(dbm, 0, dbm_total(dbm)), 0);
 
 	if (*p &gt;= 1) {
-		KUNIT_ASSERT_GE(test, id1 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
-		KUNIT_ASSERT_GE(test, id2 = xe_guc_db_mgr_reserve_range(dbm, *p - 1, 0), 0);
+		KUNIT_ASSERT_GE(test, id1 = test_dbm_reserve_usable(dbm, 1), 0);
+		KUNIT_ASSERT_GE(test, id2 = test_dbm_reserve_usable(dbm, *p - 1), 0);
 		KUNIT_ASSERT_NE(test, id2, id1);
 		KUNIT_ASSERT_NE_MSG(test, id1 &lt; id2, id1 &gt; id2 + *p - 2,
 				    &quot;id1=%d id2=%d&quot;, id1, id2);
 		for (n = 0; n &lt; dbm_total(dbm) - *p; n++) {
-			KUNIT_ASSERT_GE(test, id3 = xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
+			KUNIT_ASSERT_GE(test, id3 = test_dbm_reserve_usable(dbm, 1), 0);
 			KUNIT_ASSERT_NE(test, id3, id1);
 			KUNIT_ASSERT_NE(test, id3, id2);
 			KUNIT_ASSERT_NE_MSG(test, id3 &lt; id2, id3 &gt; id2 + *p - 2,
 					    &quot;id3=%d id2=%d&quot;, id3, id2);
 		}
-		KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
-		xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
+		KUNIT_ASSERT_LT(test, test_dbm_reserve_usable(dbm, 1), 0);
+		KUNIT_ASSERT_EQ(test, test_dbm_release_usable(dbm, 0, dbm_total(dbm)), 0);
 	}
 }
 
@@ -152,36 +254,586 @@ static void test_range_compact(struct kunit *test)
 	struct xe_guc_db_mgr *dbm = test-&gt;priv;
 	unsigned int n;
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
+	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, 0), 0);
 	KUNIT_ASSERT_NE(test, *p, 0);
 	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
 	if (dbm_total(dbm) % *p)
 		kunit_skip(test, &quot;must be divisible&quot;);
 
-	KUNIT_ASSERT_GE(test, xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
+	KUNIT_ASSERT_GE(test, test_dbm_reserve_usable(dbm, *p), 0);
 	for (n = 1; n &lt; dbm_total(dbm) / *p; n++)
-		KUNIT_ASSERT_GE(test, xe_guc_db_mgr_reserve_range(dbm, *p, 0), 0);
-	KUNIT_ASSERT_LT(test, xe_guc_db_mgr_reserve_range(dbm, 1, 0), 0);
-	xe_guc_db_mgr_release_range(dbm, 0, dbm_total(dbm));
+		KUNIT_ASSERT_GE(test, test_dbm_reserve_usable(dbm, *p), 0);
+	KUNIT_ASSERT_LT(test, test_dbm_reserve_usable(dbm, 1), 0);
+	KUNIT_ASSERT_EQ(test, test_dbm_release_usable(dbm, 0, dbm_total(dbm)), 0);
 }
 
 static void test_range_spare(struct kunit *test)
 {
 	const unsigned int *p = test-&gt;param_value;
 	struct xe_guc_db_mgr *dbm = test-&gt;priv;
+	unsigned int total;
 	int id;
 
-	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
-	KUNIT_ASSERT_LE(test, *p, dbm_total(dbm));
+	require_iov_config_or_skip(test);</pre>
    </blockquote>
    Can we add this as part of test_init instead of adding part of every
    test?
    <blockquote type="cite" cite="mid:20261026104224.1018993-3-piotr.piorkowski@intel.com">
      <pre wrap="" class="moz-quote-pre">-Satya. 
</pre>
    </blockquote>
  </body>
</html>

--------------mL1DmdICVBKUOQWA0bjvEZqg--
