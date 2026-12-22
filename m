Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E58F606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 16:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n+EhcHIs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4788010E58E;
	Tue, 22 Dec 2026 16:36:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 99F6A10E58E
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 16:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797957403; x=1829493403;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=8QMDm653lOqcDvmQf95NVL29cllxJb3rc5uvtvDLmLM=;
 b=n+EhcHIsa9GUcy3tbqABh1grJsMx8zi8psDAzDd9ONxkY3jof3+F+7YL
 LPaSnNDP6zWyYeT9qCoW6Zi6UMCkdayLZEAKx89o4MzIla8vgSym4dHXU
 5UOFdDoBvJmS+Xm3b/MtMR3v9qJfSrkoHGsg/xrq4dGlSx+ZiAhiW26ww
 /KE5ThaMQFw4N8+3OA8blS2By3KJ+5HGBmWkaz+GiFIU0B19cOD8mYL/u
 ZoeJPCjzAiJBLIdQHk7Zj4mENlcq/TbVcXc9SZ0aAzRcuou2abXdp5S9G
 LQ7f5Y2wa5CYQIxybI8YJwQyxmZiM3jEARq6+mRTumg2yNhXPnqaBh25Y A==;
X-CSE-ConnectionGUID: nNVVgmwFTrqDZxzefC6ibQ==
X-CSE-MsgGUID: LPNkmab8T221qMpFPRfEKw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="1025293"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="1025293"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 08:36:43 -0800
X-CSE-ConnectionGUID: uX3wP5Z9QzuYVOQaqhMqdw==
X-CSE-MsgGUID: YTUBLq2OSGu0HkPEK/AeNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19797256"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 08:36:42 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 08:36:41 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 08:36:41 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.15) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 08:36:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T3ubk4wOT0pXpAeW98XiqouZgLC14qPzSNPUmQ9x9jPB0PGgwjN99gTkxSSIojKJIg8bjiTSEMQOtx4KSFP6/l1I66kNdF3IXFm9y4km4qb1OuBli1JL6lR7y11D8/2eWCZGbbg7teGD10WkapU4XdslemvRfsUEa706pEQ+dtsivdN3TbwIfMrnJggCk65LuIbQsTspXcqvc24XkuC38ZPk+29hjy9Pd4eCLNqJQ7Qd2E8OuVXuxrmFO7Kv9bJmCNosXkapY3xZX+Dqka0dv9+B5Sj+XD0bOh0oCpThlD7EQHokRNtY/087VfGYF7RCkQeEUjCzOsD6V/8IyQaHyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W+2BgM6s7ZJHSqcjK9AEXF1YuJRKjOXOUoyVIGv3Qwo=;
 b=NM5dA1G70qIdPP8eJel8KkzQEOIgM3sPfBhZ4a2R/okksQfTp+RMm8Ubz6eES5t8dLNt3C3uys7bVLYOn7UpCkHKkoTz8AJ+7LdZPjQnufoyAMQwUOH9mLa6+IgNR5lhISEhHmknzE3rMVsEMGwURc7/QUHsgXpYDzc+Fff0RauY60llrYhXfeU1Xr4fNVFowmXkQL9o8/JICCGA1AJHTjNa/11ioEhJtT4xFbQWjqCsV+htIAq7UldkwBiAylOhFEpyDEk0SIiKX57oKg3tFYDuBhN2f2hxK/EQ0SMmG+aJZjoIVb9Cf9+NNdTCYbqYdtPE02A1pvDjUzrLVLn47A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by LV2PR11MB096679.namprd11.prod.outlook.com
 (2603:10b6:408:413::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 16:36:33 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:36:33 +0000
Message-ID: <95799ed3-876b-4d07-98e1-779776210a68@intel.com>
Date: Tue, 22 Dec 2026 22:06:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/7] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
 <20261222153843.2172841-12-himal.prasad.ghimiray@intel.com>
 <sashiko-outbox-284560@kernel.org>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <sashiko-outbox-284560@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0164.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ba::16) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|LV2PR11MB096679:EE_
X-MS-Office365-Filtering-Correlation-Id: f481378b-ebcb-4908-a435-08df6049bd24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261009223027099003|261021123027099003|261021121427099003|10067099003|261028144727099003|261022105027099003|261022113327099003|261026140227099003|261102123227099003|261026121527099003|5023799004|11063799006|56012099006|261022075727099003|4143699003|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: OryrIz+LVCWzRYTXvUfa9jBZo+uyoWLPoIAa8mMMXhaVqlvqDNf9lvLiPs9zAZdWsDHl71lDmh52GEt1N2WSDsI3SfFvZImBAt1M6ukcAKQJ+tIYEnpe3HvwgiqpwlgOfAhcdJa2vH6xPzLVhIsYwujDePcIoumcI4uSPL6l0cVaPCJ1MnS8oqaP0v7fTeUJKOP8iP78Hg9pj+39QPS2RznCRqp8ObMlrXa7DV9kRuQIH0V+zw6PF6g0DLwJJNdTWINmQidQe9xbe41CqVDhLYO7+s4Rt6wEd421VZqVI2qV+0EoCN3Nh6+vj52/F5r1eX6HM+SfZ4hKLxnN2tqYikDCKJ+3G7ijiY9aOf7NvBAjdzNL1se7nEU501MAgJtgjeSw9jX2IryW6TFz7zhbxEzROPVVahgfRPRK5c+GswV6UNUOBfLWjE5YzEJ/nw7UGTuEhHqgZy6ANKSp/A2UXf0ZQdH81I5MKTbr8vbSkJoz0LNV0XfZ8Whps1LJEBrRgnHR3Lg1vCtwjXiXgPZe8bbYFkP3ulNVC0OlqZ5mgp4dJgfBHUopnTpo2ErRb6pzBWJ9ZHbQdCvRW9SQV1jWE0yImxT3m98T+YQRcTMgdRMeyXx+ERnkj9WUIHrhpT75kxDB4dOHr/iupRbKWRgQxSKSCvYYchahTve+Ten+x4g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPF691668CDD.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261009223027099003)(261021123027099003)(261021121427099003)(10067099003)(261028144727099003)(261022105027099003)(261022113327099003)(261026140227099003)(261102123227099003)(261026121527099003)(5023799004)(11063799006)(56012099006)(261022075727099003)(4143699003)(6133799003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MnJsUFV3R1F5Vms5UVpzaWpnTy95U2VjSmhPUmxiYnN4QUtHanlWNVEzeWN4?=
 =?utf-8?B?eVh2TTdXM2xMV0t5YzAvZ3lEY0hvQUlJOTJybXV4cG9zaXZXazdJY2xiZEtQ?=
 =?utf-8?B?b0h4UGhTL21IWDVkRmR3RVBrOC9RekZmaTUwaTdHVWtHVXNYNTl0THdzL1c5?=
 =?utf-8?B?bDNDaHZ4cThxVUgvTndYSlpWamc0UStBUzdyS1lOa3ppa29zZExnUmlUbk9j?=
 =?utf-8?B?Y0YvR3pCcGtJYkJ0VCtFbGxsVjVxaHA3SDk4clZKMTR0a2ltVElXeUhETjll?=
 =?utf-8?B?dnUvRTU1RWUzT0IwaVNsd095MnplUHlEUythRnZwMVFQczdmUHJncVlvZ2Vn?=
 =?utf-8?B?K25oQkdTRVFHYlY2SVRpdTA0NmpLZjhBcVh0dFdsS3FUUUVsc2ExL2lnNDQv?=
 =?utf-8?B?aWlXcVdxU0xTSE5EaS9FY2dXZVFiQ1JyNit0UjBjSis2SHFycnBUKy96OGpj?=
 =?utf-8?B?aFBrNkdHUGU0TXk3YUZub2lVeHNuSzgrZ3pKVlhnZFdmT0E4eXJMSnlaL1No?=
 =?utf-8?B?aElTdy9FcHFUckFoaVFlbVRoT2JrMXpCeG1kcWs5MWhtTDh1TVVxWlFFdnNF?=
 =?utf-8?B?dGROdFpvOThHTGJFWk1vMWVkd3RXWUVueU11cjhSZ3JVU1hlM3dCY25YSVor?=
 =?utf-8?B?UG4vOUJmOVlweitWS3ZtUXQvdVo1SkJaeGtPTWpLelJVZXk2NEgxWHNDenEz?=
 =?utf-8?B?SkVHZ1N4Um41Zm8vMVUrNlpaaXRCUDNaOFd0WExZUU1SZUpNTWduL3VqZTUy?=
 =?utf-8?B?MEh6R3hESVdKMHRUTG1pU0Zzb2lNUVkwSUFPZFl5a1Z3N2xLbERwRU45UzE1?=
 =?utf-8?B?dURPWVVqYjZXSVpCVzlzSjdGdklTdG1MODJYOVFybG9tNUxVU2VzYkVhbHc2?=
 =?utf-8?B?T2l3UnIyamppb1FsK0pudkoraTh5ZUNwdlJNQzJhdjNndVZmcmZmUWV6ck85?=
 =?utf-8?B?Qlk2OXdEYTZ5dzV6ZUcvSXhQQ0xJZi9GOEtFSXlIZUtJdGN5MjhSVEpVS3F6?=
 =?utf-8?B?MWU1NGoyK0J5NFJFOEJoMGVWOTgxTUtaMjU1OGxwSGVvNjFxSGwwTlc2VDhL?=
 =?utf-8?B?dkdqTFgwVUQwam9NRUpHU1J4aUx2MytTSlNiYkVyTURhSlo1Q2l4dm1Ca1Bs?=
 =?utf-8?B?aUpuUlYrRDRtUFRuZFZTSlQ0Y1dSVFMxZlY5d1hYbGNkU3IxT2FueVZPL0Jh?=
 =?utf-8?B?OThPNTNLaFJ3UmhCdnc4M3ErbGRrMU1lV2hZT0EwOHoxTloyY1pVc2grdUxZ?=
 =?utf-8?B?VzRqekppKzZ3Vk4yOEN2TjNFcTQ0U3NVMTNoTHpoSUs2Q3NkQzArY0pUbTI2?=
 =?utf-8?B?clY5S01qckV6SFg2ZEQzT051aHJDZzNPS0h1dDhiQW50ZTVzZHQvemNiQzVx?=
 =?utf-8?B?MXN5N3RzWE1XcnlOTi9RbWRweDJpMVdRbTdXUEl6T3VqWGRxbGJreHVUV29h?=
 =?utf-8?B?Z3hHQ3YzenI5M21ZYnRLcmQ4akx3VlRlMkIraXk3TG9Qbmk4Nk9BcUNqaUpm?=
 =?utf-8?B?bjhWaUd0ZnBQamUxelVpamdkNG1YSGFpS3dOVjVvZnNDWS9zdVp4ajF2Mmp6?=
 =?utf-8?B?ZWZFNU9xWXVVTmtzWEJaR1RDSTZwbU55NDlna3Vid0VORzNwVk04UGhtbkRZ?=
 =?utf-8?B?ZW85TDRwRklqT3R4Z3U5enJ4OWk5UVFyV3VOUE9HZTJpc1YvMktYQ1g3aGxU?=
 =?utf-8?B?UXdiclB4akRIRW5QTVN6RWR3bUtMNGhpSS9GQ0ZZWm5SaEFhaUJWaVJpK0d0?=
 =?utf-8?B?enJKNjNFbk5nZU1udjRZOENqZFZjQVNWQ29KOWJwSmZRbENiYjQ1NkNacGRk?=
 =?utf-8?B?M2tQM1FaTTBHUG12aGRuOU16QVRvbU5qM29rcUJaWHpuL0pJbkdJcThPSE93?=
 =?utf-8?B?NTZmZVBGUk02ZXYrZ1FCVkhtbDlHWVpDamsvRnF3TmpnVFVIS2UxSUdMTW41?=
 =?utf-8?B?eDZFVTd6UVY0ejFOZjNsZjYyUDhicUZsb2xBNVBmaTBnQWJuYlR5TVhJWEpj?=
 =?utf-8?B?UER1eVRMK2lRSkFaRkwrTWx5Y0hlQlJlUWVwdmdLb21mRUE2cDAzclZtdDRy?=
 =?utf-8?B?cEI1MUEvM2ZhYTdncTJUdXRiMnByT3RqUTNlQUdQNnIvZUxJdG9jbmNLMTc3?=
 =?utf-8?B?dVlhQktuU01nb2FiTXRnVjBBMXZ4Z213SXBIdHA2dXVtazVmY21STnhicjdk?=
 =?utf-8?B?YjlnUCtXaGQrY1hmMys2a2I1UUdmdWszRzA1MjhSamkrcG96RnkvZVFVYmdG?=
 =?utf-8?B?MjNsTDExeXY4NlRlYmRlQlF2aCs3N3pzNzZ5d0F4NUNuNlMwZDlsZTBheVB1?=
 =?utf-8?B?Qm54ZWZwVjVDaUtvMXpUam5LV2lHNVQrZ1gwQ0JNUi96ZHRsZnQwaWhUdysv?=
 =?utf-8?Q?m/shja0/eG1VlhI0=3D?=
X-Exchange-RoutingPolicyChecked: WQqEBgwMv77kG1N7Ax7Xw3Syc/p4jytpxifiP+VWStxDeez5tGy2+/tjCM8vGhgtdVqb2/uY9a/ml5eEqdsrTGWiUq/MVqvR6FHkbAJt2pBY1YHixFeTT1brryxwoRdQ/JoitKDEQltCr0zj2AhoZo4mNZP0ihmPtuDSTlpHKFSFBjEKbvYr7rmEA6Y73pCeZujV24Qm/nXEdZVjmTsB0H0MMSZRfw5oLlFCWGUhyr78uVznHgl1iYtYPTuxrU7TdUb+/9NzhYLcqClDs6CWfoKfT3nQoxfly/6vgRNNM5K+AA6LHfRzDAzJ3xdPXiaQNDmhsw1Tg0KjIEO7j+hIxQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f481378b-ebcb-4908-a435-08df6049bd24
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:36:33.3486 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P9KWP/dT3rSwtB0sjCdYMF2Xy3uStoPGTnu9+TRHcKhAM5ang2ornhWuOJc0Ssj6TYoQ8P988gaZ6FcUHJMysEakK2c5sYkdPNDgnDqlDYI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB096679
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 22-12-2026 21:23, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm/xe: off-by-one <= in job_held_off_by_preemption() doubles
>   timeout
> - [Medium] drm/xe: unbounded TDR rearms in job_held_off_by_preemption()
>   flood ordered_wq
> - [Medium] drm/xe: job_held_off_by_preemption() omits timeslice_us from
>   hold-off bound
> --
>
> commit a83397dd8ae5053c09ec60ab0cb7c168af280a50
> Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>
> drm/xe: Let the TDR wait out the preempt timeout before escalating
>
> This commit adds job_held_off_by_preemption() so check_timeout() rearms the
> TDR for unstarted or timestamp-stuck jobs until the engine class preemption
> timeout plus XE_PREEMPT_TIMEOUT_MARGIN_MS has elapsed.
>
>> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
>> index 2eb2e9ca34641..2772616fed360 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> [ ... ]
>
>> @@ -1472,6 +1473,37 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
>>  
>>  #define ADJUST_FIVE_PERCENT(__t)	mul_u64_u32_div(__t, 105, 100)
>>  
>> +/* GuC may keep a context off the engine for up to the preempt timeout of another */
>> +static bool job_held_off_by_preemption(struct xe_exec_queue *q,
>> +				       struct xe_sched_job *job, u32 timeout_ms)
>> +{
>> +	u32 preempt_timeout_us = READ_ONCE(q->hwe->eclass->sched_props.preempt_timeout_us);
>> +	ktime_t now = ktime_get();
>> +
>> +	/* A zero job timeout would rearm the TDR back to back */
>> +	if (!timeout_ms)
>> +		return false;
> [Severity: Medium]
> Can a small non-zero timeout_ms flood gt->ordered_wq with TDR rearms?
>
> job_timeout_store() accepts values down to 1 ms while preempt_timeout_us can
> be up to 10 s, allowing thousands of rearms per waiting queue over the
> hold-off window.  Before check_timeout() jumps to rearm, each firing in
> guc_exec_queue_timedout_job() synchronously stops and restarts the queue
> scheduler (or the entire multi-queue group via xe_guc_exec_queue_group_stop()
> and xe_guc_exec_queue_group_start()), cycles XE_FORCEWAKE_ALL, and calls
> xe_engine_snapshot_capture_for_queue() on the single-threaded gt->ordered_wq,
> which can starve GT resets and TLB invalidation timeouts.
>
> Also, because drm_sched_job_timedout() always rearms at the full
> sched->timeout, a large job_timeout_ms such as the 5000 ms RCS default
> overshoots escalation by up to a full job_timeout_ms.  Enforcing a minimum
> timeout_ms floor or capping the hold-off rearm count in
> job_held_off_by_preemption() would bound the work on gt->ordered_wq.
>
> [ ... ]
>
>> +	/* The job had already waited timeout_ms when its TDR first fired */
>> +	if (!job->held_off_since)
>> +		job->held_off_since = ktime_sub(now, ms_to_ktime(timeout_ms));
>> +
>> +	/* Leave GuC time to reset the holder and run this job */
>> +	return ktime_us_delta(now, job->held_off_since) <=
>> +	       (s64)preempt_timeout_us + XE_PREEMPT_TIMEOUT_MARGIN_MS * USEC_PER_MSEC;
>> +}
> [Severity: Medium]
> Does the <= comparison here cause an extra full job_timeout_ms TDR rearm at
> the boundary?
>
> On the first TDR firing, held_off_since is set to now - timeout_ms, so
> ktime_us_delta(now, job->held_off_since) equals timeout_ms * USEC_PER_MSEC.
> When preempt_timeout_us equals (timeout_ms - XE_PREEMPT_TIMEOUT_MARGIN_MS) *
> USEC_PER_MSEC -- the non-LR clamp ceiling in __xe_exec_queue_alloc()
> (4000000 us at 5000 ms), as well as a 7500000 us / 8500 ms pair -- the <=
> check returns true even though the full preempt timeout and margin have
> already elapsed, doubling hang-detection latency.
>
> Changing <= to < avoids the extra rearm and matches the >= check at the end
> of check_timeout().

Right, on the first TDR the elapsed time is exactly the job timeout, so
a hold-off bound equal to it, e.g. the 8.5s compute defaults, rearms one
extra job timeout. Will Switch to < in the next revision.

>
> [Severity: Medium]
> Should the hold-off bound also account for timeslice_us?
>
> init_policies() programs both timeslice_us and preempt_timeout_us into GuC,
> and between equal-priority contexts GuC lets the active context run for its
> timeslice_us before starting preemption.  Because timeslice_duration_store()
> and exec_queue_set_timeslice() allow raising timeslice_us up to 10 s -- well
> above the 1000 ms XE_PREEMPT_TIMEOUT_MARGIN_MS slack -- a waiting
> equal-priority non-LR job can still be legitimately unstarted when
> job_held_off_by_preemption() returns false, triggering a premature GT reset
> via xe_gt_reset_async() that kills healthy queues.

GuC does run the holder for its timeslice before starting the preempt
timeout, but I'd rather not fold it into the hold-off bound:

- The timeslice that matters is the holder's per-queue value, which the
  waiting job's TDR cannot know. Covering it would mean using the
  timeslice maximum (10s by default), holding off every not started
  RCS/CCS job for over 18s even when nothing is running, which is far
  worse for genuine hangs.

- It is not a regression from this patch. Without the hold-off, a job
  waiting behind a queue with a long timeslice is already escalated to
  a GT reset at its job timeout; with it, it is escalated at the latest
  once the preempt timeout plus margin has elapsed.

- The class default timeslice is 1ms, well within the margin. A queue
  raising its own timeslice far above the job timeout is choosing to
  hold the engine longer than other users' jobs are allowed to wait,
  which the existing job timeout already treats as a hang.

So this patch is kept to the preempt timeout, which is what the 7.5s
compute default changes.


>

