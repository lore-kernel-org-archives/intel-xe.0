Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C71606A33B
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 10:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dZrHDpn1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D4F1112092;
	Wed,  2 Dec 2026 10:18:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 594A2112092
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 10:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796206697; x=1827742697;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=oZh+shZC5f2nGerjnefCWkvR1NhzdIdO7RoUa1zQdUs=;
 b=dZrHDpn1KIL9lwjEAxgmeHCuq1YSjaSOgHz3j/iLNHGCcAOH51fVfvkg
 RN0VUCwPgp+PO0WoVx9ADOQnG7smSIcOxB0yQUii1tAw2Xno6nb6eKNdO
 bhHSC4Cf39nayyLFHQMYCUmbIkkOzUHuvYTITlg5Cj+0Lwd527s5he8PM
 4W2uDmu8ZjeWOxLVp0j8Mhgv48H8DbYfkeHNcfoiQAfZ3eXrZKIHeVzv8
 GgxDJoWZbJQlyX75h7Rh8kqLAVyRJvdWYWcmGzElFmdIzcIWN8SHLGQ8R
 D15LmICDM/MsWLLYGwKggvxWJwP3T14VyNdAP2ONxUvlr7gWuMRO9D5Dg A==;
X-CSE-ConnectionGUID: WOJSYkmLQYaelUmRUMHPlg==
X-CSE-MsgGUID: R09xcP8ZTt2H6/yxitZLTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5139276"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5139276"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:18:16 -0800
X-CSE-ConnectionGUID: 6XWjeaynQya9UOSLfxi3AQ==
X-CSE-MsgGUID: r9SPhmfKSfmSdZer6mvNGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13585876"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:18:16 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:18:15 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 02:18:15 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.23) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:18:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iyRATPqK/EpFtdMRDkO+0exprsBRP5ZWFYIZ2zwqk9nW2KFTBLPznCJhr3VzqZCpzQ5l2h7Xdku0AH8z3jQZBriD0lIT1xV3KiE3yUUsRrIDm0X1eKqd9/FQudAtLS++Hdkak4bANDocK40FNM3712WXM5aMrTeyt17VnfJB+SSXNDG92Eiai08YxedcnPJDHhbUvpRLtQtFNbYHzVogw5H0LIPlmlu1234Us43g0b+0vnIt2naTTe2z5oCmtzjzWveTIzXsCt6gV94LvPl0ySpBhtX02ParkEITclfVqqWo1MkA8nFuUEdGgWRSjDKQlqEoW3j+X1j4e7axghPFWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oZh+shZC5f2nGerjnefCWkvR1NhzdIdO7RoUa1zQdUs=;
 b=LIjU0y8KXPsm3eXAtl0bTFg1T0FdnrjI4jmSX+pMDZOajRxvUWfLAyVzH45Wz5KWxeURCYeYQc27z0e0LFf+SZXqOH29JJJYFvvVmEsNuMc/OhImaNCn911HXyev589j8CYxjZXzFZdd+kdXlwep9NyUfsLJWLE5ZmlJ57SM7xLIIpGYCQ9lgAMNrsO0BB7z6yluL3X63GGAddDMnOGMDOEKqJ+WOlwMvJBAIkheS9XnSMFV6xmrv7KC0ZgvRLJQ8SoPvVrY71HPPXMbdzZLkugRsXol4Hvtwf8FZBbHwW270N8aQLc4uZq5WCpur2PFv57kPae8bxlib5YZf0qguw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 PH7PR11MB6452.namprd11.prod.outlook.com (2603:10b6:510:1f3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:18:13 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:18:12 +0000
Message-ID: <1a331b80-dc59-4e1b-b2e0-eb7ca0c8df27@intel.com>
Date: Wed, 2 Dec 2026 15:48:03 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] drm/xe/xe_ras: Downgrade software-caused core compute
 errors to info
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <raag.jadav@intel.com>, <anshuman.gupta@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261201054038.2269189-1-ravi.kishore.koppuravuri@intel.com>
 <20261202092904.2423527-1-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261202092904.2423527-1-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0005.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:174::9) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|PH7PR11MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: c7922ec4-592f-447d-8fe1-08df505d9250
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|18002099003|261009221227099003|261009223027099003|22082099003|260925021911599003|56012099006|10067099003|260925022911599003|260925021311599003|261021123027099003|261026121527099003|261102123227099003|261021121427099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 8hvI3geyoFejgMOH00nC1uq5I+v78helWWsQvQrLjASZDpdkV8T2B/oVE9cspI+YKHWJGLoDqsUuEjZgi7CnPU1wvfT8qGYspTLYWHMj/wY91Zy/qD/WEb9kB1rpaMJPF/G6ZmeIBtWId22CfMoNE9EEuUaxE99g0Q11b+9LyJzRxRCH+618Es29/fO6PBQlaMsprW2O6yWqxjWvT48f5TnLmQNeMofiFqDaN7CSES4Sx9Lkm7vifHql0QF9eZGKLYMLnfGulbTAsqsEl2H3OIb4dB2mMHj79QrAVEO6t11yXP1b+K/nZaWe0JREzgGXRE/E0YSXx7xfGwPeynBrlRVxP7JxsLhSzFEVibuA/jwJSVFZoMeqKV6MyXe9YQZJh99sJXi4ofWwsI2O2Fw/TEbs2TD4rnYBVXwQWtXk4ZCTlustOCf7sXiQQP/ZtHwf5TE/74O6nmXoUy+YUlK1brMNGA629Ib/JtqGrZf3HvzbjFLv6F/D8ae/KqonVnr+e8dNoUimVhhmz6PuY9RbMg5ZeVpebj/KXlp605MYoln+lrr3okBQ2FHMk+315NBBqI7vBsFLAbtuYGFVYQtd7oSIh02nX0HT3tFxKkpWoXFfcBBsWe5Z94U93TEz0KdkARXll7pkl1VGuuLFCtlL/fQvwxqMMpOSDa3hx8BvSx0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(18002099003)(261009221227099003)(261009223027099003)(22082099003)(260925021911599003)(56012099006)(10067099003)(260925022911599003)(260925021311599003)(261021123027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b3VlSDVLaDNkZmU3bGRqcXlJYnRJUFI0SHMyN0h1OGJ6YWN4K3FGVU1zclBw?=
 =?utf-8?B?eGxvc0R5TjBDaWIrVkFTSjd4elh1U2ZJdjF0NTdjNmxrRHlndzV0Z3JKaWVD?=
 =?utf-8?B?ajJpUWNNdER0OTQwUFJKT2FYck8zQ1ZLNWJYM2ViaS9ZQXY0akNLdVdXcC9h?=
 =?utf-8?B?NmNseHNWa2dVdzc5ZG03VDB2b3o2R1lkMVZzbEZnWEp6ZW9QVjhMOEs3V3c2?=
 =?utf-8?B?V3JqbXNWZlYvRTYrNVFTTGRjWHYvcU9JRGZEZml2dEVEYzFXUUtwYWVONlds?=
 =?utf-8?B?MkJPNDNOOVFkRUo5a0ZHKzN3bmE3T283K0RyVk1DSzArcFZucUhMMzZrY3BQ?=
 =?utf-8?B?cFFndFFmeWd0ZTlsN2o1bzJjYXVpNU44bTdVUUtjczh0c1k0cnVxdHc2U1Jv?=
 =?utf-8?B?a1ZKa1BTNjRLRjhnUVlwam9aVzRUVml5RXFtb3diYlZTNHF3RTFibFBsbWhY?=
 =?utf-8?B?Uk1LcVA2QXI3SnZ6NGE4YjJTVHlqOE9pb1piVWhEMTVXcDNJdC91NDdxeE1S?=
 =?utf-8?B?bFI0ampabnV1NGcxWU5iQlMrU081Y0x1OStsYTZ3Tmc1VFMvOE4vRm85UGN5?=
 =?utf-8?B?NW0rMmpLK3pMbWJxcWFIMngwZDl0bSs1MmFFMUR1ZUExaTN3MXlQU0tRZ2c0?=
 =?utf-8?B?R2FCMDFkS1BvZGNHYUVxVVcvWTdzcXkybXdJL0dFenh6SC9qTHVGQ3hVMGl0?=
 =?utf-8?B?amhTcXJnTE0vcVRZWEt3aCtDTDFpQVQ0S21SRHptYzEveWlqdjl2MEt0blFO?=
 =?utf-8?B?YStHQTZKNU1Bc0hSSFJmK25hSCs0eWlPUFptbzRPYVZNdlpuWUxEY3hIck81?=
 =?utf-8?B?Z3NNOUFvQ21BZGF6QUQrak1HV2VkUTJwdlM4RklUL2VYaGlUZXdBTU0xWWZB?=
 =?utf-8?B?QmErZWIwNGYxUFhOaXVwNTF4cmY3UzdLcEE2Q1hBUERiUmwyQ2I0M0J5T1Q2?=
 =?utf-8?B?K1dvV2tMSzNSQ2VrckhKN2F2L1N5cGJESysvanR2UkhKWUorR0xiMThxeUNK?=
 =?utf-8?B?cnF3dWpxdm8xNUp5N0djT3M0bHVFYUU5V1FrZUg4Vnl5dm9xb3FWQlViNG1H?=
 =?utf-8?B?VUx0Y29ITmJ1aklaRlBHeUdDcmxTSnMyQTNmVGlVYVlaaC9pLzVkTGlBQ2pm?=
 =?utf-8?B?NS8rR2l5OEsxbUZKR1pXY0R6SU94WDRTTFVLYmdKaWNyVEozbkNsRWVBWUU2?=
 =?utf-8?B?WVhhcHFxWndqS0o2SUx6ZXVSL2hxUVFDRGQzUzZrbzZMUlZTRW8xbU1RbktC?=
 =?utf-8?B?WXRHT3dYOE1nY0wxSStmQ2JzWTkrbjFYNjZ4SGcxQ1ZldVFGVFlvZCtOL0FP?=
 =?utf-8?B?b0Zid2xCTzFDWVVQMnQ4dmcyT09JLzBML2RKZHRnWXpHZ2N4a29nNmU1LzNS?=
 =?utf-8?B?bXprdVUzclNZZlZBQ2FxWjBvVTM5d0JrOWVqNytkVmc3aDIvcnQwdThrdkhX?=
 =?utf-8?B?U2RiZ0RVdW1GMm5yVXN1eFowRUtoTkJFcU5qWmZwNjNvaG5CNi9XVjB4R3pL?=
 =?utf-8?B?ZWtnV2xhVVU0Yk1qbFVUTGlZOWZlZnlIUmJwb2hkNmNKdklTK1BkWEYwTThT?=
 =?utf-8?B?L0dXb1VFM1gxWnpsZGpHU3N2Ymc0NXR0R1JyMlpUWFBHWFRyRXZOeVZvMmRF?=
 =?utf-8?B?OHozZE02bVo4N29iaXlvRFFxQUM0SERKWGY4NVRJM1Yxc2xobTh5M0NQYUVs?=
 =?utf-8?B?VHpPZndoUXpEYkoxdS81Q0Z6OUUwNmErc1UzbVBhRnpHb2diUEtuZ2RYMmxP?=
 =?utf-8?B?dzZoYnMrK29RS2J1LzR0UkUzNTA4dFNBNVBzNDArbUxqNnlLV3F4eFJvcmJW?=
 =?utf-8?B?bS9idGJ5MFc4eHVRd0cxYXNINkJxTXVmckVLNldXQnJpQjRueWVRNEhvaG1r?=
 =?utf-8?B?Z3pIVG5JRHg3OHlkaVYzeURIVnFQNGl2dDVvVFJoRm1mbjQrUXFhcU9OZC9y?=
 =?utf-8?B?dTRxQlRrOWhkYTNtNkhtZVhiUDVGektwaXpNeFJnWlY1a0lPVzFybE5EM0dt?=
 =?utf-8?B?TzdGMlJoYVZWdzQyc25ncFJhc1p3NVl0aUNRa2NpZmc0VVMwbktGMHlZM3hU?=
 =?utf-8?B?MWNQZEdqRXpqaVN2OXpmSW0rZjY2SGdmVjFYYUtaYU91NnFoaFd1UjRPNm5B?=
 =?utf-8?B?MUkzTU5EeWp1WWxGcHlzT004VjZHaC9lNzFyQWl1L1YweHZrMjRYSmFScFZw?=
 =?utf-8?B?YW9PVm5zTUUxTGtURFRvQXhXdWVJa0FJWnZtOUZvalUrTU5jTEJDS0VBT1U3?=
 =?utf-8?B?WXVra2FvR1lJSkt1U1JwSWF5L3FjeGFMTzJQeW9RL1QvMzdPRnF0RHZMaXpp?=
 =?utf-8?B?YTZCakhjRFFKYytUQnVHRUtLOWFwbjlHYmVKZGVzODJFWWpyM0Vxdz09?=
X-Exchange-RoutingPolicyChecked: hFpKoz0mMuBkKKvEOWa3aKYNl5zfw5SWXp46uKrx2hcrB2dft17XQuxp89QmGZFt3vxy/oxnR0JzJ63UoQ9NxJQBtEZBBkNjGRAcjaXy0YGDe9oGOBSo1hd8iH1CEahKxrf64Dy5Ugagm2/rsa7w75jjXtnykXiJze7sfCMU6LHKdXIa5wCrd6kUiRp4x2QOvg3ROyHe1patOvPOzuIMlgncOMuzX8IE8SR1ch/BFesRDNEYrene40UkEbsQIR1vLL+Gr5UHTIJ+j3cIKxEjRA90+xd+PkP4dPVydmSobn7AAEG+PBZA3OOijahpqqEQj8p8SWXhqIIdKZG72170NQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c7922ec4-592f-447d-8fe1-08df505d9250
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:18:12.8170 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HRzbc/YQQa+hy6bQq+4wHo5uLrQOl9aj/3SllHIpWcLwy5pVB7of1gwGoI1QDDq51xMAEySTaIaVyw03NK+dDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6452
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


On 02-12-2026 14:59, Ravi Kishore Koppuravuri wrote:
> Unhandled application page faults are reported by the hardware as local
> core compute uncorrectable errors. Users reading the resulting SIGID 203
> log treat it as a hardware failure, although it is a software error.
>
> For CORE_COMPUTE errors with fault code address range or page fault,
> which are usually caused by software, log them with CPER_SEV_INFORMATIONAL.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>

Reviewed-by: Riana Tauro <riana.tauro@intel.com>

> ---
> v4:
>    - Apply the downgrade only to local errors, using a new inline helper
>      is_local_sw_error()
>    - Use drm_dbg_ratelimited() instead of drm_dbg() for the non-fatal
>      error notification in xe_hw_error.c
>   
> v3:
>    - Move the fault code mask and values to xe_ras_types.h
>    - Drop the redundant words from the macro names
>    - Rename "page walker" to "page fault"
>    - Other Cosmetic changes
>
> v2:
>    - Downgrade the cper severity to info for Uncorrectable local core
>      compute errors for few explicit sw causes
>    - Downgrade drm_err_ratelimited() to drm_dbg() for the non-fatal error
>      notification in xe_hw_error.c
> ---
>   drivers/gpu/drm/xe/xe_hw_error.c  |  2 +-
>   drivers/gpu/drm/xe/xe_ras.c       | 20 +++++++++++++++++---
>   drivers/gpu/drm/xe/xe_ras_types.h |  4 ++++
>   3 files changed, 22 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_hw_error.c b/drivers/gpu/drm/xe/xe_hw_error.c
> index 86b29f282837..de53fe831b61 100644
> --- a/drivers/gpu/drm/xe/xe_hw_error.c
> +++ b/drivers/gpu/drm/xe/xe_hw_error.c
> @@ -460,7 +460,7 @@ static void hw_error_source_handler(struct xe_tile *tile, const enum hardware_er
>   	 * system controller.
>   	 */
>   	if (xe->info.has_sysctrl) {
> -		drm_err_ratelimited(&xe->drm, HW_ERR "Non-fatal %s reported\n", severity_str);
> +		drm_dbg_ratelimited(&xe->drm, HW_ERR "Non-fatal %s reported\n", severity_str);
>   		schedule_work(&tile->hw_error_work);
>   		return;
>   	}
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index f8113530068d..1fd81e138072 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -39,6 +39,7 @@
>    * 2 - Global Uncorrectable Error
>    * 3 - Informational Error
>    */
> +#define  LOCAL_UNCORR_ERROR		1
>   #define  GLOBAL_UNCORR_ERROR		2
>   
>   /* Severity of detected errors  */
> @@ -556,16 +557,29 @@ static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component
>   	xe_drm_ras_event(xe, drm_component, drm_severity, value);
>   }
>   
> +static inline bool is_local_sw_error(u8 uncorr_type, u8 fault_code)
> +{
> +	return uncorr_type == LOCAL_UNCORR_ERROR &&
> +	       (fault_code == XE_RAS_CORE_COMPUTE_ADDRESS_RANGE ||
> +		fault_code == XE_RAS_CORE_COMPUTE_PAGE_FAULT);
> +}
> +
>   static u8 handle_core_compute_errors(struct xe_device *xe, struct xe_ras_error_array *arr)
>   {
>   	struct xe_ras_compute_error *error_info = (void *)arr->details;
>   	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
> -	u8 uncorr_type;
> +	u8 uncorr_type, fault_code;
>   
>   	uncorr_type = FIELD_GET(CORE_COMPUTE_UNCORR_TYPE, error_info->log_header);
> +	fault_code = FIELD_GET(XE_RAS_CORE_COMPUTE_FAULT_CODE, arr->counter.product.cause.cause);
>   
> -	xe_log_comp(xe, cper_sev, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
> -		    "Uncorrectable error detected, type %u\n", uncorr_type);
> +	if (is_local_sw_error(uncorr_type, fault_code))
> +		xe_log_comp_info(xe, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
> +				 "Uncorrectable software error detected, fault code %u\n",
> +				 fault_code);
> +	else
> +		xe_log_comp(xe, cper_sev, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
> +			    "Uncorrectable error detected, type %u\n", uncorr_type);
>   
>   	/* Request a reset if error is global */
>   	if (uncorr_type == GLOBAL_UNCORR_ERROR)
> diff --git a/drivers/gpu/drm/xe/xe_ras_types.h b/drivers/gpu/drm/xe/xe_ras_types.h
> index 80f5d46d2dc2..a693b56334ea 100644
> --- a/drivers/gpu/drm/xe/xe_ras_types.h
> +++ b/drivers/gpu/drm/xe/xe_ras_types.h
> @@ -20,6 +20,10 @@
>   #define XE_RAS_MEMORY_DB_ECC			BIT(1)
>   #define XE_RAS_MEMORY_POISON			BIT(2)
>   #define XE_RAS_MEMORY_DATA_PARITY		BIT(5)
> +/* Core compute fault codes */
> +#define XE_RAS_CORE_COMPUTE_FAULT_CODE		GENMASK(11, 9)
> +#define  XE_RAS_CORE_COMPUTE_ADDRESS_RANGE	2
> +#define  XE_RAS_CORE_COMPUTE_PAGE_FAULT		3
>   
>   #define XE_RAS_INFO_QUEUE_MAX_CHUNK_SIZE	200
>   #define XE_RAS_INFO_QUEUE_MAX_TOTAL_SIZE	5120
