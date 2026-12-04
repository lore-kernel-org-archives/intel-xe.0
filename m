Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BEE6606A33C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AJi94fh6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E099510EC03;
	Fri,  4 Dec 2026 13:59:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B2BD10EC03
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 13:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796392792; x=1827928792;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ptzTPD5sACD034vVuI3KbaKzrHOdaytYTAxRGvc+A/0=;
 b=AJi94fh6z8Z4nZXZCb4PLRa+Ey78jcQ3obKLqY249TxPiQQy4de0rI0W
 YTBqjRHlv/yMnXvN5RRILsSD9weStRCUdrGd6New2hr8thhfhVVzWNZDZ
 8mSGK4oAPZvmcXhLW2/Q95J3gKvEI90cbmiTpT44jEIrFhkfLerI8ECU3
 u2i88YihSb2eLM3Q/kOHUSArAFYui9WhJwgg9sbJmoQ0JUm0W2eULt5IF
 upkO/IkU8v/sRjf66HegUCWFrlZoGyiUHdSgbe8SpSRhMHq9QUmmm7wsp
 UhB1xNqk/JfnzA9JqBgxUARdoa+97CPgYO8fleSER30vJXXsPbXFy/X1L A==;
X-CSE-ConnectionGUID: pfO7/cG7T1WzdbUq9b15bA==
X-CSE-MsgGUID: OBCGvZl/S1aOCMQoJdAG7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5312232"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5312232"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 05:59:51 -0800
X-CSE-ConnectionGUID: 4XAWlfM9TRqDZpE2b/udsw==
X-CSE-MsgGUID: q9y2pEFoSk2zO5aJbiCrYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13890954"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 05:59:51 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 05:59:50 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 05:59:50 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.30) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 05:59:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=doWZMhYn2vash3Az7fP6Q0ldasLvi+dD6wtEhW3TkJUmXC6p7/RgMog+aobje3lAQG4ShKrICuTBZgXIuOPokeIFFy6Y0yIIyZcw6myVrwUk6z6ZPoXBE3jNjaOLsz6OkMWogLBz6G2vRcfg3UXlXObzND0EUOo7uhgcPxTctL+wGOgDs9yaBfbt3JZ1HLmj4sruNeKlwBe3Ll1iCZ3tvUDcQgP5oZXqsERjaI92nGOiI3XhIzWX2nj9c+kv9M9QXd7DM37+0yJWq0QRmk7Xo4wKA29I0vahnXD/KIH9B6+Dssol3zichJdmJPjz0bzw5JlC24jz4GtHcOBmhG0b0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ptzTPD5sACD034vVuI3KbaKzrHOdaytYTAxRGvc+A/0=;
 b=yGjiA24mYaj40FUVE3NUxR0E5bAf4ibB30RKhneNNmcraUVHu02SirVz3ysePP0rw3ERyeM6GyKEuAwhi6xICst8kH33eYNk0DE2o8EufvST5a9yNZisb7NWD4pLtSbFYIOswGJ4wvC+6H6X18eP8n4o7vQFPJaMcvWcRbuSwb1KGCSLocYwYbwXSci5zG0WpyjZv7bqQ16Otb3JgALBnYoA7FfI0ZCgun5wuyobHtNg3PsVkGtKMuGNa3VeNAiRr5nLXzkVSDt+cBv9e1zT5L1YEZPSBFs7ou4I2f60zxqCrc8KvGTX8HAGxZ36KFKoKgA38p5XZy45+5Ik6Tcatw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by CH3PR11MB875824.namprd11.prod.outlook.com (2603:10b6:610:361::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:59:48 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 13:59:47 +0000
Message-ID: <4f6f406a-b531-455f-8c76-863627fc9208@intel.com>
Date: Fri, 4 Dec 2026 19:29:37 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drm/xe/ras: Suppress reports for repeated DB-ECC
 errors
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261203103632.2379654-5-mallesh.koujalagi@intel.com>
 <20261203103632.2379654-8-mallesh.koujalagi@intel.com>
 <073be648-0779-40d3-8f69-518bcbf9e9d5@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <073be648-0779-40d3-8f69-518bcbf9e9d5@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0074.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::7) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|CH3PR11MB875824:EE_
X-MS-Office365-Filtering-Correlation-Id: ecb434d4-8166-4eb9-c71e-08df520edb6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|261009221227099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: XqSGAptUGhiZs5oxltswhOWsqZwZ28lABd+hZLC481BRttmBiN2OdMGMgnGpZ7utOI4S9+5qtlwS3A9xHVZAa3wHrOnWHe31WAt9+WIpQ6CRwxm8yt/jDQqs3z98QAk6/V/ioeaTy+zMXXB47c8wIAnjE/yYWysxYEM7WwOlWZIFxskZ9n5IjP5Ivboy2MgmGW59SUdGy26gyp+sPeiGVIZDJ3GPf53F5hzlfjSWOKitpNFH0HeOXP8kJicsISjRkjBvPFGjXKkLxYaPTaTC/k1P5awm/5haMudRnILW2knVD4kO4oMYy28Y0R57Q9zPhwHBJYHEHNrLaU+iomE2O+CPLxLPnJnsrbtZAYk8ISLEQDPNKVUs+NQiJ1KxPElxjwmP1viw17jgYYQVlwGvdtkLKzJxyAP1RJuaxsgtmce5coLNEpcDRpEtOkjDOPTNyJS+6YQlYPCPFqlQVZSrVEG2P2U2S7MVNr/yfOj/WTgj4kKtN+QoqUHbloObW8+BC43Fth+mR5vaI0R2SBW4MDEXFEJNSl55PJapIOJ7M6PEdw/Z2QZhGywQy+AYKWCyn2yMUjlibJ8T0yVqwwrbmbIRTkMyylI5+Zmj/X8Mr3GgOhoVOQyIex2N97BfEDvNE2uI0WirmMS2dW2FRX3ri7QluC0IoeLAhlv89LjxdJw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(261009221227099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WUxjdkJYT0E3SWc5V3NEKzVob2JLRDVXeTc3V0I0S0tqR2p6Y0NFT0NiKzhj?=
 =?utf-8?B?c01hNmIyNkRPcHJIUXhXb1FQbERQK0xvdXVKMVU4bVZHVElhQ0ljemRmMUhy?=
 =?utf-8?B?VWo3U0k1MGhaVlVYbU9iSmRrNVJRZGsyR283SFhpWlJHQ0VtS0trU1B5QkhK?=
 =?utf-8?B?eVUvM0lMdnRKdllwcnVqM2I4VG55Q2czWDFOK25SSWRqZngwRTRoclR0WVZP?=
 =?utf-8?B?cFlOaSthRWRKYlFncGFHcWt6VWtjZmNGSnJ4U09ZN0t2MWsrZjBjMmd6cHVZ?=
 =?utf-8?B?c2psTEFnODgwWXF0elNGclp2bTc5VEtjYU1BU2R4MHdjTEhFeW80aEJ0M3pK?=
 =?utf-8?B?aW9KRldVc1JzdTNYSXNhWmwxajB5RnJJK1pad0oyeFpIUXBBUmMrODhkVU85?=
 =?utf-8?B?cS9lVEx5dlFmTnpCWU1TUlpkQVozVXRET2Q5RnhNZ0dMV09yMHpYaXE3cTNW?=
 =?utf-8?B?czhPV2JMdXc3ajNpQ1pCZ3dUcVd5ZXEvK2lGaWxDMHRYOUVhckFWeHNHZkYx?=
 =?utf-8?B?SzR1ajM1cWhJbGVtazJydStRNGdBdGVtQld3L3UvSmN0dXQ2Njh6ZG5KVW9u?=
 =?utf-8?B?NzkvbDZydmNXaXMycytGdjVVb2YvVlZVSjNseEp5SDlHZGFvL0FPZjlTMVRG?=
 =?utf-8?B?NDZYbXpkMmRlbzVhbEc4UnExbXIvWXptOFNBTlVrcWw2ZHJieTB0RU81bnlH?=
 =?utf-8?B?eHI5cTZCTzFtRTY2eEt4ZHljbFBTYmhGNjhiWmZ0eWdUaXg3ZDBRQ01FaVpD?=
 =?utf-8?B?RVlEUDJQQjBvRVVsZ3h6SmVDMVNyL09Nc0JCRWJOaVl1VTBpbnVnMlk4aEJn?=
 =?utf-8?B?VUdXRnFhYUh6c2tLUUZ4VGZMTURMWEx1aEtwUytaaWpjcWpjYjNQUGcwVXA4?=
 =?utf-8?B?RFZVNmVjeFRMWWI0dlRNemsvd2R5Z1dkREVUWGM4UWpyTDBueTJwSno1aWk2?=
 =?utf-8?B?bkIzbHBGaUlReHhESklFT0hDNDVRZEE3MTZhL0NocDdMVWw1TmNpUHJaT21l?=
 =?utf-8?B?T0Z5RmNSQ2dDY01WazhiSnUrSUdlVitOUTlJNXU5R2t3OUsxS3F5NGQ3U0xJ?=
 =?utf-8?B?RHpLdFo5VDhPQmdFUE9EOUorWmFYWlpWaEQrLzlUV2thVFF3YlBwVHNURWNh?=
 =?utf-8?B?N29GeWVNcTRoRk9FcmxTZjQ2MmN1WnRkUS9Wc1pLVEQvbEpiQ1VuZXZlbXR0?=
 =?utf-8?B?MkNXQ2hBMGlUT2ZHSDcwdER2YVkxTTArVkRZMTZZZjl3citJalY1TWdGOFhJ?=
 =?utf-8?B?eDA4K1VYKzN5ZzJxUWdpVnh5UjBBemV5ekx3Zll5RVRwOEtiMmFvQmxWcXRV?=
 =?utf-8?B?OTNkaDQvZzAzMG5DQWpaU0dJSTU3RSs1cHhkVndBcVg3WFYyQnRvRS84TWVT?=
 =?utf-8?B?b0FYY3poT1hMTVdMUzdvTlJseDkrN21HUnU4TEpXV2k3QnlGU2NFTWNQb3g0?=
 =?utf-8?B?VnQ3RFd3ZVdPR01SeThLMzNiWDBlajI1U2Y1VHRYVWhOMVl1Z1VxQkpnS1RO?=
 =?utf-8?B?SW84ZTdsMmRyMjhuSVc2UzI1V3BSczNjMUFXbVVXVHMrZVhDUHVka0tPTzlX?=
 =?utf-8?B?MjJIMkptRWpIQTluU0prWVBkUnhJdGNsZGVNeVN4eWRnak5iV1pJNlJlT3d6?=
 =?utf-8?B?TkU4bmJLWUdtb2pjUWhZRE5FVWt2R2c5cEJYcHQ3RmMxUFVhOWZsZk9hemMw?=
 =?utf-8?B?dnQyMHZhZHRUbkpkSm5ybEtqZTdraERoSHR0YUk4MHF4YUR0R2M2MlBLeWgw?=
 =?utf-8?B?TzZDZC81OE41WWd6c3ZuNmdncXMzRGxLMUdZV2RtbDRwUHZQSnRPV2RJRUg3?=
 =?utf-8?B?ZUlyeGlRaEszRVJOOXJnZ3VkTFRBdlk1VmV6b00wUGF1cCtvRGpnR1VmZ0t4?=
 =?utf-8?B?bGNrdHVYYjBTeTRDQWV5WGdPOVdHQXhGRGFxZ2ZQTWNVZkdra2RhcjBvcVkv?=
 =?utf-8?B?NFNhTnlraWd5T1RNNEp5bjF3OVJhTDBSTFZ4NVQ1aWRHaGI5Z2FIUWw0MVNY?=
 =?utf-8?B?TzJzeWFtQXRTSkptb09JeTh1ZzlHU2U3bU15SzM4MnpYaFNLUDdkNXk5UXVh?=
 =?utf-8?B?ZEZteVdBRzlZYkFzdFBuandKRlB5QnVsQy8rNVk5S3ZrZ2NyWm80eE0wYnFa?=
 =?utf-8?B?R2p6c3hJQVloa3VxQWJqL2FYY3dubUdJcmkzSkljZ2xXZytJTkFZOVdIUTN5?=
 =?utf-8?B?Z0xwWndoZXNKUVN3V3crRzY2bkdNV2NpaTc4d2FxdlRLZWNKTEQ5QlBjWVdw?=
 =?utf-8?B?bklic0NQQ3hkM2Z6ejROU08wUDdUNHc0YVVKT2NldmMwRXNNSkl4MW1iMjMx?=
 =?utf-8?B?ejF6RllGSm1ZTVhDMlVRRHQyT1Q5NU14a2ZCL1ZGcUlDSE1Ka0plTkREc1NN?=
 =?utf-8?Q?Td/FuZ0gRhrrQUb4=3D?=
X-Exchange-RoutingPolicyChecked: XU2r1t+OTnBlJKcKynj30hZVwfteJs2Oy9Hm5uu9m8NmZDaDpPC0L4WemtRVCEJIV8vWNodDvW3TtZqfCAWvRUOE3IWFQ4U4Np7X6pBiu0Z6bZmMNn/VsCiy1e7cROWU6P04vVwSFsFJF169+ZxYPIZVpIJ0O3WwMCjb+BFMFK/PO9Xy/+C/cvuM1lkLLkhoXiAKixDFpdzOF5t9GzrtdvjZwzmk464OGWZ8Muk3vAfdGa5N7vemvVE32NNSJygVEKWcNQoqEcCPYnsDfeYYDb/TbZ0Z/oNTs+bDhmaUuT7783fKRsWy5gsTx/xi2RMHfd5fSXJ0F+dEwuxrfxnVwg==
X-MS-Exchange-CrossTenant-Network-Message-Id: ecb434d4-8166-4eb9-c71e-08df520edb6f
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:59:47.6793 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KwLGosF0C15qrXfXFDvi+TNBvIhdWWKw/qd6FpizJre3+ORCISu+mvPqF/wB6mDBAqbtZ/2DceYRcJ9JLKwVwodR8zSLJSi53YxxVAzw/8E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB875824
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 03-12-2026 06:57 pm, Tauro, Riana wrote:
>
> On 03-12-2026 16:06, Mallesh Koujalagi wrote:
>> Repeated DB-ECC errors can be reported for pages that have already been
>> hard-offlined. Such errors are not actionable, but they still generate
>> log messages, error events, and CPER records.
>>
>> Skip reporting when a repeated error on a hard-offlined page is handled
>> successfully. Continue reporting when page offlining is disabled or
>> error handling fails.
>>
>> Cc: Raag Jadav <raag.jadav@intel.com>
>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
>> Suggested-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>> v2:
>> - Remove info log from xe_ras_process_errors(). (Riana)
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 39 +++++++++++++++++++++++--------------
>>   1 file changed, 24 insertions(+), 15 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index df1e3901b4e0..645ff6363444 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -654,12 +654,16 @@ static u8 handle_soc_internal_errors(struct 
>> xe_device *xe, struct xe_ras_error_a
>>       return XE_RAS_RECOVERY_ACTION_RESET;
>>   }
>>   -static u8 handle_device_memory_errors(struct xe_device *xe, struct 
>> xe_ras_error_array *arr)
>> +static u8 handle_device_memory_errors(struct xe_device *xe, struct 
>> xe_ras_error_array *arr,
>> +                      bool *quiet)
>>   {
>>       struct xe_ras_memory_error *info = (void *)arr->details;
>>       u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
>> +    bool recurrent;
>>       int ret;
>>   +    *quiet = false;
>
> you are already setting quiet to false in caller.
Good catch!!, will remove it.
>
>> +
>>       /*
>>        * For memory errors, the recovery action depends on the error 
>> category
>>        *
>> @@ -694,11 +698,18 @@ static u8 handle_device_memory_errors(struct 
>> xe_device *xe, struct xe_ras_error_
>>               break;
>>           }
>>   +        /* Check if the page was already hard-offlined */
>> +        recurrent = xe_ras_get_enable_vram_page_offline(xe) &&
>> +                page_is_hard_offlined(xe, info->sw_address);
>
> Afaiu, address will be added to the list only if page offlining is 
> enabled.
> First check is unnecessary
Ok.
>
>>           ret = handle_page_offline(xe, info->sw_address, true);
>> -        xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
>> -                DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>> -                "Double-bit ECC error detected at sw address 0x%llx\n",
>> -                info->sw_address);
>
> Please move this log to handle_page offline as mentioned in previous rev

As we discussed offline, will set 'quiet' flag in handle_page_offline(), 
based on that CPER logs going to emit.

Keeping log here make cleaner approach.

>
>> +
>> +        /* Suppress reporting for repeated errors on hard-offlined 
>> pages */
>> +        *quiet = recurrent && !ret;
>> +        if (!*quiet)
>> +            xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
>> +                    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>> +                    "Double-bit ECC error detected at sw address 
>> 0x%llx\n",
>> +                    info->sw_address);
>>           /*
>>            * Wedge the device with a bus reset for errors that 
>> require SBR to recover.
>>            * TODO: Trigger SBR using pci_reset_bus
>> @@ -892,6 +903,7 @@ enum xe_ras_recovery_action 
>> xe_ras_process_errors(struct xe_device *xe)
>>               struct xe_ras_error_array *arr = &response.arr[i];
>>               enum xe_ras_recovery_action action;
>>               u8 component, severity;
>> +            bool quiet = false;
>>                 component = arr->counter.common.component;
>>               severity = arr->counter.common.severity;
>> @@ -899,15 +911,6 @@ enum xe_ras_recovery_action 
>> xe_ras_process_errors(struct xe_device *xe)
>>               if (!ras_counter_is_valid(xe, &arr->counter))
>>                   continue;
>>   -            xe_info(xe, "[RAS]: %s %s detected\n", 
>> comp_to_str(component),
>> -                sev_to_str(severity));
>> -
>> -            /* Send event once per component */
>> -            if (!(sent & BIT(component))) {
>> -                sent |= BIT(component);
>> -                ras_send_error_event(xe, severity, component);
>> -            }
>> -
>>               switch (component) {
>>               case XE_RAS_COMP_CORE_COMPUTE:
>>                   action = handle_core_compute_errors(xe, arr);
>> @@ -916,7 +919,7 @@ enum xe_ras_recovery_action 
>> xe_ras_process_errors(struct xe_device *xe)
>>                   action = handle_soc_internal_errors(xe, arr);
>>                   break;
>>               case XE_RAS_COMP_DEVICE_MEMORY:
>> -                action = handle_device_memory_errors(xe, arr);
>> +                action = handle_device_memory_errors(xe, arr, &quiet);
>>                   break;
>>               case XE_RAS_COMP_FABRIC:
>>                   xe_log_comp(xe, ras_sev_to_cper_sev(severity), FABRIC,
>> @@ -929,6 +932,12 @@ enum xe_ras_recovery_action 
>> xe_ras_process_errors(struct xe_device *xe)
>>                   break;
>>               }
>>   +            /* Send event once per component, except for quiet 
>> repeats */
>> +            if (!quiet && !(sent & BIT(component))) {
>> +                sent |= BIT(component);
>> +                ras_send_error_event(xe, severity, component);
>> +            }
>
> As mentioned in previous revision and offline discussion. This is not 
> right. It will skip event for other errors
> like Punit or CSC since error_event has wedge check.
>
> Maybe you should move the error event to per-class handlers like cper

Yes, will handle ras_send_error_event() function in SOC/Device memory 
cases properly.

Thanks,

-/Mallesh

>
> Thanks
> Riana
>
>> +
>>               /* Process and log all errors and then trigger highest 
>> recovery action */
>>               if (action > final_action)
>>                   final_action = action;
