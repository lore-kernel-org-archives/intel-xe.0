Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97120606A32F
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 12:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SmTQ0YtN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6119910FA26;
	Tue,  8 Dec 2026 12:09:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9FAD10FA26
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 12:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731758; x=1828267758;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=mqUTTdea06oakmVCRU/riWLWs0SmrFCY2VwwWjxgE+8=;
 b=SmTQ0YtNrppE40f6IgB5HMoLBRsShDBupDGzV/cwVfRukBKXWAs2HHM1
 HCgCpB9Ph0bYZWaZn6oMA08alnxuVuRZcfOdtzCWF1kjBOCsnLhKU3cwj
 bvKJ6pb1EGQJCwQQkHZDg3IfgnLvzsfygychA5uigUVLIh8eEZYG/Z00E
 g3WOn/HwmmBFPNBDKpPqL6LXZUPo0NEWrLWjWsjcweyI5Z/7Hcj+zbuGg
 51SSrAHDrAidTjlpYRVfpS41VEKzPVI7bE/gNrmhtS0QK+07OWgNhlwrn
 XufxN081Aa4cuM77RiAMSUrjXwuTjb1r/pRdLb17mCG29NC5670iMPNTn Q==;
X-CSE-ConnectionGUID: 1g/kizg6SfqkanfKIkoUyw==
X-CSE-MsgGUID: ytOSYBVaSvORCM+p88jP/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5692783"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5692783"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:09:18 -0800
X-CSE-ConnectionGUID: kYIp/YNaS3C5PZOrNgjDxA==
X-CSE-MsgGUID: ccuKb4/gRoCh7HEIQCkxpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6437644"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:09:18 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:09:17 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:09:16 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.51) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:09:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tifwS18M6zWhmq/CpujFXKZR+yXvtKSudbQsKtrfhf599XfrLgzLrcKW6MtZytyy0ah1A2XHNGaOekxJRbhqx7CaWWAsXsjumF2F6fPNGBAbEmWU/mUhLnbpAiEE+M9c1DF0dWGK+qPTbAroy9x5vS5Hd77KQGKbBl6TfTyFPBMTHWO6nIe8QRHOP5GWS7kvBaG+bLbkoWPvZ4Tx9TKRJc3BF522uSkGiogptRuBJNHlY76iyuxPplFCZ2fQJKYHYEu5dO4vfCnPkF3x2SsCqHfBbjT5fgrFG7vDB52Hzsybqq7d/svH/CbUcl3G54iuFLj3VICFVliyrjVBMvdpSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mqUTTdea06oakmVCRU/riWLWs0SmrFCY2VwwWjxgE+8=;
 b=NcUXfKnx5HQ6BP0FzKF+r2nPkU4mvaOnTy1jmm4GAl3d8rMB/0peAC+BiTmf3wVenb39JSENMeLepaUQMzYbo6fytBD4J/W9HlwwSqqk5fXhqHTReb4fCcNNXAVZ3RgpHZ/b2bY5E9eEKdQfj8vBsewuO+zfkVw+GromlBNOxeevUJqVptwsAtlNWvrJBpE7TXrSTwF3Sy9eAFJsBsBhpS8pNAYVeG/ERT/EZ8gPLzMNOX0f1gVjYp4zcbiysGzk6a966vlHpocjDKtNu/Fsbjl94jQZY8AgigeCRblhpy2RVnhuR0Mj+OTZ7lPbZ8ZcJaMkq5LvSIlFrxd+RVrMyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB5949.namprd11.prod.outlook.com (2603:10b6:510:144::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:09:14 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:09:14 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v6 6/8] drm/xe/vram: Allow splitting a region into pools
Date: Tue,  8 Dec 2026 13:08:36 +0100
Message-Id: <20261208120838.1094716-7-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA1P291CA0012.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::9) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB5949:EE_
X-MS-Office365-Filtering-Correlation-Id: bec09677-b3db-4f39-8762-08df55241323
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: lV3u8B4YStOblqbX03jdXnv5C/6uYkdNf4tA2qFQzBRdF1k3nt2ZzbEln4tgNl5vlS0DSWPj7+WjGG9izwyWvwv2XSe/UcBEN+QyL4j3dTkC9YIFvlDCYIYtSX8Kh8Gmex9pHdZDfZ7UA1LcyN2tuNcQUGh0QhWgjAZ9fA1AEj43Gk/qeLYCGXtmvV2KwD1cR8zXBHeqvEG0nT1ALOuvl80ORqgxoOIMXf4qVnEgxlJEyj7yp+mIu+YjH4r6Wf9/W3oojr2HGNmQHO+ZLsyVSI9mEwGuuDNS4MFZwZONJIJXWg99H/eFXlkhJFDmdYHyN6OB9InbQDnRg0CBVmbCjaCePNnhrhSGAaIKapSMx0jWnmlGAFcjv9HmExMEF8tuuTSKqCtJYTA8pqmZPznAxrcEF09XxcpOY2SwtT8il2dmXrdBL95GyG41VCFDABL39OayndWlEll2jX+O54PKzuu9zk2u8ArbSBB8hOgj51gDJJzT/uuJSg4g7gJDkATD39mJBmGfALChlnxMp5P3pzwE60Sw+TMKkEIL4BFZCC7nPqn9KatVS4Vh0PxpMUJcqT4WGwESkIyNeOcCl/XVOxyyySPwL8L6dhO6F/tvaObs0lStlRVevUC0zPQoCibNmaMPULyJS2VBYCWWWDv8w2OvbzyWpWQ97irrZvb5h+4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QkxudnV6M3NxR1hyZkxjc0MzNjVNL3kyZjhMSThZYXdObG5acjdlSnlHSEVR?=
 =?utf-8?B?dFI0dENibVB6ZHQ5bWlUT3pMb3hvbFVxeVRXOXUxeWZCak1HejNKcm1BNjRo?=
 =?utf-8?B?TEJqZ00wajU0enlWZnUxV3dLL09VeFRnLzR1V3VIUVpydkZENWc0bDdsNHVr?=
 =?utf-8?B?M3BqeFJoZWRLUmpsTnRGUTJ5M1Q2Vkp0OVVUc1dTVm5uNE0vZ0dCNCtEVGZC?=
 =?utf-8?B?QUcxRUtEL2JNbm8zUlBxZVZFcW1xM2hxcjRMUEsvQVNROUJvTVBXZ1VydEd3?=
 =?utf-8?B?aHZGZFU2RTBmdlAzRXVYYmJ5UjR1NEtKVzFCbHUrb2xwOWIyQVJGV3l1cmFZ?=
 =?utf-8?B?QlNKb1ZlalBRTUFvNUVmdjkvZkZFcDlacUtPZmhFY2dQbDB5SUdtZjl3U21z?=
 =?utf-8?B?VHRZVHc3aDdwQWJPTXd0dGtENVFGWUtaYXI4aHZNMGFMWFFlYXJDQkFuWHZh?=
 =?utf-8?B?dWNNUXZCSG9WcEVUa0JYazZ5U1AvR2xxeWhrbzVzOVQrb09lMmFUR2JSdHZB?=
 =?utf-8?B?UGFxK1gzNmo3UkZPTVF4dllmN3FzYzFKQU9WWFFRL3hwdlJtVnNGOG1iaTJQ?=
 =?utf-8?B?VFQ4VFplNi9EUUR1Ynk3cjFUL3FVdjhPVDEvbHNJNkJBZVNPdXNkelE3Nk1N?=
 =?utf-8?B?QU5VT0R3MXIxYk1YZ2krQzd4c3lLbVkyOTRCdGNucHZDRFJLd1FlTDZwbXMv?=
 =?utf-8?B?UWRUc0Jicys1cmZzZStjdzJycmhCS0R6Y25DQ3dhb3dwZUFNam5OQkU3K2FZ?=
 =?utf-8?B?SEtkWGtFeVVicEpSd0Rtc3dLQktBR1ZSOVVGaFZVRldaMko2UVpNSmsvTkZw?=
 =?utf-8?B?SXFvTmlsRCtkVUlLTGdRTVYxQ0xpdkx3MGpBdkFuZHV2ZGFCbkpEeWUwbHZC?=
 =?utf-8?B?V0YwcDNPWDRBYm9lbVdLWGtXQjVvTzRQb1ZkWmwrV1Z1eFlJUk1JSUR3cU56?=
 =?utf-8?B?azFzYk9va1JKaktxdlB4aWJPOGRJallRY3doYWs3bFJCTFM0NHhBZHRJUVBs?=
 =?utf-8?B?SjZSRXllMTZCYW9uNDdYRkZQcWh0WDg2SWNJVmJjNWRMc0VpQjJUeUdNa0xq?=
 =?utf-8?B?QkhyMzZlTUk4TDBaTG5HYURnQmdnb29CbVg2SjMzNW9NaEpSZENCZVJiRVZJ?=
 =?utf-8?B?MnR3SHp6NGNmQ29iZWR1TVQzaFRNMmJwdExjeTl2ODNPYnhEZDNtWndvMEpz?=
 =?utf-8?B?UXJpS0RVL2xwVUxvSk5zNnVsRExXcmszanBPdUR6Y0VIRWtSc3I3SmVFYWJp?=
 =?utf-8?B?OXdZb3dtTzJjbEJqVmVCTk92dXJxT2RxclVVOFRldWMvT0dmS2JwR3JEcTlJ?=
 =?utf-8?B?U0o4V3ZtMERLVDBmS1Y3a1JUcnpzYVJiWXF1MENaMXpSTzRRWTFwc2Z1T0NY?=
 =?utf-8?B?SlNRbndLWFhsYVlGUmEyOEZDeWVpRUppbXdmbXZpbkh5QkFuMXFVYjFndGw3?=
 =?utf-8?B?L2V1L3dkSWN2NGwxRU1vMlBBZHR0Tm9TKzg5MVdma25ROUhhTUFnclYxQVBq?=
 =?utf-8?B?YTNMbzh4V1dydmxyLzVJeDZ0UUkzQXlKbDJhbzN4eTNRZlJuZm04eUl3L1do?=
 =?utf-8?B?aTZvZ3AvTEFMdTJHa2NIVzZIQW9TeVY1NFRNaFNibHVVZ25Vd2h5d3M4cFJv?=
 =?utf-8?B?eEFGT2FHZldlc0VXeTk3OFlpcTRwNEdBTFNocmFtaHlkS2w1Z3U3WWMxSlFs?=
 =?utf-8?B?S1QxM2VRa0MvTXFuS2xhUzVBMGNCOTdpN04zWUZrZjZvRFE0U1NjQnJBTEg4?=
 =?utf-8?B?VTZza05IcSs3bmVpMFp4ZDVQMEM0Vk9NdDlOM2ZwN3RHU0I3eVRDMzgwNkdL?=
 =?utf-8?B?ZjdiVGljTVhRQitzWW5oZjZONUcxcEVRY0JMUmpBU0hGMXRwYXNuRDhIdkFr?=
 =?utf-8?B?TXNWa0hGTVBmNVE4NHJra25ia1RGOEVDSk5BRkRUMmdndXFKT25zZUhldTg3?=
 =?utf-8?B?cUhqVnpER0U3TGFBQTZ5N1M4SHF3K3NuRnpRdjllOFhSbjJNNFBGaWtPNWhi?=
 =?utf-8?B?c3Q4MmcxUDB3MTJUb0dHUjdGeHl6NHJPaHZldytHWUo3eVZ1Vy9rd1FXTStO?=
 =?utf-8?B?d2RCbFdBcG9TRkgyT1RqdFJiZjNtMWpSVzRRK3gyWkduK2VvdS9laS9BZzVs?=
 =?utf-8?B?c3JuSklIQWtDTFMybnhOSkhyS1JrNW12d1V0SGlIKytsNkR4bHFYQWpCNG5Z?=
 =?utf-8?B?SVJETGNlYzZCd0VqRFpTdUpNcllvUE9pbXV2OWVmTlVTU1N4RFNtSHJvb2hj?=
 =?utf-8?B?cFVuREpMNlNCUjlPUlRCdmdsMnIrUnhNaDJ2Q2xiamt2VDRCbXRITkRvYVZW?=
 =?utf-8?B?ZytPcGxicFd4S1hjbVBWNWthQ0kwZGowREpBaEtQRzFQWEJkd3lLNVZvd3Ey?=
 =?utf-8?Q?rwcDYI0d7zH6jKwo=3D?=
X-Exchange-RoutingPolicyChecked: gDQQrX4DBE7NLHKZDByOGrVgic1EZ59HIkmKhK+7lW0uIXJWISbA9wuKlaYiSV6z/jWQc79PYjGz/NraOq8EMIyHRiz4GkdbL+LXXxJhvjW5BIRkUi+x9Q1XTuNrekKt+qPV8sPIYHmwL3GKyXFtS7vmRIXj3gM5s2wd6dijhPMNrbxzxcPVk7q2mTwj1Y/wML1ixjJ/2gjnRgQWJTWyI9Uy0QlM4Rl28l8s7yslQ24NlTQK9XeA3P4dqxyrfPs2V+tl6gdKPxR00axqiXFHhiyr4xcpOYn+gMk7yVXUZEFvE/hAoJMEpfNMpr9Amfjg+/XSbkypHs55jzBXhIdhxQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: bec09677-b3db-4f39-8762-08df55241323
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:09:13.9331 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OM/zJ/IKxqw6ElD+5KeOWD+/7oxb1pDBZA26MnSaZMLq3rvariUp36YS2DC0aZTnuzqYFzH6n9QPo9ILNJzMQ365VlRfTjPQFu4xdTMjeIA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5949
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Add xe_ttm_vram_mgr_add_zone() and xe_vram_pool_create() to carve a
dedicated zone out of a tile VRAM region before its manager is
initialized. zones[0], and with it the general pool, is shrunk by the
same size, and the manager later creates a separate buddy allocator for
the new zone.

Buddy offsets are zone relative, so the general pool can only use 1G
pages if its zone starts at a 1G aligned offset. Carve the new zone out
of the top of the region, so the general pool keeps starting at 0.

The BAR maps a region from its bottom, so on small BAR only the bottom
is CPU visible. A zone is a single range, so only one zone can span both
the CPU visible and the non-visible part. Keep that zone the general
one: on small BAR, carve the new zone out of the bottom of the region,
it has to fit in the CPU visible range and leave some of it to the
general pool. Kernel allocations need CPU access, so this keeps a kernel
pool CPU visible, at the cost of 1G pages in the general pool.

The general pool always exists, so only a kernel pool can be created.

The new pool is not used until the caller publishes it in the tile,
e.g. in tile->mem.kernel_vram. Nothing calls xe_vram_pool_create() yet,
a follow-up change will use it to reserve kernel-only VRAM.

v5:
 - Do the split in the VRAM manager zones, the pool only points to the
   new zone (Matthew Auld).
 - Reword commit message (Matthew Auld).
 - Log the new pool with xe_log_info() like the rest of the VRAM setup.
 - Keep only the general pool across the end of the CPU visible range,
   a new zone has to fit below it.
 - Only allow creating a kernel pool.

v6:
 - Carve the new zone out of the top of the region, unless on small BAR,
   so the general pool keeps 1G pages (Sashiko).

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 59 +++++++++++++++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  2 +
 drivers/gpu/drm/xe/xe_vram.c         | 97 +++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_vram.h         |  2 +
 4 files changed, 159 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 0efc0a9e8d1d5..0c31dcd78eeea 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -626,6 +626,65 @@ void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_mgr *mgr, u64 size)
 	mgr->num_zones = 1;
 }
 
+/**
+ * xe_ttm_vram_mgr_add_zone - Carve a new zone out of a region
+ * @mgr: the VRAM manager, not initialized yet
+ * @size: size of the new zone
+ * @top: carve the new zone out of the top of zones[0], not the bottom
+ *
+ * Carve the new zone out of zones[0] and shrink zones[0] by the same size.
+ * With @top, the new zone is carved out of the top of zones[0], so zones[0]
+ * keeps its offset, see %XE_TTM_VRAM_MGR_ZONE_ALIGN. As the zone offset has to
+ * be aligned, a new zone at the top extends up to the end of zones[0] if that
+ * end is not aligned. Without @top, the new zone is carved out of the bottom
+ * of zones[0].
+ *
+ * Return: the new zone, or NULL if it cannot be added, e.g. because the
+ * manager is already initialized, all zones are in use, @size is not aligned
+ * to %XE_TTM_VRAM_MGR_ZONE_ALIGN or zone 0 is not larger than @size.
+ */
+struct xe_ttm_vram_mgr_zone *
+xe_ttm_vram_mgr_add_zone(struct xe_ttm_vram_mgr *mgr, u64 size, bool top)
+{
+	struct xe_ttm_vram_mgr_zone *zone0 = &mgr->zones[0];
+	struct xe_ttm_vram_mgr_zone *zone;
+	u64 offset, end;
+
+	/* The zones can only change while nothing can be allocated from them */
+	if (ttm_resource_manager_used(&mgr->manager))
+		return NULL;
+
+	/* A manager without zones, e.g. of the device aggregate, cannot split */
+	if (!mgr->num_zones || mgr->num_zones >= XE_TTM_VRAM_MGR_MAX_ZONES)
+		return NULL;
+
+	if (!size || !IS_ALIGNED(size, XE_TTM_VRAM_MGR_ZONE_ALIGN) ||
+	    size >= zone0->size)
+		return NULL;
+
+	end = zone0->offset + zone0->size;
+	if (top) {
+		offset = ALIGN_DOWN(end - size, XE_TTM_VRAM_MGR_ZONE_ALIGN);
+		/* zones[0] can't be left empty */
+		if (offset <= zone0->offset)
+			return NULL;
+		size = end - offset;
+	} else {
+		offset = zone0->offset;
+	}
+
+	zone = &mgr->zones[mgr->num_zones++];
+	*zone = (struct xe_ttm_vram_mgr_zone) {
+		.offset = offset,
+		.size = size,
+	};
+	if (!top)
+		zone0->offset += size;
+	zone0->size -= size;
+
+	return zone;
+}
+
 /**
  * xe_ttm_vram_mgr_addr_to_zone - Find the zone containing an address
  * @mgr: the VRAM manager
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index 5d100759a9727..a0cf9ba99d658 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -17,6 +17,8 @@ struct xe_vram_region;
 int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vram);
 void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_mgr *mgr, u64 size);
 struct xe_ttm_vram_mgr_zone *
+xe_ttm_vram_mgr_add_zone(struct xe_ttm_vram_mgr *mgr, u64 size, bool top);
+struct xe_ttm_vram_mgr_zone *
 xe_ttm_vram_mgr_addr_to_zone(struct xe_ttm_vram_mgr *mgr, u64 addr);
 void xe_ttm_vram_debugfs_init(struct xe_device *xe, struct dentry *root);
 int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index e6b64faab824f..a74cf941495f9 100644
--- a/drivers/gpu/drm/xe/xe_vram.c
+++ b/drivers/gpu/drm/xe/xe_vram.c
@@ -42,6 +42,18 @@ static const char *stringify_vram_binding(enum xe_vram_binding binding)
 	return "Unknown";
 }
 
+static const char *stringify_vram_pool_purpose(enum xe_vram_pool_purpose purpose)
+{
+	switch (purpose) {
+	case XE_VRAM_POOL_GENERAL:
+		return "General";
+	case XE_VRAM_POOL_KERNEL:
+		return "Kernel";
+	}
+
+	return "Unknown";
+}
+
 static bool resource_is_valid(struct pci_dev *pdev, int bar)
 {
 	if (!pci_resource_flags(pdev, bar))
@@ -308,7 +320,8 @@ struct xe_vram_pool *xe_vram_region_alloc_general_pool(struct xe_vram_region *vr
  * xe_vram_tile_alloc_kernel - Initialize the kernel VRAM pool of a tile
  * @tile: the &xe_tile, with its general purpose VRAM pool already allocated
  *
- * Kernel allocations use the general-purpose pool by default.
+ * Kernel allocations use the general pool by default. A kernel only pool with
+ * a zone of its own can be created with xe_vram_pool_create().
  *
  * Return: 0 on success, negative error code on failure.
  */
@@ -382,6 +395,88 @@ static int vram_region_init(struct xe_device *xe, struct xe_vram_region *vram,
 	return 0;
 }
 
+/**
+ * xe_vram_pool_create - Create a VRAM pool backed by a dedicated zone
+ * @vram: the tile VRAM region
+ * @purpose: what allocations from the new pool are for
+ * @size: size of the new pool
+ *
+ * Carve a zone of @size out of @vram, see xe_ttm_vram_mgr_add_zone(), and
+ * create a pool backed by it. Only possible before the region manager is
+ * initialized.
+ *
+ * The new zone is carved out of the top of the region, so the general pool
+ * keeps starting at 0 and its blocks stay aligned for 1G pages, see
+ * %XE_TTM_VRAM_MGR_ZONE_ALIGN.
+ *
+ * On small BAR, the BAR maps the region from its bottom, so only the general
+ * pool, which spans the rest of the region, may cross the end of the CPU
+ * visible range. The new zone is carved out of the bottom of the region, has
+ * to fit in the CPU visible range and leave some of it to the general pool.
+ * This keeps a kernel pool CPU visible, as kernel allocations need CPU access,
+ * but the general pool no longer starts at 0 and can't use 1G pages.
+ *
+ * The general pool always exists, so only a kernel pool can be created.
+ *
+ * The caller has to publish the pool in the tile, e.g. in
+ * &xe_tile.mem.kernel_vram for a kernel-only pool, before any allocation
+ * uses it.
+ *
+ * Return: the new pool, or NULL if it cannot be created.
+ */
+struct xe_vram_pool *xe_vram_pool_create(struct xe_vram_region *vram,
+					 enum xe_vram_pool_purpose purpose, u64 size)
+{
+	struct xe_ttm_vram_mgr_zone *zone0 = &vram->ttm.zones[0];
+	struct xe_device *xe = vram->xe;
+	struct xe_ttm_vram_mgr_zone *zone;
+	struct xe_vram_pool *pool;
+	bool small_bar;
+
+	switch (purpose) {
+	case XE_VRAM_POOL_KERNEL:
+		break;
+	default:
+		xe_log_err(xe, VRAM, -EINVAL, "%s[%u]: cannot create a %s VRAM pool\n",
+			   stringify_vram_binding(vram->binding), vram->id,
+			   stringify_vram_pool_purpose(purpose));
+		return NULL;
+	}
+
+	/* Rejected by xe_ttm_vram_mgr_add_zone() as well, checked first for the math below */
+	if (!vram->ttm.num_zones || !size || size >= zone0->size)
+		return NULL;
+
+	/* On small BAR, only the general pool may cross the end of the CPU visible range */
+	small_bar = vram->io_size < vram->usable_size;
+	if (small_bar && zone0->offset + size >= vram->io_size) {
+		xe_log_err(xe, VRAM, -ENOSPC,
+			   "%s[%u]: no room for a %s VRAM pool of 0x%llx bytes in the CPU visible range\n",
+			   stringify_vram_binding(vram->binding), vram->id,
+			   stringify_vram_pool_purpose(purpose), size);
+		return NULL;
+	}
+
+	pool = vram_pool_alloc(vram, purpose, NULL);
+	if (!pool)
+		return NULL;
+
+	zone = xe_ttm_vram_mgr_add_zone(&vram->ttm, size, !small_bar);
+	if (!zone) {
+		drmm_kfree(&xe->drm, pool);
+		return NULL;
+	}
+	pool->zone = zone;
+
+	xe_log_info(xe, VRAM,
+		    "%s[%u]: created %s VRAM pool in zone %u: offset=0x%llx size=0x%llx\n",
+		    stringify_vram_binding(vram->binding), vram->id,
+		    stringify_vram_pool_purpose(purpose),
+		    (unsigned int)(zone - vram->ttm.zones), zone->offset, zone->size);
+
+	return pool;
+}
+
 /**
  * xe_vram_pool_place - Fill in the TTM placement of a pool
  * @pool: the VRAM pool
diff --git a/drivers/gpu/drm/xe/xe_vram.h b/drivers/gpu/drm/xe/xe_vram.h
index 904a52c54d578..62de2abb0a172 100644
--- a/drivers/gpu/drm/xe/xe_vram.h
+++ b/drivers/gpu/drm/xe/xe_vram.h
@@ -21,6 +21,8 @@ int xe_vram_probe(struct xe_device *xe);
 struct xe_vram_region *xe_vram_region_alloc_device(struct xe_device *xe);
 struct xe_vram_region *xe_vram_region_alloc_tile(struct xe_device *xe, u8 id);
 struct xe_vram_pool *xe_vram_region_alloc_general_pool(struct xe_vram_region *vram);
+struct xe_vram_pool *xe_vram_pool_create(struct xe_vram_region *vram,
+					 enum xe_vram_pool_purpose purpose, u64 size);
 int xe_vram_tile_alloc_kernel(struct xe_tile *tile);
 
 void xe_vram_pool_place(const struct xe_vram_pool *pool, struct ttm_place *place);
-- 
2.34.1

