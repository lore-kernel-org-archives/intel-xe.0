Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C69E6606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 14:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eGifCCGQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CC2110F69C;
	Mon, 14 Dec 2026 14:26:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1974C10F64B;
 Mon, 14 Dec 2026 14:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797258368; x=1828794368;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=CAhQR8KpGVQqDSlzgSWrC1Q79eMJUq21eTWCHE3I1W4=;
 b=eGifCCGQhXLGk5h2qSQnzLWUt8IYwbRCb5KhwIj7+TcK+ft210nzl+TF
 C+HL9eTecEnxqC5euHPzUtObmtjr7krSyvydea/W4pzrYvIezaxSu0c07
 1C6gfFLEQkToNFkXqweRp7dHcbPod9uS6Fypjerkh2zJ501Aw6t2F0O4j
 j8J19lqIloiTaTs/1Rrhq0KNVh0QFw6SxNZLD6Qmp8dXw1/s7/c7Dc8RB
 NYOEpFDTye2t0SEb9Bt2MHEioBrixfX8JEWoZ3F0TmL3QSE9Tl1C/X1u8
 NQg3yT+lLtUD1mGk3wonOC5+0f9ZDJpZpY3KcYHzpXRUaK5bxIEK8OW91 w==;
X-CSE-ConnectionGUID: wxBo6SOCQwatY5P+CSQ0/Q==
X-CSE-MsgGUID: hsSIzG22RkyUuzOP+NDqGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6264301"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6264301"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:26:08 -0800
X-CSE-ConnectionGUID: uoZ02VzISUetcenTaoIIHw==
X-CSE-MsgGUID: EjXv1WXbS3yz5XP1bF4VuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="18384117"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:26:08 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:26:07 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:26:07 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.13) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:26:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p/TbeK7zFF0h/kJ1D2kUh39/Z8Rej0szrm3/aARDZh7byqxWhlqdSDYGvQoxE0ypsjKaLcDXEY9/oUThjv8w2mBn6XUfUy0sB+V8WYJNLXiK8Y1KHcg6xdPXvZfCmCmd+ZSbZeoGXFyfXSxf1egumHGwtPB9/5XyMas+0tj7ArZBK108FvTX8h2ZZEKuk+2dYiHb2w4+gog6vm29AFrX7GnGwIGWXp78FZf0iqTGceSTeOAxOeCTZeOZrrwQPA+yGFm0GaL11R5GZxiREYCZwHhjmNNXnxEvNW9ZryG64sJFNCr5hlyONDaqmALTTmTomeOTCLQallzOjB6RNkiqQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CAhQR8KpGVQqDSlzgSWrC1Q79eMJUq21eTWCHE3I1W4=;
 b=RX/5xBT9KVHXXLhk+8274ct8GABggQgPFqr74QOlIU3jQhz/uxaO9o9wzoLoTZxzNv/h80XdZKGwyHVPrE3VWjnqTLfeq6X6WCeehGtZxRcWzeHCh2GEURpsaoMTRtB53YBzH4v6m9wrqghTnObfwrss/lGMYgefZMv5A9Pco0C/9WOkOxEVbHrH8xCzq462axTA/eM655Iwqdz3mYgQIeb1UvWYwgG2QkPz3SeY+88ftKCjQfOh3MXoIBmlUpQSJbNSqcTgxSnF5dwSA2/Vey2VAWbEk01KGWNW4+7mHW+rF0Gp/pmRVGxpMC1iKmBtQozQ9pX6U6du19u/LWucAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by CH4PR11MB508343.namprd11.prod.outlook.com
 (2603:10b6:610:523::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:25:59 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:25:59 +0000
Message-ID: <b9c016dc-16b3-4d28-b46f-fc9f04912d45@intel.com>
Date: Mon, 14 Dec 2026 19:55:51 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 0/8] drm/i915/color: Fix plane color state tracking
To: Gil Dekel <gildekel@google.com>, <intel-gfx@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>
CC: Sean Paul <seanpaul@google.com>, Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>, Swati Sharma
 <swati2.sharma@intel.com>, Vidya Srinivas <vidya.srinivas@intel.com>, "Khaled
 Almahallawy" <khaled.almahallawy@intel.com>, Sasha McIntosh
 <sashamcintosh@google.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210204931.1268986-1-gildekel@google.com>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210204931.1268986-1-gildekel@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0200.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b2::15) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|CH4PR11MB508343:EE_
X-MS-Office365-Filtering-Correlation-Id: 4756d261-b35a-4f29-e39d-08df59ee2c8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 0ql48MdTtBDLdzXm6SnL/bXQeofR7CLRjZVfnXQGrMuAmAs4cp9L1I+zSmqz34Nmu2Cg6To+H/Z1crgjBiQJzXDn9zhlRAzTTtH/DckXK92PPNTj+kbsWSsF860QAE8Fs+j5VKyhOlYWEyd6JF4nAxfPKv3pc2LbbCjbq4qDCFAA5Vc7sbfSaKDgNRV8ygkXhWUweLfiSVpRwS1e4hiki1FcRHM8d32CoDokfAnqm445GJuRzUdOG8mvwIosJRObEbwAo1lIruZLp9zewpZ3xLIw1qUCpYP1rhbJrn0nJgte4KL3Z6d+B+cDRcqS8W7GEF9Eu6jSMlJw+lDgXh8N2ixfTwVoRedxbmpR2RPzUBadK7JRqg73A1kVEZGwazyhZGoX6e0rDEP9odnFo9ClIcMpGpOOGFB9qv75UCPAvXC+nNB/3Em67URKDNSAcVmmQ/PSo6PqlmBsf+Cq5bDT7nwei/ummrApS0O5VmMNgJR/A/7jTVJQ6RfVD3PCj64fTdexEaqTiIMq4YdbRJnBPHWLNSHNwr1e0qj2xP+xXOo/16JLKqLQgXANbJn6oIuoqhQ2xSmFARL/7Vr3DLWLLYgnP5KBHtne+eE/yHk0dixy7hwg3qtldZ6gGuDvUPTXWpZ4rlgQqKOS8/Z6xdz4k6Pup7L4SbU6x3c4aNUmORk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NHRKS2dzdUJJR2tKeHlsY1NxRWZlWFgzVHlSYmNxUjBZWXZmZTkwZ0Y4ek5w?=
 =?utf-8?B?REd0Q0VwZzFZVS8zNlNrZGhMUjE4aTkvRXBsUHR1QVhoZW1kVVhZUFFCV2N1?=
 =?utf-8?B?c3lvNldvMkdTR0twS0tWeXo3dU5KUXMrdm56bHRvUG1ObXdDV0c0YmFKYk5X?=
 =?utf-8?B?MTFHVGdpZ2Z4MERveGZ5R1RiSHc0RVFFYlpSdW5WbURUa1pIRFh5ZjVITmlN?=
 =?utf-8?B?djdneWFVRFpKTlVlVGQ3Z25KZXhLcEVETmVvVnMwOHEwbXRxQUhJSjJWSGJR?=
 =?utf-8?B?SnJaU0tZRGtpSkcrZFBRWFR6bnpmNzJEZWRxZTVlUFNhS1ZuWVl5enVUVGpp?=
 =?utf-8?B?L0RSUm12SzNydDFTbHdFMFFKQlNTalBrS2s1RmU2NUIrVzhBOENvWW1oZjg1?=
 =?utf-8?B?NHZvcFJHRTV1ekZraUcyMzJIS2xkSGRienZKRGdKSzRzUlJ2OTFycVBwbUtU?=
 =?utf-8?B?dzE4NUhleEQxc0VEWU9YeVU5QzBsclliZXdzNlQ2OTBVVUV3R0g1WVZCNmMw?=
 =?utf-8?B?NGR4RjFqSWNwNGprUHlWd1daYkZFMCszV0V5T3V2TzA4RUN4b2l6R3U1czRq?=
 =?utf-8?B?cjRrT1VoK1ovbWN3ZDFVeFg1dGc4WTIxOFZGTWZFbmdiUDA5dEFOb09QUmUr?=
 =?utf-8?B?MUlLNjQrdUZ6WU5pb1RHNVpIRmR0N3FjZFkzdDFrcXFkdkxzU0hqSmdYbTAr?=
 =?utf-8?B?eDFldkZRVkFWME9OMGJXUEVyWERQV255T1FhWVFvczBPQ0xPZUw2RjBiUFAw?=
 =?utf-8?B?VU94UVM4aUlkQzNIc2k5Mk5uU3NkSUJ6UEcwUnd1N1FOYTZ2V2hBZTNQbmdO?=
 =?utf-8?B?Q2lFQ3FsWXY3aUgxNm9jd01Yc0R2cjJiSmdrUXlWMTBBUGQwZnZTZlRNU1hk?=
 =?utf-8?B?Z2twbHVKWVNhUmFUV0lkSkIrM2tiYWFBQjV0ZDFmNHlhRDlsSWE0ZTF2QldS?=
 =?utf-8?B?bWY1VXdPYUZoNXJrdXVua3cyeSs3eEdkbEhSTEU4a3RCbkk0Mi9ySGN5ckwv?=
 =?utf-8?B?dEtkTm1ScGRuZVAvSEJ3UnFENndKT2xlbm1BQjBwQ2NhTU1Yd3lGYS9rVVZv?=
 =?utf-8?B?TDJMS3cxbU5WVFR2UmkyM3ZXaEhrWGd2UWh1bE9BVXQ5Z1VRVEdsekh2UHNF?=
 =?utf-8?B?ZWtxMzdFVXBtbWN1cE9JSlR0MHM4dW4vWExlSnB0OGcxVFZIdWtES1huVEpk?=
 =?utf-8?B?MVNNT0JNdWx1c0hYd3pmK2lHakVReUFicTQxd01KczZWd2tHVENNdG5xNDZL?=
 =?utf-8?B?SDFxU2NnMVZlcWhzblZxa2NqVEk5TXltSDA5bi9xcGI4QzVEcHBQRTZiclJh?=
 =?utf-8?B?TXBXZ3dKQ3pBMDFwZTNjdFQwUERUeUtNNnMxd2hlWC8yeWtoTDZGMXBTREtR?=
 =?utf-8?B?NXphdjZmdzB4bEF0MjVQOGxOYlY1czBQK0VPSVdtSGxRS1NDYW5Pa3ZMQ3I0?=
 =?utf-8?B?dUhIWTJiallkL25tb0dmazJ0R3JLZ1I0MXZUUGlnV3hhSXdHSXN3emF5L1Fm?=
 =?utf-8?B?TnMwTWtoNmgrcTVKMWRUNFVlKzlxWXRURk8wclpnTXdBbDFNOWpPUUJmR1du?=
 =?utf-8?B?eGt6Rnp2K0RvWUtPK3BWZmdYTk91cWt4SnNOSjJ5NXZlaXFidnd5engzbzJ6?=
 =?utf-8?B?VlRReUQ0V2xBbmtxY2ZTUzJYL0c0WXpzUFZqZjdjU1NxVzhQM1V1b0RGMFF5?=
 =?utf-8?B?YUZvb1B5NmdTMkg3NXB6b2l4dVB3QnNqUjNRVEFQbW5mTXN1aWpYOWh5dGho?=
 =?utf-8?B?eXFrc0JnT1hoeVFmTUlpblVPRVkwVXdqanhqMDNFdzFyQ1NGRkE5MjJOZGE2?=
 =?utf-8?B?MnE4VTVyR1d5S2ptT29oT2F0MnFaeUZrYkxYc1RPNEcvV0oyNjh4MHZ5aGdp?=
 =?utf-8?B?NHM2YnBHMnFkQzMxcGhES2F0ZWxybEhTVmtYa2kyV215K3o2TW82YnZBd3VN?=
 =?utf-8?B?ZlFZWFJxL2xwTDdWakhiZWNSU1lBR2JKSDB4WWZqdVhGWFcxd2dZTmdheFRn?=
 =?utf-8?B?Mnp4ZzBXM3k4RlJVL1NjUE9kWFduQThna0VlbUQyY01aOVJMQzdsRlpnblpu?=
 =?utf-8?B?bzJ0MHl1QWczTC9udFZReEc0WHFKN05tYnBxZmxCclFqT0ZMSzNJVW1kU1hk?=
 =?utf-8?B?ZjQ5Z3lneXVQakRrR3RyWXpIOXEybEk3UWlYS3ZhM2drelpIc2lKRG9vU09z?=
 =?utf-8?B?THg2L0Y4L2pzeWhTSk52RjNrL2NZeTd1RnhtN3NhK2ZDUlBKUzN6VUl3T0tH?=
 =?utf-8?B?YXJ4aCtIY0hxN3dMN1pGaVp4UnlYZCtIbENvamJFQVNSa0VlRjJ3eUVkYjZS?=
 =?utf-8?B?Vko0SjN6Q3VjcU1teGVmdE81VVFkeVFEWWpFNlArYStna2hvWVgySExXVGRF?=
 =?utf-8?Q?1aEgGp3SWYgoXBhs=3D?=
X-Exchange-RoutingPolicyChecked: oul9c1+VSizzoOTb+Bh9cuy07Ewjh0+svjhwFuuxOUdFfIpRs0MY5ERYejAJQlo/BhEARViaiS95H/HYl387hfUUVGLKeo8x8giwZ+7ig5SD8UiRcJpUjtyx6vWtJHFt/PGlPOuvnYcj3makYtfM0jDSpirzTytUhkgCZXAh4n1vBMMnxLj205hk7z4YykJx0ESW2jx36wd3Eq67E4mC5q27mvcG1011Bu2dRH+tjexLEqdHFQ5RsmE2wkMerlHk5oc2jy5GK0qf4pKAjO7/JnCTgyRIEcTDIceHRJh9S8gEmOaCEgrQGnjnLxWKhobnBmHh+HFDaGgkXKb+at2tzg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4756d261-b35a-4f29-e39d-08df59ee2c8b
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:25:59.7832 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iTcRZ9tWHM4CrWTJgQ83p+sdSn8/BA8/2tkEayizQeT0PecPewWk4CpsmbpevN8dCvbQ8K5fekKzqzaJs2e8SpIcGxRWnMVPBjK9NiW5OFs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR11MB508343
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 2:19 AM, Gil Dekel wrote:
> Hi Chaitanya,
> 
> Thanks for picking this up and cleaning up the per-plane state tracking
> upstream. The overall approach makes sense and lines up well with what
> we have been carrying downstream.
> 
> For follow-up versions, could you please also Cc Vidya Srinivas
> <vidya.srinivas@intel.com>, Khaled Almahallawy
> <khaled.almahallawy@intel.com>, and Sasha McIntosh
> <sashamcintosh@google.com> (added them on this reply)?
> 
> Left inline notes on the individual patches, with two main items for v2:
> 1. Fold patch 1/8 into (or after) 8/8 and drop Cc: stable on 1/8 to
>     avoid the DSB overflow window when an unchanged 3D LUT plane is
>     pulled in during DDB allocation.
> 2. Cover firmware-inherited fastset resume via old_crtc_state->inherited
>     in patch 6/8 (and specifically avoid intel_crtc_needs_fastset(),
>     which regresses runtime fastsets like seamless refresh-rate switches).
> 
>> Wrote some (not-so-throwaway) tests to validate the series, on Nova Lake
>> (xe): an IGT subtest [1] and a tracing helper [2].
> 
> Please also consider sending the plane-color persistence IGT subtest to
> igt-dev so CI exercises it going forward.
> 

Consider it "coming soon" :)

>>   - Second problem: function tracing of the same run shows
>>     intel_color_plane_program_pipeline() called 0 times over the 20
>>     flips, against 20 without the series.
> 
> Because 8/8 removes per-flip reprogramming, it would also be good to
> explicitly verify that plane LUT RAM, CSC, and the 3D LUT survive
> PSR / Panel Replay + DC5/DC6 between flips. Enabling pipe CRC forces
> PSR exit and disables selective update / Panel Replay in intel_psr.c,
> so the CRC subtest alone cannot cover that path.
> 

Ack, will find a way to test this.

> Assisted-by: Gemini, Claude

