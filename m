Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B43606A32E
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 09:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eI6wNWOV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BAB510EAE5;
	Fri, 18 Dec 2026 09:18:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F5B410EAE5
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 09:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797585486; x=1829121486;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=LGAh+WxIZMa/hoc+hPljgoDg0hAjSA3oNZa9z9rpkOQ=;
 b=eI6wNWOVA/J9+Yz0A1gg4F6JalXqe6dMomdVs+Gtcm1UJ5DgnSMrANbi
 gQjBDMArsBJ+2DFoqn8LpOop53aM/5mJuLhVO3M4ZdUKDrMf+RKd5XSxv
 fh0XpOUC5YYoA0VYYGr4xXaZwPFmP3UznkLLVuPzldIzrVTFLi/q7i0TG
 Qf4eG3ki4KFDys1O4K3UwXGce5zDF5WPznGA6xvQPPCpNTbmGPPAtJ2SM
 UDJvFUeWdFGo8Ky3wYpBKQnSOQGwv2oJbXDEyHo0/3dtmmdatucsrNTbR
 kc+C6LqKP4hWvvurIqxO9OdtvQOMO8H8qh5e2Ag1hEgphCO06ATrJ8t9+ g==;
X-CSE-ConnectionGUID: dQ2j6/RfQ2W9UxCNdAK06w==
X-CSE-MsgGUID: Njk34qT0RXKgYO+yAhMJ3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6745814"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6745814"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:18:06 -0800
X-CSE-ConnectionGUID: aKXcRc/ZTlCGo1LktXeALw==
X-CSE-MsgGUID: 7lO5qvixTtSOnAHqJTOpCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19645346"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:18:05 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 01:18:04 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 01:18:04 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.51)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 01:18:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GbHLke4U1nI7BGmdTG1r5mRsyB5oyaNpgYZ1ufjija+reOf9Uv0Avx5fmWyojyxUysKrO2aqDlOPsM7Ps0hOlq2jVayf+yfc8IXEfA1Pt4GUj5xBGqt9sCL/5qZCTzhlxZJyC6FIEVV3eheT0m9Cr8VOrMHrWH618VdkJDiU59+RC12FUkMkc7/oCWQlizWeNdP+ROGGyaNUZUDUe1EJn0CqAk5+/ZdSlQIwJTluXdKcSwNSQxKg8zwfHBosqxzuP3qn+rtPhKNotpZW0UGTD3QDuhteptRGsWalvoniYWM2wIdHmPHlJuA95jhZ2Cyr3n63i4yJo9uWNvdX12Gx1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LGAh+WxIZMa/hoc+hPljgoDg0hAjSA3oNZa9z9rpkOQ=;
 b=qg+tu52hUZdrYZqSuaAYcYFbwWl2piOfyuZl5Z3icgKj6l3Wbih3j6HOk1uCFj55nwkXfCmK9g5h74lstnQbcA1TWomH5oG8FwAAaicDAVqnJuGPPRrqiwil4oUAr3yqgaapGjk7Z9Uvl8CEz7lK1GtnhdfYJlg2UMn4MHLr4+SkF8kbh0KMC/JDaUFge4ULXBNLKnGVB+O1U9LxYqFhSjRagRRMWfExS2rm7wFOTlFuilSnnwjaHpa6HLgq09Li4wq7hNDqCgdkjHfKy0yEdxXsyCkCVvHZWuFJSmgWtw+gssoK6NP6SengUUxMcoMTIU1rDfYW/fBnCGbLVgNNvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by CH9PR11MB524908.namprd11.prod.outlook.com
 (2603:10b6:610:333::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 09:18:02 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 09:18:02 +0000
Message-ID: <c09370d2-d107-4e04-9870-7c64bd912469@intel.com>
Date: Fri, 18 Dec 2026 14:47:54 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/svm: Limit get_pages retries in the SVM page fault
 handler
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>
References: <20261217131208.1397925-2-himal.prasad.ghimiray@intel.com>
 <ayRxBv0S8H6PUqaV@gsse-cloud1.jf.intel.com>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <ayRxBv0S8H6PUqaV@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0142.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d2::16) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|CH9PR11MB524908:EE_
X-MS-Office365-Filtering-Correlation-Id: a492cd82-5cd8-48f1-1605-08df5ce7d0e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|56012099006|4143699003|11063799006|261009223027099003|18002099003|22082099003|261022105027099003|261021135927099003|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: D5MMZZxEXF/EIq9rU1hhLGhfFATk3cL96XzIcsQw/c/7lm35RDPIr5nBHSpoQg18T5zKGkS66l2pvZFlIAf7PliMFxf7Q1AiznYjU6Mow5D7aS3R6PBV6JmFNLysZekYr+a7q+ki+z1rIjpce1rlIp26pI2Ro0UCJQxPKi7bY7NEiEiWv6fILBhgZ1zhgdE4gEGDRHs5EIGsOPfZz1IEl6nAQ/N9BxmYcMeRSOEqZmEXM01WFOZjPyCXKkXVF7eYZQjIxT/z4CDKQB8UHjEoPFSYHOwhxTuynimkYdl0OXL1p4a9Nz9xUPC47LbkEvWr5uXHxgNyWT8P34AqYzWQ7Zwdf6JxOJ2GgY+wPlsvziXStkqZfF2ioxWQoum72OB0LQF+YGJIAGYQfdABGnwrcqQywRzjLIJvNHYZa9MuV2OsyYQBPJOlZBeVojS6C/Hrcb2ZIQfMBkVp4LbecBB4q1mOGIm6m++LY/fBVR5cN6X3UrrBeb7e/kBkDCGFp+oPpv3E/cspFCnqiPbfNv8hoTR4eq42jAmUPE6QeP0ZMHrZsgD/wVsWyY9yxIE/+Tp1wVXZBxrdRg1owV5LWHE3MWWLGzLrcT3SmDTd0pnxmcF8uUIxKD/I3CHGY1Lik76jbBGgFyxCuAJDovchTQSWeUMFn7dOAEHc+L55baUiJ1o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPF691668CDD.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261021135927099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261028144727099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cW51dHNBNDBGQ0N1QzM1QjJsMHNIWExXS25nK1F2R0F1R2JPZG9qUVpCamVv?=
 =?utf-8?B?VUhBWGk1RzFybzAxM0RLMmxWREdFSEltcnZjcVNIQldpR1M5NklyRW5rUDlt?=
 =?utf-8?B?bXVYOEhWdmJhSlN5dXZsY1FqNTJWR3FqQnJlK0l6cWtiN1BGc24xRmNRWXZs?=
 =?utf-8?B?U3pqcGpnSHVIdEkxckxIaTdxTy9XNlBkSW1FK05SRk5TaGJMTEZUT1NDZW1W?=
 =?utf-8?B?ZTFpNjFMNE1vTTBDUis2T2hKaGk1ZGFodm5NSUMzdkVZVUNmUktRTGdTeGxC?=
 =?utf-8?B?Vi9mbGtKbG0rMHJDbmVZMHlyMWl1Zmc4ZTVtZzdUSlR5cUw2MHhVelB5Rmd2?=
 =?utf-8?B?dHQ0bnpIazFJQ2VjSnR4bmpRV3VKVnlXK2Z2NmN0YVhRblpmUjBibTBBUUdw?=
 =?utf-8?B?V1RpNTFiQ3MwcWlSSEthQjEwVm1PaURuWE5XeU83Ynl0V3l4SHFBM0J1WVZx?=
 =?utf-8?B?cEJLbFl5Z0MyWjFyS1k2c2xWek9EdTdzM2kzOUlqb24ySEFKNHFsL1FLQWZp?=
 =?utf-8?B?cGVxcGN4Y3Z1OWw2RDdrdkYvejl3dTZqR1ZxOEYrSGM2TkJCYTlhT1JXb2xY?=
 =?utf-8?B?eW5GL3lZdWFyM1p4L3BKRWs1Y3UzNHN3dXRyZXR0aG1RbEhzR1hvd2VqY3R1?=
 =?utf-8?B?YWw0YnR5TWVWOWtuU3o5MjNjNEttTkEwSnUvU21yVmszeS9uTFZkMHNhd0ZU?=
 =?utf-8?B?MUR2RVlLREZtYlBtOXgxZHdZSW5ER0tIcVJaNHpmcmNNMHd1T2JqRmdxRzI1?=
 =?utf-8?B?ZWZNUFFlTUNEYldHYmZWYXg3VG1tZFZyRWRBTHdaaEtJVEVFeFA3WjVMeWNT?=
 =?utf-8?B?Q3NsSFRXWXhFUC9UcDVrR2pueHU5d2NCb3htT3NwdkI1UnB5N3FTOHR1eDMz?=
 =?utf-8?B?cHE1RW9WbU90SXUvNmVyL1dCQ2RzaDNEOXFmTHRoTmVMSExoUkpGcEJYSnZR?=
 =?utf-8?B?a1lkbHhvUG04UDJTVTJGMzhqaHU2c2RVTk56SC9aT2NGbmtkM29ndm9pbExp?=
 =?utf-8?B?VkhWdSttWFZkT2RCNENzMzByeTk4MlFUc3l2MGFqMThQaU9WY3lEU2dGcm1s?=
 =?utf-8?B?M2RBc0lGY2RPSVVXZTQ2Y2pBRS85cGxzSGtYamwzRG1rUWxuS1IvdmNCbElJ?=
 =?utf-8?B?bjd3ZStuWk42cXZRS2x6N0NnM2dwbWRkaVBTL2p0bFlyL3pGSHdjNmt5MUZR?=
 =?utf-8?B?UE9tSzMvTitRYnFjZktnUVdFRjhhSld6OS9vWkRzZ2JBK3g3dDdNTFJOdml0?=
 =?utf-8?B?NEFJamtqQlRDR2tQWjRSRTB2SldlM0FycUpoWU5JVmJqWFU2UWlyemFJREVE?=
 =?utf-8?B?VFdIc0FyWFRYR2dBNEFZQWlMZWJmS3BsNmRjQnEyNVN4N1RkaWpIZmc2Nnh0?=
 =?utf-8?B?bkdsbEpJMGMyYmxGbUZZczhiaG9XeWtabU1NR0pMRldWVHErWVBPUW1YNEZy?=
 =?utf-8?B?dWQ2aEdoMFFqaU56Q3YzRnFSZ3ZXR2tQaXRvTDVGTTJGd1dUKzZmYTlCY0FX?=
 =?utf-8?B?T013ZlpZMy9nUkFhYnpsTnowZ2xBS1pWa3FhZzRGSjdlNjhKYzhGV25ycTRD?=
 =?utf-8?B?WkIwN0NKTSsvWFhVSFVWeGpJL1RnclMrcCtOOHRxM1RzaUpRRkhNYlVkQTlV?=
 =?utf-8?B?V3BaNXB2RllTVmZRQUUwRXdaYnhkOWl5Rnc5RGJGeVhsSjZQNVQ5TSsxUXY1?=
 =?utf-8?B?amdsWGlaVXVoQ3Y2eHlUczVGK1U4TkxGN1VySkdyNkNQWllqM2lSd3p2M3lu?=
 =?utf-8?B?Qkd2cGpPVXhWQlo1TTVZd1NoOEVNSkROclV3dnk2Q1h6cWJ5bXgyVGZuS0tQ?=
 =?utf-8?B?R0paZ291dTVucVAwUEdSaTdkaXB3VENFeXBqU0ZVYWtoRlJRZHdicitQaW5B?=
 =?utf-8?B?VWtVRXdQakFGR2RQZ1VZODBFZzl4dXovLzMzamdIU3dtR1hhNlhLNUQ4SmN0?=
 =?utf-8?B?YjhpRkQ4YXNUTmZkM1gwVlFhM3NSUER4NHVYRDgrUkVDZDY0azdMTW9YTEFi?=
 =?utf-8?B?b1ZqWVlhVUhxRDJrcGtUWTlRNnhMU1RabTV3UFROTUl6ZkJnWThxZHRvRkRI?=
 =?utf-8?B?NTFNRlg2ZStvdERvY2hsa3h0Q0pweEZmZzcwWDRnTVFSUEZ0dE8xdjVTNE91?=
 =?utf-8?B?L3J4N0J4QU4wOE1LRWQ0cVNHTEJXSlJCazBxczArVHZ6V1VIeTBISksxYUln?=
 =?utf-8?B?MS9qL25Kd3VJVkFrOHVBeXR2RnhVckZBdEc0UVBPWHd1bjFuWkRNRjZ3eXlE?=
 =?utf-8?B?VTdIT2xuTUExcVI1UUNwb2lpM1V1UnBoUHVtcjhxRk04c0VocWZ6UkNwS1FD?=
 =?utf-8?B?MWlyeG8yYlQ0a0xWa3BucVJ3dm1xb05vYTV1Q3k0V3ZSb3ZpLzByMGNmYVVm?=
 =?utf-8?Q?EpJU6p+k/ttDSKNw=3D?=
X-Exchange-RoutingPolicyChecked: ViMQQ408+IwsPr3ZF4ee22utR/KPpqVgL/bNrQbhkQkdTpi4w28+bq40GqwiJfBwy0LxY2HADsREvePZEmtpTjc6xKJ/DiKc6m5lao8ELYDmYT+fZxmzAlzP7JgxNV542bRKzbZQf83wyRD6KCw5XsA7IU03QfxXn8CMOlMVm3J+R/TJCoblfG+Qsaxhfm13aETkFxpB3gFv+GhrNxFgBcbSNHrKbVj99bsF8QfB/knNfJZ+WeO0HI4LoQmSK6Ax4gs/1clOxum1deoSTWkWJZIFaEyLtcOD81xNSLcC9HwrBeX50lXZL8RHPu6B/UgBNNTBqiTAFwvsyOEQuHYmrA==
X-MS-Exchange-CrossTenant-Network-Message-Id: a492cd82-5cd8-48f1-1605-08df5ce7d0e8
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:18:02.3965 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /3duUl/xS8WWt4dMO+c95COdpFly63M5TdzL4XDNcDmJfMgX1qhrCMBD+sHbkj6ELf/uzbBc9ZUrvPYDy0pWv+jtGXUIBZB7JKXx9e+haDA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR11MB524908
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 18-12-2026 05:02, Matthew Brost wrote:
> On Thu, Dec 17, 2026 at 06:42:09PM +0530, Himal Prasad Ghimiray wrote:
>> For non-atomic faults, __xe_svm_handle_pagefault() retries get_pages
>> errors (-EOPNOTSUPP, -EFAULT, -EPERM) with no limit, because
>> !ctx.devmem_only is always true. Some of these errors never go away.
>> For example, a writable MAP_SHARED memfd that is truncated to 0 bytes
>> returns -EFAULT on every attempt. The page fault worker then spins
>> while holding vm->lock until the process is killed.
> Do we have IGT for this? I'm guessing clearly not as we would've catch
> this one. Can we add one for this?

Will add it.
>> Allow at most 3 get_pages attempts. Atomic faults behave as before,
>> because migrate_try_count already limits them to 3 attempts.
>>
> I think this is reasonable approach.
>
> One this I noticed is we don't have xe_pagefault_set_error / mnemonic
> when get_pages fails, we should probably add that is a follow up.

Sure

>
> Anyways this LGTM:
> Reviewed-by: Matthew Brost <matthew.brost@intel.com>
>
>> Fixes: ab498828fad7 ("drm/xe: Add SVM range invalidation and page fault")
>> Cc: Matthew Brost <matthew.brost@intel.com>
>> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> ---
>>  drivers/gpu/drm/xe/xe_svm.c | 5 ++++-
>>  1 file changed, 4 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
>> index bc6902b5bf57..0a2e2f847f16 100644
>> --- a/drivers/gpu/drm/xe/xe_svm.c
>> +++ b/drivers/gpu/drm/xe/xe_svm.c
>> @@ -1289,6 +1289,7 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>  	struct drm_pagemap *dpagemap;
>>  	struct xe_tile *tile = gt_to_tile(gt);
>>  	int migrate_try_count = ctx.devmem_only ? 3 : 1;
>> +	int get_pages_try_count = 3;
>>  	ktime_t start = xe_gt_stats_ktime_get(), bind_start, get_pages_start;
>>  	int err = 0;
>>  
>> @@ -1384,7 +1385,9 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>  	/* Corner where CPU mappings have changed */
>>  	if (err == -EOPNOTSUPP || err == -EFAULT || err == -EPERM) {
>>  		ctx.timeslice_ms <<= 1;	/* Double timeslice if we have to retry */
>> -		if (migrate_try_count > 0 || !ctx.devmem_only) {
>> +		/* Bound retries: some failures, e.g. SIGBUS on a truncated file, are permanent */
>> +		if (--get_pages_try_count > 0 &&
>> +		    (migrate_try_count > 0 || !ctx.devmem_only)) {
>>  			drm_dbg(&vm->xe->drm,
>>  				"Get pages failed, falling back to retrying, asid=%u, gpusvm=%p, errno=%pe\n",
>>  				vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
>> -- 
>> 2.43.0
>>

