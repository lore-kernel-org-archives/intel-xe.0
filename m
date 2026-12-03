Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB0E606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 07:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hd8waWA/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C40DE10E3EF;
	Thu,  3 Dec 2026 07:45:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D99510E3EF
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 07:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796283928; x=1827819928;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=uj5DjHd2bGAshx3ZuMOrVHDdlY08ufRDCcC9rKdSnMM=;
 b=Hd8waWA/+quZDVn7FiNoyQ39yDADMpvTLERADaWbXSVJBPmVy7hPgJNL
 STSiTMUPevLZPG8gJvT/JwtorJCsIQ90ejAo5mfMGnaYtekAg7uWGjAb0
 7dIzdgkSJKnFmSgodOlaZUPAFIRqbXYBBEpL5wP6jlY8AsylCH45XD/QF
 VVH+T4Xxqe6iEpYKcz8lYEliBD/XJXQWTyHdVpqYAtc5FPIXE/DcFu9ar
 u03GF9Kz2D2iXFINSWP8IyCndL2YdJezDqE2Zl2onPdV/gQt2pM2p7ZWr
 qWMOnqv4KUuCCbsTYXOJEU5LWMiR+QxmEN2HjVvCTWwoGnSNJFzljxQWW A==;
X-CSE-ConnectionGUID: JO+y8BW5Sye802p99TXB9w==
X-CSE-MsgGUID: BrhrPFL6S2iXwaQ8LQNRXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5148929"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5148929"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:45:28 -0800
X-CSE-ConnectionGUID: Nj+gVkNUTb6IUwtJMfizSw==
X-CSE-MsgGUID: 686Fk4/FSCy/cp4FXQJwWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13674141"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:45:28 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:45:27 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:45:27 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.17) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:45:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dghsRKcBOa2a5//D9DyKJ0KLbOQlGIscy2UWoeR8+E2O/Yzy7iTpTJ36q36UCxZGUMUf61ntVzv0j/RyIu7t8BhaoYwUv+ERmDUH/ZODOlj69vhy2y7jFPU0++Xb7l5K/dtd80VuGNEwdpeOf99Kd9/J+XSeHSceDUiQ8Wrf7fdEuHEeQUZG1hSRqulgJWs9rowxhbUu3BZJu0dqBsN2o7FxJpuJU3ey074aRoheXG1S+Bw3va1LZpKvTW3jOxeY8QcyMVji+KTnV5aMMUHTi0h9Eul26BYoI0KnwvYOuAD+alHGKQJ7rfXW9KT//JcytFG5jH9y43sLxy5i+vyPmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uj5DjHd2bGAshx3ZuMOrVHDdlY08ufRDCcC9rKdSnMM=;
 b=C3G2WRsz/lSLRI2396IP4GbdmN1VhKl0DsS4aNn74LAAaMEj1WhwFgWT8U+37QJmAFRsmAFvtCUmZoFxtqzJ7SgP/PQUECEy5z8mMpm0xlMZf38rBDOArLjOwstC8k7sUVb1OdXYxkBvop5JiIh7oXoo8K7a1VDqxn/9CTL7YqhKtC7N7DQPnljNDA3HKVUSk/CdXjJVzzyZYX75lkrHMe7pPV3PYYBIGRRq8U4KYWDsTe+kmsBM4HEpJnVShb60pDKZkRbEbNgkD5yDzf25fC7ti8Xt9l0vcwILf6bx7MLZPnx0PDvzF4o553zvdX0EF4GxEC3p0DlCY4HVgkhrhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV0PR11MB9792.namprd11.prod.outlook.com (2603:10b6:408:385::5)
 by DS0PR11MB8000.namprd11.prod.outlook.com (2603:10b6:8:128::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:45:18 +0000
Received: from LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8]) by LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 07:45:18 +0000
Message-ID: <99e3285a-e500-4312-9ec5-7919526aba2e@intel.com>
Date: Thu, 3 Dec 2026 13:15:05 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 09/11] drm/xe/hwmon: Restore fan user tables after
 resume
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <raag.jadav@intel.com>, <soham.purkait@intel.com>
References: <20261203054211.2277454-1-karthik.poosa@intel.com>
 <20261203054211.2277454-10-karthik.poosa@intel.com>
Content-Language: en-US
From: "Nilawar, Badal" <badal.nilawar@intel.com>
In-Reply-To: <20261203054211.2277454-10-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0100.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:af::9) To LV0PR11MB9792.namprd11.prod.outlook.com
 (2603:10b6:408:385::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV0PR11MB9792:EE_|DS0PR11MB8000:EE_
X-MS-Office365-Filtering-Correlation-Id: 24b1fbf2-ea9d-4ffa-d7de-08df5111605a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022113327099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 3lLCUlYwPtYf4r0AejlODu1smFafaXCMhs1/0WJsGcpVSvGLjcNNuoTvvZSBZzNdaX54MbBgtxr7CZygSOaknYEu6V2NqsX9LXmg2zazTcbYXxyiSWi9Rozo+GLeE9yTFaUrWJ/uKorQG50V1U0yxScj5BiNcUMxi0Rb7Ltoz8DK3fLvXa18pjkLl+677yKawErlEOI+CVuZcM/007EwnLoLHyHrIrq29yRH/AcUQSpndKQMFZ9iB1HT/MjW/3Sskr6AHVQ9bo7H6p/a7DQoiz5gqUZxDSmFYZrPtdUB5SLBLohGxCl5epxWNvuHXtn959cezK2YkDYBTP2dtIWmmZkMIAycPwX2vdIdo3wQGoLlA0pSatt1JJrsVRkH1dmsF1qB3zUbE1JsRAhkyzegTEihKx0aT7aFv+ol9+CGFfp0RizQne0+ArDzH/p+JNPLEBlzRokEpyNnPsdmd3OmnAivcaecta8t9pAM8VOZu1pbLPwRnZnB82j/PZyNIfcxsDPmiwAhMLMI+IffDBjLiikxNN4lW+OXgkCEjhyV3TblSZmwm6OgW7yp2bBbtU8yoNUiZ5QCfVVOjb52eJXuJ/m59HkoZbDicdhBvXdh13MYjrLyAZ6A4mfkmU8V8zendFny+DgfnI05rXZaDUfqHi0gNXH+7bs1nd96P6UyVBY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV0PR11MB9792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022113327099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cExBSjFGNHpiNGlrLzRRQ1dPWldZNUJQUUlHQ1VtOEQ1QmtHZFJ0cXNTeW56?=
 =?utf-8?B?V3BzNHJ1NlFGa1JHUTBxVGhnYlJZSmxFL3puUHRuNXJTNnFKd29LdVozc1Fs?=
 =?utf-8?B?QThtM1h0eU9qek1YUjlyTzJLRTlIQjA3RWM4dXlyTXkzUzhDbG9IR1kyVFc5?=
 =?utf-8?B?eDVabDJURnRVSkJYMnoyNXlhOTZDSzdwMEdZeXIwUDYycks5aWpJY055WEI2?=
 =?utf-8?B?dEQ1c1lscXp6T0pHbDFEY3R3Vm5vankzYU8zNDVFL1BNYjR3K1JpVG9teFNq?=
 =?utf-8?B?cHdrWVY4cVhFRGtkbWRpbTh6MWU1NmZYSTdsRjRsRGZFV29nYXNmdmxoeHF5?=
 =?utf-8?B?SFFnSjVoYmorZmkvcmNzd3QwbkNBb1BjL3hvQm5Ha01HekxlNHpUeWRWRTlO?=
 =?utf-8?B?NjVoNnMwenJwL3NqdGNRZGtXdFVDNUhNeGJIQ3BzdkVTcng3VGpkbWVBMThR?=
 =?utf-8?B?MFJPY1JkL1N1WUFjWFBlMDUxZnVIV3drSU9vZ09OVzNCUDlBZkMvYVhPZERY?=
 =?utf-8?B?L1pYU2RyNDIxRlJNKzlwVE9pMThuOEs1RXpHV3JlSHphcHY2d0pMdGZYTVhs?=
 =?utf-8?B?U3E3L0VPSlUzYzVhdVJYcHZvRFRGOFVMd2ZwKzRnODRVQjRWaW1rWVBqMDk3?=
 =?utf-8?B?dWtPMGk2cVc4TVQ0Sk1KQ0J6LzZrYUFqcmtpeVJobU5hK3ovbU5yaFl6Q1Fj?=
 =?utf-8?B?bXJFVGJLSDZ1RWZqb3h6OHNzTCtiWExyNVlseGc5VEVweERrWGNZVjZGYW9Q?=
 =?utf-8?B?WEhvU3VMeUVyTGR5SzdFcUpOcld1WVRadUFMeWtOZUw0WVpLTnpXdGFxck13?=
 =?utf-8?B?Z3FpR1JHc01xMVlvaTFmV205cEg2aWRVQjlud21jVHAzT3Z1Tk53c3pCNVNm?=
 =?utf-8?B?U1dFTkttbmpmd1RqdU5XcWdCdHdzWTRkcG05YzJEQWV1MDF1MEp1N2xuWXBm?=
 =?utf-8?B?SkJERFRuRkVET3lRR0F1TzR6YTAwQ2hHNnJjaVRHcmJMSHhBdVFaTUhXWkNv?=
 =?utf-8?B?S0JNTC92ZWwraWwrSHFtRUthWE5QNG82NDRScWtuczM2djhyYzlyaU96QTN2?=
 =?utf-8?B?RkI4U2FUWjdLVmE1U0RiMjA4SzZTRDcxMHVNZVJDTGVQaW9PeXUrNXBqcG9k?=
 =?utf-8?B?V0RxZ3lSYU0xMkJjUkJTenF5MFdMclN3d0R6bnFZRTR4c3BTa0Q1RVc0QmUx?=
 =?utf-8?B?L2hLVmw5T3lITm5PSnJoT1ZhOEhLTDh1MmxwMlFCanlNdDNvd0JtdG5mdVln?=
 =?utf-8?B?czkvTjd6aUhSZHFFZGhyc3ZWUndyVjNuRWVsNldyMGhiRHdpVmZLOGt6MHFT?=
 =?utf-8?B?WDdpQjZocnRoM1dkTVVEaTk4T1hLOGczUi9hOWZTUW96NThlcW9pajZnM1ZH?=
 =?utf-8?B?WVE5b1R5R2lLbkpWZGVVQmlweHp1YmFzUFFqRjA3NnZKaEdleTlPWHpwZjJx?=
 =?utf-8?B?V0F4eVFjZHBmeHR2b0VpSjQ4QWZkUSsvcXJaYk5mMnpSTjExT3d0UjdpQ3FL?=
 =?utf-8?B?VC9NaTBJa2thNWs2ZkFHREcxcW10bVM4N25JU3YrUS9BaUtCSWJZdEpnbkRE?=
 =?utf-8?B?RldDTVBwZEh4MlQ4NnRKNTcvWlpFT1BwS1o1MnNUL0lubUxZcnVEbCs1TnRs?=
 =?utf-8?B?ZTdrSWhGV0lCRHlEOUxEZ2VKVWNkZ2UxY3J0K05NTlJaM3RQRnRnR1RtMnN6?=
 =?utf-8?B?b0ZjOUp2SU03SWdPdmRXWVd0WnlVWUtJeGRSYmtBT3EyR0o5Um5xOUtMUHNL?=
 =?utf-8?B?ZUszTHAzN0xTN2taVy9mc3Jrd0Z1RHJpeUNFb0w0M3FoUkVSS0NRUnpyV0Va?=
 =?utf-8?B?bnFPbjlhWFlmajFGWW9WM3Ryc3lUbEVwaU5qTkhNWkx5cmlGQmsxZWFRcXUr?=
 =?utf-8?B?TUlxTWdTVk5YNTdIUG4xUG5NaytvTEV2dnFIL0FQREt2UjRzbGk5a052bXRu?=
 =?utf-8?B?cUIrZ2s5VElzdkRpWDl5NGFsQUZxVk9GS3JrM1VHZk9PYTFlTi80Qk96VnZz?=
 =?utf-8?B?VS84MWVNK1pBU1BtQWV6UXBGdFFnNDNuTi9iSFh6UjBsdmVtS3dVeGgxVG1o?=
 =?utf-8?B?ZlNhUjlMcFF6eTRzQk9YL25hTXNGUWN5cU96K2pScVYxQXlBMGZRMkorTGhW?=
 =?utf-8?B?VWF6aFljMUw5alFBcC9kZFVmSWRqNFc3NWNSUXZZZnJHTFNiZzBPMUJOSGNn?=
 =?utf-8?B?Q2Z1ZWhKc050UWdoSFZHc0lRNC9rRXE2RVU5ZmUzU0k0MDR0OVg3Q1FpZkYv?=
 =?utf-8?B?TmQ5aWZseFdSb0ZMbDdpWFJhT05YS21tbk5TcHYyOGVuQlZiaVVoQU9yd2x3?=
 =?utf-8?B?d210S3JITDBWeHpOUmFYMVlXYWt0enlVYTdsY0RCL1d0UTRxTjBidz09?=
X-Exchange-RoutingPolicyChecked: NJ2D8f/c8L49r1UAYeGBGOPWenOUh+jP1Byx/fkwEVowDHl81vMIiwsiL2eSzLHU2sj29pR6VJu/48ODNPTpOazoPG7+Vge5skl94sEMG2hBwzit7aCRcn7lkAT7eQlMlxD6taSXp9ehMW5Kpn55UC0kHeTrGilFGnsKPeLvV0qbgwJgsPrZ4r+PhBORJvvn5AZ27MuQwWOqtqs7Ylhr1U4gGHKq4BWLpGten1FZ8GDSIjBQbSwtOluX2HE6A0gweV1lQsb4xYx3HRwLsTYZ+/BkB+KAYqftf4sDe8c/OosyWX3wcdMI/z5e2ClRvz3G96wvYXOgd6g10stypauYxg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 24b1fbf2-ea9d-4ffa-d7de-08df5111605a
X-MS-Exchange-CrossTenant-AuthSource: LV0PR11MB9792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:45:18.3656 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MspwkGlL69bwLkpOq5aF7wKQ+izyjnzuTuyDSbpK+KEV6gwTlebhRxr+ikIX+ahwBqnkOUa/mpXRifDbd7n//w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8000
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


On 03-12-2026 11:12, Karthik Poosa wrote:
> Preserve active manual and full-speed fan tables and
> tjmax_fan_control_enable across system suspend, runtime D3cold, and FLR.
>
> On resume, restore the cached table without waiting for the late-bound
> fan-control firmware, which reloads asynchronously. If restoration fails,
> fall back to stock fan control.
>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

Reviewed-by: Badal Nilawar <badal.nilawar@intel.com>

Thanks,
Badal

> ---
>
> v2: Use xe_pcode_read() instead of xe_pcode_read_timeout().
>
> v3:
>   - Use u32 for the point index. (Soham)
>   - Say "user table point" in suspend warnings. (Soham)
>   - Sort the xe_hwmon.h include. (Soham)
>   - Call the system PM hooks from xe_device_suspend() and
>     xe_device_resume() after the upstream refactor, so FLR also
>     restores the table.
>   - Check d3cold.allowed only for runtime PM; system suspend always
>     loses the table.
>   - Pass hwmon to IS_FAN_ENABLED().
>
> v4:
>   - Avoid fan-table reads during suspend.
>   - Fall back to the stock fan table on user-table restore failure.
>
> v5:
>   - Do not flush the late-binding work from xe_late_bind_pm_resume();
>     it can deadlock against the MEI device resume. (sashiko)
>   - Drop the duplicate stock fallback in xe_hwmon_resume(). (sashiko)
>
> v6: Preserve fan TjMax control across suspend and resume. (Soham)
>
>   drivers/gpu/drm/xe/xe_device.c    |   3 +
>   drivers/gpu/drm/xe/xe_hwmon.c     | 145 ++++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_hwmon.h     |   4 +
>   drivers/gpu/drm/xe/xe_pcode_api.h |   6 +-
>   drivers/gpu/drm/xe/xe_pm.c        |  11 ++-
>   5 files changed, 163 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index 86de5f183c0a..d11e01ce50ca 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1425,6 +1425,8 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
>   
>   	xe_late_bind_pm_suspend(&xe->late_bind);
>   
> +	xe_hwmon_suspend(xe, false);
> +
>   	for_each_gt(gt, xe, id)
>   		xe_gt_suspend_prepare(gt);
>   
> @@ -1555,6 +1557,7 @@ int xe_device_resume(struct xe_device *xe, bool flr)
>   	xe_pxp_pm_resume(xe->pxp);
>   
>   	xe_late_bind_pm_resume(&xe->late_bind);
> +	xe_hwmon_resume(xe, false);
>   
>   	return 0;
>   }
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 1891b0006000..236df4c039c7 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -160,6 +160,18 @@ enum xe_fan_pwm_enable_mode {
>   	XE_FAN_PWM_UNINITIALIZED = 0xff,
>   };
>   
> +/**
> + * enum xe_tjmax_fan_control_state - saved TjMax fan-control state
> + */
> +enum xe_tjmax_fan_control_state {
> +	/** @XE_TJMAX_FAN_CONTROL_UNKNOWN: no state to restore */
> +	XE_TJMAX_FAN_CONTROL_UNKNOWN,
> +	/** @XE_TJMAX_FAN_CONTROL_DISABLED: state was disabled before suspend */
> +	XE_TJMAX_FAN_CONTROL_DISABLED,
> +	/** @XE_TJMAX_FAN_CONTROL_ENABLED: state was enabled before suspend */
> +	XE_TJMAX_FAN_CONTROL_ENABLED,
> +};
> +
>   /**
>    * enum fan_table_type - fan table types tracked per fan
>    */
> @@ -224,6 +236,8 @@ struct xe_hwmon_fan_info {
>   	u32 max_rps;
>   	/** @pwm_enable_mode: current xe_fan_pwm_enable_mode */
>   	u8 pwm_enable_mode;
> +	/** @restore_user_table: restore user fan table on next resume */
> +	bool restore_user_table;
>   };
>   
>   /**
> @@ -284,6 +298,8 @@ struct xe_hwmon {
>   	u32 pl2_on_boot[CHANNEL_MAX];
>   	/** @temp: Temperature info */
>   	struct xe_hwmon_thermal_info temp;
> +	/** @tjmax_fan_control_state: saved TjMax fan-control state */
> +	enum xe_tjmax_fan_control_state tjmax_fan_control_state;
>   	/** @curve_sda: fan curve sensor attributes */
>   	struct sensor_device_attribute curve_sda[XE_CURVE_ATTRS];
>   	/** @curve_names: names of the fan curve sensor attributes */
> @@ -2893,6 +2909,8 @@ int xe_hwmon_register(struct xe_device *xe)
>   	if (!hwmon)
>   		return -ENOMEM;
>   
> +	hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
> +
>   	/* Zero is XE_FAN_PWM_FULL_SPEED; stay unset until the stock table is read. */
>   	for (fan = 0; fan < FAN_MAX; fan++)
>   		hwmon->fi[fan].pwm_enable_mode = XE_FAN_PWM_UNINITIALIZED;
> @@ -2949,4 +2967,131 @@ void xe_hwmon_unregister(struct xe_device *xe)
>   	hwmon_device_unregister(xe->hwmon->hwmon_dev);
>   	xe->hwmon = NULL;
>   }
> +
> +/**
> + * xe_hwmon_suspend - Save hwmon state before suspend
> + * @xe: xe device instance
> + * @runtime: true for runtime suspend, false for system suspend or FLR prepare
> + *
> + * Save any hwmon runtime state that must survive PM suspend transitions.
> + */
> +void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
> +{
> +	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
> +	int fan;
> +
> +	if (!hwmon || !xe->info.has_fan_control)
> +		return;
> +
> +	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
> +	if (runtime && !xe->d3cold.allowed) {
> +		xe_dbg(xe, "d3cold not allowed, skipping fan state snapshot\n");
> +		return;
> +	}
> +
> +	guard(mutex)(&hwmon->hwmon_lock);
> +
> +	if (!runtime || xe->d3cold.allowed) {
> +		u32 val = 0;
> +		int ret;
> +
> +		hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
> +
> +		ret = xe_pcode_read(xe_device_get_root_tile(xe),
> +				    PCODE_MBOX(FAN_SPEED_CONTROL,
> +					       FSC_READ_TJMAX_FAN_CONTROL_MODE, 0),
> +				    &val, NULL);
> +		if (ret) {
> +			xe_warn(xe, "failed to save fan tjmax control, ret=%d\n", ret);
> +		} else {
> +			hwmon->tjmax_fan_control_state =
> +				(val & TJMAX_FAN_CONTROL_ENABLE) ?
> +				XE_TJMAX_FAN_CONTROL_ENABLED :
> +				XE_TJMAX_FAN_CONTROL_DISABLED;
> +		}
> +	}
> +
> +	for (fan = 0; fan < FAN_MAX; fan++) {
> +		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
> +		u32 point_count = fi->fan_table[USER_FAN_TABLE].point_count;
> +
> +		if (!IS_FAN_ENABLED(hwmon, fan))
> +			continue;
> +
> +		fi->restore_user_table = false;
> +		if (fi->pwm_enable_mode != XE_FAN_PWM_MANUAL_USER_TABLE &&
> +		    fi->pwm_enable_mode != XE_FAN_PWM_FULL_SPEED)
> +			continue;
> +
> +		if (point_count < MIN_FAN_CONTROL_POINTS ||
> +		    point_count > MAX_FAN_CONTROL_POINTS)
> +			continue;
> +		fi->restore_user_table = true;
> +		xe_dbg(hwmon->xe,
> +		       "fan %d cached user table marked for restore, point_count=%u\n", fan,
> +		       point_count);
> +	}
> +}
> +
> +/**
> + * xe_hwmon_resume - Restore hwmon state after resume
> + * @xe: xe device instance
> + * @runtime: true for runtime resume, false for system resume or FLR done
> + *
> + * Restore any hwmon runtime state that was saved across suspend.
> + */
> +void xe_hwmon_resume(struct xe_device *xe, bool runtime)
> +{
> +	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
> +	int fan;
> +
> +	if (!hwmon || !xe->info.has_fan_control)
> +		return;
> +
> +	if (runtime && !xe->d3cold.allowed) {
> +		xe_dbg(xe, "d3cold not allowed, skipping fan state restore\n");
> +		return;
> +	}
> +
> +	guard(mutex)(&hwmon->hwmon_lock);
> +
> +	if (hwmon->tjmax_fan_control_state != XE_TJMAX_FAN_CONTROL_UNKNOWN) {
> +		bool enable = hwmon->tjmax_fan_control_state == XE_TJMAX_FAN_CONTROL_ENABLED;
> +		int ret = xe_pcode_write(xe_device_get_root_tile(xe),
> +					 PCODE_MBOX(FAN_SPEED_CONTROL,
> +						    FSC_WRITE_TJMAX_FAN_CONTROL_MODE, 0),
> +					 enable);
> +		if (ret)
> +			xe_warn(xe, "failed to restore fan tjmax control, ret=%d\n", ret);
> +		else
> +			hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
> +	}
> +
> +	for (fan = 0; fan < FAN_MAX; fan++) {
> +		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
> +		int ret;
> +
> +		if (!IS_FAN_ENABLED(hwmon, fan))
> +			continue;
> +
> +		if (!fi->restore_user_table) {
> +			xe_dbg(xe, "fan %d user table restore not required\n", fan);
> +			continue;
> +		}
> +
> +		/* Re-program cached user-table settings for fans active before suspend. */
> +		ret = xe_hwmon_activate_user_fan_table(hwmon, fan,
> +						       fi->pwm_enable_mode == XE_FAN_PWM_FULL_SPEED,
> +						       USER_FAN_TABLE);
> +		fi->restore_user_table = false;
> +		if (ret) {
> +			xe_warn(xe, "failed to restore fan %d user table after resume, ret=%d\n",
> +				fan, ret);
> +			continue;
> +		}
> +
> +		xe_dbg(xe, "fan %d user table restored\n", fan);
> +	}
> +}
> +
>   MODULE_IMPORT_NS("INTEL_PMT_TELEMETRY");
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
> index e67e0134f02a..50874b6b6527 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.h
> +++ b/drivers/gpu/drm/xe/xe_hwmon.h
> @@ -13,9 +13,13 @@ struct xe_device;
>   #if IS_REACHABLE(CONFIG_HWMON)
>   int xe_hwmon_register(struct xe_device *xe);
>   void xe_hwmon_unregister(struct xe_device *xe);
> +void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
> +void xe_hwmon_resume(struct xe_device *xe, bool runtime);
>   #else
>   static inline int xe_hwmon_register(struct xe_device *xe) { return 0; };
>   static inline void xe_hwmon_unregister(struct xe_device *xe) { }
> +static inline void xe_hwmon_suspend(struct xe_device *xe, bool runtime) {}
> +static inline void xe_hwmon_resume(struct xe_device *xe, bool runtime) {}
>   #endif
>   
>   #endif /* _XE_HWMON_H_ */
> diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h b/drivers/gpu/drm/xe/xe_pcode_api.h
> index a217256f9e9d..b950bb064b01 100644
> --- a/drivers/gpu/drm/xe/xe_pcode_api.h
> +++ b/drivers/gpu/drm/xe/xe_pcode_api.h
> @@ -93,11 +93,11 @@
>   #define     FSC_READ_STOCK_FAN_CONTROL_POINTS	0x5
>   #define     FSC_READ_USER_FAN_CONTROL_POINTS	0x6
>   #define     FSC_READ_FAN_TABLE			0x7
> +#define     FSC_WRITE_TJMAX_FAN_CONTROL_MODE	0x8
> +#define     FSC_READ_TJMAX_FAN_CONTROL_MODE		0x9
> +#define     TJMAX_FAN_CONTROL_ENABLE		REG_BIT(0)
>   #define     FAN_CONTROL_POINT_TEMP_MASK		REG_GENMASK(7, 0)
>   #define     FAN_CONTROL_POINT_SPEED_MASK	REG_GENMASK(15, 8)
> -#define     FSC_WRITE_TJMAX_FAN_CONTROL_MODE	0x8
> -#define     FSC_READ_TJMAX_FAN_CONTROL_MODE	0x9
> -#define       TJMAX_FAN_CONTROL_ENABLE		REG_BIT(0)
>   
>   #define PCODE_SCRATCH(x)		XE_REG(0x138320 + ((x) * 4))
>   /* PCODE_SCRATCH0 */
> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index f73f68bd449b..4d4b398cbeda 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -20,6 +20,7 @@
>   #include "xe_ggtt.h"
>   #include "xe_gt.h"
>   #include "xe_gt_idle.h"
> +#include "xe_hwmon.h"
>   #include "xe_i2c.h"
>   #include "xe_irq.h"
>   #include "xe_late_bind_fw.h"
> @@ -567,6 +568,8 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
>   	if (err)
>   		goto out;
>   
> +	xe_hwmon_suspend(xe, true);
> +
>   	/*
>   	 * Applying lock for entire list op as xe_ttm_bo_destroy and xe_bo_move_notify
>   	 * also checks and deletes bo entry from user fault list.
> @@ -683,12 +686,14 @@ int xe_pm_runtime_resume(struct xe_device *xe)
>   
>   	xe_pxp_pm_resume(xe->pxp);
>   
> -	if (IS_VF_CCS_READY(xe))
> -		xe_sriov_vf_ccs_register_context(xe);
> -
>   	if (xe->d3cold.allowed)
>   		xe_late_bind_pm_resume(&xe->late_bind);
>   
> +	xe_hwmon_resume(xe, true);
> +
> +	if (IS_VF_CCS_READY(xe))
> +		xe_sriov_vf_ccs_register_context(xe);
> +
>   out:
>   	xe_rpm_lockmap_release(xe);
>   	xe_pm_write_callback_task(xe, NULL);
