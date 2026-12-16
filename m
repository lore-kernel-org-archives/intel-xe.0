Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89AC60A260C
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 05:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FxCQR0jO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79B3010E03E;
	Wed, 16 Dec 2026 05:25:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9214810E03E
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 05:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797398750; x=1828934750;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=MaFzPm3fMmDGkpTaepyIThRuH8Cm78NUwV4nwb/RRX8=;
 b=FxCQR0jOypEW5Igj2xWtEX3198W1/RE3NxdzX9aPO69BrRcAzoVZ8Q1j
 KvC51nnDq8PtKggUcaI7qcusNP8OQCxGyz7i7bu4ZEZZ1I6N21nLAcBSO
 WUu+MMwjI1hNrp8pf6t6kTAwd77fUORbVVR2GeJJIrYjnVNE+USKtcCbm
 xYwTwLdwNOsZyRw4k68acBQssHX+jntqLvFarCBr0WjJdglYHeJQ5ORAM
 SPWgwtsPGF0fnxRB2LiynrSMB6YIyjeFAMFuwdZ1OF9p5an+L/Sa6iEue
 DKTcKx0ZYp8hS8j25UFa5fs7/nQGmM0tllbURC5pYII3VggWSzo7Aawmv g==;
X-CSE-ConnectionGUID: ubJEJ9emTeaHldjUHdjP7A==
X-CSE-MsgGUID: SXIabpmhS/+/tayKrzRUuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6420308"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6420308"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:25:50 -0800
X-CSE-ConnectionGUID: i5DBOiqpR+2aTrMh+d4XTw==
X-CSE-MsgGUID: Ou9IAhBWS/6FcGGp4t5gaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17398448"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:25:50 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 21:25:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 21:25:49 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.65) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 21:25:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jU+WWhqdcaZYdcMrPoCN2PlablZBsJrtjWw1zNdoVVWcdnDxUhHixJjtR7nB9Fe21h/Um+1V/ESXFxnI5DttqX6iOxheWmEw1zcGTP2n25XFXduGrnedLDCMDgnBF30SQeN9GZPLSxdFCI/JpYGgIQmlyXEGrl0wgQqwQ9OETpNlNxgQXBRMnfB5q8HIonMLaGAiFIC9mAMxP/Q/kN12zz9/DOq07IQPI7iV8lPCbLf87eoo+CrbH8SqineHKnEfaRVN3knen5Hwm/9gOdt95oAHwSvzc4RXMnBLCJbi2ua7Hj2jnDpTMc7SM2HV5Yln90jKShRsWVvZV4/ES6srzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MaFzPm3fMmDGkpTaepyIThRuH8Cm78NUwV4nwb/RRX8=;
 b=afUum40XjSr34kZZscn7ZSKMEhebbXkJ9/Qy5kCI65PaY9ImyQUZislbRjtSKt56fmzLoWhCC1miN8ZQqlBAINl3YvV8QTeujVLmzr+CL0hz+9Wk7Zq0fxac839DrhMEIfJE3sKnpWkKhJZNuQM5MmqloXqRmFivACg++SWVe8h+O2DzkEaq9vCBu6YOL97F2PLBm6FvYPjs5FibdU2Uyil0E93KqFwsVuXG28CR7MwsOxtTC1XEMIw6Xty9KOe+OdWZ716XIftZbPKFUodeoEXKTrIJo0p6TfH7lkF2YZWxSFuFWsLFNseOUh9/5ncSC1696pnXQNTw4aI5u6sjvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 CH3PR11MB8156.namprd11.prod.outlook.com (2603:10b6:610:165::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 05:25:45 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 05:25:45 +0000
Message-ID: <2fa7cdfe-02c8-4157-85b1-1b1341de26a6@intel.com>
Date: Wed, 16 Dec 2026 10:55:36 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/xe/ras: Improve error log messages
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>
References: <20261215122230.2580833-2-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261215122230.2580833-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0314.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21a::15) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|CH3PR11MB8156:EE_
X-MS-Office365-Filtering-Correlation-Id: a937a697-b877-4d22-a8d0-08df5b3508c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|22082099003|18002099003|261028144727099003|261022075727099003|10067099003|261026140227099003|261021130227099003|261021121427099003|261021123027099003|261026135527099003|261026130827099003|261021135927099003|261021133027099003|261022105027099003|261022115727099003|261026121527099003|261022113327099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: JG+/jbog9EyLq4Zt1U9u2vEms6Wgc4Lwg142crQdUTXSAqcQGQITz7siIyPO2fSyoxWc7/uIpaq1lmHDwySx70/6hnUY1T5DolTKjT0JrVNHu5MaZjqSfrhx8tgVkouRBnjzSTLgL/u2UwNiw3wa1e6sSBt7adqxt+VnI1D+iJqyWmRNW1q8YghXPvoCJ8tHdw2KImjvlqt4h6/l39v7ElrICEb8PfVn4BZHX9TiGT4FwbjYe75anTtDyhH8ponL5Ht1vD2dC7wEE9bUqc15UF78IB58XyxO54rH7o8oFce/0k+i+3nfhiEi3NHhF7NSn3F3fVbB9QCroEpLgzBm02dPhQfJregpY0xAx9L0GUOdrqH9GMcapO26scQ69NWIhKxSX573TBQsGyYoRl6KXG1uYBWx25A4FCCjZIu76QbLdRXHEFlhIpMsO2qQQ51ULxBQo9XhjuRiAOqs6/2u0a6SEWKD7tU5dsNK95EevKw6KJ/56wc7fOspg2MANxIFwTWsG84cAsuOMh549kLHBrlL3X3CTKUOIPUjLgLxRmyNTrpGUkcSppMweZyVJd4yQA9hLuHl/KDvjg6YGuNbkbkwRUwTrM3abP9d45yrNSe+aYY7G6HQi1GzYfmV4lV+lD6J95s74NP6iOVUL63ruhu/XYLfxrIC39p0BmhMKPI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(10067099003)(261026140227099003)(261021130227099003)(261021121427099003)(261021123027099003)(261026135527099003)(261026130827099003)(261021135927099003)(261021133027099003)(261022105027099003)(261022115727099003)(261026121527099003)(261022113327099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eTVWU2Rwd0dLR2QvUGRuVDZJUTR4aEN6cHIxNytIYnJPNE9JaTd3TmxIZFJ0?=
 =?utf-8?B?WGsrY0NIcGxLempFcTBaTzkyY3BzMWlSZVF3aWtNeStQRmdhd2ZVNE1YSjRz?=
 =?utf-8?B?R2xYbEVJZjlnZEFMdDZMaDgxV1JHUFZxSk5HbnZxUk8weGhWRkZXVExHNDZa?=
 =?utf-8?B?d3ozMGhwZHU5WWdBMGpYOHE3V0pVMTdJcXJTNjhWVHE3clVLUlkrdzZndWU1?=
 =?utf-8?B?aFlQMVpQMlZjc2tyOG02TjY1bFRhakdtSXR6M0J5L0haRjVUWkhqZkJQWmhK?=
 =?utf-8?B?RnZoWGdLd0tQQmhjQXhpOVhZZDdZdmUvUUxYeDJqeEhIejltMXhoOHBwSXd1?=
 =?utf-8?B?a3N5dDZ2cWpMUjR6U1h5UTg2T2c5c09rVjRtMXVjb3BkOE90SENuRjlYeDY4?=
 =?utf-8?B?Y0c3a0FpWFNDaERLcSsvRTdtTGIwWmJHampYdDNtZlVLU2hDb2xnNWt4UVdY?=
 =?utf-8?B?SURFNUVJVjFkOXh1czhUZ09weU5iOEtIZStaaCswS01FTXVnUkxtYUx2OUwy?=
 =?utf-8?B?Y1JEUXBwOTMvTkNUU0ZFeUh0WHdaS1k3RnBPYkhvd2tRdEd1MEJvVi9FRVgv?=
 =?utf-8?B?SXZHcE5DbXh5bmRBTmZrMEVUKzBnc2FrM2ZZdzAxMDVTYk1GS1FUWkd3Z0Na?=
 =?utf-8?B?TVFDS0p2OUtlQ21ZcFJBMUE4SE83YzdtZGxFNEo1UDJ1Qm9VRmlxM01QbW4r?=
 =?utf-8?B?Nk1VajNyRXppZmZrV3hoY1VFV1Y3Y0sxblRwbFVmeTR2b2NzdHVNQ0xRM05C?=
 =?utf-8?B?VG11Q1Y4MGszaHR3RHBPb0hKWGxma3QyV3JqTDBvb1FJcnlIbDlWOHZIUHBp?=
 =?utf-8?B?WE52b25NYWlRa1N6aEdLOG5yTTlqOFNLMGJtSng5eG5qZmFhMmQwZzkwd295?=
 =?utf-8?B?QmFzMFR6VXAyUkE5d3g3TjdVZ000RS95dVNoSEtWYlVuNG5mZXR4NWhrcUkz?=
 =?utf-8?B?TnVwbzZpM3ZPdk1XdXM5NCtmTEpkL2p4NzhJNWNqY29KU0krT1pBdUdzUERn?=
 =?utf-8?B?d2ZTWFAreGxwUlJCTldWMTRnaWs0ZGphQjRnQS9ubXZHdWtyOEp6WUlYU1Y2?=
 =?utf-8?B?TG9pblN5UzcrdG1PWmRaTmQrY3dzQis0WER3QWxrZ2M0cVErcGdPb0t6cjVP?=
 =?utf-8?B?YVdFaFpqSEdkTUFvenVzeTVCZk1NYUdpQkhVRk4weko3d0RrNTFYZFJDT0ZD?=
 =?utf-8?B?UFc1STY0am5MQ1V3Q2N3MjBBWHVxUHBNRTE0dUxwZlUxUC9HWUtqaU1HNVFS?=
 =?utf-8?B?OFM3VUpTWnBpSEhtMkR3WVFZendwOVdRYnpwZjhZYVJtY2VUWGU0U3MySlVI?=
 =?utf-8?B?cHFEZTVEQlhXZXBVbmpXOU8xV0tPeDRzWUhPTXl3SFZURjBtQi9PY2EveVly?=
 =?utf-8?B?dFNYSzZKNy9pblZ6SG5IcWRlYzRnR0R0ajVqdTR5Z1UrbUtHeDlFbU1oQ3J1?=
 =?utf-8?B?d1NMa0lmUktPVHRIT09pbCtnUGR3OXlIZHlXelJZeE1VYVR5c3NROVVRQWgw?=
 =?utf-8?B?bk91aHMzd2ZYV05sZWI4dy95dE9QTmRDRWp4VEtqOWdKUmxlMkVRbjFBOEpR?=
 =?utf-8?B?SklwY29lcXNpWjBTTzFvQm01VjNxY210UHF0L3NqR3MrZVljZ3JYcTF2R21J?=
 =?utf-8?B?UkdyaXRkdTQrV01aVUs3UlhtWGFSSXpCTVVMWDd5RDA2UW9oYk1MaGk3NTJr?=
 =?utf-8?B?R1l4SVMvbWxqMExQRmUrd3ZkWmR3RVE0ZjNmNU53aHYwK1h1SEdmbFJTaHhz?=
 =?utf-8?B?alFIYkxXZFMxdkYyL0FGZlN1THFoL0lJR0Zybm03d1g4b0EvaVBNUnBmRXFv?=
 =?utf-8?B?YlVDNDhLQm94MFMyajNlcXZnamQ5M0xXR3pMZGMyL0t2S1NSTFNIWWxMeXRJ?=
 =?utf-8?B?RE9hTnIzK1dCRjFEWGY4OUhuRzBnK3hnWmluOUo2V1ZCZEd4Zkt2bDJmYlRW?=
 =?utf-8?B?RVpja2tJa0xWWHVvZUhDWVpiNTRFdFJmb3hYcG5CMlppd2V4SGcyOHowbXEz?=
 =?utf-8?B?cFVadUw0MXNsSExMcW03dlFXRmNVNG8wOTQ2RWYwU2svcXpjQVg5d2t0bGRw?=
 =?utf-8?B?aTRjbjY5UEJ3bnZtRUg5anJuWEdnajUrVHRkK3VUWFRaZkZaODUvRlE0UXJm?=
 =?utf-8?B?bmhRL04rbU9xZjUyeGkwQVdncFRmVWVvWVNNOHJPanNjN2U1Z2k0dkMvU2oy?=
 =?utf-8?B?d3AvSStrS01Ea04xdGdPVVlDSWh4QWg5b1V5NFc4MlJ6Y21rT1FNaExsSTZu?=
 =?utf-8?B?WnVZc3lEc214TXN0TklRSUEyempJRlcvdVZQUHJabVVPQkIrUE4yWFp4Qmda?=
 =?utf-8?B?dlpqamxxckpiZVo4ckdMRk1TNGp6b09LV3EwZHZoYUdFLzJoS2VjZz09?=
X-Exchange-RoutingPolicyChecked: M575XKsGDtiATMIH2pVfv+ydBMtfMGoGHYVVUTtI36Y1v3EGCP1aQHXojTWBKxXvvh2Zm2hlrrgzw5l7NGhDd12ngsmUPb/DL1QXSiI20HbWZznnRRzW6iv/K6/OVErBvVwDSW8K6jJbvyKUGxzHHB5ojUX62MCJMPxKfGoJiI+8+CfFj2LSfIy0NVRIZ6hpzG/lnFF7aZd+rlhoQZtLT20iumCVLD5TxvWK+/L+6+xFwY1tBN+mZZ4BHGMSZk1dWD/YUOc9KRFr6bFORbdh5foCN/dhfkmwlKHUW0Hs7L9bavnHaGfETulBFqb2Z7+2fHzokYkIoEXZy9c2qvHyrg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a937a697-b877-4d22-a8d0-08df5b3508c5
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 05:25:45.0615 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qCvcgu5Ty8S4mxfsf5YrkckvVP4wQXsPetZ0tHEZZvdpt9cVmS5dFGq2nf6vb3iH7bm4rUuTxW9/KQ2NP4cqjg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8156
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 15-12-2026 17:52, Mallesh Koujalagi wrote:
> Currently, "Unknown" is logged for generic SoC internal and
> device memory errors that do not require special handling, which is
> misleading.
>
> Remove "Unknown" from these messages and include the error category
> for device memory errors to help with debugging.
>
> Fixes: 2dd54f5f3745 ("drm/xe/xe_ras: Report device memory errors using SIGID")
> Fixes: 896311319968 ("drm/xe/xe_ras: Report soc internal errors using SIGID")
> Cc: Riana Tauro <riana.tauro@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

LGTM

Reviewed-by: Riana Tauro <riana.tauro@intel.com>

> ---
> v2:
> - Update commit message. (Sashiko, Riana)
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 4c0ac21a114a..f5249b4cd976 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -664,7 +664,7 @@ static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_a
>   	memcpy(&raw_source, source, sizeof(raw_source));
>   	xe_log_comp(xe, ras_sev_to_cper_sev(arr->counter.common.severity), SOC_INTERNAL,
>   		    &arr->counter, sizeof(arr->counter),
> -		    "Unknown error detected: 0x%08x\n", raw_source);
> +		    "error detected: 0x%08x\n", raw_source);
>   	return XE_RAS_RECOVERY_ACTION_RESET;
>   }
>   
> @@ -720,7 +720,7 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   		break;
>   	default:
>   		xe_log_comp(xe, cper_sev, DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
> -			    "Unknown error detected\n");
> +			    "error detected: 0x%08x\n", info->category);
>   		return XE_RAS_RECOVERY_ACTION_RESET;
>   	}
>   
