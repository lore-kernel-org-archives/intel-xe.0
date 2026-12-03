Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C58606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bXAz14f8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CD5310E538;
	Thu,  3 Dec 2026 17:15:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E53D10E7D3
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 17:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796318110; x=1827854110;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=dbPgc94pmgaNYdreDuuSWJ9bQ0wTuPvrn+oiIBU5OVo=;
 b=bXAz14f8c0hWgzQksPWm04FKtrJQB21b68i2Gh7EoN3K5a5YIOE9aBl3
 wb+ZAR4os9Pv6CNAgsmdm+YRdHlRkHp9sih0mnLwnhLHSUKEvWPZY3aWm
 LmqhnIrn1A5nvYmN2ZrzMUQEIAXbyfX8cdjS/zfC10o5F0sS4W6V5UZ5C
 ArvWvWm6bgnWFoQQ6gpiPm75XBDu0h4wrFolA37gV3/1TcdmnaABaQC0J
 PvzGZC0jgWON7EMQubmskzO/CU+Asl7NuvR1BlNutArvdlrYSTANALXER
 YOqMvRtJRWV43u6rlj0W4a8McBsHgfTFfwYFRTTJJFr5btfPlwfFON/DJ w==;
X-CSE-ConnectionGUID: EpNC7nkvT8eTwqpgcXSD3Q==
X-CSE-MsgGUID: RMh9xMatSiamNRmUheLrGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5261180"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5261180"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:15:09 -0800
X-CSE-ConnectionGUID: qpTNN+wkQ7K7oFZYMoR/Og==
X-CSE-MsgGUID: K+xyaJifTkm521ajZx5pcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13722216"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:15:09 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:15:08 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 09:15:08 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.30) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:15:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KYVn7HOJK+OD373Tz+/U/pC+uEY2TWNsWaJJPPGinpP0sNFAhAKl4K5IDkiwvNkki6Q/v6iubnyWRIxNNN6cRaQ42k14j/65AYUM0kbhWc9bidP3z5Au2ZNsnh/8ZrXGZVwE5Aj346TIgbMmH++nN3PNLBE0J3R5s5nx0QqQt7sYbk7513DrXPrA/s+KNvSObTm6PfVGmPbwpZZPja5jxMXucprViMnTSzFL5Ompkh+6Ol4SRY2Fr69O4M3F0cou5CF3TWwIRtj2cuxhs5nM1Tf3j46n4LkcfPkLb1PsgoBv8I5NJZbEwZmxVPFDbwLDOiWhc9dYzGYLDNjLqDLwGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dbPgc94pmgaNYdreDuuSWJ9bQ0wTuPvrn+oiIBU5OVo=;
 b=pG2b5Fr64WHkwG+xeS8VW7sQ0iRX3m45L4d+oojHECzUDVmk1jQ8PLT4QDU0Nssqb8E6mueGirF1L8vF4tFf6IC64Xk2O2XSzz0VGTIyTVgupXiB+kQGUvy62ATDXUgVzwR+tp1yOmfwojnJvfn48nc9x6U2fE2FFs23BgnKT6a3nxUAREjH5OJTy3JRtfsmuyCk85hT7DzYxGpTP1Y7FDuW8568E/dbVBensPgxkn7YLyysw+PVf+679mXuJAFrLg6U4dYCAUn/jKV3ZQE8Y0ds88zILqnQLv/5B54d+cKtmB27Pem8iiu849oipixTYtnSkxjR5xe3uWfhdcTikQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB9276.namprd11.prod.outlook.com (2603:10b6:208:572::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:14:42 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:14:42 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Varun Gupta <varun.gupta@intel.com>, Matt Atwood
 <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v1 4/5] drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV PF
Date: Thu,  3 Dec 2026 18:13:54 +0100
Message-Id: <20261203171355.335807-5-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203171355.335807-1-piotr.piorkowski@intel.com>
References: <20261203171355.335807-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU7P250CA0011.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:54f::26) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB9276:EE_
X-MS-Office365-Filtering-Correlation-Id: 25e8700b-a0e8-47e7-4fac-08df5160eb24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: QPF5LoIc70wXS26WhaT58aW0MuspPCIHVryBx9V6nnYZI8qv5PaS1Dw2yi/nueW9FHyQaPV2I/G5cwi6gGM2b3QYFFLlljCAiGDwRU7wIi6lsmdD2h2SJf7Y92nC9fIK+w9a+EKMzMRXfSjwhBtvLZvNVRZB6GTRaMKok/LVR269zwNiLok4SIBvj0VKltszjVxf2HLpW+xX8Vy0K+gEYagdvGKCfcmhNFeEQAmH2Cc2yzjhVPvK84eHDm59K28wUc+DaRENHrR8VxexjAhHjIaB6RIc+eH/zq/8FJUU2lGTVomc5EYHXr64AtgDsoAh03QwiqoNTnqJ01/S1y0tBfJWUzdb9ocxnPE0Krtn+j4PevkkxYutgL3ZGG4oLKKEgvs2d9dV/n1AWLeiMlZ1KxiYIFnf0nmCsAJKb0HF4a3iVfH/g19HS9FxdqROo0+YpkLHNEj7xaDL0ontFWEfxRGgPO3MBucp56x/8lDvR9lNrcC1hXWqAtv2hx4wwvusR6d+1xNE/3Rkl4FA4Y6/4qiHC2bsYBp002EjeGqKN5VkEYGLaCmz0vw44o79eZO582zEjVRYVutukVgNOxP+zzoF4INQNMSTIHAsvTlt6AZ4SPi0Kov7bbQQMV8RsVQEOrUiqsvrGuFcK3AWMvZcbf9DaIy4/57dG9YXCaeJ84I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WVJ3S0k0TDBPRzR5RzNuN2FqOHdvdjBLbnZmUWF2ZnM2V3hZMlJuMUJTWVk3?=
 =?utf-8?B?THF2dU9MNnY4YlRzTy9mbzEyNTVmZ2RuSkNmc09IUmg2ZHIreXlGdDMvQSto?=
 =?utf-8?B?L3JFVlN2RENZdG4rcFRmTlR6bm1iZ2NvMDRwQmd6SStOWUtaZGJsckc5eFE5?=
 =?utf-8?B?NmhEYUxyL1oyZ0hvYWNzZ1Ura3BHUEJMMG1XSnQrbXdJdmxYUlk3aENrdTVu?=
 =?utf-8?B?VEtpOGJlZXZYT2dRVlhad20zYWh5dDgydzRudzlJUWJzOHIyMUVNT1MxTGtK?=
 =?utf-8?B?RXpTZlBjZnVOY3RoMHBLQTZDb0MvR3BiWXBudUNISHhxYllMb2RFczNnMzQ4?=
 =?utf-8?B?TTNZb3FacU4wSlYrQ0kxNUJiUlVQNDBIQWVBM2ovQ0FOcG1tZCtIUnptaVZv?=
 =?utf-8?B?WktFeEVMMUJ6VVJ2eGRNdk1sS28yOTNRSHdEL3lWRVhKM1FVRzVTTUVveUZh?=
 =?utf-8?B?UCtOUkkrYWN5UTBJM0d4Tm8xY2xVOWhVSlVpbEVHNVlSTEVvdzFJcHdtYUVV?=
 =?utf-8?B?L0RBZWgvR3BIcms1ZzdGeDhUdWVmTXhlWUY4R0pTZlB2TE1YZUVtZFJIQisw?=
 =?utf-8?B?Q01NU0RNZnZyakExbFNBTmRlVXFVY0tSdDJ5RG5MQnRtZ3JsQ05PdWFFV3Zt?=
 =?utf-8?B?bjFzd1JPNGR4QjRJZVFRbG9maU02OTZpMld0SWVYOHMvWjhUS1FPYitMeG9K?=
 =?utf-8?B?dTk2U0RXZWw3cnk1WUdqMi9sRnVSTERzdWFBOFRteEJFZmFHT3lCMDkzQlRK?=
 =?utf-8?B?d2xha2NaQlNCTUlrN3MrUzIzQzFPTG16WUMwNzFWeVJOYzBOb3BvbGlWUWxl?=
 =?utf-8?B?TGJNMzB4K1B6SnlKdWpPT25CRXlHYWljUVphOHp4UnpvUVFNM3VjWG02UGw1?=
 =?utf-8?B?OFN1NnlUSjQ0QW5scUFqMHhVbGpmQzJIS2JlTWZXNzAvMkpISVpmS1g2MWVj?=
 =?utf-8?B?QXdIZlpwLzl3bkg2WXlHN0htZWNzWGV0c3JUS24wam15UDNObFdyd3BPcEVD?=
 =?utf-8?B?V1BBVm55N2FJSlZQeDZCaTRXcmNKc1dKSEhZbG13UUNjanFYZjF5SWZMbXNl?=
 =?utf-8?B?MFg5RGZybUVTUjN6aWRJWTRPaVJNUDU2NVlUYUJxM0wxaEFZV0tRcmRheklz?=
 =?utf-8?B?czdhZ1VKWkVZSHBBazRsSys3OEZrRTA3dDBFeEFuMDJqY0d0NE16cmNhZ2U3?=
 =?utf-8?B?WVVBbG9ldDhINzdmM2hBNTYydVhwTzh3SGdQU3RZbVZrME9PbkI3Unk4WGM0?=
 =?utf-8?B?UGZldmFZVHRQM0tCN2ZZQ1MyeXNuQllWWUhET1U0NWpyTnE5d1JNOUwwb1RL?=
 =?utf-8?B?ODJaQ1grMHdVQzk4a1pwaWdaalVXL3J2M1lmRHplUTVzajZkR2JKU2RSZnE0?=
 =?utf-8?B?R2hlSUVmUWVoUWlaMUpId1BSV3ZRQXJyVU1WWVdDRWJJb3hyR2g5UmFqQ1BH?=
 =?utf-8?B?bEZ0OUx2a1VyUDBuWndKUktQM0laek5UVW9RTXNhOGNxeEhOcXRlR2haM3Av?=
 =?utf-8?B?YVRUUnlQYVlIWU93NTRjaVhsTkhpZkovOTduTnFxOFR5M2tINTBLRlJGYSt0?=
 =?utf-8?B?NUFsdkVHNEpVRm9aRUFhdW5tQklPY0FZRTJKNHI3TVRueURuUGdSZkdpSFNt?=
 =?utf-8?B?UlVmazdQL0YzSmgzRWVVL0ZKbE9zU2NMRTNLK29XOUVINFlqZ2JKNTlnNEMy?=
 =?utf-8?B?Tm9WbXdwNFNXKzVlT1B4LzBpYmh6NDUrdmk3K3Y4RnlNTmdNZCtLOUdVY2RW?=
 =?utf-8?B?MWdVS04yQkp4VzFCaE8rR3djRWZBSWVnbEJITVNsVk1jRGZ5WmdPS3NKM0hi?=
 =?utf-8?B?aGZld2VDaDNyaGgyTG5YcDJIVG5qTThoRlcvV0tHNllUSXdxNmdoQzI4ZlVy?=
 =?utf-8?B?eVdZZjR4NXFaejE5dkNGVGpSNzg3cjJrT1BmL2tlOGJkbE5PQ1FYbnArTFpa?=
 =?utf-8?B?ZUdpWGo4cXpDVXIycGZrMVkraVNLTVh0SnloKzlva2pNZXdQWXZ2QmhWYnlx?=
 =?utf-8?B?NDNxV29NeEt4dHJNTFN0RWVxRE42R0RGV3VzV0YzaDJpZGtwOC9JZW8xRWd5?=
 =?utf-8?B?OHMyZWliTUxPZlhUZ2xwNnhZZkFwV2lBRTJNek0zOVEyY0pFcUpQeWlCTkgv?=
 =?utf-8?B?R01rZ3dSS0NrRGtBSmJJZlJwbWtPaHJQM29ocDhzOGxwNGhJbUM1SnhTOFBY?=
 =?utf-8?B?K2p1a1pGbVNzdWV1RWFJb0JKWktjWWtpTXJIT0lqTldrc1pRd3FXNklIc2xo?=
 =?utf-8?B?Q0RUbXJQb2NZWU04YUdXa2hSTlUyUGsyT3pCeUJZMHRqSVVWUStobCtQYk9S?=
 =?utf-8?B?SzFiUHZxRUtsV3F1TGw5ZUZPSFFXdnZEMGtJSXQwTGViQjZqOG1kYldrajls?=
 =?utf-8?Q?7EMii+XDkPCD/c7o=3D?=
X-Exchange-RoutingPolicyChecked: FZh7OpEUjUZCAJBISdvSqpXEyyP2YDPe3WPLGjZxweGJCQd4D+Pp12uAyjLFNgVji0HPCYk7Ree9k5Ax8vmONghgpoFO8y9KqM+D7EnHG13iVoAfu6ZB1roqOiRKFT+oY5igSf4u3OUZ+2vsvdXioRCLe+qvded+O2uWoYQiqJDzAzh1AuaBUXnUbsUVvdO6ImQxNE0Nt6rmDBBVrGu0M7h1fH67lTG6wUxFGXfhYzOadII2Oh9162zd5zjlsFIJjw9cb6+w3lPpxx73d64bnqUrENk9/MyCwUPcbtRl9xiZpW03vB2AaKs8sMDos5lmq+L8HuOLOO2q0LvZr7sIXA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 25e8700b-a0e8-47e7-4fac-08df5160eb24
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:14:41.9060 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TkLv2LyAC6uKfrqX0o4ocmSCI10+gCSvgQaBlGbfamKUtlax/e4JvsX/LdbyX4apquEjB7eXfSqMcnlIiqHQlF7L5ouAUNwkvXQL0GgzeY0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9276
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Varun Gupta <varun.gupta@intel.com>

Wa_14028597154 requires the low-4MB GGTT PTE matching each 4MB chunk of
GGTT (addr >> 10), plus the following page, to be backed by a dummy page
of the function owning that chunk. With SR-IOV this also applies to the
GGTT ranges of the VFs.

When the WA is active, provision VF GGTT ranges 4MB aligned and in whole
4MB chunks. Make them at least 8MB, as the VF keeps the top 4MB of its
range unused, and don't estimate a fair VF GGTT size below 8MB.

Hand the low-4MB PTEs matching a VF range to the VF together with the
range, as VFID-only PTEs like the range itself. On release, restore the
PF dummy page in them and invalidate the GGTT TLBs.

Keep the 4MB chunk right below a VF range free of PF allocations. Place
PF BOs at least 4MB below the lowest VF chunk, and place a VF range only
where the chunk below is free or owned by another VF. Track the
VF-owned chunks, so PF resume leaves their low-4MB PTEs alone.

The VF side of the WA is added in a follow-up patch.

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Signed-off-by: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ggtt.c               | 157 +++++++++++++++++++--
 drivers/gpu/drm/xe/xe_ggtt.h               |   1 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c |  19 ++-
 3 files changed, 162 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
index f3836a04eefd..c8525d3352d1 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.c
+++ b/drivers/gpu/drm/xe/xe_ggtt.c
@@ -6,6 +6,7 @@
 #include "xe_ggtt.h"
 
 #include <kunit/visibility.h>
+#include <linux/bitmap.h>
 #include <linux/error-injection.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
 #include <linux/sizes.h>
@@ -72,6 +73,8 @@
 #define XE_GGTT_FLAGS_64K	BIT(0)
 #define XE_GGTT_FLAGS_ONLINE	BIT(1)
 
+#define XE_GGTT_NUM_4M_CHUNKS	(SZ_4G / SZ_4M)
+
 /**
  * struct xe_ggtt_node - A node in GGTT.
  *
@@ -132,6 +135,8 @@ struct xe_ggtt {
 	struct xe_bo *scratch;
 	/** @low_4m_pte: PTE backing GGTT [4K, 4M), 0 if unused */
 	u64 low_4m_pte;
+	/** @vf_chunks: Bitmap of 4MB GGTT chunks assigned to VFs */
+	DECLARE_BITMAP(vf_chunks, XE_GGTT_NUM_4M_CHUNKS);
 	/** @lock: Mutex lock to protect GGTT data */
 	struct mutex lock;
 	/**
@@ -480,6 +485,14 @@ static void ggtt_init_shared(struct xe_ggtt *ggtt, u64 start, u64 size)
 	ggtt_init_ranges(ggtt, start, size, size, size);
 }
 
+static bool ggtt_needs_low_4m_wa(struct xe_ggtt *ggtt)
+{
+	struct xe_tile *tile = ggtt->tile;
+
+	return tile->primary_gt && XE_GT_WA(tile->primary_gt, 14028597154) &&
+	       xe_gt_has_multi_queue(tile->primary_gt);
+}
+
 static void ggtt_init_generic(struct xe_ggtt *ggtt, u64 start, u64 size)
 {
 	struct xe_device *xe = tile_to_xe(ggtt->tile);
@@ -568,6 +581,85 @@ ALLOW_ERROR_INJECTION(xe_ggtt_init_early, ERRNO); /* See xe_pci_probe() */
 static void xe_ggtt_invalidate(struct xe_ggtt *ggtt);
 static void xe_ggtt_invalidate_engine(struct xe_ggtt *ggtt);
 
+static u64 xe_encode_vfid_pte(u16 vfid)
+{
+	return FIELD_PREP(GGTT_PTE_VFID, vfid) | XE_PAGE_PRESENT;
+}
+
+/*
+ * Wa_14028597154: hand the low-4MB PTE matching every 4MB chunk of a VF range
+ * (va >> 10) to that VF, as a VFID-only PTE like in xe_ggtt_assign_locked().
+ */
+static void ggtt_assign_low_4m_locked(struct xe_ggtt *ggtt, u64 start, u64 size,
+				      u16 vfid)
+{
+	u64 pte = xe_encode_vfid_pte(vfid);
+	u64 va;
+
+	lockdep_assert_held(&ggtt->lock);
+	xe_tile_assert(ggtt->tile, ggtt->low_4m_pte);
+	xe_tile_assert(ggtt->tile, IS_ALIGNED(start, SZ_4M) && IS_ALIGNED(size, SZ_4M));
+
+	for (va = start; va < start + size; va += SZ_4M) {
+		ggtt_set_low_4m_pte(ggtt, va >> 10, pte);
+		__set_bit(va / SZ_4M, ggtt->vf_chunks);
+	}
+}
+
+/*
+ * Return the low-4MB PTEs of the VF chunks in [start, start + size) to the PF
+ * dummy page. Chunks not assigned to a VF are left alone, so releasing a PF
+ * node does not touch the low 4MB.
+ */
+static void ggtt_release_low_4m_locked(struct xe_ggtt *ggtt, u64 start, u64 size)
+{
+	u64 va;
+
+	lockdep_assert_held(&ggtt->lock);
+	xe_tile_assert(ggtt->tile, ggtt->low_4m_pte);
+
+	for (va = ALIGN_DOWN(start, SZ_4M); va < start + size; va += SZ_4M)
+		if (__test_and_clear_bit(va / SZ_4M, ggtt->vf_chunks))
+			ggtt_set_low_4m_pte(ggtt, va >> 10, ggtt->low_4m_pte);
+}
+
+/*
+ * Wa_14028597154: the 4MB chunk right below a VF range must not hold PF
+ * allocations. It has to be free, below the GGTT start, or owned by another
+ * VF.
+ */
+static bool ggtt_low_4m_room_below(struct xe_ggtt *ggtt, u64 addr, u64 hole_start)
+{
+	if (!ggtt->low_4m_pte || addr >= hole_start + SZ_4M)
+		return true;
+
+	if (hole_start == ggtt->start)
+		return true;
+
+	if (addr < SZ_4M)
+		return false;
+
+	return test_bit(addr / SZ_4M - 1, ggtt->vf_chunks);
+}
+
+/*
+ * Return the lowest drm_mm offset in a hole that can hold a VF range. If the
+ * hole starts right above a node not owned by a VF, skip its first 4MB, see
+ * ggtt_low_4m_room_below().
+ */
+static u64 ggtt_low_4m_hole_start(struct xe_ggtt *ggtt, u64 hole_start)
+{
+	u64 addr = ggtt->start + hole_start;
+
+	if (!ggtt->low_4m_pte || !hole_start)
+		return hole_start;
+
+	if (IS_ALIGNED(addr, SZ_4M) && test_bit(addr / SZ_4M - 1, ggtt->vf_chunks))
+		return hole_start;
+
+	return hole_start + SZ_4M;
+}
+
 static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
 {
 	u64 low_start = max_t(u64, ALIGN_DOWN(ggtt->start, SZ_4M) >> 10,
@@ -582,8 +674,11 @@ static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
 	if (!ggtt->low_4m_pte)
 		return;
 
-	for (addr = low_start; addr < low_end; addr += XE_PAGE_SIZE)
+	for (addr = low_start; addr < low_end; addr += XE_PAGE_SIZE) {
+		if (test_bit(addr >> XE_PTE_SHIFT, ggtt->vf_chunks))
+			continue;
 		ggtt_set_low_4m_pte(ggtt, addr, ggtt->low_4m_pte);
+	}
 }
 
 /*
@@ -607,8 +702,7 @@ static int ggtt_map_low_4m_wa(struct xe_ggtt *ggtt)
 	if (IS_SRIOV_VF(xe))
 		return 0;
 
-	if (!tile->primary_gt || !XE_GT_WA(tile->primary_gt, 14028597154) ||
-	    !xe_gt_has_multi_queue(tile->primary_gt))
+	if (!ggtt_needs_low_4m_wa(ggtt))
 		return 0;
 
 	bo = xe_managed_bo_create_pin_map(xe, tile, XE_PAGE_SIZE, XE_BO_FLAG_SYSTEM);
@@ -640,6 +734,17 @@ void xe_ggtt_resume(struct xe_ggtt *ggtt)
 	ggtt_restore_low_4m_locked(ggtt);
 }
 
+/**
+ * xe_ggtt_has_low_4m_wa() - Check if the low-4MB GGTT mapping is applied
+ * @ggtt: the &xe_ggtt
+ *
+ * Return: true if the low-4MB GGTT mapping for Wa_14028597154 is in place.
+ */
+bool xe_ggtt_has_low_4m_wa(struct xe_ggtt *ggtt)
+{
+	return ggtt->low_4m_pte;
+}
+
 static void xe_ggtt_initial_clear(struct xe_ggtt *ggtt)
 {
 	struct drm_mm_node *hole;
@@ -666,8 +771,13 @@ static void ggtt_node_remove(struct xe_ggtt_node *node)
 
 	mutex_lock(&ggtt->lock);
 	bound = ggtt->flags & XE_GGTT_FLAGS_ONLINE;
-	if (bound)
+	if (bound) {
 		xe_ggtt_clear(ggtt, xe_ggtt_node_addr(node), xe_ggtt_node_size(node));
+		/* Return a released VF range's low-4MB PTEs to the PF dummy page */
+		if (IS_SRIOV_PF(tile_to_xe(ggtt->tile)) && ggtt->low_4m_pte)
+			ggtt_release_low_4m_locked(ggtt, xe_ggtt_node_addr(node),
+						   xe_ggtt_node_size(node));
+	}
 	drm_mm_remove_node(&node->base);
 	node->base.size = 0;
 	if (bound && node->invalidate_on_remove) {
@@ -941,9 +1051,9 @@ struct xe_ggtt_node *xe_ggtt_insert_node(struct xe_ggtt *ggtt, u32 size, u32 ali
 #ifdef CONFIG_PCI_IOV
 /*
  * drm_mm aligns offsets from ggtt->start, but the GGTT address of a VF range
- * is what has to be aligned. If ggtt->start is not aligned to @align, look for
- * the highest offset with an aligned GGTT address in the holes of the
- * shareable range directly.
+ * is what has to be aligned. If ggtt->start is not aligned to @align, or the
+ * placement has to follow Wa_14028597154, look for the highest offset with an
+ * aligned GGTT address in the holes of the shareable range directly.
  */
 static int ggtt_insert_node_shareable_locked(struct xe_ggtt_node *node, u64 size,
 					     u64 align)
@@ -956,11 +1066,13 @@ static int ggtt_insert_node_shareable_locked(struct xe_ggtt_node *node, u64 size
 
 	lockdep_assert_held(&ggtt->lock);
 
-	if (align <= 1 || IS_ALIGNED(ggtt->start, align))
+	if ((align <= 1 || IS_ALIGNED(ggtt->start, align)) && !ggtt->low_4m_pte)
 		return ggtt_insert_node_in_range_locked(node, size, align, range_start,
 							ggtt->shareable_size,
 							DRM_MM_INSERT_HIGH);
 
+	/* Wa_14028597154: VF ranges are handed out in whole 4MB chunks */
+	align = max_t(u64, align, ggtt->low_4m_pte ? SZ_4M : 1);
 	xe_tile_assert(ggtt->tile, is_power_of_2(align));
 
 	if (!size)
@@ -978,6 +1090,10 @@ static int ggtt_insert_node_shareable_locked(struct xe_ggtt_node *node, u64 size
 		if (addr < ggtt->start + lo)
 			continue;
 
+		/* Wa_14028597154: keep PF allocations out of the chunk below */
+		if (!ggtt_low_4m_room_below(ggtt, addr, ggtt->start + hole_start))
+			continue;
+
 		if (best == U64_MAX || addr - ggtt->start > best)
 			best = addr - ggtt->start;
 	}
@@ -1198,6 +1314,21 @@ static int __xe_ggtt_insert_bo_at(struct xe_ggtt *ggtt, struct xe_bo *bo,
 
 	end = min(end, ggtt->size);
 
+	/*
+	 * Wa_14028597154: keep PF allocations at least 4MB below the lowest
+	 * VF-owned chunk.
+	 */
+	if (ggtt->low_4m_pte && IS_SRIOV_PF(tile_to_xe(ggtt->tile))) {
+		unsigned long first_vf = find_first_bit(ggtt->vf_chunks,
+							XE_GGTT_NUM_4M_CHUNKS);
+
+		if (first_vf < XE_GGTT_NUM_4M_CHUNKS) {
+			u64 limit = (u64)first_vf * SZ_4M - SZ_4M;
+
+			end = limit > ggtt->start ? min(end, limit - ggtt->start) : 0;
+		}
+	}
+
 	if (end < start + xe_bo_size(bo))
 		err = -ENOSPC;
 	else
@@ -1315,6 +1446,7 @@ u64 xe_ggtt_largest_hole(struct xe_ggtt *ggtt, u64 alignment, u64 *spare)
 
 	mutex_lock(&ggtt->lock);
 	drm_mm_for_each_hole(entry, mm, hole_start, hole_end) {
+		hole_start = ggtt_low_4m_hole_start(ggtt, hole_start);
 		if (!ggtt_align_hole(ggtt, alignment, &hole_start, &hole_end))
 			continue;
 		hole_size = hole_end - hole_start;
@@ -1329,11 +1461,6 @@ u64 xe_ggtt_largest_hole(struct xe_ggtt *ggtt, u64 alignment, u64 *spare)
 }
 
 #ifdef CONFIG_PCI_IOV
-static u64 xe_encode_vfid_pte(u16 vfid)
-{
-	return FIELD_PREP(GGTT_PTE_VFID, vfid) | XE_PAGE_PRESENT;
-}
-
 static void xe_ggtt_assign_locked(const struct xe_ggtt_node *node, u16 vfid)
 {
 	struct xe_ggtt *ggtt = node->ggtt;
@@ -1344,6 +1471,9 @@ static void xe_ggtt_assign_locked(const struct xe_ggtt_node *node, u16 vfid)
 
 	lockdep_assert_held(&ggtt->lock);
 
+	if (ggtt->low_4m_pte)
+		ggtt_assign_low_4m_locked(ggtt, start, size, vfid);
+
 	while (start < end) {
 		ggtt->pt_ops->ggtt_set_pte(ggtt, start, pte);
 		start += XE_PAGE_SIZE;
@@ -1487,6 +1617,7 @@ u64 xe_ggtt_print_holes(struct xe_ggtt *ggtt, u64 alignment, struct drm_printer
 
 	mutex_lock(&ggtt->lock);
 	drm_mm_for_each_hole(entry, mm, hole_start, hole_end) {
+		hole_start = ggtt_low_4m_hole_start(ggtt, hole_start);
 		if (!ggtt_align_hole(ggtt, alignment, &hole_start, &hole_end))
 			continue;
 		hole_size = hole_end - hole_start;
diff --git a/drivers/gpu/drm/xe/xe_ggtt.h b/drivers/gpu/drm/xe/xe_ggtt.h
index 78e68c2ca3ad..7b5221d6f733 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.h
+++ b/drivers/gpu/drm/xe/xe_ggtt.h
@@ -18,6 +18,7 @@ int xe_ggtt_init_early(struct xe_ggtt *ggtt);
 int xe_ggtt_init_kunit(struct xe_ggtt *ggtt, u32 reserved, u32 size);
 int xe_ggtt_init(struct xe_ggtt *ggtt);
 void xe_ggtt_resume(struct xe_ggtt *ggtt);
+bool xe_ggtt_has_low_4m_wa(struct xe_ggtt *ggtt);
 
 void xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_base);
 u64 xe_ggtt_start(struct xe_ggtt *ggtt);
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index 926f1e83bd79..0b136b4616e7 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -442,6 +442,10 @@ static u64 pf_get_ggtt_alignment(struct xe_gt *gt)
 {
 	struct xe_device *xe = gt_to_xe(gt);
 
+	/* Wa_14028597154: VF GGTT ranges must start on and span whole 4MB chunks */
+	if (xe_ggtt_has_low_4m_wa(gt_to_tile(gt)->mem.ggtt))
+		return SZ_4M;
+
 	return IS_DGFX(xe) && xe->info.vram_flags & XE_VRAM_FLAGS_NEED64K ? SZ_64K : SZ_4K;
 }
 
@@ -495,7 +499,9 @@ static int pf_distribute_config_ggtt(struct xe_tile *tile, unsigned int vfid, u6
 
 static void pf_release_vf_config_ggtt(struct xe_gt *gt, struct xe_gt_sriov_config *config)
 {
-	xe_ggtt_node_remove(config->ggtt_region, false);
+	/* Wa_14028597154: drop TLB entries for the VF's own low-4MB dummy page */
+	xe_ggtt_node_remove(config->ggtt_region,
+			    xe_ggtt_has_low_4m_wa(gt_to_tile(gt)->mem.ggtt));
 	config->ggtt_region = NULL;
 }
 
@@ -514,6 +520,10 @@ static int pf_provision_vf_ggtt(struct xe_gt *gt, unsigned int vfid, u64 size)
 
 	size = round_up(size, alignment);
 
+	/* Wa_14028597154: the VF keeps its top 4MB free, so give it at least 8MB */
+	if (size && xe_ggtt_has_low_4m_wa(ggtt))
+		size = max_t(u64, size, SZ_8M);
+
 	if (config->ggtt_region) {
 		err = pf_distribute_config_ggtt(tile, vfid, 0, 0);
 		if (unlikely(err))
@@ -545,7 +555,7 @@ static int pf_provision_vf_ggtt(struct xe_gt *gt, unsigned int vfid, u64 size)
 	config->ggtt_region = node;
 	return 0;
 err:
-	xe_ggtt_node_remove(node, false);
+	xe_ggtt_node_remove(node, xe_ggtt_has_low_4m_wa(ggtt));
 	return err;
 }
 
@@ -751,6 +761,11 @@ static u64 pf_estimate_fair_ggtt(struct xe_gt *gt, unsigned int num_vfs)
 
 	fair = div_u64(available, num_vfs);
 	fair = ALIGN_DOWN(fair, alignment);
+
+	/* Wa_14028597154: each VF needs at least 8MB, see pf_provision_vf_ggtt() */
+	if (fair < SZ_8M && xe_ggtt_has_low_4m_wa(gt_to_tile(gt)->mem.ggtt))
+		fair = 0;
+
 	xe_gt_sriov_dbg_verbose(gt, "GGTT available(%lluK) fair(%u x %lluK)\n",
 				available / SZ_1K, num_vfs, fair / SZ_1K);
 	return fair;
-- 
2.34.1

