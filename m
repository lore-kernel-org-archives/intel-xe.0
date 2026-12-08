Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15897606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uviq229H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D19B710E342;
	Tue,  8 Dec 2026 09:12:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3D4010E1A1;
 Tue,  8 Dec 2026 09:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796721163; x=1828257163;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Zo6rruuoI+t4IUuQpet/LOjt3Ma7PfvoqSCZ/Uwifis=;
 b=Uviq229HCbEiq/7jjiDZBn+57/JoFpHF10ZBhP6U4tcs5umPEIvCM1JH
 ktAEr51BSm43WDUmqojtP6n/dLC0mLorW41wA3fpVYapGp4l7uignVB9r
 q1hyxC0pl1jnwbnfuzTYshmpRE57pxbrkzl6e3FGLxO7w1m93ysYxaAZj
 JqJYDR45Nk6e//jJHTvdgfvij4oHzfHmABJsbwIdJVJlURxUUL8Ye96LG
 1sZk7+ajHBcBgzRxN3mQttimh0Aw9BD46v5+0HgN86B5sT/dChqPMnGKt
 2YvxzaLDjA6MO1Zu4lJKsTnMtrk9A7ixZOYckiXZ2FQibfaYiXh60sqsG w==;
X-CSE-ConnectionGUID: O7to3JzyRP6oI4LYEVo8Gg==
X-CSE-MsgGUID: C4xSx+c/R/uqYVI4prJSRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5581807"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5581807"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:12:43 -0800
X-CSE-ConnectionGUID: G5U9UyH7ToyBeT+kWSsojg==
X-CSE-MsgGUID: /tG5X9JsTFqSJu+tJAQCag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14731292"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:12:43 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:12:42 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:12:42 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.61) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:12:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sw7m+0U24qoyrij1RctWW8XcHFgcCYrSQ4bs/lzrL+PuV4JNVe2/JBW0LRUUpqq/5cNNERSl0xrDYU3vEHEMmJzjD4UtleUgYt7zQmvP4W2myR9wXIV1jAQoTSWkXwVGrirlxDH50vEqbaMz80TW01ZoQswxThycxI442cBp2BjNrGDdc8z3hIlN3prgH3+jPykZAC2x2PtO1nIO+qcNsHusZHtlpMAQ1QHAjFTNarDkim7pPXllKxVU8ILEK/YFp9WqU5P9qsA7/2PUcQmnmFtZ6dL89zLO1gtEqwDOBpP6wV+aULkhWIMr9qdLZograaYuINsEAKDul7ksijknhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zo6rruuoI+t4IUuQpet/LOjt3Ma7PfvoqSCZ/Uwifis=;
 b=WpyPzPVlNb69AlZq52UmZV4W60K7+gVxJMUo/sT6gscY944WjdOhUkaUPHTuWITBYfYuaWrJhLa59pmv7gEAgB5m2UDhsXXoncMV3SQyKNW0F/qh9PKpOvktDjid3zt2xEgXLdzI4TUvLDzJG7h+KSNjDguIKlKad5tKdfS0Tptj6Lk+xPQ3Jou+Ro4y8wYi2dZVsgUBwo8i32aMwdDXMHr8vx+c4ssRhFWGRjhg4iBg2RnrYVvK+4pDjN5jSj2/bpnxYlfNLDAwD1MO4Tw51KIxdn7syxwXkRjG5yeMODEkkCsk4LHua0lv6Zw+xLe+WVePKzY9TznIoAFpBBAYSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by IA1PR11MB7943.namprd11.prod.outlook.com
 (2603:10b6:208:3fc::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:12:38 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:12:38 +0000
Message-ID: <c6fdf2ca-ef6a-471f-a39b-db108847b2ed@intel.com>
Date: Tue, 8 Dec 2026 14:42:30 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/18] drm/i915/display: Enable the pipelock primary
 before its secondaries
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-7-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-7-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0007.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:176::17) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|IA1PR11MB7943:EE_
X-MS-Office365-Filtering-Correlation-Id: 119f5724-2660-450c-cbbd-08df550b678a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: wCjcbt7qYzu3IeJiKD/TpZ2blIgjbH4Zm88Fa5L5zhnZMr0o8mtW3JYmlp+UdpjcucssAEKVOSRd4rJktKF+bLODZTXS3100I+PoTr2HMGb5DKpcupspS8llX8fl+q/SVOSpMzWCe549S6UqIK7De4LJsCQAwr72F68j8zKXXW1YZ+ieSJil6qV21B05Ho7ynvdxj/ilnKf6tliBT8XRH4iNEVlaH1RlsAGdldADe3pOKSd2soTIVUUk3Cy0aQt7rn1mOWy3/ca93VJxbyqnTuHqCMXjELRpeuiesre73VoJ4g4XZB03tARwKaC/o/28kkqXDGpsR9j5CdNojop1l2k9SfU4B8j5brKsb4+Zotk+seVDJhPFnZwr1fAJFpEyqAJhP0bY5qp3YhH6hLrc5g+ELlttl0FkbmRyyNoRjaBCjlLrJKq2czpB8kYgisGSx4fERil/m6BPd4XYv+zZ/JcIdlZbQFNDb5ZHLpFFu5nMK00/ozYCHaVJLTnPRtgR3cwAh0MK+Hk/iilefII7Bc+uAlM2vkvUjJe89Pq3/PWA6Ylf4b+GQKQCZj6DMLFBhWWxMVmBatiDGuKvpyvHlYFZh5SghmOTfXWc4BOqNJWK6Mtr6X0C8CeSr7iVr5P4kvSSz67l2sP+zWEeu0VQT0RzCsIuxTmKceWAysfLz/0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?enlxMFlaTUZSQXhuNkdHb3VGREkxVmRxbXMxcjlTWlZyeW5IUStDTk4ySlli?=
 =?utf-8?B?REtFd2gxemx4TXJ1TlYwd0pqSU9OSkFpb0lGWDVNMGMzZjZiOWdTMkhwSnlp?=
 =?utf-8?B?cmkzem5EV3RiSzRxeTB0VU5STE5KWFZCNjhmZ3FjOGkzN1c0SmxKSk5xUkdQ?=
 =?utf-8?B?NlNsYnpKbHZiZ0svei84V2hKemNUVTRNNzRhcW5zUjNrNUJpdi9ENy8yV0hI?=
 =?utf-8?B?a1ZmYThTRVVxMTlEVWNFNGJFNklUaVZTNWxBQkxWdFpQWFMzMDZzNmllNitV?=
 =?utf-8?B?endGWlRpYWVNenU5RklTa0ZjMk5aa2R3amd3QlRIYUlLOUYvTCtpRTcwVjc0?=
 =?utf-8?B?N3JtSGJGVitGM1BSemZKbE5oNnZsTFZIN3RrOU9jVTBSMXVkN3F0WjU5MWVN?=
 =?utf-8?B?ZGJaR0ZqbFlncXpXQkFiUndndWdBUkRqaGpya2h3Q3M3cENBcGhJRi9kWGs4?=
 =?utf-8?B?ZnFXWTdNUEI0L2FuVFNmQTNUMEFCeFl5STZmV3dadTkrMFJMSTNLUFVySzBX?=
 =?utf-8?B?QmUrRHN3VTcrUFQrTWhDeXJ1VGptbEMvanpScTdUUi9QUGI3Z0taeXRlbnhI?=
 =?utf-8?B?WVhZZUV0UnFLZFZHY0M0cDdLY0NUZzJSUE5CRDhtVVViOCtmWWorcjJFb0t3?=
 =?utf-8?B?dUcxR3dnVHFKYXNwMFhCbnR1cE5UbndyOHMyRWJwNkxJSjVrTzU5MUpLU21s?=
 =?utf-8?B?dk92WHV3bG4vSktaK2tFNk0vU1IxVEVmRDF2emF0Y1d2dENEZGRkamtwR3Vx?=
 =?utf-8?B?Z0RwY2t1SC9tUzhFVVNvaTc3ZXV3V0tjT0dtTy9reXZ6Ujd0M3h2L3I0dmJI?=
 =?utf-8?B?YTExcTYyWWIxZG1aWi9nUytlRG1UL3BUVzdyMHErbW44MlgyenNJWiszTHd4?=
 =?utf-8?B?eGlib1RCUzNNaDY1WGNBZmpaR0ZaOHZ0MndqdHNyRkswM05RRzhoeWFiZHM4?=
 =?utf-8?B?T29YUEFwOU5PL3NQa3g0SE1LYmgwM29NK1ZtUWdsUFB5ZDJiREY0KzBlMVJp?=
 =?utf-8?B?VGlnajA4RVJJRHBXc2pYRUI5TnpZR3lIeVJiejVESHVDbVJwYk56TTJvVE13?=
 =?utf-8?B?d3UzdHlpcFAvY3NwYjVZSTBLTTdKdzFmdmlWZlN2RXptUlM2SU5lVDNHNUxm?=
 =?utf-8?B?aDNkTFJFZU8wOW12ckNHRVNWRlkwTkZTOGRjbWpkVFJ3d24vK0c3bmJUbzNo?=
 =?utf-8?B?T2FSN1NDbGJQcG10NUdFTlVqZUxDQWs0czlKNWpscHVJMzBVeHpHOTFQQ2pP?=
 =?utf-8?B?UXl2Wnl5eXoyRG50bzRUU3plVDZhK0dlWFVsNldrTXVxWnljSG9Vc2hMSE1P?=
 =?utf-8?B?K09hTGhKR0lUbkR2dFk1cUplRk9rRCtIejlqcGwrNGpnd0tiMmNzdmFHbnVs?=
 =?utf-8?B?NEczdjJSc3AybVFJWUdlbGV4NHdXTHVoYmhkQXh1WFpLVnVOSGc2LzRlQWgz?=
 =?utf-8?B?T0o4cy9pcEtNTFNMbHBpbURhOGJ1K2lXQng1bC9hVms4SExsS2FZbm1lL2tK?=
 =?utf-8?B?S21YT3BRa0dwbjE3RjUvZGFmdkorUFFOS3dLMUJLMXNYdGpNSkwyMUZJdm9Q?=
 =?utf-8?B?T0VmakNDNVNYTTZGSHBSQkVmS1oxV3ArcVZ2Z1JiVFY5TFJCQ2loaHJjRi9J?=
 =?utf-8?B?TFZCMjZabVMwZWJCYTZDR3F6LzVwVGNBQ0NLRzJCLzdUekZ1M1MvV0o5UG9k?=
 =?utf-8?B?WHRsa0JnSS9zVXhJSmtqS0dwaXpRL2Zjd0VYQmxtbU1iR3luaUhmdmlPZHRh?=
 =?utf-8?B?c3pTdnYxQUkxQTE4SkpKVkNuOGZpWVJnVy9JR3hPdk9scFNIeGFWaHFTQnNr?=
 =?utf-8?B?aFllS0lQOWhycGhTN1pKS0taUkxjQ1dCV0FSWUZsVzdqaGRud2xOdjczNWdK?=
 =?utf-8?B?WDRTR2h5a1lYQ0FUS1JsWFdxYUlNWnowdTBMSDNkZWpVWStma09MZFF1MnJu?=
 =?utf-8?B?RkE4cXQzTFh1a0JHU0xIekFLbFR4dUMxNFZZK05kS0tnVmVqWGErYzI3NWc1?=
 =?utf-8?B?TGljdjJOTFhKbXZGeHI1eFZ6cGdYSDFGVnJKS3VMZEJXUitzd29uTXZraHhU?=
 =?utf-8?B?NnBOTXBpN1dDZTlldmpLbVNJZjZZZ01NcGc5N2ZvVzN0bHBRSUJoN0NtMVc1?=
 =?utf-8?B?MWVWeHVOOFB3M3BYZlJ3RVRFV1J5TzNyN2pyVjhkVzUwQmNkTTdML1VLdy9B?=
 =?utf-8?B?MU5jdDF5NjFkRExaOC82Z2FsZkx6S0YzVDZFUW1WMnNCdUZsN0hSekZMN1V3?=
 =?utf-8?B?Uy9JSmNOUjhtNkVOTHFINEc4NFRZU2dUTi90MmM0RVJ3UFNuNjVsYnRSK3hH?=
 =?utf-8?B?SlZ0cDVQdjdVWkQ1UlAvZk5zRTFCcjN0VDNDZlZ5cndIZGJEdFJjTFdVZDI2?=
 =?utf-8?Q?q+147v0z5HqsK6j8=3D?=
X-Exchange-RoutingPolicyChecked: fBqC0avDb49xmdUw7vk/GluG/HpM7GR5qXJ9bDpd8o2P2+GKjwWeSqO+PbmIQ0KObijWthVVTjIixDMQBuU3PkAmw6OeVeldqmdiwSpWkHcS8P154pK6fI9s2D4GBIGvv+KGqii/kNctgOYmW9BRu2w0FTrcC8LCogxh5CkXQuYJN5Qax1tVmuZqxQrh6UQzc+dINnXaNdps82mjC+ZQ2LhZN1CIrEG42s8KpxP1p+6XwAH4J04PAhBJh60LUyuoNw3GjsWybmh6/1UErjZHLCD8FfFahFL+JwBpPUVWMtJBdd8Ov/lpTh0VGByItjsUv6kTLgSmRRD1Mpgp2veoPw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 119f5724-2660-450c-cbbd-08df550b678a
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:12:38.3182 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 926I4EKQn7i1ToPOin6ugEqCphTiGSFWz8jR/mLGMYmmum8UHmaevIsD04X98yLHfsMzrLzBaEQXaojBnjWhimdVfvAYAxpaANC6Q9O2zZg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7943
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/27/2026 11:39 AM, Suraj Kandpal wrote:
> A pipelock secondary doesn't start its timing generator until it sees
> a frame sync from the primary, and it raises no vblank interrupts
> before that. With the port sync order the secondary is enabled first,
> so the vblank wait in intel_enable_crtc() would time out.
> Enable the primary first and the secondaries after it, so they lock
> on the next frame sync and their vblank waits work as usual. The
> disable order doesn't change, secondaries still go first.
>
> Bspec: 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_display.c | 14 ++++++++++++--
>   1 file changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index 2839e2e7965c..c5d8d1178dd6 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -189,6 +189,16 @@ bool intel_crtc_in_sync_group(const struct intel_crtc_state *crtc_state)
>   		intel_crtc_is_sync_secondary(crtc_state);
>   }
>   
> +static bool intel_display_sync_enable_late(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +
> +	if (HAS_PIPELOCK(display))
> +		return intel_crtc_is_sync_secondary(crtc_state);
> +
> +	return intel_crtc_is_sync_primary(crtc_state);
> +}
> +
>   /*
>    * Return a bitmask of all the start indices of consecutive bitfields of size
>    * width in mask.
> @@ -7328,7 +7338,7 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
>   			continue;
>   
>   		if (intel_dp_mst_is_slave_trans(new_crtc_state) ||
> -		    intel_crtc_is_sync_primary(new_crtc_state))
> +		    intel_display_sync_enable_late(new_crtc_state))
>   			continue;
>   
>   		modeset_pipes &= ~intel_crtc_joined_pipe_mask(new_crtc_state);
> @@ -7338,7 +7348,7 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
>   
>   	/*
>   	 * Then we enable all remaining pipes that depend on other
> -	 * pipes: MST slaves and port sync primaries
> +	 * pipes: MST slaves, port sync primaries and pipelock secondaries
>   	 */
>   	for_each_new_intel_crtc_in_state(state, crtc, new_crtc_state) {
>   		enum pipe pipe = crtc->pipe;
