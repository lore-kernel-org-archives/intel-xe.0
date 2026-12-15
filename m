Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5D9606A32E
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 09:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PcG6506T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A06BA10E8A8;
	Tue, 15 Dec 2026 09:18:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A352910E8A8
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 09:18:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797326316; x=1828862316;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=E5afuMl4UkinKH/NFcpH4YYYgx0xgwCy60wwRNjA1ls=;
 b=PcG6506Tu23AC3nyENwUJF91DkLPM7pWTD3TT7cwN2T+EWjHpkVBn3zz
 tLul3WYrTEmXrexV/ehtR0VXGWc+g1pjnVXpK3o7Yiu0JERm94NUoEzW5
 iQDB+CYHQ5rRpUtmETG3C/b0BMPj6NjPWjrNxBMid3DjwGEO3o+zBhRVt
 2WZugB8Ihw25185txbebTy0yKEJ1S9/jzAb7SbZytmlCMY6w/c5MMXecS
 iZBFDpTNdfzQ4Xt1mSGKC1LunnetSFPfgy+paExnVnjACf8l4ddkrNA7W
 Z8KXudqC4pWUG1UK5uaV4fwsJqQsbECIBDRCX98UEQY+kKX5MjWt/prAM A==;
X-CSE-ConnectionGUID: oAB7DWtPTqasQ5ex2czYVQ==
X-CSE-MsgGUID: haMCVvOgT/qejsiJj4+EgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6263097"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6263097"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 01:18:35 -0800
X-CSE-ConnectionGUID: cCdQG8PlSaS9qQ4RQuh4/g==
X-CSE-MsgGUID: rh3GnORTR1W93zS5W2RfVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16741331"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 01:18:32 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 01:18:31 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 01:18:31 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.28)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 01:18:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H3mzV2xcWkwmq3Hvjk+Zh9NKERfsQiHlP57/d0PZl9SuS49z4HQAqz91fjuSNLA6OB79Jk/C9ZFQjq3xt0zb6GLpgMdDBjkiO4T37jz5L/13JVVQJ5Z6B4dxXe/fukD+Nzs9qmqWr8NLDcBiFi9plK16q8KP38vG3XIfCq8d3SCxQwlZD2fqJOT7L0Kq9WvBE4btp/XjuVGrtLOQCAtLWvcnGySKZ8x02AhGfobXugUdZZv0wC5zIn6+8/2U4TobWNs1w+u/A5YLCwOuz8lPBpJPPxZhK1Cl5Ly2ppYFX02Va/7vHLOluVsYr79E1IOxmPWAa42lUvll997Ia8RPtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E5afuMl4UkinKH/NFcpH4YYYgx0xgwCy60wwRNjA1ls=;
 b=Qo/oOGYqi/SI+xZOosN8N36JCD7mvX56EuT8aiXaRuERTWrJRqiY0s4cFE9GsGzCTQrTKB9qAkRfXwzE4eFMyxx0ed1CppvZc/UArKlPrkye5wsJULYUpPnRAIL9X9q2q+joZPJ4gvVF7J5nUHJP9EyZK9nQ/ZmoV/9kQ8+JPL3iSzlPUHmh+gxnf7QIYzCAsPX0o1673+p9CuHUoufxPuL0w3JmYpVKyNlsBRaG8LssbvSTTX93Wj2bVvpX/6gc4jh5RF4GbF5zIl4W3A5ftbA/ppiHsVzAClrvEIa0QvWcW/3vyEp1LvC1XPt5KpfBCyySnya0wziyBQN2rw9zGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 DM6PR11MB799645.namprd11.prod.outlook.com (2603:10b6:5:84::20) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.19; Tue, 15 Dec 2026 09:18:18 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 09:18:18 +0000
Message-ID: <8124dc92-9fae-449c-84f2-57bd0a50e582@intel.com>
Date: Tue, 15 Dec 2026 14:48:08 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe/ras: Improve error log messages
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>
References: <20261215090625.2578950-2-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261215090625.2578950-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN3PR01CA0018.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:95::8) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|DM6PR11MB799645:EE_
X-MS-Office365-Filtering-Correlation-Id: 643302e0-27f2-4897-8977-08df5a8c5acb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|22082099003|18002099003|10067099003|261022115727099003|261021121427099003|261021135927099003|261021133027099003|261021123027099003|261021130227099003|261026135527099003|261026121527099003|261028144727099003|261026130827099003|261026140227099003|261022113327099003|261022105027099003|261102123227099003|261022075727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: qV8ASOr9RZn9J4zEMDwVvOCCxQ4onp3SnplxxYsaHTWnjx2rwQbf2e50e6RRWb7pJmguULr7PZ4ezFhfn9meOoFJIEDFSCWAzsMsNWnRDXtUU2hzRjyy2sztL2MzP5Q4zPy1B4AuzMimRWBmtKirgH6+XrmmNRDUfmtk0Ru+FIwM3+tKBEaWC4Kqx40vEmeUJ+ehadfS1ibn5LBQ8M78PeyzTb/m+0fPT1ErlVwYkYU4T/oioB06I9SHbG91HacAHdXz/HR99DNeh3pT6DUq6IXnFbsTqFc5bpgf+A54xllOkwEHJA8u7yZ8pFUxtbxZyUjcfARidYrGN0VvKWifPsf2lL55rgWDwIOXmMPhya+ShavZXn3vP40c3jYKvyiRl+ARtYRozhNACAfp/l8kgwR7KGXxnO2QFfN09uDzDsRt1JQCRZ3bKM6TH6fNC9nP4ldFu8nWg2635txPTZhxHFHWxJG6OTWrwT7M1ZK4S14AKwy4BeyRCtKhCib943p8DPSZS+D11RnPt8f1KqKA0x0IxwYA9p4yBNJBl3u4Kfbc/aamGy4Qu73FAoaQS4zwFme7RRsTO9hPUMeeerdPqPVmepJPtbShf3n8TH7xfkfKVbqsTcpShGJDhUBx64L08+GosKcQsVuUrw+SwXPpjejtmfGRSRcIj82eQOIuBY8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261022115727099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021123027099003)(261021130227099003)(261026135527099003)(261026121527099003)(261028144727099003)(261026130827099003)(261026140227099003)(261022113327099003)(261022105027099003)(261102123227099003)(261022075727099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RFV0cWdiYTFIc1dXSDhnUDh2S3J6ZGRWbVUyd2ZQbDJ0UHoyNUNqbWtxdVVH?=
 =?utf-8?B?RWtBNFRzeUN1RGF4dlVVaGZyY1NBVC8vTElaa2s3WjYyRnIrcEpPSHBlUER0?=
 =?utf-8?B?N1BXODhOS1Joem04ck1JN056azMrNlJIM21zdFlrV2RXbHRXbjArRHpYM1lI?=
 =?utf-8?B?dU8xTEJEV1JoblA1L0lVVzlBanpVS2ticmdMak96UUg1c0pXQnJNUlN0OG91?=
 =?utf-8?B?YVJwaVZCbWtWZGhXNjZYNjd0NGxmTTQ2Qi9uejVWeHVUTENXR09xWmVqbVJC?=
 =?utf-8?B?SVRESFhFSWZ5UzN4dWRpUVQzVUZGd0Y1Q3I2WXJha2F3SW9weGRMMlFEbDBI?=
 =?utf-8?B?cjBzUnduZVg0aG9VRzJiQ3AwQ3BoUXpYMEtLWThXMEdsM2dKK2lPT2V2SjNm?=
 =?utf-8?B?YUgyYlBueDM5aHE4UjhGYUxWb1pwZDJYSWN2ZkkvUXdTb1BkQXFWMitreW1r?=
 =?utf-8?B?SmZDWEcvNWZZQmMvQUpjVzRpWE1scjNBaWJCRE5aQ1daQXJzdzNtRjgzNktx?=
 =?utf-8?B?ZHNEaVRsbWZSb21oTHNGWjRSRUlSUG1uTW43UnF6eHJnY1dqM0VkRDlyVXRM?=
 =?utf-8?B?VEYwbjNqcUViSXU3WjFLTkZZdlR1bHRCS1F3TWpjVVRQRFp0ZmZreUVCVnNk?=
 =?utf-8?B?eFpHVWV4eEJ1UFRqNFBENkhnZklxZkFTTmpGcG1VOVlYeW1nZXJmNStlcUtT?=
 =?utf-8?B?WGl3dk01NDI0Qyt4MDZRZjVHSGdJdGFZOU9SQ250TVpUL3RSVEYyRWU0UmFu?=
 =?utf-8?B?K3huNkY3dk9qR0lhc1Y0ZGRreWtEQndOVUIxcHN1VkpoVE1RNkd6ZkgzbU53?=
 =?utf-8?B?UXZiUHNrTk5uYUJkbFpPbHc3MWRkd0V2K2lVVXdvRWY3QTR0RzJrZkhyN09n?=
 =?utf-8?B?a0hDaDZmTGF6RXRBUVhDMHovaEpqZDJEb3k2K3ZMNE5NZThvV0lsMkdCcnMy?=
 =?utf-8?B?M29VbWdOYjR6WGJKVWUzY1RZQ1RPbllYUHBzcW5ZRFlST3M5cHZxbWZneUpE?=
 =?utf-8?B?THVwZGxIZnJpQWQrSHJqNjYyTXo2M3NscGtuT3hQSVNlMThmWFd2enJMdnRh?=
 =?utf-8?B?b1lEUFpJS3dSYU9SSFhYTXVER2xyRTdzMHkvSVp2cUxzMSt3ZmRNcEhvdld1?=
 =?utf-8?B?QkJsdXRNY3FoTDhjOHdybE9rUnNPOXg3aXpldmJLWWRmZzRqQk9WVU1tK25E?=
 =?utf-8?B?cURJdUpodWhmSTBSc3ZWRnpKM1hLcDFLTE1IekNHNlMyYWVXR2hJenRLNVJs?=
 =?utf-8?B?RXBmWlRLVVlDOTB3b2tDWjNWVlJYSStucGZDNUNzMW9LbStHdlkzbGIvVGtm?=
 =?utf-8?B?TndSUVA5aTgwc1MvUFVQa2FwT0p4ejl5Q3d3WE1Sem02TzRWZnZXTnczTGdM?=
 =?utf-8?B?UTBoYnJLNWhGTTdEdTExalpVRFp1N015ZkwrT0hpZVVFZjNvQ0tYaWpRa2xo?=
 =?utf-8?B?MUYxSFp1YVRIeUtFaGRDMGx5K2NYU3hKYitFOE9hOUFXNzlqMnJVbUVqUVpz?=
 =?utf-8?B?YTFJYU9RR3JxM3kvOWFxU3JaUVJJbmFtQURCbVc3RGtEeWpwTnFRT2JONyt5?=
 =?utf-8?B?aXBucGZnd3duRTRnc09RZUZ4WGw0SjRETmtCVE92UVVIT0kzRlVkbjQ0L29H?=
 =?utf-8?B?VFdKV25TaXFDOHYvM1VmZlFxSVVTNU5EMk1hK043NFM3RTBPdEE2WUllbFBH?=
 =?utf-8?B?RE92dDF3dy9VNFhWWWlrN3Vib3V4SjlIWDNuM0hUcGZ0SWhCK1dsZzRyYUEz?=
 =?utf-8?B?K2FSRlZwL1plTVRrSTZWZ1BLUWE5Z1dMSmdlSGZ6eGlJcERlaW9ndFZZTWtw?=
 =?utf-8?B?bFcrOHE0ZitEZ0JnREMreXZoVVM3MlhMb2lrM0F6blFQMmIveVFoZHJLbVZs?=
 =?utf-8?B?bWE3Mm5XeEtldzJmOE0rc3ZBdEw0WEFMK2JQZEdldmdqdTZscE8vZHcwT1gr?=
 =?utf-8?B?RnVpdkZ5dFpyNm1YLzAvRWJsb2VUV1lWWGJFeWRtK1Zhdzc5V3RHdDM2dTFT?=
 =?utf-8?B?WTkrS3JIY3V1Q3JQTGFpSSsvMmNDK200ZnVqQVFuVUl1VG1CYXdSSmlrbmZ4?=
 =?utf-8?B?NjZHU0x3Ym1iZGdrc2YxQjRYZWFYZkNteDZhRm5KZzkwVkxReEFkTkU5a3ZI?=
 =?utf-8?B?WElaZ01qL0xRYnpFZXZ3WGJpYThmZFBWODgxZ0Rsam1xT0dMODZIajBiOFNT?=
 =?utf-8?B?WkV3bXhoZ2RJNTcrdlRMY0craVBVMW1sOUM2MlBWSmJPb2RTeUFTK1V1UmVH?=
 =?utf-8?B?UHo0S2luQzBXcElhMnBsLzJHQzROR1d3TldYS2pwTGZKajhCMXRSU0lTYjhJ?=
 =?utf-8?B?eWtDWjBaSGtCb0JFeHNma1Myd0JjcnNTSGJ6dk4yL0VSZExpcll1UT09?=
X-Exchange-RoutingPolicyChecked: RRZxdt6DgSNP8QXgan6/Obtjc00RrLpmuhd3SzOuJw46sizdOQ8x1be8jS0RpcP337vzMVeGZUd/i3wWuODy+9gNCALq+xTdeHN1ipa+wqZvUrMVCDQe9AasVldXIIzxB6FTjEQsKXNjaKkpiq8z2jIGekasJ2coAqsJh6AOG8fDrT5AXhNGbfgPp/HAHdHx7LpohTs2rYstzwRZl0LsBlj+dZxshjsRkvO3ZRKBZk7dw5mCRB32rvmw1KOf/U5JblGbjfRjAS0yHWGjYFtj8X39h8yrqT+ejpjjFI+lwkLotJZsWN3+RyqGG9KuuERHLUM8/2WHY/YRcBUG2sip7w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 643302e0-27f2-4897-8977-08df5a8c5acb
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:18:17.8651 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z63gi4XYmP08kloKPfWBURS/GQN9AAKynPlLK0mrbxI0v7ndl3N6LBhqDqwhSdzjzBqQXWKC0RyILnZyzyvMGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB799645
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 15-12-2026 14:36, Mallesh Koujalagi wrote:
> Replace generic "Unknown error" messages with more useful error
> information for SoC internal and device memory errors.
>
> Log the raw error value for SoC errors and the error category for
> device memory errors to help with debugging.


you can mention currently unknown is used for generic errors which
don't need special handling which is misleading


>
> No functional change.
>

Add fixes tag.

>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 4c0ac21a114a..b14fd223e3ba 100644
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
> +			    "error detected 0x%08x\n", info->category);

Add ":"

Riana

>   		return XE_RAS_RECOVERY_ACTION_RESET;
>   	}
>   
