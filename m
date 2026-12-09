Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8C6606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GeeOp8dc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8440710E546;
	Wed,  9 Dec 2026 10:07:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF58110E4C3
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796810848; x=1828346848;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=zggEJkw7LBJXEEqwAjOH+ZTBpdlc5AERvFQT90Kcdf0=;
 b=GeeOp8dczRi8Z+HMGOTWNeyQhq/QXSCtwFToe3RgXggSIpuXYXdtJjgp
 8yIqekSMblY/ZjwSd0V9/UYN8wGWgX5l50pQDbog5uh8QQZAGkYUDKULI
 bkrKpBR4ngPS1zD24O8/WyUYUF7SWFm1JE2iMi2DrZZ9XHGuR9FgyOYwx
 Ref05GSEpYTFXs5CuILMcsXPl25RAdg+Nfop96N0do+num0EU5gllH8Wz
 vj2z5II5curz2vwog2AodYUkaTpPStISE4ZHXKVUr6utoL8CgdpsVHBXW
 5mUki3KSgY72LdyVbxFUTQp2Nd4zz6I0bHvqzZA2LQla8OPwUyh71qqoj g==;
X-CSE-ConnectionGUID: AF7RTUbBSkOhxyriYnFXIA==
X-CSE-MsgGUID: AX5whQulRamKOu/OU8/HuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5699223"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5699223"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:07:28 -0800
X-CSE-ConnectionGUID: FwXO+x/fRs6erWAlZRsqvQ==
X-CSE-MsgGUID: nHwARLq/QzeO37q8TJcGJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15133139"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:07:27 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:07:26 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 02:07:26 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.24) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:07:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lJM0H/WO6xgbIYuc3PSCdOHDNLPzEYzsKtbJ/NvcfeChmWtXUf4+vfKU/DbWVzsip/PufY6HVcCGb0F7qE7B6PfCsrKDrdXNoxptf9yST6v3gF07gD+1A9yQv6/tixzPu09REzVGfnZGotDHO9WI0wrgH9hKwyHwZUefoUydYYaeZ9YUStgZ9AQnG0StAWPCRe/f+7R9OiM2d0kMEDa2FzRCV99r7H51eZGmA396Q0W5yiguMtlwHcLFrEmmucXvElxmWjHvRDW9Uq/PiBWBcDxJnB7juR6cAZBCVcWOzeI0KtfRZumP1v30Qvb5HUPdWtsFhUZs3upEWPzxNIJQBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zggEJkw7LBJXEEqwAjOH+ZTBpdlc5AERvFQT90Kcdf0=;
 b=e5N4O3ct0ssJPP8oO/lKYuJFtrCeiwCgczaV4J/VPymNdvA+QQqBH2zeV/ImudGCfwkPa+ORzTnblb8OF4kebLMDVUlY6Std1+N1dgdoKdkEV3VEytQm1cyF5rDIIFN8pbc+lpeuUHQJM8sVihiVPHGRCePNEjdjC7N+u0aa16DhwvVyr7XmXTXPbp0YN1AAAuT5O4u50UAtvax2O00hWmxe41INLyHAZ5Uv3t3CPnFEChhVm0MKHeRiduyDx882bXzvJye7kuQwPiXDM8FwjawhC54epTDkqlsZo0ortMnkGK9paU7Q1rtQFQU+W6D3mymXfCf65c44mbZI3a0HGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7955.namprd11.prod.outlook.com (2603:10b6:208:3dd::6)
 by PH3PPF6CF64E2E6.namprd11.prod.outlook.com (2603:10b6:518:1::d2b)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:07:12 +0000
Received: from IA0PR11MB7955.namprd11.prod.outlook.com
 ([fe80::6021:79ca:45d2:ae46]) by IA0PR11MB7955.namprd11.prod.outlook.com
 ([fe80::6021:79ca:45d2:ae46%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 10:07:12 +0000
Message-ID: <419421d7-c64a-4384-afdb-9af5a11a407c@intel.com>
Date: Wed, 9 Dec 2026 15:37:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/2] drm/xe/ras: Downgrade repeated page removal
 message to debug
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>
References: <20261209100259.2440988-4-mallesh.koujalagi@intel.com>
 <20261209100259.2440988-5-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261209100259.2440988-5-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0251.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ae::12) To IA0PR11MB7955.namprd11.prod.outlook.com
 (2603:10b6:208:3dd::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7955:EE_|PH3PPF6CF64E2E6:EE_
X-MS-Office365-Filtering-Correlation-Id: bf76f10b-be8a-4fea-6d13-08df55dc312e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|261026140227099003|261022105027099003|261028144727099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: GWZcVaqFvrM0wckx+Acl8FFTIrNKoVoFQizD1R+0kM9tKcv8baQ1uZQ954Cw3pZvGJCEK16CBSMIL8P7sHU6f4Yc8GyOOPmOdYETJ7RIxa8QmgspMQ7Axp22Gj8uK7XSy1OTKJVOQCrPBpK1jnPcLBFuY6DHVAqDet0VEiqfPqSj21ofG3/1UniuPNUMC/ZA6cf0Df+8HAbrHvEnUtUG+GT7WVtY+Rsmzb7qIIuhMgBalFwaNwQKwBIsN4sYY/kUI8jAgrkcVltR0mehygdkojurRNpS8No6Ggyda2DVrM60soTUIYb9lUVnlBl3olETrFTwUfwAyMjSsNaNgso+g8ZeINOiii4iOVcHeyUVMQdNq5ZeqaLGZI5x/Qi4XEK94ga44KDvJ5OacA33b9xS9JkFneZlewNNpMYVjJbH3LcdBMkbQRqNx2K73rReVFcPJuRdp/aTkgl3q+cLdYrGCN7lgkg62oiQruI0gsjLr6Pkrs443AehfAiRTmBi/SmgtkGbVqXohMyykuJWqJB/OkxfVPG3wO8OPJV1Gj9q9y1DIRUHsVESAybv5eRwN45kzlkhDRmcN/a4XP2TCDjcC1s7yq4nCGJNN1mIvMzfOoHf+bGYN5V2OhLa5E1YuO7lyFsMZ1ctma5t+ZqTreNUVh8KdGoCMYPvtWpTqi2bVHc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7955.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(261028144727099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aVNVcHoxSmtwZDlhMGZHditwZmU1N0NvRUp4cFJyU1UxK1Z2ZGZSTXM0YWk3?=
 =?utf-8?B?K0xYa3hNNXVQSlFwY2RXY1lSZzFCUEFRNmlPbFRaaDdlRk8yVHZ2V1JTd1Rk?=
 =?utf-8?B?WTNYa0V4bk9iZy9ISmxPaE1wb2xGOStXL1RZMnZwUHFhUEFONlBGOWQ1b2tC?=
 =?utf-8?B?S3gwV2hkanpJU1FVbVVHR0Q2MEpkcjFRT041cy9BNmxXY1hTR1lEUEd6VXln?=
 =?utf-8?B?VWtSZGo2OXMvR0h0Q2Nib080QWhHN0U4U0hBZjBGRUV5aklxRTZVSVJMNmNq?=
 =?utf-8?B?K1ZITFAvbWtwVk9ZNW91NHY0ODZSRGhDRDg1d0NPWlBJeGEzQk4zVUdIek9U?=
 =?utf-8?B?TlBSdFdxd1Z6UHFXMFJOaEVzdEpReGlUaENEdldtclNvRFFsc2NQbXZDR2Ev?=
 =?utf-8?B?Ly9mRSt0VUFwbVFZTXNZZFRFb2ttamp0aE82STNublJrcTN4VGFGTkd6Rytp?=
 =?utf-8?B?SEVzYzB5VmxxWTluRk5pdCswUGg1VkdOVWhxamhudk5Ca3l4RFlLQmV5UVJ3?=
 =?utf-8?B?UzJ4SUEvdE5DTlY4dGhRbHdEeEtrMFlJS2Jrd2VNV0dEWlI5MFJqYlQ5SWlJ?=
 =?utf-8?B?VnZNdGV5NVA0OGpqaFZXRmQwc2ZTQlhMQ0VxUW95dmZjTE9nQmNkV0xDTG4x?=
 =?utf-8?B?QTNubGNkNnd4Ujljc2xRUG9xTy8zbVlLKzhISlJhdCtQQk9LSmFqTWxOL05r?=
 =?utf-8?B?cnNwMWNvZG84bFdGeDBrai81T0ZwcmpSeUoyYmt1WHZsSHVCeEJDTms1RlBR?=
 =?utf-8?B?K05aYTJlR0hEdzNiZGN6TlhqNXNQdDhZL2lHcFpWZDhxYVJpdDVOK1Z1eFlI?=
 =?utf-8?B?R2FicTB6VE1tY3JpQXZTd3NiNVJiL1gzdjAyNlBZVHFOb3hqRmQvNFZXaVNU?=
 =?utf-8?B?Ky9oY2FiK21oODE0Ty9va2RaN014U3JWaFRBcTdhTkxmTlZaTEFCcVdyQ2dS?=
 =?utf-8?B?a1ZRQ1MwMFd0MllrODJXVFhVNVlsUFAvZFBOWHM0UUJ4WEIwUVpGdmlvMzJo?=
 =?utf-8?B?Yk4wNzVjR1FlaXllRkpOaXNibnR1clpQdS9heUFXSTBFNzl0K3JPUzBwalk4?=
 =?utf-8?B?NlFYcDJKSWsvTVBDd040bnJsM2daZHBEMUd3Z3owalY0Q2sramVuaFRZUy9F?=
 =?utf-8?B?TFJwSHBRWjc4WGhhM01reURyTDJOTTVOZEVmdEZYVSs5SkwzVnRNWGh6eDA5?=
 =?utf-8?B?NWVBaDVLSWowMG9NM0FhZTNQbmNBNlBnTHMxaDVlc3lXNFFNOUd6OUhNN3Uz?=
 =?utf-8?B?QkhWUXVoaFlCQ25nTW9FUlN6d0MzTGx6OXpnUUNUeWpubmhuVkVyUmlscGgw?=
 =?utf-8?B?RG5ydGRLU2dmWllHMlMrQzErTFRpTWRJVlY0UStkaFI4YVUxN2tBdkU1R0lP?=
 =?utf-8?B?RlVrVDlKVjg2OFZKSE0yQ1ZYQXd6TS81UEpVdWVsVkhjMGRVUFF0Y1NMNXgz?=
 =?utf-8?B?UE9XNGprT3VrKzk5L1NXa0VMM1ptUStoRlJrYkQwa1ptQ0xRdlFwN0tFbkVy?=
 =?utf-8?B?d3EvSVpuaFRWVGJ1c1dTMkIxank1UGV2cjVsSTNUUW5LUHlnbHc4RktsN2tH?=
 =?utf-8?B?V2tqNUhWSnhNYTB0WGc2a290TnI4bTZsQjdhZ3lsc0tMM2xvMlVxY2QzUG9C?=
 =?utf-8?B?U1JyWXgxQ2JVbzhUb28rdjRJRkRqSitVK0J4WnRqMVp3OVdndGhlOUJidWw0?=
 =?utf-8?B?NGt2VmFaajhzSHpVdUdaNkh3THhRY1lUTzFCbXVta2R5elU0L0labzdlR0x4?=
 =?utf-8?B?bWE3MWtKV3M1VjJiN3V5Z3phc1U1RDdTbnd4OFJ2R0xrcEszZndJMGk4ZThG?=
 =?utf-8?B?NHd1NTJzRm50MmJHak8rc2VVWVRlZjV0ZUhXRG9wWXF5MVJwT2N6YVpDdXJx?=
 =?utf-8?B?SllVZElyREhmNVRaMExVVWV6dm44QkhrREM5YWx4Zm1rNEFJYkRMTVoraFlk?=
 =?utf-8?B?dmVvT2ZEUU9vV3lHNkRTOXNETEdEckVnaUptT0s3YTQ0ZDV6d01XZEdMRWxk?=
 =?utf-8?B?QWFiZGtyODAxY1lsZU5mU2lxczVQYURaTFo3eUtmQ3RKSkkySkJXVk5YME1V?=
 =?utf-8?B?ZWxpdWQvOW5mM3NybGxIYVFPN1d2TzQ0cnBxNUV0R053NHRaZWdPaDJRZzlj?=
 =?utf-8?B?akJjRnlPckh5ZklpOXdQWkJvZENKSkZTUUgwbWh6cVV1blI2TkRQTzIxbnEv?=
 =?utf-8?B?bWJ3WVk1dkdpbE1la0pia1Y3c2txdWtKUW03T0FKRzRxZyttRU5DRE5MUlM2?=
 =?utf-8?B?QnhwMndEV09HZEZBTEZQMTdkK3M2TVJ0Qkt4Qks3MEFVY2RjSS9rSWZVd1o0?=
 =?utf-8?B?UkdHcncxeVVZdis2bHNlNkpJZmF6RUtZbWxxMmp3NEF2Kys2UXAvdz09?=
X-Exchange-RoutingPolicyChecked: joTuhVtNSY+5LoNp8F5UKilnpnjtArC7h7NH4SCfy7AfojgNJbO1TnIEIsNNayBIDfTNzKc2js8m3dwAL9UmkF9SFzC/wNFUGhkFM52LCEPlCIAtcUb5uzMYZRtayJzOxmjH8d7CZlFb76EADDDtfxrGJi72XvL38jGYhUWdjy2YJ1mrjWV39hWxqTwkjQVsozgJXSLTQ721W/pBcX2/c/lGczui4nVNVQy13iFf/mE+zm9U6FuPyfzgQWY9V36gdckiaqlkmB3NFu2DH7p3FdnD1+TTiEvGCDHEZ44kJDHyGpBtIGJcwrYgwCcBV79SRS5I3v9sQJeQwIUkWXR3Iw==
X-MS-Exchange-CrossTenant-Network-Message-Id: bf76f10b-be8a-4fea-6d13-08df55dc312e
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7955.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:07:12.0588 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aALmCzu8Tr+WDo9o2EtvRCDMLeD5QiATyACn+RB98YQmawZanGAaQIFKLwibpSqcfBaFMtlPVWKeUeE+Jk50vw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF6CF64E2E6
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


On 09-12-2026 15:33, Mallesh Koujalagi wrote:
> Repeated errors on pages already hard-offlined by firmware only trigger
> removal from the offline queue. Log these events at debug level to
> avoid unnecessary dmesg noise.
>
> Keep info-level logging for other page removals.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

Reviewed-by: Riana Tauro <riana.tauro@intel.com>

> ---
>   drivers/gpu/drm/xe/xe_ras.c | 3 +++
>   1 file changed, 3 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 1f41481274f8..148353db5655 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -303,6 +303,9 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>   		if (ret)
>   			xe_err(xe, "[RAS]: Failed to store offlined page 0x%llx: %d\n",
>   			       page_address, ret);
> +	} else if (xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT)) {
> +		xe_dbg(xe, "[RAS]: Page address 0x%llx already offlined, removed from queue\n",
> +		       page_address);
>   	} else {
>   		xe_info(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
>   	}
