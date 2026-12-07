Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6161606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CXXAOwcR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62AE110F637;
	Mon,  7 Dec 2026 19:25:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5727C10F610;
 Mon,  7 Dec 2026 19:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671496; x=1828207496;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=wxvsi0cohF16FxU4FIhms+4ayMFzDOwDB/GdE4Lqi8M=;
 b=CXXAOwcR4Kwix1WaPnku4x9LBVp5v7x2OaZMUV+OO1sEXkxIOu1O8K4n
 fgDzSQMF31AMO+9T2som+YlaY/373QO757eOPdypfaFoJC8dops8NIGd1
 yHC0IA/exe/1JnS8h7mrti+xllu+rxyxpbzUalWUxqDKpGadpOUw8IXGM
 5aHUgT80KMqBZN3REjjrnidWQJLlma2i+lN/tyRvXIjqhhZU+UJI4q5r/
 zeyWU8jiFLH0NRYuGiZ25X/LNMeMyuex7sSXekYYHlFi5QqTyNxA5motu
 b7M/18BG/wY3/FSDLfg5RuzlWxLRPZ6JiAMwxcj/jpoFNOb642nWDNZw1 w==;
X-CSE-ConnectionGUID: aXdHYUTyQROZafaf115v/Q==
X-CSE-MsgGUID: jmzal1ZaQnuWRhBgxOpt/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5482974"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5482974"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:52 -0800
X-CSE-ConnectionGUID: Jar0ZUjnSCqsj/O8eDfNVQ==
X-CSE-MsgGUID: ZJjYMxI4T2yF+7XYqAO7tQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14898161"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:52 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:50 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:50 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.60)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o7kDvQ3wA3a8LtvERSHkZp7NYNe8udcYfkfaNv2vQlsb6R86iEpCiP/5oUAMpWxRt6f5E5XI/clAZpOBe/j3B/mjuCQqx3uSz/17j+jv/Sr/MCe3W7B8YnO2yKku+soPLITrNgaJ631qKxpEvIMtcAApYX6RXjoA0wthqHFdi2goGocB7T+0RVUi+k2GAbGtFyom7EaL+vuoTuMV1lihr+W5WbMb7pkFHeekI3zwK45/0LAQQKCA6Yhmi/SeGzPrfYx0WYen9ICrWsorwQmejEzmqXdNOW8NWZgwSqaisMz+hjESMzaK9USghtAmpHL7vX82Gt2JurqcxrLat4gZ3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wxvsi0cohF16FxU4FIhms+4ayMFzDOwDB/GdE4Lqi8M=;
 b=Es6ZPuu3JX+BfPuiRQddggniKWsKcEOEL6F0oiRh5d8iRIMUBd+LYo7roWdIS9NqdtTjOSg0CWIekCFsPRfKkF9n9pEv/WQjglTcXG5Shk0JhWbMWMKDSdsHWFz/EpCBpaKwOnMtvl1barMCraOftTdJI78CoCDuUZNRcANIU8JRMjxoK/g5ZRt112Atz0PhVGCMLvEK3K2qt2joQdBA6a3ehZpMjWSLxHDlJhbKrNAqMoXPrK5O9A/41gqdLPkshFQGKF+Tg85MMlmAgbWD+JN05eQC+Oro+nG5g57l61j9rGmqutCsR3CVWnCOewyj48YxHcHCxO7QySLBhg7GJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:44 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:44 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH v2 06/13] drm/i915/ddi_mgr: Add support for dynamic DDI
 allocation
Date: Mon,  7 Dec 2026 21:24:08 +0200
Message-ID: <20261207192418.1584765-7-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
In-Reply-To: <20261207192418.1584765-1-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: GV3PEPF0001DBC7.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6b3) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e212138-f1cb-44d2-c580-08df5497be5f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021130227099003|261021135927099003|261022115727099003|261021133027099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026130827099003|261026140227099003|261022075727099003|261026135527099003|261022113327099003|261021123027099003|261009221227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: NFgTArVotVHuXVO2tfrv8vJ7o/rHq/viJNNqN1aDnONb5sUvhs9mFoCwK+Yc/oMKOJihofhkvz9NAuAPBMMJxS+cNrQD+VqRM7H3FrJgNm6veGr0ToYiidOLFIjFcumJ1G25S3CRbDJ8nlifRqnD/+UcnGgfQ0j4z1Ug9zk9pL3It+qIj1bgyjBn4DiAalnUGvXUAksYQYvCtLORnDkHe9VKJnui7OG4xkCwmF+dP0qTWqbMU9Hhc0zXAkp3RNq1I9nWdtrJKxZtBSBFFeAqir6o1PeOY8HH2JmGFGez7OkEf6c5Z3PtC90u/J5xuM3wV2l1tD1bicR8+SqNJUH5HYQk4dZYgUgJ1EPGwwgnbH7D+BqPieMYBlzp6EX6oWxj3PChoMUxkkgTgCTwdfYNuj8OFTva1OWRcUKtO77HZHZEVPMUyG76mm5TVEWQBG16nEQI7nXGQfOBhtnEIQLEjeplXb9b+qANgE+2rC20CFfEcm/VTlG3BvJBIOI7orK5N8gU1pHr4rCCw2FaXgmzIIhE4ZsNLe2V1DLQMx8BpYjt0VWGnr2xU+aIRz+nwLU0Nzrh97mNW1i4UbaK+dfFhRR10/5noW04kJULR105kCoVCsU0tZ63KfInmM93hih+WfGgMz3ScCw4mY41RcGrpAUvCvSoOcNicBV6+a9Y9xs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021130227099003)(261021135927099003)(261022115727099003)(261021133027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026130827099003)(261026140227099003)(261022075727099003)(261026135527099003)(261022113327099003)(261021123027099003)(261009221227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bStienM0U1liMXo2SmVWTDhLNnBpaG9HS3MzNE5Bek1MU0ptTWZVQ2dsZzdT?=
 =?utf-8?B?M3hkckRub0xoazZDNkUrVGtxRkJVak5DdFNQdGlQQWR6SWZuY3FreUh6T1hL?=
 =?utf-8?B?a1BuZXZFVloxdnBIZ3ZkNkNmZmEyeFhTVmtvYkZwWnhHWEgyTTNlWVpWUmsr?=
 =?utf-8?B?a2lDWUlkMnN0ZEk2a05qMVRYT3hxR3QyeHllcmtVdE5WaWUxM1NtWlkzZ2lm?=
 =?utf-8?B?MWg1OFE3aVRwUDhreWZ4cTVBeTN6em5zOGV0cy9jV04za2NmUjN2ZFJPclR5?=
 =?utf-8?B?bWpVOXdrZ2NCUFlJSVhEc0lVcGRDVm5pWFg4WUl0STZhS1dXU1QyNTZhODYx?=
 =?utf-8?B?Tk54STFqK3NIaDUyVVFETWpPeE5mQ1U1UkZka1UyQ0lkNnZnZlExYjNFSlgr?=
 =?utf-8?B?b2VYcTFXdjUxT0NoWWZMY3dlbytoWG1YbmtJMGpIUXdEVUdRVFFmWFpaMHU4?=
 =?utf-8?B?M2Y1dUlwa2dpZnRrLzZ1eUt4Rm81UDN4ZXh3MWhlOWtjM1Nhamdaa2w0cndQ?=
 =?utf-8?B?TnJLYy9pTmJRSEY3MUU3aTk3cTVHNEhyTlVUREtSSVUwV1JEZnJvbVEyTmcv?=
 =?utf-8?B?eXJnV1lrTmdyL0pFa3d4U2tJSFhPSUhZM3JnT1ZZZDQ4Qm8wQmZ1VFRkU3Bq?=
 =?utf-8?B?ZjlnWjhSbzJwUExhYTJFZVEzVXBxOHFzL1FHQUdDRmtTYU5ySC9OdkVOMW9s?=
 =?utf-8?B?QTBSZHFBSGcvMUdSaXpWbmd6UHZEalc4WUlpdEV4eVpwby8xTG80bFBJUVBu?=
 =?utf-8?B?cXRveld5Wm1SNHV2MnVGcTBYR3pHVklwV2MvdUMvODVpS3hGa3VIdkV6aWpQ?=
 =?utf-8?B?N2llM2tUZ2hUU2dOTGszUU9EZ0tQVlhuT2RVZDhadTc2RnBnNzk3STVTdjh3?=
 =?utf-8?B?dUdyd21WendZcEhmWkdOQ1V6OHRPM1NmaG9may9kNzhqaFFHMDNBQzJvSEtJ?=
 =?utf-8?B?T2VrY24wNTdSUDhjelNlME9FNE9GRGNyc0ExY2FSVjlwUWNSRzJzZW9MVXJX?=
 =?utf-8?B?a1hnUHZCN3ZUd3h3YkRGbkhRWjA0eDZXQlFUZldFMVVnejI0dmxTRG1vNEpq?=
 =?utf-8?B?aFhoM1B3aUdDMDAxZzZsY05sYTFZV09UL0pLcUlYamR0TzAyWDh0d01NRWpP?=
 =?utf-8?B?T0JGN1QrbWluR1VzNFRLQWFBOURGcTF1RytIYkR5T3Zic29WVVNnbktLSmZV?=
 =?utf-8?B?cWdtQXAwclFWTXdPMnpkRTlQNHI3VWUyT3pwdXExVDF3bUt0S0IvbS9zR2k4?=
 =?utf-8?B?M1c5SjFLbGJFRHlGZEhEQkIvR2s5Q2paVDVTOUtnckQ2ZnpsdWMrei8xMEk3?=
 =?utf-8?B?OG1YbTlCcThoRDdibEVaaTB6RVVmNzRRZGt3cHh0NmFZdVVCT3hnaU02Z1J3?=
 =?utf-8?B?cFFJcEpJQk52dk1INjRuSXJrU1EyMjV1dE5LTllnelFQTW8ybm9XdWlsQVBR?=
 =?utf-8?B?Z1pURlczRmptS2NiSlJtL25pelFXWGw0dW1EYmJ3ZmJqOWpkZVRkVm83RDFu?=
 =?utf-8?B?dUlzT0xVWFpvOUFYSXVYU3AvNE9kZEt1T0M2TUg1SHhsNWFYYlFNazB3TVZL?=
 =?utf-8?B?dWlnbWNlWDVRSDhrSDNncXpaOEpHNjdCREx6SWJuZDEzYWdrNU82d09pQ1E4?=
 =?utf-8?B?b1RVS1BmYVhNRFlOcUJmY1FIQVQ1RnZFUVdFT09FMzNaS0loSks2c2Qza2Rh?=
 =?utf-8?B?QnVqZ2pyMXd5WkZxVVVCUVJEQUtqNC81UHNlRExNTmFheXhlclpWdkZYYmNh?=
 =?utf-8?B?ajZaVmF3Uzd2TXJUWmlEb1BVOENGT3RPQjdQYmhUSEs0UnNlWXozK0o2T0Uy?=
 =?utf-8?B?RnFrWExxWUFRemlvYmJYZ0lDbmRIM0xzc0V0N2VUNWwwU3h6SzRWSjZ6OVZX?=
 =?utf-8?B?dmpjVnl6aFdVNGptM011SitVZE5zNllIT1FITjRTakhEZUExaWpLWWpQZUpM?=
 =?utf-8?B?NEl0eTNUbURXejBxSlgyTGZJOXI1ci9vMC8zcllUd3RzRWFvLzJ1LzdxWld2?=
 =?utf-8?B?ZkZLNlRqNVovV2VWUEh3OFI1ZjdkMWVndk1nKzV5LytHdnVDMHRYZTAxc1JC?=
 =?utf-8?B?K3FMbzNxRDJ3YVM1MXRRUndYV2FxVVZLK1VaOGVvQUJiRitUaW9ZSEJJRGZ6?=
 =?utf-8?B?MmFkUmlrVS9raFFKTlgvV3l0OWZXV2xON29vVzBqaXBpZmxxR2ZqanExL0NQ?=
 =?utf-8?B?bUw3R2N3RmhPdmdKcEIzT3pFbGhrWjA5SGRXR21Ed1dCMEd3QW1VM2lyUTJo?=
 =?utf-8?B?WmN4QzVEanVFZEVUMDF3V0hOK1hRYkZwY0tCeHRqZlpMR0JTbU4xRjNEQ2dw?=
 =?utf-8?B?RmUzaFNQQVBNT1VhYnNBWE5OWFZ2c2lLa0FSVUFLYzR3eEN0K2pndz09?=
X-Exchange-RoutingPolicyChecked: Kgbv+Di/K+Qd7zE0cIsVK1gMK2k64FbYAJiCo9iinN4vVvHeclKFL0lWS6Vha3YVe1UeB3b2VU7Gvg+QZ8kqePiq4Y2RXfLz/Jx4jAjPIv8nGeHX6k53tTIJKDGseA/dbKRIPj15yDmlsRwtfzVOHRPtWCeIVg2O+0I2hyIIk1On/bcBAVM2RUYJJWT/fAXrwVV1DGazYW6VXkUcy8+8ydP5RrhDcVX2jh/rQuF2tfZWQqJmNVnktdyDfoyDTRa48aFV4VD6fs8XHFESMi+GTNwVyyWLd7uZRBhASqNmNtNW/CQsVR+ye0nLZDRaQwwmMe1bzgkxmGyc2KT4KoyeiA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e212138-f1cb-44d2-c580-08df5497be5f
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:42.5272 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h/WCcl7Ee2R0M4zBcoH9KhutGcbCP4C0f74A4Nx2e5H+MkzGgi1d8NiT+WEV2Ivdb2K0apDwLgMFavzi6dgxSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6953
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Type-C ports described in VBT need a DDI assignment to drive a legacy or
DP-alt PHY, or a TBT DP-in adapter. eDP panels on Type-C PHYs and
dedicated external ports have preallocated, fixed DDIs; the latter are
not controlled by the Type-C subsystem.

The driver allocates DDIs for dynamic legacy ports; IOM and TBT firmware
handle DP-alt and TBT-alt allocations, respectively. IOM_DP_RESOURCE_MNG
exposes the shared pool for VBT ports with dynamic-DDI support and
eligible alt-mode ports. A free DDI can be assigned to a PHY or DP-in
adapter on demand.

Firmware allocates and releases DDIs as alt-mode sinks connect and
disconnect, regardless of whether userspace enables them. Connected but
unused alt-mode sinks can therefore occupy DDIs needed by a legacy sink
the user wants to enable. Driver control over all allocations would let
assignments follow the requested display configuration. Alas, the
hardware design on current generations does not allow this and instead
imposes a complex allocation scheme involving both the OS and firmware.

Add a manager to read VBT and IOM state before GMBUS and output setup,
inherit existing legacy DDI assignments from BIOS and allocate free
supported DDIs, preferring DDI-to-PHY identity mappings. Each DRM
encoder keeps a fixed DDI in encoder->port. The DDI assigned to a legacy
PHY determines which encoder handles it, whether inherited from BIOS/GOP
for an active or inactive port or newly allocated by the driver.

For now, this enables only static legacy DDI allocation. Legacy DDIs are
inherited from BIOS or allocated only during driver loading and system
resume, and these assignments remain unchanged during runtime. Runtime
reallocation support will be added in a follow-up series.

AUX and DDI/PHY/PLL register accesses use the allocated DDI instance.
Legacy HPD and GMBUS DDC pins identify the PHY, while DP-alt/TBT-alt HPD
sources identify the DDI. An encoder selected for a legacy PHY must use
that PHY's HPD source, DDC pin and VBT capabilities, including link
limits, and switch to legacy Type-C mode. Its logical HPD pin stays
fixed; the HPD mapping selects the HW source. Other pool encoders remain
non-legacy, including those whose DDI is unallocated. PHY-specific VBT
data follows the selected PHY through encoder->devdata; AUX channel
selection stays tied to the fixed DDI.

DDC adapters for pool encoders must be separate from the ordinary
per-pin adapters:
a pool encoder's original VBT entry may specify no DDC pin, and its
default pin may already be used by a non-pool port. Each pool encoder
keeps the same DDC adapter while only the physical pin driven by that
adapter changes, so its HDMI connector's userspace DDC symlink remains
unchanged. Ordinary adapters retain their fixed physical pins.

If allocation fails after successfully reading and verifying the pool,
keep its encoders available for alt-mode sinks and disable legacy
operation. Earlier initialization failures retain the original port
configuration.

Follow-up patches will add the connector and DDC adapter support,
suspend/resume handling and activation of the pool.

v2:
- Add a DOC: overview of DDI allocation to the Intel display
  documentation (Jani).
- Use a common helper to check whether a DDI belongs to the pool.

Cc: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 .../gpu/intel-display/dynamic-ddi.rst         |   8 +
 Documentation/gpu/intel-display/index.rst     |   1 +
 drivers/gpu/drm/i915/Makefile                 |   1 +
 drivers/gpu/drm/i915/display/intel_ddi_mgr.c  | 860 ++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_ddi_mgr.h  |  18 +
 .../gpu/drm/i915/display/intel_ddi_mgr_regs.h |  40 +
 .../gpu/drm/i915/display/intel_display_core.h |   3 +
 drivers/gpu/drm/xe/Makefile                   |   1 +
 8 files changed, 932 insertions(+)
 create mode 100644 Documentation/gpu/intel-display/dynamic-ddi.rst
 create mode 100644 drivers/gpu/drm/i915/display/intel_ddi_mgr.c
 create mode 100644 drivers/gpu/drm/i915/display/intel_ddi_mgr.h
 create mode 100644 drivers/gpu/drm/i915/display/intel_ddi_mgr_regs.h

diff --git a/Documentation/gpu/intel-display/dynamic-ddi.rst b/Documentation/gpu/intel-display/dynamic-ddi.rst
new file mode 100644
index 0000000000000..ac7d5e4d5c18b
--- /dev/null
+++ b/Documentation/gpu/intel-display/dynamic-ddi.rst
@@ -0,0 +1,8 @@
+.. SPDX-License-Identifier: MIT
+.. Copyright © 2026 Intel Corporation
+
+Dynamic DDI Allocation
+======================
+
+.. kernel-doc:: drivers/gpu/drm/i915/display/intel_ddi_mgr.c
+   :doc: Dynamic DDI allocation
diff --git a/Documentation/gpu/intel-display/index.rst b/Documentation/gpu/intel-display/index.rst
index e81f49bf20df6..bfbb7845cd266 100644
--- a/Documentation/gpu/intel-display/index.rst
+++ b/Documentation/gpu/intel-display/index.rst
@@ -40,6 +40,7 @@ driver. The display driver isn't an independent driver in that sense.
    hotplug
    dp-link-training
    dp-link-capabilities
+   dynamic-ddi
    plane
    psr
    snps-phy
diff --git a/drivers/gpu/drm/i915/Makefile b/drivers/gpu/drm/i915/Makefile
index ba7eecfffdca1..3357d84ca56aa 100644
--- a/drivers/gpu/drm/i915/Makefile
+++ b/drivers/gpu/drm/i915/Makefile
@@ -349,6 +349,7 @@ i915-y += \
 	display/intel_cx0_phy.o \
 	display/intel_ddi.o \
 	display/intel_ddi_buf_trans.o \
+	display/intel_ddi_mgr.o \
 	display/intel_dip.o \
 	display/intel_display_device.o \
 	display/intel_display_trace.o \
diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
new file mode 100644
index 0000000000000..ed9d27fbadb4d
--- /dev/null
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
@@ -0,0 +1,860 @@
+// SPDX-License-Identifier: MIT
+/* Copyright © 2026 Intel Corporation */
+
+/**
+ * DOC: Dynamic DDI allocation
+ *
+ * Hardware and firmware
+ * ---------------------
+ *
+ * Type-C ports can share a pool of DDIs. For legacy DP, HDMI, or DP Alt
+ * Mode, assigning a DDI routes its output to the PHY that drives the
+ * physical connector. For Thunderbolt, the DDI feeds a DP IN adapter
+ * that tunnels the DP stream to the sink.
+ *
+ * The OS display driver can assign a DDI to a legacy DP or HDMI PHY.
+ * Firmware assigns and releases DDIs for DP Alt Mode and Thunderbolt as
+ * sinks connect and disconnect. Ports with a dedicated DDI, including
+ * eDP panels on Type-C PHYs, keep their fixed assignments.
+ *
+ * Connected DP Alt Mode and Thunderbolt sinks can occupy every
+ * DDI in the pool even if userspace has enabled none of their displays.
+ * A newly connected monitor then has no DDI to drive it. What the driver
+ * can detect depends on the connection type:
+ *
+ * - DP Alt Mode and Thunderbolt need a DDI for HPD and AUX. The driver
+ *   receives no hotplug indication and cannot discover the monitor.
+ * - Legacy DP has PHY-based HPD, so the driver can receive a hotplug
+ *   indication, but it needs a DDI for AUX transactions such as reading
+ *   EDID.
+ * - Legacy HDMI has PHY-based HPD and can use the PHY's DDC pin to read
+ *   EDID without a DDI, so the monitor can still be discovered.
+ *
+ * In all three cases the driver needs an assigned DDI to enable the
+ * output.
+ *
+ * Driver allocation
+ * -----------------
+ *
+ * The manager uses VBT and IOM state to discover the pool, inherits legacy
+ * assignments from the BIOS, and allocates available DDIs to the remaining
+ * legacy PHYs. The driver currently assigns legacy DDIs at load and
+ * restores or re-establishes those assignments on system resume. The
+ * assignments stay fixed during runtime.
+ *
+ * Each encoder keeps a fixed DDI and AUX channel. When a DDI is assigned
+ * to a legacy PHY, the encoder uses that PHY's HPD source, DDC pin, and
+ * VBT capabilities. For alt-mode connections the HPD source follows the
+ * DDI.
+ *
+ * Planned runtime allocation will let the driver assign and release legacy
+ * DDIs while the system is running. Firmware will still control DP Alt
+ * Mode and Thunderbolt assignments, so connected sinks can still exhaust
+ * the pool.
+ */
+
+#include <linux/iopoll.h>
+#include <linux/minmax.h>
+#include <linux/seq_buf.h>
+#include <linux/string.h>
+#include <drm/drm_managed.h>
+#include <drm/drm_print.h>
+
+#include "intel_bios.h"
+#include "intel_ddi_mgr.h"
+#include "intel_ddi_mgr_regs.h"
+#include "intel_de.h"
+#include "intel_display.h"
+#include "intel_display_core.h"
+#include "intel_display_regs.h"
+#include "intel_display_rpm.h"
+#include "intel_display_types.h"
+#include "intel_display_utils.h"
+#include "intel_dp.h"
+#include "intel_gmbus.h"
+#include "intel_hotplug_irq.h"
+#include "intel_tc.h"
+
+#define INTEL_DDI_MGR_NUM_PORTS 4
+
+enum intel_ddi_route_mode {
+	/* DP-alt/TBT-alt, with allocations managed by firmware. */
+	INTEL_DDI_ROUTE_ALT,
+	/* Legacy DP/HDMI, with allocations managed by the driver. */
+	INTEL_DDI_ROUTE_LEGACY,
+};
+
+struct intel_ddi_route {
+	/*
+	 * Physical legacy PHY, or TC_PORT_NONE in ALT mode.
+	 * TODO: Use a PHY enum instead of enum tc_port.
+	 */
+	enum tc_port phy;
+	enum intel_ddi_route_mode mode;
+};
+
+struct intel_ddi_mgr {
+	/* Only route entries with a bit set in pool_ddi_mask are used. */
+	struct intel_ddi_route route[INTEL_DDI_MGR_NUM_PORTS];
+	u8 ddc_pin[INTEL_DDI_MGR_NUM_PORTS];
+	u8 pool_ddi_mask;
+	u8 legacy_phy_mask;
+	u16 ddc_pins;
+	bool has_hdmi;
+	bool enabled;
+};
+
+struct intel_ddi_hw_state {
+	struct intel_ddi_route route[INTEL_DDI_MGR_NUM_PORTS];
+	u32 inherited_resources;
+	u32 current_resources;
+	u8 pool_ddi_mask;
+	u8 busy_ddi_mask;
+	u8 assigned_phy_mask;
+	u8 allocated_ddi_mask;
+};
+
+static enum port ddi_to_port(int ddi)
+{
+	return PORT_TC1 + ddi;
+}
+
+static enum tc_port ddi_to_tc(int ddi)
+{
+	return TC_PORT_1 + ddi;
+}
+
+static enum hpd_pin tc_to_hpd_pin(enum tc_port tc_port)
+{
+	return HPD_PORT_TC1 + tc_port - TC_PORT_1;
+}
+
+static bool ddi_mask_has_port(u8 mask, enum port port)
+{
+	return in_range(port, PORT_TC1, INTEL_DDI_MGR_NUM_PORTS) &&
+		(mask & BIT(port - PORT_TC1));
+}
+
+static bool intel_ddi_mgr_is_enabled(const struct intel_ddi_mgr *mgr)
+{
+	return mgr && mgr->enabled;
+}
+
+bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+
+	return mgr && ddi_mask_has_port(mgr->pool_ddi_mask, ddi);
+}
+
+bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+
+	return mgr && mgr->pool_ddi_mask && mgr->has_hdmi;
+}
+
+static const char *iom_lock_owner(u32 semaphore)
+{
+	switch (semaphore & IOM_REQUESTOR_ID_MASK) {
+	case IOM_REQUESTOR_ID_IOM:
+		return "IOM";
+	case IOM_REQUESTOR_ID_TBT0:
+		return "TBT0";
+	case IOM_REQUESTOR_ID_TBT1:
+		return "TBT1";
+	case IOM_REQUESTOR_ID_DISPLAY_ENGINE:
+		return "Display Engine";
+	default:
+		return "unknown";
+	}
+}
+
+static bool iom_trylock(struct intel_display *display, u32 *semaphore)
+{
+	u32 request = IOM_DP_HW_SEMLOCK | IOM_REQUESTOR_ID_DISPLAY_ENGINE;
+	u32 mask = IOM_DP_HW_SEMLOCK | IOM_REQUESTOR_ID_MASK;
+
+	intel_de_rmw(display, IOM_DP_HW_RESOURCE_SEMAPHORE, mask, request);
+	*semaphore = intel_de_read(display, IOM_DP_HW_RESOURCE_SEMAPHORE);
+
+	return (*semaphore & mask) == request;
+}
+
+static int iom_lock(struct intel_display *display)
+{
+	u32 semaphore;
+	bool acquired;
+	int err;
+
+	assert_display_rpm_held(display);
+
+	intel_de_rmw(display, IOM_HIP_INDEX, IOM_HIP_INDEX_MASK,
+		     IOM_HIP_INDEX_RESOURCE_MGMT);
+
+	err = poll_timeout_us(acquired = iom_trylock(display, &semaphore),
+			      acquired, 10, 100000, false);
+	if (!err)
+		return 0;
+
+	drm_warn(display->drm,
+		 "DDIMGR: IOM DDI lock timeout: owner %s, register %#x\n",
+		 iom_lock_owner(semaphore), semaphore);
+
+	return err;
+}
+
+static void iom_unlock(struct intel_display *display)
+{
+	intel_de_rmw(display, IOM_DP_HW_RESOURCE_SEMAPHORE,
+		     IOM_DP_HW_SEMLOCK | IOM_REQUESTOR_ID_MASK, IOM_REQUESTOR_ID_DISPLAY_ENGINE);
+	intel_de_posting_read(display, IOM_DP_HW_RESOURCE_SEMAPHORE);
+}
+
+static int resource_to_available_ddi_count(struct intel_display *display, u32 semaphore)
+{
+	u32 gray = REG_FIELD_GET(IOM_DDI_AVAILABLE_MASK, semaphore);
+
+	switch (gray) {
+	case 0x0:
+		return 0;
+	case 0x1:
+		return 1;
+	case 0x2:
+		return 3;
+	case 0x3:
+		return 2;
+	case 0x6:
+		return IOM_DDI_REPORTED_MAX_FREE; /* At least four resources are available. */
+	default:
+		drm_WARN(display->drm, 1, "DDIMGR: Invalid DDI availability %#x (semaphore %#x)\n",
+			 gray, semaphore);
+
+		return -EINVAL;
+	}
+}
+
+static u8 resource_to_pool_ddi_mask(u32 resources)
+{
+	u8 pool_ddi_mask = 0;
+	int ddi;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++)
+		if (IOM_DDI_CONSUMER_GET(resources, ddi) != IOM_DDI_CONSUMER_RESERVED)
+			pool_ddi_mask |= BIT(ddi);
+
+	return pool_ddi_mask;
+}
+
+static void verify_ddi_counts(struct intel_display *display, u32 resources)
+{
+	u32 semaphore;
+	int available_ddis, free_ddis = 0;
+	int ddi;
+
+	semaphore = intel_de_read(display, IOM_DP_HW_RESOURCE_SEMAPHORE);
+	available_ddis = resource_to_available_ddi_count(display, semaphore);
+
+	/* The hardware count covers all eight slots, not just our four TC DDIs. */
+	for (ddi = 0; ddi < IOM_DDI_NUM_SLOTS; ddi++)
+		if (IOM_DDI_CONSUMER_GET(resources, ddi) == IOM_DDI_CONSUMER_FREE)
+			free_ddis++;
+
+	drm_WARN(display->drm, free_ddis > INTEL_DDI_MGR_NUM_PORTS,
+		 "DDIMGR: Free DDI count %d exceeds supported count %d\n",
+		 free_ddis, INTEL_DDI_MGR_NUM_PORTS);
+
+	if (available_ddis < 0 || available_ddis == min(free_ddis, IOM_DDI_REPORTED_MAX_FREE))
+		return;
+
+	drm_dbg_kms(display->drm,
+		    "DDIMGR: DDI count mismatch: available %d%s, free %d (semaphore %#x, table 0x%08x)\n",
+		    available_ddis, available_ddis == IOM_DDI_REPORTED_MAX_FREE ? "+" : "",
+		    free_ddis, semaphore, resources);
+}
+
+/* TC PHY consumer (legacy or DP-alt), rather than a TBT DP adapter. */
+static bool consumer_is_dpalt_legacy(u32 consumer)
+{
+	return consumer & IOM_DDI_CONSUMER_DPALT_LEGACY &&
+		REG_FIELD_GET(IOM_DDI_CONSUMER_PHY_MASK, consumer) < INTEL_DDI_MGR_NUM_PORTS;
+}
+
+/* Caller must first check consumer_is_dpalt_legacy(). */
+static enum tc_port consumer_to_phy(u32 consumer)
+{
+	return TC_PORT_1 + REG_FIELD_GET(IOM_DDI_CONSUMER_PHY_MASK, consumer);
+}
+
+static void format_ddi_consumer(struct seq_buf *s, const struct intel_ddi_mgr *mgr,
+				u32 consumer, const char *origin)
+{
+	if (consumer == IOM_DDI_CONSUMER_FREE) {
+		seq_buf_puts(s, "free");
+
+		return;
+	}
+
+	if (consumer == IOM_DDI_CONSUMER_RESERVED) {
+		seq_buf_puts(s, "reserved");
+
+		return;
+	}
+
+	if (consumer_is_dpalt_legacy(consumer)) {
+		enum tc_port phy = consumer_to_phy(consumer);
+		bool legacy = mgr->legacy_phy_mask & BIT(phy);
+
+		if (!legacy)
+			origin = NULL;
+
+		seq_buf_printf(s, "PHY TC#%d (%s%s%s)", phy - TC_PORT_1 + 1,
+			       legacy ? "legacy" : "dp-alt", origin ? ", " : "", origin ?: "");
+
+		return;
+	}
+
+	if (!(consumer & IOM_DDI_CONSUMER_DPALT_LEGACY) &&
+	    REG_FIELD_GET(IOM_DDI_CONSUMER_TBT_DPIN_MASK, consumer)) {
+		seq_buf_printf(s, "TBT%u DPIN%u",
+			       REG_FIELD_GET(IOM_DDI_CONSUMER_TBT_DOMAIN_MASK, consumer),
+			       REG_FIELD_GET(IOM_DDI_CONSUMER_TBT_DPIN_MASK, consumer) - 1);
+
+		return;
+	}
+
+	seq_buf_printf(s, "unknown(0x%x)", consumer);
+}
+
+static void print_ddi_allocations(struct drm_printer *p, const struct intel_ddi_mgr *mgr,
+				  const struct intel_ddi_hw_state *hw_state, int err)
+{
+	bool printed = false;
+	int ddi;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		u32 consumer = IOM_DDI_CONSUMER_GET(hw_state->current_resources, ddi);
+		DECLARE_SEQ_BUF(name, 64);
+		const char *origin = NULL;
+
+		if (consumer == IOM_DDI_CONSUMER_FREE || consumer == IOM_DDI_CONSUMER_RESERVED)
+			continue;
+
+		if (consumer == IOM_DDI_CONSUMER_GET(hw_state->inherited_resources, ddi))
+			origin = "inherited";
+		else if (!err && hw_state->allocated_ddi_mask & BIT(ddi))
+			origin = "allocated";
+
+		format_ddi_consumer(&name, mgr, consumer, origin);
+		drm_printf_indent(p, 1, "DDI TC#%d: %s\n", ddi + 1, seq_buf_str(&name));
+		printed = true;
+	}
+
+	if (!printed)
+		drm_printf_indent(p, 1, "none\n");
+}
+
+static void print_ddi_resources(struct intel_display *display,
+				const struct intel_ddi_hw_state *hw_state, int err)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	struct drm_printer p = drm_dbg_printer(display->drm, DRM_UT_KMS, "DDIMGR:");
+	unsigned long pool_ddi_mask = resource_to_pool_ddi_mask(hw_state->current_resources) << 1;
+	unsigned long unassigned_phy_mask =
+		(mgr->legacy_phy_mask & ~hw_state->assigned_phy_mask) << 1;
+
+	drm_printf(&p, "Resources=0x%08x, Pool DDIs=DDI TC#{%*pbl}\n",
+		   hw_state->current_resources, INTEL_DDI_MGR_NUM_PORTS + 1, &pool_ddi_mask);
+	if (err)
+		drm_printf(&p, "Configuration failed: %d\n", err);
+
+	/* ALT allocations are only a snapshot of firmware assignments. */
+	drm_printf(&p, "Assigned DDIs:\n");
+	print_ddi_allocations(&p, mgr, hw_state, err);
+
+	if (!err && unassigned_phy_mask)
+		drm_printf(&p, "Unassigned legacy PHYs=PHY TC#{%*pbl}\n",
+			   INTEL_DDI_MGR_NUM_PORTS + 1, &unassigned_phy_mask);
+}
+
+static int verify_ddi_pool(struct intel_display *display, u8 pool_ddi_mask)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	int ddi;
+
+	if (mgr->pool_ddi_mask && pool_ddi_mask != mgr->pool_ddi_mask) {
+		drm_dbg_kms(display->drm, "DDIMGR: DDI pool changed: expected %#x, read %#x\n",
+			    mgr->pool_ddi_mask, pool_ddi_mask);
+
+		return -EINVAL;
+	}
+
+	if (mgr->legacy_phy_mask & ~pool_ddi_mask) {
+		drm_err(display->drm,
+			"DDIMGR: Legacy PHYs missing from DDI pool: legacy=0x%02x pool=0x%02x\n",
+			mgr->legacy_phy_mask, pool_ddi_mask);
+
+		return -EINVAL;
+	}
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		const struct intel_bios_encoder_data *vbt;
+		bool alt_mode;
+
+		if (!(pool_ddi_mask & BIT(ddi)))
+			continue;
+
+		vbt = intel_bios_encoder_data_lookup(display, ddi_to_port(ddi));
+		if (!vbt) {
+			drm_err(display->drm, "DDIMGR: Missing VBT data for pool DDI%d\n", ddi);
+
+			return -EINVAL;
+		}
+
+		if (intel_bios_encoder_is_dedicated_external(vbt) ||
+		    intel_bios_encoder_supports_edp(vbt) ||
+		    intel_bios_encoder_supports_dsi(vbt) || intel_bios_encoder_is_lspcon(vbt)) {
+			drm_err(display->drm,
+				"DDIMGR: Unsupported pool DDI%d: dedicated=%d eDP=%d DSI=%d LSPCON=%d\n",
+				ddi, intel_bios_encoder_is_dedicated_external(vbt),
+				intel_bios_encoder_supports_edp(vbt),
+				intel_bios_encoder_supports_dsi(vbt),
+				intel_bios_encoder_is_lspcon(vbt));
+
+			return -EINVAL;
+		}
+
+		alt_mode = intel_bios_encoder_supports_typec_usb(vbt) ||
+			intel_bios_encoder_supports_tbt(vbt);
+		if (alt_mode == !!(mgr->legacy_phy_mask & BIT(ddi))) {
+			drm_err(display->drm,
+				"DDIMGR: Invalid VBT modes for pool DDI%d: alt=%d dyn-legacy=%d\n",
+				ddi, alt_mode, !!(mgr->legacy_phy_mask & BIT(ddi)));
+
+			return -EINVAL;
+		}
+	}
+
+	return 0;
+}
+
+static int verify_ddc_pins(struct intel_display *display, u8 pool_ddi_mask)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	enum port port;
+	int err = 0;
+
+	for (port = PORT_A; port < I915_MAX_PORTS; port++) {
+		const struct intel_bios_encoder_data *vbt;
+		int pin;
+
+		if (ddi_mask_has_port(pool_ddi_mask, port))
+			continue;
+
+		vbt = intel_bios_encoder_data_lookup(display, port);
+		if (!vbt || (!intel_bios_encoder_supports_hdmi(vbt) &&
+			     !intel_bios_encoder_supports_dvi(vbt)))
+			continue;
+
+		pin = intel_bios_hdmi_ddc_pin(vbt);
+		/* Match intel_hdmi_default_ddc_pin() for non-pool encoders. */
+		if (!pin)
+			pin = intel_port_to_phy(display, port) + 1;
+
+		if (pin >= GMBUS_NUM_PINS)
+			continue;
+
+		if (!(mgr->ddc_pins & BIT(pin)))
+			continue;
+
+		drm_err(display->drm, "DDIMGR: DDI pool DDC pin %d also used by port %c\n",
+			pin, port_name(port));
+
+		err = -EINVAL;
+	}
+
+	return err;
+}
+
+/* Record the DDI's mode and legacy PHY in software. */
+static void record_ddi_route(struct intel_ddi_route *route, enum tc_port legacy_phy)
+{
+	route->phy = legacy_phy;
+	route->mode = legacy_phy == TC_PORT_NONE ?
+		INTEL_DDI_ROUTE_ALT : INTEL_DDI_ROUTE_LEGACY;
+}
+
+static void fallback_to_alt(struct intel_ddi_mgr *mgr)
+{
+	int ddi;
+
+	mgr->enabled = false;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		if (!(mgr->pool_ddi_mask & BIT(ddi)))
+			continue;
+
+		record_ddi_route(&mgr->route[ddi], TC_PORT_NONE);
+	}
+}
+
+static int readout_ddi_resource(struct intel_display *display, int ddi,
+				struct intel_ddi_hw_state *hw_state)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	u32 consumer = IOM_DDI_CONSUMER_GET(hw_state->current_resources, ddi);
+	enum tc_port phy;
+
+	if (ddi < INTEL_DDI_MGR_NUM_PORTS)
+		record_ddi_route(&hw_state->route[ddi], TC_PORT_NONE);
+
+	if (hw_state->pool_ddi_mask & BIT(ddi) &&
+	    intel_de_read(display, DDI_BUF_CTL(ddi_to_port(ddi))) & DDI_BUF_CTL_ENABLE)
+		hw_state->busy_ddi_mask |= BIT(ddi);
+
+	if (!consumer_is_dpalt_legacy(consumer))
+		return 0;
+
+	phy = consumer_to_phy(consumer);
+
+	/* The IOM also assigns PHY consumers for DP-alt ports. */
+	if (!(mgr->legacy_phy_mask & BIT(phy)))
+		return 0;
+
+	/* Reject legacy PHY assignments outside the supported DDI range. */
+	if (ddi >= INTEL_DDI_MGR_NUM_PORTS) {
+		drm_err(display->drm,
+			"DDIMGR: Legacy PHY%d assigned to unsupported DDI%d (resources 0x%08x)\n",
+			phy, ddi, hw_state->current_resources);
+
+		return -EOPNOTSUPP;
+	}
+
+	/* Reject duplicate legacy PHY assignments. */
+	if (hw_state->assigned_phy_mask & BIT(phy)) {
+		drm_err(display->drm,
+			"DDIMGR: Duplicate legacy PHY%d assignment at DDI%d (resources 0x%08x)\n",
+			phy, ddi, hw_state->current_resources);
+
+		return -EINVAL;
+	}
+
+	record_ddi_route(&hw_state->route[ddi], phy);
+	hw_state->assigned_phy_mask |= BIT(phy);
+
+	return 0;
+}
+
+static int ddi_mgr_readout_hw_state(struct intel_display *display,
+				    struct intel_ddi_hw_state *hw_state)
+{
+	int ddi, err;
+
+	hw_state->current_resources = intel_de_read(display, IOM_DP_RESOURCE_MNG);
+	hw_state->inherited_resources = hw_state->current_resources;
+	hw_state->pool_ddi_mask = resource_to_pool_ddi_mask(hw_state->current_resources);
+	hw_state->busy_ddi_mask = 0;
+	hw_state->assigned_phy_mask = 0;
+	hw_state->allocated_ddi_mask = 0;
+
+	for (ddi = 0; ddi < IOM_DDI_NUM_SLOTS; ddi++) {
+		err = readout_ddi_resource(display, ddi, hw_state);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
+static int ddi_mgr_verify_hw_state(struct intel_display *display,
+				   const struct intel_ddi_hw_state *hw_state)
+{
+	int err;
+
+	verify_ddi_counts(display, hw_state->current_resources);
+
+	err = verify_ddi_pool(display, hw_state->pool_ddi_mask);
+	if (err)
+		return err;
+
+	return verify_ddc_pins(display, hw_state->pool_ddi_mask);
+}
+
+static void ddi_mgr_store_hw_state(struct intel_ddi_mgr *mgr,
+				   const struct intel_ddi_hw_state *hw_state)
+{
+	memcpy(mgr->route, hw_state->route, sizeof(mgr->route));
+	mgr->pool_ddi_mask = hw_state->pool_ddi_mask;
+}
+
+static int find_free_ddi(u8 ddi_mask, u32 resources)
+{
+	int ddi;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		if (!(ddi_mask & BIT(ddi)))
+			continue;
+
+		if (IOM_DDI_CONSUMER_GET(resources, ddi) != IOM_DDI_CONSUMER_FREE)
+			continue;
+
+		return ddi;
+	}
+
+	return -ENOSPC;
+}
+
+static int legacy_phy_to_ddi(const struct intel_ddi_route *routes, enum tc_port phy)
+{
+	int ddi;
+
+	if (!routes)
+		return -ENOENT;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		if (routes[ddi].mode != INTEL_DDI_ROUTE_LEGACY)
+			continue;
+
+		if (routes[ddi].phy == phy)
+			return ddi;
+	}
+
+	return -ENOENT;
+}
+
+static void allocate_ddi_for_phy(struct intel_ddi_hw_state *hw_state,
+				 u8 ddi_mask, enum tc_port phy)
+{
+	int ddi;
+
+	ddi = find_free_ddi(ddi_mask, hw_state->current_resources);
+	if (ddi < 0)
+		return;
+
+	hw_state->current_resources |= IOM_DDI_CONSUMER(ddi, IOM_DDI_CONSUMER_PHY(phy));
+	hw_state->allocated_ddi_mask |= BIT(ddi);
+	hw_state->assigned_phy_mask |= BIT(phy);
+	record_ddi_route(&hw_state->route[ddi], phy);
+}
+
+enum ddi_alloc_policy {
+	ALLOC_PREVIOUS_DDI,
+	ALLOC_IDENTITY_DDI,
+	ALLOC_ANY_FREE_DDI,
+
+	ALLOC_POLICY_NUM,
+};
+
+static u8 ddi_mask_for_policy(const struct intel_ddi_hw_state *hw_state,
+			      enum ddi_alloc_policy policy,
+			      const struct intel_ddi_route *old_routes, enum tc_port phy)
+{
+	u8 ddi_mask = hw_state->pool_ddi_mask & ~hw_state->busy_ddi_mask;
+	int old_ddi;
+
+	switch (policy) {
+	case ALLOC_PREVIOUS_DDI:
+		old_ddi = legacy_phy_to_ddi(old_routes, phy);
+		if (old_ddi < 0)
+			return 0;
+
+		ddi_mask &= BIT(old_ddi);
+
+		break;
+	case ALLOC_IDENTITY_DDI:
+		ddi_mask &= BIT(phy);
+
+		break;
+	case ALLOC_ANY_FREE_DDI:
+		break;
+	default:
+		MISSING_CASE(policy);
+
+		return 0;
+	}
+
+	return ddi_mask;
+}
+
+static int allocate_legacy_ddis(struct intel_display *display,
+				struct intel_ddi_hw_state *hw_state,
+				const struct intel_ddi_route *old_routes)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	u32 old_resources = hw_state->current_resources;
+	u32 new_resources;
+	enum ddi_alloc_policy policy;
+	enum tc_port phy;
+	u32 readback;
+
+	/* Prefer previous DDIs, then identity mappings, then any remaining DDI. */
+	for (policy = ALLOC_PREVIOUS_DDI; policy < ALLOC_POLICY_NUM; policy++) {
+		for (phy = TC_PORT_1; phy < INTEL_DDI_MGR_NUM_PORTS; phy++) {
+			u8 ddi_mask;
+
+			if (!(mgr->legacy_phy_mask & BIT(phy)))
+				continue;
+
+			if (hw_state->assigned_phy_mask & BIT(phy))
+				continue;
+
+			ddi_mask = ddi_mask_for_policy(hw_state, policy, old_routes, phy);
+			allocate_ddi_for_phy(hw_state, ddi_mask, phy);
+		}
+	}
+
+	new_resources = hw_state->current_resources;
+	if (new_resources == old_resources)
+		return 0;
+
+	intel_de_write(display, IOM_DP_RESOURCE_MNG, new_resources);
+	readback = intel_de_read(display, IOM_DP_RESOURCE_MNG);
+	hw_state->current_resources = readback;
+	if (readback != new_resources) {
+		drm_err(display->drm, "DDIMGR: DDI write mismatch: requested 0x%08x, read 0x%08x\n",
+			new_resources, readback);
+
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int configure_ddi_resources(struct intel_display *display,
+				   const struct intel_ddi_route *old_routes)
+{
+	struct intel_ddi_hw_state hw_state;
+	int err;
+
+	err = iom_lock(display);
+	if (err)
+		return err;
+
+	err = ddi_mgr_readout_hw_state(display, &hw_state);
+	if (err)
+		goto out;
+
+	err = ddi_mgr_verify_hw_state(display, &hw_state);
+	if (err)
+		goto out;
+
+	err = allocate_legacy_ddis(display, &hw_state, old_routes);
+
+	ddi_mgr_store_hw_state(display->ddi_mgr, &hw_state);
+
+out:
+	iom_unlock(display);
+
+	print_ddi_resources(display, &hw_state, err);
+
+	return err;
+}
+
+/* Update HPD sources before TC initialization or HPD IRQ enable. */
+static void update_hpd_sources(struct intel_display *display)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	int ddi;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		const struct intel_ddi_route *route = &mgr->route[ddi];
+		enum hpd_pin logical_pin = tc_to_hpd_pin(ddi_to_tc(ddi));
+		enum hpd_pin pch_hw_pin = HPD_NONE;
+		enum hpd_pin hw_pin = HPD_NONE;
+
+		if (!(mgr->pool_ddi_mask & BIT(ddi)))
+			continue;
+
+		if (intel_ddi_mgr_is_enabled(mgr) && route->mode == INTEL_DDI_ROUTE_LEGACY)
+			pch_hw_pin = tc_to_hpd_pin(route->phy);
+		else
+			hw_pin = logical_pin;
+
+		intel_hpd_set_pin_sources(display, logical_pin, hw_pin, pch_hw_pin);
+	}
+}
+
+static int init_ddi_resource(struct intel_display *display, int ddi)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	const struct intel_bios_encoder_data *vbt;
+	int pin;
+
+	record_ddi_route(&mgr->route[ddi], TC_PORT_NONE);
+
+	vbt = intel_bios_encoder_data_lookup(display, ddi_to_port(ddi));
+	if (!vbt || !intel_bios_encoder_supports_dyn_port_over_tc(vbt))
+		return 0;
+
+	mgr->legacy_phy_mask |= BIT(ddi);
+
+	if (!intel_bios_encoder_supports_hdmi(vbt) &&
+	    !intel_bios_encoder_supports_dvi(vbt))
+		return 0;
+
+	mgr->has_hdmi = true;
+	pin = intel_bios_hdmi_ddc_pin(vbt);
+	/* TODO: Fix the regular HDMI default selection on NVL+ and reuse it here. */
+	if (!pin)
+		pin = intel_gmbus_tc_port_to_pin(ddi_to_tc(ddi));
+
+	if (!intel_gmbus_is_valid_pin(display, pin) || mgr->ddc_pins & BIT(pin)) {
+		drm_err(display->drm, "DDIMGR: Invalid/duplicate legacy DDC pin %d\n", pin);
+
+		return -EINVAL;
+	}
+
+	mgr->ddc_pin[ddi] = pin;
+	mgr->ddc_pins |= BIT(pin);
+
+	return 0;
+}
+
+void intel_ddi_mgr_init(struct intel_display *display)
+{
+	struct intel_ddi_mgr *mgr;
+	int ddi, err;
+
+	if (DISPLAY_VER(display) < 35)
+		return;
+
+	mgr = drmm_kzalloc(display->drm, sizeof(*mgr), GFP_KERNEL);
+	if (!mgr)
+		return;
+
+	display->ddi_mgr = mgr;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		err = init_ddi_resource(display, ddi);
+		if (err)
+			goto err;
+	}
+
+	if (!mgr->legacy_phy_mask)
+		goto out_free;
+
+	err = configure_ddi_resources(display, NULL);
+	if (err)
+		goto err;
+
+	mgr->enabled = true;
+	update_hpd_sources(display);
+
+	return;
+
+err:
+	if (mgr->pool_ddi_mask) {
+		fallback_to_alt(mgr);
+		drm_err(display->drm,
+			"DDIMGR: Cannot initialize DDI pool: %d; using ALT mode\n", err);
+		update_hpd_sources(display);
+
+		return;
+	}
+
+	drm_err(display->drm,
+		"DDIMGR: Cannot initialize DDI pool: %d; using default port configuration\n", err);
+out_free:
+	drmm_kfree(display->drm, mgr);
+	display->ddi_mgr = NULL;
+}
diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
new file mode 100644
index 0000000000000..b1793b848c238
--- /dev/null
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: MIT */
+/* Copyright © 2026 Intel Corporation */
+
+#ifndef __INTEL_DDI_MGR_H__
+#define __INTEL_DDI_MGR_H__
+
+#include <linux/types.h>
+
+enum port;
+
+struct intel_display;
+
+void intel_ddi_mgr_init(struct intel_display *display);
+
+bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi);
+bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display);
+
+#endif
diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr_regs.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr_regs.h
new file mode 100644
index 0000000000000..2a65c27a1f099
--- /dev/null
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr_regs.h
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef __INTEL_DDI_MGR_REGS_H__
+#define __INTEL_DDI_MGR_REGS_H__
+
+#include "intel_display_reg_defs.h"
+
+#define IOM_HIP_INDEX				_MMIO(0x1010a0)
+#define  IOM_HIP_INDEX_MASK			REG_GENMASK(3, 0)
+#define  IOM_HIP_INDEX_RESOURCE_MGMT		REG_FIELD_PREP(IOM_HIP_INDEX_MASK, 1)
+
+#define IOM_DP_HW_RESOURCE_SEMAPHORE		_MMIO(0x168038)
+#define  IOM_DDI_AVAILABLE_MASK			REG_GENMASK(30, 28)
+#define  IOM_DP_HW_SEMLOCK			REG_BIT(31)
+#define  IOM_REQUESTOR_ID_MASK			REG_GENMASK(3, 0)
+#define  IOM_REQUESTOR_ID_IOM			REG_FIELD_PREP(IOM_REQUESTOR_ID_MASK, 0)
+#define  IOM_REQUESTOR_ID_TBT0			REG_FIELD_PREP(IOM_REQUESTOR_ID_MASK, 1)
+#define  IOM_REQUESTOR_ID_TBT1			REG_FIELD_PREP(IOM_REQUESTOR_ID_MASK, 2)
+#define  IOM_REQUESTOR_ID_DISPLAY_ENGINE		REG_FIELD_PREP(IOM_REQUESTOR_ID_MASK, 4)
+
+#define IOM_DDI_REPORTED_MAX_FREE		4
+
+#define IOM_DDI_NUM_SLOTS			8
+
+#define IOM_DP_RESOURCE_MNG			_MMIO(0x16802c)
+#define  IOM_DDI_CONSUMER_MASK(ddi)		(0xfu << ((ddi) * 4))
+#define  IOM_DDI_CONSUMER(ddi, consumer)		((u32)(consumer) << ((ddi) * 4))
+#define  IOM_DDI_CONSUMER_GET(val, ddi)		(((val) >> ((ddi) * 4)) & 0xf)
+#define  IOM_DDI_CONSUMER_FREE			0x0
+#define  IOM_DDI_CONSUMER_TBT_DOMAIN_MASK	REG_BIT(2)
+#define  IOM_DDI_CONSUMER_TBT_DPIN_MASK	REG_GENMASK(1, 0)
+#define  IOM_DDI_CONSUMER_DPALT_LEGACY	REG_BIT(3)
+#define  IOM_DDI_CONSUMER_PHY_MASK		REG_GENMASK(2, 0)
+#define  IOM_DDI_CONSUMER_PHY(phy)		(IOM_DDI_CONSUMER_DPALT_LEGACY | (phy))
+#define  IOM_DDI_CONSUMER_RESERVED		0xf
+
+#endif /* __INTEL_DDI_MGR_REGS_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_display_core.h b/drivers/gpu/drm/i915/display/intel_display_core.h
index f654349b18c37..fe7e8baa3c0fb 100644
--- a/drivers/gpu/drm/i915/display/intel_display_core.h
+++ b/drivers/gpu/drm/i915/display/intel_display_core.h
@@ -41,6 +41,7 @@ struct intel_cdclk_vals;
 struct intel_color_funcs;
 struct intel_crtc;
 struct intel_crtc_state;
+struct intel_ddi_mgr;
 struct intel_display_parent_interface;
 struct intel_dmc;
 struct intel_dpll_global_funcs;
@@ -312,6 +313,8 @@ struct intel_display {
 	/* drm device backpointer */
 	struct drm_device *drm;
 
+	struct intel_ddi_mgr *ddi_mgr;
+
 	/* Platform (and subplatform, if any) identification */
 	struct intel_display_platforms platform;
 
diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index acd32476356cc..e3dfb17da8eed 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -264,6 +264,7 @@ xe-$(CONFIG_DRM_XE_DISPLAY) += \
 	i915-display/intel_dbuf_bw.o \
 	i915-display/intel_ddi.o \
 	i915-display/intel_ddi_buf_trans.o \
+	i915-display/intel_ddi_mgr.o \
 	i915-display/intel_de.o \
 	i915-display/intel_dip.o \
 	i915-display/intel_display.o \
-- 
2.49.1

