Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D81606A336
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 07:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DAbC4wZU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B77C110F980;
	Wed,  9 Dec 2026 07:19:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23C3810F980
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 07:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796800735; x=1828336735;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=crw8WLXzGv1Te/y0cVh629StD2EEldt6JKu3PJ8RmFc=;
 b=DAbC4wZUBMxj7vmVKPA/ahZR8W3FJdnFZNGrIpmDUcC8sFCw7/dJwebN
 oXzxghPrDIx0UhYwft6F3xSn9PZbSmWCYCN0SP94MLQtSsLqmgAAReLsF
 QtXLtzJfj3HiSbJ3fa+ypvCNmFv+oipO/7iT8jPuVFEcE7xSBJBEu8jq5
 SVT3nBX/8izAI0Uh+MSVVRIESQIYHQGV2RrKJUCzAK0eqwm/HpDXZgoV9
 cLikXTt0uWF4xmDfOTNyqDMCvewWrxslA0G/5tjMZVK6h0TEW/5WkJDTg
 Z3Nj1kzv6MJGnoJEHSPnr/wRYbirDsgTxdtoL2RjrFfgJouhOjnVQRStu Q==;
X-CSE-ConnectionGUID: /5VfDswNSIeiEF2sQve21g==
X-CSE-MsgGUID: 7gAU6Ti/Q4mwUni+wnNIuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5628631"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5628631"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:18:55 -0800
X-CSE-ConnectionGUID: ugfQlIU3RHW+q9YHAlNhgg==
X-CSE-MsgGUID: RY7QL6F+TCq1e0NOCgDmiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15330997"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:18:55 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:18:54 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 23:18:54 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.63) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:18:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gOf1S04+t0j2aSXgKM2We9sYWscEjYvmGmadqXJLCOLM6PpI69rFpqdhvLyLjNrb6spFPRx3+QEIx9/zbLxpnWydcRBAsug8vLd4ObZaOISHtDlETD+cuCqS80ziRTQKAb4yy/+Inu67fIh22Qm0PCKlmFLAaT8j1JmaKX43+SRP60q7SGtWOlm7pR0Vk9Abu927WZyIsFUJ/zU/mEF19wzXMjokZeS/MRfc/YTJ2iqvKJsys3dZaqAn9XK8+RbSXewm66az8CJZroIEtdt3db7jCqVCiNa1we/Loh6THPCNvmeRwSJMqGOIJd+lzzv4oKTxGx/lG4PmrO7t87tYrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=crw8WLXzGv1Te/y0cVh629StD2EEldt6JKu3PJ8RmFc=;
 b=wz5lSwveJOpUdanVUiE+N2jnliH/4SNQSbieFwfeiwTYvRK1ADxygNjelBkZ+VV8p2HHMTF2MCYLy5D3Z6gMQ42IyafDUqbUOWuRfJsPjuhD1lOChGSZWcTYEP0OnvXSzwK7SW4Bm9nH17kxm1K+qvo6RnySboekzmqAGSCzJ4hhY+aJXD4920lJnCpuRJaSGfhfA8PcwFKu12Rbkbnkl9rKcpG9y3DQwviuRxZkBGzSJlB+Prooht0GxZJ8LaKdLdF8UCTnubE4WTDs+aZEePSmLWs86QKOuFvhJMa2le7eFzCunI1mPvCoxJ3LMFXqTkSmLws1e4n9tIWzdBQJSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV0PR11MB9792.namprd11.prod.outlook.com (2603:10b6:408:385::5)
 by PH0PR11MB7422.namprd11.prod.outlook.com (2603:10b6:510:285::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 07:18:50 +0000
Received: from LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8]) by LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:18:49 +0000
Message-ID: <e901df72-2dfc-480d-9fc8-b758f65b2129@intel.com>
Date: Wed, 9 Dec 2026 12:48:40 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] drm/xe/cper: Add KUnit tests for CPER GUID mappings
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <riana.tauro@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>,
 <raag.jadav@intel.com>, <matthew.d.roper@intel.com>,
 <daniele.ceraolospurio@intel.com>
References: <20261130140815.2227101-6-mallesh.koujalagi@intel.com>
 <20261130140815.2227101-7-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Nilawar, Badal" <badal.nilawar@intel.com>
In-Reply-To: <20261130140815.2227101-7-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0047.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d6::19) To LV0PR11MB9792.namprd11.prod.outlook.com
 (2603:10b6:408:385::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV0PR11MB9792:EE_|PH0PR11MB7422:EE_
X-MS-Office365-Filtering-Correlation-Id: 365bcd88-38c8-4fec-1db7-08df55c4abd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|4143699003|11063799006|261009221227099003|261009221727099003|261009223327099003|261009223027099003|261009220027099003|261021121427099003|18002099003|22082099003|56012099006|261102130727099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022113327099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8gfdt3vVz6gQ7rG0smtkSIx3gGoW0am1zdVWsOzJjSELtkUmPuFtFkH9HTdTqeND3uOo74QO8g1LW6Yx3YX+6xVCPVSBlOwtrNisORpUdAgRTWG+jFepW3EqmKwrRz1bIc2eTuTKbcumG054MgITO4BvfvTXO/iS5U6cGJKMRv3yfurPf/o4UsHco+aT8vDRmDruA+8HeDhbd35o7Anpn3xTjGwOUg0W3iXNxWT6CMkItbxQVo2E91+jy7XnmuSg5NM3cFJ9BnGIgDOKg3vLLFkhDcNX/rlPppDFAG02MzudR3HCu6ssToXgTQkprGyxLFT1r4nGt/ER7M+IlFYFov0Fc+XxJSPg0OFPdrKI6RcRVw3g/+3pw9r2IKv/qHRn3BR2dBI21bCIxyvJIOAnuqsMSGCCUWkq5OvzaZnfEoE6T4Rv3kdX6ZSOvKlyjL4OemPV255qZYxuijzhpX+1KspkrPcH2r6NwyUFLZu20d2miWfGIUWkozqfo0yok+A9HLetmsYfMIscgoAnExcJz85r6mWr4dkwrfJRHewoTbj1ZZH1mscGvWMULamIyd/zZyAE+YwkBHtP62XGKxb5YlyiKjmOH/T/boHc8j+/dmSotyqN67B239wEvPW9TdZaj6P7WpHkZ8S/K/xlp6nl4cIDpUdD1qpTTE4QQRwfWzI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV0PR11MB9792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009221227099003)(261009221727099003)(261009223327099003)(261009223027099003)(261009220027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102130727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022113327099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SEdTZDR5TjdFK2RJZ1NkR3ZMcUtXTU5EVG04bHJMVVQyRmkyOUthczZ3dlZ4?=
 =?utf-8?B?L2t4ZVpMRW9pZThad0RpRzN2MnRFQkJrMVp3RXV5NnJ6RE1xWEQ3VUtWOU1W?=
 =?utf-8?B?dGs0WnhPTG1HQlhBazF5V0IvbFpJQ0RnSXYySlhiYUhhL3c2bmtOc0ZSOG5j?=
 =?utf-8?B?eEsyVmpySmM2cDcySklCRUE4NlVJYStjMDRQRHFQaW0zSUV2S1RmU2EzQmhH?=
 =?utf-8?B?cnRYY0QyYlpFRHVlUVRYYWVudjNGc2FDaTFzS0xOYWRtcnZiSzUzWm5GTlFx?=
 =?utf-8?B?dmYvYVVJVk0vWWdQRzFZWTQ4RmZhS01lN05VSUJLay8xbDVJSVlrdzFuV3du?=
 =?utf-8?B?WEZieTRYNGc3V29Mb0srUVlZNmdzMzE1VC9RZXBQbWV5ZU5TZUFjSlpGSklF?=
 =?utf-8?B?NVZYTDRmZmdMTm9nMHkzWjF2V2p3VWUydHQ4VEtzdWUyalpkVXNUek9sem10?=
 =?utf-8?B?aFdqUUZHOHpFU1M4bWl4UzBRcjRtNUxhYnhCMk9FRmVZVVVoc3hEU2FibHl3?=
 =?utf-8?B?cy9CWng3dlhwYWczMHhrSjM4OUdnSXduTk5IZFVEMmJTVU9raE9oYVRCb20z?=
 =?utf-8?B?SEQva0hKbTI3eExGMXlWSWdaeE9Oc0R0bm5KK3FKT0I3aG5tazJLRjhDUVYr?=
 =?utf-8?B?ZjJmaWpuczVxbXNtbkZhY29ocXpQRFdvL0NMakMvWjZwbit4N3lvcnBuUWp2?=
 =?utf-8?B?VUtOMVdFcUE2LzVhdWpudUNSZDcycFFWYk1ETy81SzVnN1Jab0t0Wnl5NWtW?=
 =?utf-8?B?Yk5SRnIwME14Sjl2YWlnVHMzWm1qWnpMbVJpK3dhWlB3R3ZrRkRvTk9QakQ0?=
 =?utf-8?B?K2J5WngxQnRyZGhkcVhqMHg2ZVg1VHVaNDBTcnN5eXl4NGhkWG02V2NHeDBK?=
 =?utf-8?B?cVoyVHRvWnVwN0ROQXF0SU91MlVhTTlLcWpFWk5LamYzTTc2bEhkRzBCRW1y?=
 =?utf-8?B?MWhUT1RqWWw5cmx4blpzaHlsdWpUZjR4OTF1MFRkZGl3bGozd1BLRDUzZGpE?=
 =?utf-8?B?TFZiRFpZQ3FuZEMvYXVMN1JZSEUwKzdLQVNRNWRaNm9jOHdHZFpZNWE5ODd0?=
 =?utf-8?B?YlEzTXoxSjROanQ3SXlmVFlRc21tZ09SQU5JUDloQUdWWkQvMlhUTTJmc3cy?=
 =?utf-8?B?alhyQUNJSFpRZXVlQVBDMlJiQXpHeUM1RThCQ0pBV0s4SGxEcjJpVmtqdVVv?=
 =?utf-8?B?dERmcTBCNm1xNUt6SjF4YUQxMmc0N3Q4L1dmQU1xN3hvZm1MK3c1ZXVEZ2c4?=
 =?utf-8?B?WW5rbC84WDJiSmJ6L0cwWUp6cWlLZkNlaGxFVTdqa2FBczYrZFFMSVhNb0cx?=
 =?utf-8?B?RjdUQmZ3azFGWUsvTUJET1NudkdDZWxZb2N4anhqb3Z6VzlsVW1BZTF2VVhV?=
 =?utf-8?B?OThKaHlVdFNmaGx1SnV3d1ZTZ0NtUFRzQTR3bzlnMmlPZXlndVJTVWl0RDVU?=
 =?utf-8?B?dzc1ZURuYlRYd0wyN1ZvOU1meVVsZ0ExT3VYSmgveHZuTmRHQnRnSE5VOUlO?=
 =?utf-8?B?V0Q3QlJiNC9XTFBrUkVSazloL2ErZCs2a01LL0JoOXdJVnBFeUFpOE9kTVBG?=
 =?utf-8?B?aWRLZkNVNVhWY1J5Z1JxSlV6WGRhU2lURkd1S1o0SWxKTEEvNWVxMFhlTFdq?=
 =?utf-8?B?Z3U3a3l6RHlFZ2tQN1VadDNnZ3ZIZG1uQ2tpdU9JbzIrVWkxalF0eG9JcFdy?=
 =?utf-8?B?Z2RxZ3l5UFE1K3Z4QkZtV3A2NUx2NURGYkhWS2hyUlBLeG5xK29SY3FmWWE3?=
 =?utf-8?B?NExWQXJDT3BBWU1rMTFhNEpRMElXZ01oMUtGZGdOS2xtdmdRejRhMFFxN09H?=
 =?utf-8?B?MHBEbHRqRjFpblRFT3c5R2hSckVhZ1RxbTRBU3c3YXh4YkZpYmFnSjhKWElR?=
 =?utf-8?B?M09YUHdYbHpibHk0VUNXakkyNG1NVjdXaHNvSlVPS1BuWUUvaVFGQllnaVFn?=
 =?utf-8?B?cXBvWU83R1hPckd0dDFSajdOeVZlNmE0QkNhYnhTdm1lczBaQ2pzbGEwa09B?=
 =?utf-8?B?dlNDTzBsR3QvODlhKzVrY0hRc01sem1Wd28zMCtRbkhhQytvSGYyYmFmUXVK?=
 =?utf-8?B?bW9BQXQ1L29hcGo1Y0FXVXAyb0dqT1RmaG1XS2RML3JXQWUwWjV0bHYrYmRE?=
 =?utf-8?B?ckpvanJLdGpIaUtTVlh4elYvSnFBV2xGemtmdTgzMUhhU2VnN2xUalJrOFhC?=
 =?utf-8?B?YS92VlViNlUzWlZEcW5wUzFOUnBIdkJnVkJnaTVqVU0rNTd5VDJKeHpTdHMz?=
 =?utf-8?B?WWczUVcrVnczdmxaZy81b0tDTkVzZUdqLzl4YVdJRUNTQjU4WnNBK2owZHY4?=
 =?utf-8?B?V2xEMVQyd0NQMjBXSkdIUmZNYUVMTXFsR2MzVEp3WkNUSVYyY2dGUT09?=
X-Exchange-RoutingPolicyChecked: ntnFnO7to7u8daLXuzTYwgOYWNVz5lZrAlaKY00vzSuNbnHjjYW5ULwrCLQKKovO8Julxb2z+DvW05JfvSdraK5MwYNgfcGxjlWyFReSmvXUIB0g+r0yAUCkzyNQV7B4nja1PpWyQ8dKAhzeAat9zES17cMrxOEA1z1LymW4BxJ/YWOOhdrckCSFQH7ocaiJH0kJIqJfhsz7F22zZvFuy4uztTEzvC/SneIS73IHFlPccz9xiYDU2FXr9wfsh/QpVXtrCQ87aKnPE2YtF4IJQSuKLRrF68/3WS2mYimE+YazkCljvWQ7ZsPJwCCrLnqW/+sK2EJc8u0ocqXBDvi8ig==
X-MS-Exchange-CrossTenant-Network-Message-Id: 365bcd88-38c8-4fec-1db7-08df55c4abd9
X-MS-Exchange-CrossTenant-AuthSource: LV0PR11MB9792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:18:49.7992 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e4u/26PWSf6SSMprOOfoy32McLGer71BJvces77N6dAFCh4wdHWOo819iq7ciBvNHWFFfgbjNiISzCtVN7fUuA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7422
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 30-11-2026 19:38, Mallesh Koujalagi wrote:
> Verify that CRI PCI IDs and CPER GUID entries remain
> in sync and detect stale mappings.
>
> Cc: Badal Nilawar <badal.nilawar@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
> v2:
> - Select UEFI_CPER properly. (Sashiko)
> ---
>   drivers/gpu/drm/xe/Kconfig.debug         |  1 +
>   drivers/gpu/drm/xe/tests/xe_cper_kunit.c | 76 ++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_cper.c             |  4 ++
>   3 files changed, 81 insertions(+)
>   create mode 100644 drivers/gpu/drm/xe/tests/xe_cper_kunit.c
>
> diff --git a/drivers/gpu/drm/xe/Kconfig.debug b/drivers/gpu/drm/xe/Kconfig.debug
> index 79118d9efd93..c55f90c494f1 100644
> --- a/drivers/gpu/drm/xe/Kconfig.debug
> +++ b/drivers/gpu/drm/xe/Kconfig.debug
> @@ -77,6 +77,7 @@ config DRM_XE_KUNIT_TEST
>           tristate "KUnit tests for the drm xe driver" if !KUNIT_ALL_TESTS
>   	depends on DRM_XE && KUNIT && DEBUG_FS
>   	default KUNIT_ALL_TESTS
> +	select UEFI_CPER if !X86 || ACPI
>   	select DRM_EXPORT_FOR_TESTS if m
>   	help
>   	  Choose this option to allow the driver to perform selftests under
> diff --git a/drivers/gpu/drm/xe/tests/xe_cper_kunit.c b/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
> new file mode 100644
> index 000000000000..6376f9e91d7e
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
> @@ -0,0 +1,76 @@
> +// SPDX-License-Identifier: GPL-2.0 AND MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <kunit/test.h>
> +
> +#include <drm/intel/pciids.h>
> +
> +/*
> + * PCI IDs for platforms that support CPER records.
> + * Must stay in sync with the xe PCI driver table.
> + */
> +#define CPER_TEST_PCI_ID(id) (id)
> +static const u16 cper_test_pci_ids[] = {
> +	INTEL_CRI_IDS(CPER_TEST_PCI_ID),
> +};
> +
> +#undef CPER_TEST_PCI_ID
> +
> +static bool cper_test_pci_id_known(u16 device_id)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(cper_test_pci_ids); i++)
> +		if (cper_test_pci_ids[i] == device_id)
> +			return true;
> +
> +	return false;
> +}
> +
> +static const struct xe_device_guid_entry *cper_test_guid_entry(u16 device_id)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(xe_device_guids); i++)
> +		if (xe_device_guids[i].device_id == device_id)
> +			return &xe_device_guids[i];
> +
> +	return NULL;
> +}
> +
> +static void cper_test_pci_ids_have_guid(struct kunit *test)
_has_ here and other places
> +{
> +	unsigned int i;
> +
> +	KUNIT_ASSERT_GT(test, ARRAY_SIZE(cper_test_pci_ids), 0);
> +
> +	for (i = 0; i < ARRAY_SIZE(cper_test_pci_ids); i++)
> +		KUNIT_EXPECT_NOT_NULL_MSG(test, cper_test_guid_entry(cper_test_pci_ids[i]),
> +					  "PCI ID %#06x has no entry in xe_device_guids[]",
> +					  cper_test_pci_ids[i]);
> +}
> +
> +static void cper_test_guids_have_pci_id(struct kunit *test)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(xe_device_guids); i++)
> +		KUNIT_EXPECT_TRUE_MSG(test, cper_test_pci_id_known(xe_device_guids[i].device_id),
> +				      "xe_device_guids[%u] PCI ID %#06x is not a known platform PCI ID",
> +				      i, xe_device_guids[i].device_id);
> +}
> +
> +static struct kunit_case xe_cper_test_cases[] = {
> +	KUNIT_CASE(cper_test_pci_ids_have_guid),
> +	KUNIT_CASE(cper_test_guids_have_pci_id),
> +	{}
> +};
> +
> +static struct kunit_suite xe_cper_suite = {
> +	.name = "xe_cper",
> +	.test_cases = xe_cper_test_cases,
> +};
> +
> +kunit_test_suites(&xe_cper_suite);
> diff --git a/drivers/gpu/drm/xe/xe_cper.c b/drivers/gpu/drm/xe/xe_cper.c
> index 10a4085d47f0..cef9b2ce0999 100644
> --- a/drivers/gpu/drm/xe/xe_cper.c
> +++ b/drivers/gpu/drm/xe/xe_cper.c
> @@ -620,3 +620,7 @@ int xe_cper_sysfs_init(struct xe_device *xe)
>   {
>   	return devm_device_add_group(xe->drm.dev, &cper_group);
>   }
> +
> +#if IS_ENABLED(CONFIG_DRM_XE_KUNIT_TEST)

IS_BUILTIN as suggested by sashiko.

With couple of comments fixed. This is

Reviewed-by: Badal Nilawar <badal.nilawar@intel.com>

Thanks,
Badal

> +#include "tests/xe_cper_kunit.c"
> +#endif
