Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FE9606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 11:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NHUQsQ9R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B45C10E9DD;
	Wed,  2 Dec 2026 11:01:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 357251120C1
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 11:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796209298; x=1827745298;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=JzvaiX/6sI7CgMkvBJXRruu2pk+shmIy2A2dsexUcq8=;
 b=NHUQsQ9R2TwBWuwufyE4nrXpbE8A1Q5kdF6PqwZOPaNmeoiQwRaxwaRX
 QCD/vXwO1Ju1viBqqGD70yHzEOUcQb+EjMh2WzYUn7NJsSYhvgeDaThlv
 RxWcvwYHH030nzuGstrXaq1+5uNBiH8z4XrzbFJrnlzAvzGx7SqZ73Dky
 PlQPcxJkENIKIT0ONk2ILFGurPxWHb4gK2M2/YmApjvSZII8QVCY7G9sy
 s/lYv9tZWVpWqgGPyS7YeTmDHb+mSyLJi5reBxfwM5UQEFg2dkRVnzBha
 m65HmCnDa/MbKcIAQBJPNPRp8PjSlp9Y6Z42A1EuO+BPbwmZilAxMLT02 Q==;
X-CSE-ConnectionGUID: jOAqmd0USi+esnrxH7d17w==
X-CSE-MsgGUID: 3+om4I+3Q+6oaN+quTaBag==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5008883"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5008883"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:01:38 -0800
X-CSE-ConnectionGUID: 1tYLW4OQSnuScZ/gCYEKaA==
X-CSE-MsgGUID: iR4jYeuhTcCrdv5ywMLU7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13438920"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:01:38 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 03:01:37 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 03:01:37 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.36) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 03:01:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oz+GBRIsPpI8ykbxguyd20HK5FPAz2/SHj3U6Xu+n1PKndVOagDizh0C+hdkwC9vLJ+hjHZUqG1dQUOg/AYbOYHAXch42uqNRZtFfuaRPQaevj0EOldEGi1Jo4i24aiI5eYCmsL9y/touTtte8+B+3X6N8D565xvY4wcp3chzG5Zzt/QlHltUreQX1t5FwndVnitCOvcQ3AUx5+HB8IxFyeaNINwIFpad6KnbIt1XEhupjblsGpfT7lTUtvdS24lYUAaLodXvTUQKunnv51AzrIPdC/bTk5fno2SpNqrzDXsuxC8MmxZ6saZZs9byy7jEAK3BpiduZcw3r+MB5wYIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JzvaiX/6sI7CgMkvBJXRruu2pk+shmIy2A2dsexUcq8=;
 b=pvjW1Ipeev7LrAO4KTnu/YdHcs2l/iBN3MWNKkUV0xhfQWXuEImz2HyWikxf+xzarXAhI8Q3h012HqC8JEQDFpJEGcLB7KRR+A0KgsL6feyJs0iFkVtLrRHgObShftkSZLvZFsDOrgY7cUhR/1dlBefeIRCYC5EOEu0ziv9QwUYEzz9zOLXndgpZ/NeoH9jMqIdxy/rpL1c3aOdZLYichNsUGtiqQc0MjOqJxLF0WR5xDQfb5qS+DzoSKct7J0u+QIWf/24i9DUZyQ+k55m01ED6fuPFI4NDK7QENC/DCvvgzSvu82x/45bNdCI0R0BUtBPR9K83U9+jbJv0F/GEHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by PH0PR11MB5143.namprd11.prod.outlook.com
 (2603:10b6:510:3f::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 11:01:35 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::e283:e6f3:ad9f:998d]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::e283:e6f3:ad9f:998d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:01:34 +0000
Message-ID: <20daa527-8683-47fd-a8ea-49e29e27b53f@intel.com>
Date: Wed, 2 Dec 2026 16:31:27 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/guc: Restore TDR timeout when resubmitting jobs
 after GT reset
To: Raag Jadav <raag.jadav@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Matthew Brost <matthew.brost@intel.com>
References: <20261201180419.3211018-2-himal.prasad.ghimiray@intel.com>
 <aw8Q8qM-98CbMhKz@black.igk.intel.com>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <aw8Q8qM-98CbMhKz@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0281.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21d::15) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|PH0PR11MB5143:EE_
X-MS-Office365-Filtering-Correlation-Id: 61c60d41-35ef-4ea4-c171-08df5063a10d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 477BYj2yJkT2ovHnOoSH192nQ2Rz/stKPSbTkvpiFv7JvcVwH9kB2YmYACoRu+EyKY/AALV7EZEtke0Td0JFilrjeopUYQAlXbk/AglZJZfA4dP4UMXLZKacBxI79RlxbAiZxsn5MggrTir7I2GGgexv+rBSwgjxfbgwKCrZtaZp5GOgxhAMjSpCZjbqbN/ES+wC54HPLBgXeG79QAKF8YzsQ0EFU6sHKrSUD3JyGlcp9T/i95s5peW6trP862GDr9qJSwdEfkHSY7mpNAhCTucIucFGP190+apOpSBFMcBmAu51lzgPnjHhW2ztOZnrZXSNCACnGwbiWhWoyRZZAmJMbllQHDqLZHsS8HszkIxfgWGqV1tQ0tdNAIGc7xWVf0oj8+moSldVLfk/4kra0ClIW4hu9cVAl1vzHS86jliPv3e/l9HpG5Xvuky8pPji+jNWYrugdmHXHrPTA7uyF40sYiYsYGezr5MfzvTQqFcBwxZWZ45ARqEKQ9+aQ38QWPyi4mLkzz1ol8NsQ3DGt0UxScoIvirwXfPxh6C18hOEo6SfazPzH1ZapYX1EmN1dO3AIc90KfUNGS22TuVFh6ZVAt5MvK2cV7vKetKAQt6Yc2Q1ETjSryU4D0s54Qj9y0STJTZEvQuz9grOyzDMoL26JI8kc3MFJZa2pi+lVAE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPF691668CDD.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R2FhS0thV291VndHbkJEZE40Uyt4M2M2VkdpRFJIUnR3dE4zRXVkZVJMaThp?=
 =?utf-8?B?aFhYNHA5cERtMkRsTUxSdXNESlBsT0llZWgzUXBkSUl2T3hXMnJsQU0yT2dN?=
 =?utf-8?B?U3cycUNvRkkyNzB0d0lZTGFiNm1mbnQrZFh1Y3hXaW9GaWFFVEFGQnpzMnB4?=
 =?utf-8?B?OHlwNlZBd29CTDFxS1l6NTN3V2pjZm5HT0Q5S1ZwdVNlaW96MVB3Mk83aFBj?=
 =?utf-8?B?RWUvTzVRTzZ4VllGSWZkY0h1alVnaU9NaHBGL0pTVldPbENySkdSOEhIczhY?=
 =?utf-8?B?QSs5ZTI1OUFuN0NsOUtWL0VHL3F4T3hxVC9HVk1rNXBESDBGS1l0c2ZMUllp?=
 =?utf-8?B?cFZjdXA3VGg2WjYxM1htNlVFZzVkSU8xczF0WVg2Q2g3b0Q3TGgzWitDUmxa?=
 =?utf-8?B?VWZXUFAxem1OUUxCRjZoS2M1cVVFcGpjY1VwZXFZbFVDaFF2cUVRYnZ4SmJi?=
 =?utf-8?B?RFMxM3h6amE3dzJNMEVReVVBVlFObkxmcHdTMmsrNnIwMHdQUko2U3JRc0p4?=
 =?utf-8?B?dnlRSVp3am1nWlZVS0VqZXBuVlJ0aVJRUDVkZTRBaUthMWM0ZCtZc1F1MWxt?=
 =?utf-8?B?Vm5FRklRMFBCbkV4WVZvd0JadTJSVDdoSW5NU1RMVXFuZUlYakVENVpxMmcv?=
 =?utf-8?B?elZUMHAwZjU2bm1CeDBSTVpKc29CdHYxRE9YL3Q0MHppeHh6eWhZa2V6a0tr?=
 =?utf-8?B?eGlNcHhUdUtZc29DQU0wNDdxdVU2NXZndDA1TU85bVNOYzBmS0R1eXExWWdt?=
 =?utf-8?B?ZEozQzhqbWw2eE5LNzM3MEEySDhkWFlVSi81L05qY2RUekJ1bUNsRjNuQm9H?=
 =?utf-8?B?U3g5Sk4rTE5xYXBNQnNZclkyaVdJZkk4cmNNUGp3MTJIUVB0bHBuN1p4cy8z?=
 =?utf-8?B?MG1IeEIxWkhMZXNXTWdkMHZLU0lXKytVZUhsTzNtQXdzYnNVd0tWVmR2STV1?=
 =?utf-8?B?eDZkNFhiOG1hM29mQUV3cW4yMEJ5djNYTUlzOWhEaVlIUjFMSjE1OFFaWGZq?=
 =?utf-8?B?eHFjSWZsWmFDczlPVEFHdGNad1BjaXFacmhxc2F5b1daaXZaOGtzanhqaGxD?=
 =?utf-8?B?OHJqZ3RZQ1ljVlBleUNuQytLNThKc2l2YjRsM05vZGNidSs3ZFVjTW13QlpG?=
 =?utf-8?B?OFpZaWFtWjc3dlNEWXpONDJ6ZkNGcjUxbVpWTy9EaTRJcmM2WVBGSnhvcm1I?=
 =?utf-8?B?OG5LdlZMSkxtaDNPMDBLbUsrc0NPalZBMHJqVC92aHVkVmdkVy8ydGZzQVho?=
 =?utf-8?B?K0w0OWdFcUh4cnNXZk1jTUlEM3JGZnhmQjJ3OURMODBKbVIwcTZ0cDAwb1hT?=
 =?utf-8?B?R3VhV1pldEJwZjhwcmsrVGNiYWRxL3VsVDJNbitFUll2RGVBTk1wWFJ0V2lS?=
 =?utf-8?B?Yk1OR3pSUnhoZXpZMEx2SiswNVdaZmRscllkenNjZXppRVNEUXVqUU1BcjBI?=
 =?utf-8?B?bGpmYU9na0g5d0NKalVWN1VTMVZtQzBIb1B5OWZwanVNNGplbVl1ZERCeG1L?=
 =?utf-8?B?dDRZTGhDTGVyWTkwRkpPd3RMK2lpUUFDYjhWZ1RNZ25jeHVVNHdnb0NLWGN0?=
 =?utf-8?B?aFJWWTRwdkk1VGhJR1d6eDVjSDZ4Z1lhNi83bG40eWRPaUE2Y3drcE5VUlpo?=
 =?utf-8?B?cWhwZzFPbEh4WWI3OVNuamx5SnJjcVpOK256VWdzYlJSdloxamFBZC85RlZp?=
 =?utf-8?B?K1BiZFhDRk8yTGFWd3RYZ2N0UzFnd3NRV1lMOENYektmd1pKcDNKWTJKV0Q2?=
 =?utf-8?B?TFFCcFp3VDRKQXJpY3J1ZTJqaVV5Zmhncmc2RkJ6T0hhRktZdTc0cE02ZmxV?=
 =?utf-8?B?b1QxNXNzZkw4UngrNzBrWDJtczAwQUdmbXZoNnovN3YwZWZYK3BsQkdZenBF?=
 =?utf-8?B?STJqb04wbWwzTlN0ekpZMGp3TTlRWHJRZHlPSGJoL3pZYytrSklHUlhCUVZX?=
 =?utf-8?B?a20xa2RuNHBpMGFVZm9OWEV0dUs5M3JaQXlRZnlPbjhJTGpjU2RKWnRKZWQ5?=
 =?utf-8?B?OVM2K0wwYjRiN21rM1VuTGxxUnVGUWhjYjQyWDJUTk1tNHFyMUlDS2cxTGNw?=
 =?utf-8?B?K2UrbE51MlFKdDNIM3c0REdKMmVWQlJyZFdXeDRYS1ExaWQ5S1hzenVkZzRI?=
 =?utf-8?B?WlQzZ2lHbjgzVVV1V21GN2ROUWRNbjRxUHNOeEtlS05KWE1LYUdZczhWS05l?=
 =?utf-8?B?eXBYK2o5UDBuM3RmMWZrTlJ1VmZiV0JDaXN0c3lKZE9tcDFrVWlKcjUzUEtm?=
 =?utf-8?B?TTNPY2F1L0F1OU5Qa2FFbmZOeW1mSlgraWxUWXlxaVJlMUdjMkFtNXZ1QWQw?=
 =?utf-8?B?dmRvYzhqZ2JZcXl1YmFseHA3TERpcUYwOHpDZ1ZKWWluWHl0b3gzaldEbjZL?=
 =?utf-8?Q?CCdwWZEbrZ39linY=3D?=
X-Exchange-RoutingPolicyChecked: Qrk2xv1P7o8b/QifcPG+RipMc4GyhSrmFqNRKI+Cm0t7XCv5LwxnhycqNpefsto6QaPnzKt334M0+ZqGcuIOzARS0AxjrXLD6Eun3hVDRrI+tQbiFU4NyAEdZZilYQcLX7sfFtHRT+FG/YHeUijMP/8mTqQgF9vpp0ND0OuPd58bvtFqF7QnIRtaGLPnZ169tpUKuumm3UBK669VPN4qHWML5SbqwLwz2qauc9ADtCK7jTsBjcrPvPCOPuD4YhQYsvW4rrim3wjKUSMje+MuIYFTa3tQFW4fxWo40ndrVDoQmkTrsprBgy4Q9Gbb/lSaFhJb0CXLDc+vNqdb0LnWFw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 61c60d41-35ef-4ea4-c171-08df5063a10d
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:01:34.5854 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TzNrfSWohvvIBzrd2WuKfpshnFedxqgGMxR74rmDHJ4lYV1ssBe6HNMD2zl2ysc+lRUONSvEYw0skmGtBoVMJa8vkVekPExktqDeFC9TC9E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5143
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 01-12-2026 23:54, Raag Jadav wrote:
> On Tue, Dec 01, 2026 at 11:34:20PM +0530, Himal Prasad Ghimiray wrote:
>> xe_sched_tdr_queue_imm() permanently zeroes the scheduler timeout.
>> Kernel queues survive a GT reset and have their jobs replayed, but the
>> timeout is never restored, so the TDR fires on the replayed job
>> immediately and burns its retry budget, eventually wedging the device.
>>
>> Restore the timeout via xe_sched_reinit() before resubmitting jobs.
>>
>> Cc: Matthew Brost <matthew.brost@intel.com>
>> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> The fix might be correct but xe_sched_reinit() has been introduced quite
> recently and I'm not sure if this would build on stable kernels.
>
> Raag

Valid point.  I will drop xe_sched_reinit in next version.

>
>> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_guc_submit.c | 2 ++
>>   1 file changed, 2 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
>> index 3b8c0e84d632..0a209fd8a906 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
>> @@ -3157,6 +3157,8 @@ static void guc_exec_queue_start(struct xe_exec_queue *q)
>>   						     xe_lrc_ring_head(q->lrc[i]));
>>   			}
>>   		}
>> +		/* Undo a prior xe_sched_tdr_queue_imm() zeroing the timeout */
>> +		xe_sched_reinit(sched);
>>   		xe_sched_resubmit_jobs(sched);
>>   	}
>>   
>> -- 
>> 2.43.0
>>
