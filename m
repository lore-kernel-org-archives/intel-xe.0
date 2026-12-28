Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3D8606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 13:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f52UVS6a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2510110EE93;
	Mon, 28 Dec 2026 13:14:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EB0B10EEB2
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 13:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798463684; x=1829999684;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=yYxgXEc2nsmFqYe93o8k5hvVXcM+0Z/cUEIB/3jtfZs=;
 b=f52UVS6aQVAvjZLj9bUHAVPbvrSANsp/EtrJpsJy3b0wyoM1NMq3+tMG
 kmmYyTlsjzCwYsauPZy4GDyQcchyN5GJKO4iRdSPrLZjvaplyYObcc0Ww
 Y6+8YruSxmyLju9sm+uPR6t7fVars0b5XqJWIzZx9SfazKcK+f0cB9ab6
 l20XuLjUvm/kQKRc8rYDY7nCV1yZvpRpJt2wTkULb7tXQxeKLRspWQf/T
 NW1Aq8sT9nlSdvKchgkgLtpQ4sfUoYBhYkVNTD4TBwE698PlCPxRi13B6
 7ByHV+0JUcAH0yDBZ745B/oJvppnrdq+v2/BeCJfZynWMGE2h2hdfc96i g==;
X-CSE-ConnectionGUID: GMvsjFA3TK6nL2TKcKSQUw==
X-CSE-MsgGUID: 3TjCgL0xS8+ERhWvPtE1JA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7319810"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7319810"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:44 -0800
X-CSE-ConnectionGUID: yKG2htIFTzOob2DJWiBEUQ==
X-CSE-MsgGUID: slJxp99/QmyHKmoNp86/yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="18043118"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:44 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:43 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 05:14:43 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.39) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wS70ZVje0l1fVLsPPLJWYbHxwa6fJcug9GDyIE988Ajw+c3yW83TIBjjZPSCmDSB34SPF/4HtjeqXSEgaB0psyu3ZOkZytEC7/r25G9amCT+zrvFVG4tPbZTq9naYJGlyAf3xbSfv0why5QgMWmPioBXqkuVisV2ty5PrZGrV3Zfb9Yv4odDetHAZT6mmd23yDYMNpUvnuOJmcttqIQWq3d6YIDbd98Q4uDCt/9e2QIQefa6uqSjGaydNc6O9cVLwASCvRMP7kKtIQwuHLg/BsDcoL7QLr7ESTp2gtdujou5sFwEcQf3Ccxp5MlIWG7VbCRnb8ReuDsPA98e0kImVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yYxgXEc2nsmFqYe93o8k5hvVXcM+0Z/cUEIB/3jtfZs=;
 b=NIhpXhCT39ualHsBQKZYwBCzgHnJ59/yGbbQ/k5PWLakqgSmSnms09IvPgCCnGoDCRXC4H0u2TMnGQlOUGVloX2JpqdWCmhTGkDoCAToW0YxckTDlcG5kF+Isc/WjPTR8/NmlDPVIloRcz2Wmk0l5fRQLEfpavCm9fLMdIpop1lCY+Zi/XoO7RH8AI7x2lUtPNIj4l6eUux3u2WTMw67lfZwKiYRBmMC9q1gL/nFiBVosQgCt5S5miss2DgFw7pTvt0UkFzGQUfLfEJnIZFKxRfap7+wFjqc7jWJ01rK1MxgHzBPL0mdC/ZTtgVZo4xCNmiXIyoE83XmNpPEQuKY7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 13:14:41 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 13:14:41 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v7 4/8] drm/xe/vram: Make VRAM pools the allocation handle
Date: Mon, 28 Dec 2026 14:14:14 +0100
Message-Id: <20261228131418.1910719-5-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
References: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0095.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:191::10) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: 416c53ec-b646-423b-e443-08df64e48810
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|5023799004|11063799006|56012099006|261009220027099003|261009221227099003|261009221727099003|261009223327099003|261009223027099003|6133799003|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|261102130727099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: vkRbNkuFrBUlbml/kjof2+R+8DDyqlFLBSPS3yH3axukv7kizmAgNWtYgIWMtfWBo6op5PKMsDO5SaLjlQlbINTI4PX8SkqdmkTLcaYKmnx7DdCrO78kfFMVg4+bJ7gTblnIgJ8NLRpvvu01nFVRSxd2yl9bzc51BhrDdlC4TcqMfeA4GCcuLeAGh7rpQAZiduPGPZ5zjeQt73adcDfmFLgmtm0xAXp6AvLZsd/xy1xgvmsOB4pFVDiiDVd4kE0DObFC9cnxTGjOJ/IHTY2BTzcpctBrUTJdT1bpmWI78a4kQ9oBe3sZTbDrEEe1RthCUI9LdDogfZFWrdxG9mqHxj/jjI/Gt2tTBbL3mHvc92Ih9Fn/6VkjMP5RjNeHe80FvQaokgUWaB/2PPVGZnTfwB3MddLWisMNAihQptZezqlzYDQtf/yy60cEbC7ITEbM1LFyOZY9XjwpNfEPzhwg8pu4YNMyVBHpIM13opgHta2ZvzoOmvo2ni7vJ4hciCGHoBQh5EVJM4kCupmjpUNuIYIA3rySwgnYWu6hAmuOJMuUsj54zxYZbCVXk/eOw1uski6B3nsJifjVD9vpOOEZ0FmfZHP+VIXSkCpH2tBoyB+pJeIqBnBFEu/ISjQ4McN7E2RQaqEwayuvydPYyAFJpSbMUDkWebFNEofm0/yHf70=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(5023799004)(11063799006)(56012099006)(261009220027099003)(261009221227099003)(261009221727099003)(261009223327099003)(261009223027099003)(6133799003)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RytRay9WVWpSdnFGL04wYW1tNElEZkRSU2ViMks5QnRBL3hvc2ZsSlBPdHha?=
 =?utf-8?B?dHMzdzZIRjVrcEZ4WW01MWg0MXJac1BRWXZjK3dISWtrcmUzOGpLNHdDcks2?=
 =?utf-8?B?emlDZm1oa2F4N1hYenk0b1RWM1NtcW5ZNkp4WjlRSWdQN3RHaTgxN3ZIUkhj?=
 =?utf-8?B?WDIrOHdwN2ltNDRWVy9sS2hUTTNXTEhPVDY1dXZObGVDd3BPRy91YkR1UjZo?=
 =?utf-8?B?eXdyeUdaNEp1RTdSejJLbUd6OTNOOU85T0pQcjVvU3dMd09ma00rV0JnTldr?=
 =?utf-8?B?SklYZG9QTE9McVA1VFZCZ1ZoT2xJbTV6YTRMSHMwMjlUeWhvTFlnYzFxSkNW?=
 =?utf-8?B?SDdLN0l4YStxOGppWUxGbUhtNzc1SjZXUGtIb2pndi95ZmhLb0VNc1JpQ2Zr?=
 =?utf-8?B?enJJMy8wckVyUEJ4d3ZhU2pnUWpaVk5nVEY0UzlvTm5lUkJoQjcvcW5NWUVD?=
 =?utf-8?B?clpaZDBsUnI1RzhjazhpM0Q5U3JZbkM5QWtiQXRlWThBRi8yOGUxaS8vZnBa?=
 =?utf-8?B?ODRHdXVUNlJ1ODFkTnMyTlpBTnUvRSt6MUltT1NBYzdmRkdsZlYrVG1qVHUv?=
 =?utf-8?B?elZtOUl6THptZGNCS0N1YVMrQ01OU2IwK3hDK3VibDVyNXBNTmNOWEUrN2NB?=
 =?utf-8?B?dHA1Qm44OW4yenh1WUloSnl1Wit6dkhwaXJzTXlKUGRhaTcweHdTRFR0Nlp0?=
 =?utf-8?B?MStJZWJ5L1hCUUdMUDhKMXVuUk1JSUlYaGxaWW1XQXlBSlV1T2I2SWpsZTlD?=
 =?utf-8?B?RmpxZ1pFL1ZpUGxsR09KZDEzUXYzTTZpSERONzNHODN4SDZnOHdRaHlRcm1n?=
 =?utf-8?B?YjlVSDJmSm50bnIxRGE3VjUzVXdpMnlkL2hhbGtLTmhicUpwc3EzNG5iYW44?=
 =?utf-8?B?K2VUaVBraTF5NVZ0QTRtRjhLVDlabU5KRm0rb3h1SzdrNndGM2tYU3NrdEl3?=
 =?utf-8?B?VWlUOWZwckhZdXJUWkNTeE4rQWtSaEVoL3g2Y1NZaW1ubFZ3RWRtZkl5TVRx?=
 =?utf-8?B?SHBrMFpQdWNEK3dFd3dsMW8zZjdDSzVrbEUyUWtrNGM5dGFteTRYb3ZTN2FT?=
 =?utf-8?B?cTNuS0pvS1FXemZldjIrZkNlUWd0WHZxMjgvY2dxTEFzVTZCOHVoaDFIb25S?=
 =?utf-8?B?ZG1qcXZ2dFZvN1BpbVhCRGp6bGlsUDE2dmR6clY5SWtpcGtWOGEwV0ZCUU9Q?=
 =?utf-8?B?S2Y2eTlMVlZLamlWVlc3Si9Ya1RBM201SXNPaVNFYjVRS0Q0UEplaE5UVDhG?=
 =?utf-8?B?RjA1aUhIVE56RE1pR1hpbEZYeTZOajJRcjMyTUEwNEEvYkU5VzRvYnpGRklN?=
 =?utf-8?B?UkhzNk1rVWhFdGRkbHc1MU9rNWZuOUk2dzlhSnhWUlZPc1ZyNVF1cVhraVRD?=
 =?utf-8?B?Z0l1b3dXdGhZK0hwVWVOdk1RV3F0TDNMS3J1RnZaWHVLemFhTHZaK2Y3eUIv?=
 =?utf-8?B?NWhmNEFpQSttem5aNXlaYWM3UHZET1RQU0VPekJQS3hiSm0rYVRSY1ZpOGtS?=
 =?utf-8?B?UmsvWG9JOVpBdzJ3REt2Wk54WVVVNkgxMjhHaVFQRGdrYkQ4cHRaNTBKKzFF?=
 =?utf-8?B?d1kvQ0g5cEhUQTJxYS8yNFRMMXo1VnRhWG1aeGx1a2U4WDhNV1hWYTM2bWw1?=
 =?utf-8?B?MjhWa3hzcWE0N2FIRTRBY21Pd0huMG1kOHVYV0I3cnJFdVdkOEFFdFNHNzd2?=
 =?utf-8?B?WU9tcmgvZHppS1kvbVFUMFM2VzA3bm03NFloR1lEOTNMVTkwL0xZcDZwZWtP?=
 =?utf-8?B?YVZCV1BQYzhUWngxd1FZV3N3djdSaFQ2cWpTUTB5UEd5NElaaEQyZW9ZMkdI?=
 =?utf-8?B?YklZODRmWTYyazlxQWkxUTRvdjErKzk3YU1uU1hDL3UrUG5ZbGxHVmpsYmF5?=
 =?utf-8?B?cC9PRHByTlpRWTdUd2pWUHVkNy9RRGtleDJTNUdHYTc3VFBJS3ZLbzM0YzJ2?=
 =?utf-8?B?NWRubGR6MzdzeDJXSldVS1E2QnRDTnBqQk9qTVFvcUk2eVRBS1FPcHRsYTJn?=
 =?utf-8?B?QmNhVm5MUHYrd01EWWdaRS85UmpJdXFGSmtmV21nUXFNTFl5c1FZaUV2bjFL?=
 =?utf-8?B?VXVGL29tWVVjSmVYWDkxSytXdEhOWDhtRnZ4Vmw0VUxPM20xcW1qc3p4a2Vh?=
 =?utf-8?B?Sm53SnkzN3dxWUQvM2crSkk4VTlIVGNZUXlmUURIa3dpdldQTUZCQXk5eTla?=
 =?utf-8?B?M2FWK3IzZjZLUHE3YkRTdWU4cm1DdE9UN3RnYzhLVEs0Sll1VXpjT0t6RVVh?=
 =?utf-8?B?QWM2RlBqcld5ZThOZFpJeEozTm54b2pZb0IzNFA4YjJLcnRhcWpjSnEwUkJD?=
 =?utf-8?B?cGQ4RFZsdEtTWm9nakx0bHd6dGJhbEt5YW1YQ3d1cXoyaDRWdUZ6YXBSYURL?=
 =?utf-8?Q?72aqnwbKq9dpXuJ8=3D?=
X-Exchange-RoutingPolicyChecked: Xed5/jx5GxCkZm/mzEnFom+qGbSEHzvw6yYP7+PKLSilmWKKUxfxzVD61OYSoCbBF3S3SysZYwPLVwCOMKFxXF1VdraJT8U6yDLaO8GKIJkZUQl3M78dVE5BxSU2Q/5utxTU7yORGIy3/tVasQTm+lz826IBp1abeZuX0RkFiKYjV56LEWwKkDDPzdFHUMn9rxyQ0zkd/VOC6lAJ0P+12jaRqvgBA7FNBzQT2AISTPBeTa20d7Q6bpc1L3u2tI4IQ4h+EaT77XayrkWq40SyGSeTpGQJICN8rWVZT3VzAKyqpomfK5B9SS9weF/hpGr63IeLf/tb7d25Sf26IU2IOg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 416c53ec-b646-423b-e443-08df64e48810
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 13:14:41.0954 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V3eoDkWzT0P10rFx+DUkYkb2lYGEn0Qtr7OWrAzPOgQ6/ghry59AMtD7YaqAWHCKPe7uvBoKKhpsGBjC8MlcBhYNDsaMPtN115Bjf9elplM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB9895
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Convert tile->mem.vram, tile->mem.kernel_vram and the BO placement paths
from struct xe_vram_region to struct xe_vram_pool, so that a region can
later be split without touching every user again. Callers that need the
physical properties of the region (BAR mapping, DPA base, stolen and CCS
layout, debugfs) now go through pool->region explicitly.

For now each tile region has a single zones[0] spanning its whole usable
range, and kernel_vram aliases the general pool. xe_vram_pool_place()
sets the memory type and clamps fpfn/lpfn to the pool's zone without
widening a range already set by the caller, such as the CPU visible
range on small BAR.

BO creation and BO migration resolve the pool through the same helper,
so they always agree on the target zone. The PF reports the free VRAM of
the pool backing VF LMEM.

An exact address of a fixed placement (e.g. the BIOS initial plane or
the memtest BO) is dictated externally, not by the BO type, so
__xe_bo_fixed_placement() places it in the zone containing that address
and rejects it if it crosses the zone end. A fixed range is narrowed to
the zone of the pool, like any other placement.

No functional change intended.

v2:
 - Handle tiles without a VRAM pool on integrated GPUs (Sashiko).
v3:
 - Place fixed placements in the pool covering their address, not in the
   pool serving their purpose (Sashiko).
v5:
 - Take the range of a pool from its zone instead of keeping a copy in
   the pool, and look up the zone by address for fixed placements
   (Matthew Auld).
 - Reword commit message (Matthew Auld).
 - Look up the zone by address only for an exact fixed placement, and
   narrow a fixed range to the zone of the pool. Reject a range that
   does not fit in that zone with -EINVAL, whether the region is split or
   not, and a range that ends before it starts.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/display/xe_fb_pin.c        |   2 +-
 drivers/gpu/drm/xe/display/xe_initial_plane.c |   2 +-
 drivers/gpu/drm/xe/display/xe_panic.c         |   4 +-
 .../xe/tests/xe_gt_sriov_pf_config_kunit.c    |  13 +-
 drivers/gpu/drm/xe/xe_assert.h                |   3 +-
 drivers/gpu/drm/xe/xe_bo.c                    | 113 ++++++++---
 drivers/gpu/drm/xe/xe_bo.h                    |   2 +-
 drivers/gpu/drm/xe/xe_debugfs.c               |   3 +-
 drivers/gpu/drm/xe/xe_device.c                |   2 +-
 drivers/gpu/drm/xe/xe_device_types.h          |   2 +-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    |   7 +-
 drivers/gpu/drm/xe/xe_migrate.c               |   2 +-
 drivers/gpu/drm/xe/xe_pagefault.c             |   3 +-
 drivers/gpu/drm/xe/xe_query.c                 |   6 +-
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    |   2 +-
 drivers/gpu/drm/xe/xe_svm.c                   |   2 +-
 drivers/gpu/drm/xe/xe_tile.c                  |  24 +--
 drivers/gpu/drm/xe/xe_tile.h                  |   6 +-
 drivers/gpu/drm/xe/xe_tile_debugfs.c          |   4 +-
 drivers/gpu/drm/xe/xe_tile_types.h            |   8 +-
 drivers/gpu/drm/xe/xe_ttm_stolen_mgr.c        |   2 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |  76 +++++--
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h          |   6 +-
 drivers/gpu/drm/xe/xe_vram.c                  | 186 ++++++++++++++++--
 drivers/gpu/drm/xe/xe_vram.h                  |  13 +-
 25 files changed, 390 insertions(+), 103 deletions(-)

diff --git a/drivers/gpu/drm/xe/display/xe_fb_pin.c b/drivers/gpu/drm/xe/display/xe_fb_pin.c
index 5cf02eb5b3801..79dc30a6f9495 100644
--- a/drivers/gpu/drm/xe/display/xe_fb_pin.c
+++ b/drivers/gpu/drm/xe/display/xe_fb_pin.c
@@ -319,7 +319,7 @@ static struct i915_vma *__xe_pin_fb_vma(struct drm_gem_object *obj, bool is_dpt,
 	if (IS_DGFX(to_xe_device(bo->ttm.base.dev)) &&
 	    pin_params->needs_cpu_lmem_access &&
 	    !(bo->flags & XE_BO_FLAG_NEEDS_CPU_ACCESS)) {
-		struct xe_vram_region *vram = xe_device_get_root_tile(xe)->mem.vram;
+		struct xe_vram_region *vram = xe_device_get_root_tile(xe)->mem.vram->region;
 
 		/*
 		 * If we need to able to access the clear-color value stored in
diff --git a/drivers/gpu/drm/xe/display/xe_initial_plane.c b/drivers/gpu/drm/xe/display/xe_initial_plane.c
index d44272502deef..1a5cd5d16cf83 100644
--- a/drivers/gpu/drm/xe/display/xe_initial_plane.c
+++ b/drivers/gpu/drm/xe/display/xe_initial_plane.c
@@ -73,7 +73,7 @@ initial_plane_bo(struct xe_device *xe,
 		 * We don't currently expect this to ever be placed in the
 		 * stolen portion.
 		 */
-		if (phys_base >= xe_vram_region_usable_size(tile0->mem.vram)) {
+		if (phys_base >= xe_vram_region_usable_size(tile0->mem.vram->region)) {
 			drm_err(&xe->drm,
 				"Initial plane programming using invalid range, phys_base=%pa\n",
 				&phys_base);
diff --git a/drivers/gpu/drm/xe/display/xe_panic.c b/drivers/gpu/drm/xe/display/xe_panic.c
index 1a6cee25e9d76..b223ae8fc0209 100644
--- a/drivers/gpu/drm/xe/display/xe_panic.c
+++ b/drivers/gpu/drm/xe/display/xe_panic.c
@@ -52,7 +52,7 @@ static void xe_panic_page_set_pixel(struct drm_scanout_buffer *sb, unsigned int
 	if (new_page != panic->page) {
 		if (xe_bo_is_vram(bo)) {
 			/* Display is always mapped on root tile */
-			struct xe_vram_region *vram =
+			struct xe_vram_pool *vram =
 				xe_device_get_root_tile(xe_bo_device(bo))->mem.vram;
 
 			if (panic->page < 0 || new_page < panic->page) {
@@ -62,7 +62,7 @@ static void xe_panic_page_set_pixel(struct drm_scanout_buffer *sb, unsigned int
 				xe_res_next(&panic->res, PAGE_SIZE * (new_page - panic->page));
 			}
 			iosys_map_set_vaddr_iomem(&panic->vmap,
-						  vram->mapping + panic->res.start);
+						  vram->region->mapping + panic->res.start);
 		} else {
 			xe_panic_kunmap(panic);
 			iosys_map_set_vaddr(&panic->vmap,
diff --git a/drivers/gpu/drm/xe/tests/xe_gt_sriov_pf_config_kunit.c b/drivers/gpu/drm/xe/tests/xe_gt_sriov_pf_config_kunit.c
index 77e587f5b4af6..38ae37b4e4bbc 100644
--- a/drivers/gpu/drm/xe/tests/xe_gt_sriov_pf_config_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_gt_sriov_pf_config_kunit.c
@@ -44,8 +44,8 @@ static void pf_set_usable_vram(struct xe_device *xe, u64 usable)
 
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, tile);
 	xe->mem.vram->usable_size = usable;
-	tile->mem.vram->usable_size = usable;
-	KUNIT_ASSERT_EQ(test, usable, xe_vram_region_usable_size(tile->mem.vram));
+	tile->mem.vram->zone->size = usable;
+	KUNIT_ASSERT_EQ(test, usable, xe_vram_pool_usable_size(tile->mem.vram));
 }
 
 static const void *num_vfs_gen_param(struct kunit *test, const void *prev, char *desc)
@@ -70,6 +70,7 @@ static int pf_gt_config_test_init(struct kunit *test)
 	struct xe_vram_region *vram;
 	struct xe_guc_db_mgr *dbm;
 	struct xe_guc_id_mgr *idm;
+	struct xe_vram_pool *pool;
 	struct xe_device *xe;
 	struct xe_gt *gt;
 
@@ -88,8 +89,14 @@ static int pf_gt_config_test_init(struct kunit *test)
 	vram = kunit_kzalloc(test, sizeof(*vram), GFP_KERNEL);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, vram);
 	vram->usable_size = TEST_VRAM;
+	xe_ttm_vram_mgr_setup_zones(&vram->ttm, TEST_VRAM);
+	pool = kunit_kzalloc(test, sizeof(*pool), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pool);
+	pool->region = vram;
+	pool->zone = &vram->ttm.zones[0];
+	pool->type = XE_VRAM_POOL_GENERAL;
 	xe->mem.vram = vram;
-	xe->tiles[0].mem.vram = vram;
+	xe->tiles[0].mem.vram = pool;
 
 	/* pretend we have a valid LMTT */
 	KUNIT_ASSERT_TRUE(test, xe_device_has_lmtt(xe));
diff --git a/drivers/gpu/drm/xe/xe_assert.h b/drivers/gpu/drm/xe/xe_assert.h
index a818eaa05b7dc..1475200751a6b 100644
--- a/drivers/gpu/drm/xe/xe_assert.h
+++ b/drivers/gpu/drm/xe/xe_assert.h
@@ -147,7 +147,8 @@
 	char __buf[10] __maybe_unused;								\
 	xe_assert_msg(tile_to_xe(__tile), condition, "tile: %u VRAM %s\n" msg,			\
 		      __tile->id, ({ string_get_size(						\
-				     xe_vram_region_actual_physical_size(__tile->mem.vram), 1,	\
+				     xe_vram_region_actual_physical_size(__tile->mem.vram ?	\
+					__tile->mem.vram->region : NULL), 1,			\
 				     STRING_UNITS_2, __buf, sizeof(__buf)); __buf; }), ## arg);	\
 })
 
diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 6bcae7a3f4001..34280393841f6 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -227,33 +227,53 @@ static u8 vram_bo_flag_to_tile_id(struct xe_device *xe, u32 vram_bo_flag)
 	return __ffs(vram_bo_flag >> (__ffs(XE_BO_FLAG_VRAM0) - 1)) - 1;
 }
 
-static u32 bo_vram_flags_to_vram_placement(struct xe_device *xe, u32 bo_flags, u32 vram_flag,
-					   enum ttm_bo_type type)
+static enum xe_vram_pool_type bo_vram_pool_type(u32 bo_flags, enum ttm_bo_type type)
 {
-	u8 tile_id = vram_bo_flag_to_tile_id(xe, vram_flag);
+	return type == ttm_bo_type_kernel && !(bo_flags & XE_BO_FLAG_FORCE_USER_VRAM) ?
+		XE_VRAM_POOL_KERNEL : XE_VRAM_POOL_GENERAL;
+}
 
-	xe_assert(xe, tile_id < xe->info.tile_count);
+/* BO creation and BO migration both look up the pool by type here */
+static struct xe_vram_pool *tile_vram_pool(struct xe_tile *tile,
+					   enum xe_vram_pool_type pool_type)
+{
+	return pool_type == XE_VRAM_POOL_KERNEL ? tile->mem.kernel_vram : tile->mem.vram;
+}
 
-	if (type == ttm_bo_type_kernel && !(bo_flags & XE_BO_FLAG_FORCE_USER_VRAM))
-		return xe->tiles[tile_id].mem.kernel_vram->placement;
-	else
-		return xe->tiles[tile_id].mem.vram->placement;
+static struct xe_vram_pool *bo_vram_pool(struct xe_device *xe, u32 bo_flags,
+					 u32 vram_flag, enum ttm_bo_type type)
+{
+	struct xe_tile *tile = &xe->tiles[vram_bo_flag_to_tile_id(xe, vram_flag)];
+
+	return tile_vram_pool(tile, bo_vram_pool_type(bo_flags, type));
 }
 
-static void add_vram(struct xe_device *xe, struct xe_bo *bo,
-		     struct ttm_place *places, u32 bo_flags, u32 mem_type, u32 *c)
+static struct xe_vram_region *ttm_manager_to_vram_region(struct ttm_resource_manager *man)
 {
-	struct ttm_place place = { .mem_type = mem_type };
-	struct ttm_resource_manager *mgr = ttm_manager_type(&xe->ttm, mem_type);
-	struct xe_ttm_vram_mgr *vram_mgr = to_xe_ttm_vram_mgr(mgr);
+	return container_of(to_xe_ttm_vram_mgr(man), struct xe_vram_region, ttm);
+}
 
-	struct xe_vram_region *vram;
+static struct xe_vram_pool *region_vram_pool(struct xe_vram_region *vram,
+					     enum xe_vram_pool_type pool_type)
+{
+	struct xe_vram_pool *pool = tile_vram_pool(&vram->xe->tiles[vram->id], pool_type);
+
+	xe_assert(vram->xe, pool->region == vram);
+
+	return pool;
+}
+
+static void add_vram(struct xe_device *xe, struct xe_bo *bo,
+		     struct ttm_place *places, u32 bo_flags,
+		     struct xe_vram_pool *pool, u32 *c)
+{
+	struct xe_vram_region *vram = pool->region;
+	struct ttm_place place = {};
 	u64 io_size;
 
 	xe_assert(xe, *c < ARRAY_SIZE(bo->placements));
 
-	vram = container_of(vram_mgr, struct xe_vram_region, ttm);
-	xe_assert(xe, vram && vram->usable_size);
+	xe_assert(xe, vram->usable_size);
 	io_size = vram->io_size;
 
 	if (force_contiguous(bo_flags))
@@ -267,20 +287,31 @@ static void add_vram(struct xe_device *xe, struct xe_bo *bo,
 			place.flags |= TTM_PL_FLAG_TOPDOWN;
 		}
 	}
+
+	xe_vram_pool_place(pool, &place);
 	places[*c] = place;
 	*c += 1;
 }
 
+static void xe_bo_set_vram_place(struct xe_device *xe, struct xe_bo *bo,
+				 struct ttm_place *place, u32 mem_type)
+{
+	struct ttm_resource_manager *man = ttm_manager_type(&xe->ttm, mem_type);
+	struct xe_vram_region *vram = ttm_manager_to_vram_region(man);
+	enum xe_vram_pool_type pool_type = bo_vram_pool_type(bo->flags, bo->ttm.type);
+	u32 c = 0;
+
+	add_vram(xe, bo, place, bo->flags, region_vram_pool(vram, pool_type), &c);
+}
+
 static void try_add_vram(struct xe_device *xe, struct xe_bo *bo,
 			 u32 bo_flags, enum ttm_bo_type type, u32 *c)
 {
 	u32 vram_flag;
 
-	for_each_set_bo_vram_flag(vram_flag, bo_flags) {
-		u32 pl = bo_vram_flags_to_vram_placement(xe, bo_flags, vram_flag, type);
-
-		add_vram(xe, bo, bo->placements, bo_flags, pl, c);
-	}
+	for_each_set_bo_vram_flag(vram_flag, bo_flags)
+		add_vram(xe, bo, bo->placements, bo_flags,
+			 bo_vram_pool(xe, bo_flags, vram_flag, type), c);
 }
 
 static void try_add_stolen(struct xe_device *xe, struct xe_bo *bo,
@@ -2764,10 +2795,40 @@ static int __xe_bo_fixed_placement(struct xe_device *xe,
 	place->fpfn = start >> PAGE_SHIFT;
 	place->lpfn = end >> PAGE_SHIFT;
 
-	if (flags & XE_BO_FLAG_STOLEN)
+	if (flags & XE_BO_FLAG_STOLEN) {
 		place->mem_type = XE_PL_STOLEN;
-	else
-		place->mem_type = bo_vram_flags_to_vram_placement(xe, flags, vram_flag, type);
+	} else {
+		struct xe_vram_pool *pool = bo_vram_pool(xe, flags, vram_flag, type);
+		struct xe_vram_region *vram = pool->region;
+		struct xe_ttm_vram_mgr_zone *zone;
+		u64 zone_end;
+
+		if (end <= start)
+			return -EINVAL;
+
+		if (end != ~0ULL && end - start == size) {
+			/*
+			 * An exact address is dictated by the owner of that
+			 * memory (e.g. the BIOS initial plane), not by the
+			 * purpose of the BO, so use the zone containing it.
+			 */
+			zone = xe_ttm_vram_mgr_addr_to_zone(&vram->ttm, start);
+			if (!zone || end > zone->offset + zone->size)
+				return -EINVAL;
+		} else {
+			/* A range is only narrowed to the zone of the pool */
+			zone = pool->zone;
+			zone_end = zone->offset + zone->size;
+			place->fpfn = max(start, zone->offset) >> PAGE_SHIFT;
+			place->lpfn = min(end, zone_end) >> PAGE_SHIFT;
+
+			if (place->lpfn <= place->fpfn ||
+			    place->lpfn - place->fpfn < size >> PAGE_SHIFT)
+				return -EINVAL;
+		}
+
+		place->mem_type = vram->placement;
+	}
 
 	bo->placement = (struct ttm_placement) {
 		.num_placement = 1,
@@ -4203,9 +4264,7 @@ int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *tctx
 	drm_WARN_ON(&xe->drm, mem_type == XE_PL_STOLEN);
 
 	if (mem_type_is_vram(mem_type)) {
-		u32 c = 0;
-
-		add_vram(xe, bo, &requested, bo->flags, mem_type, &c);
+		xe_bo_set_vram_place(xe, bo, &requested, mem_type);
 	}
 
 	if (!tctx->no_wait_gpu)
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 05144fa9d8b35..45eddbd77ff98 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -31,7 +31,7 @@
 #define XE_BO_FLAG_STOLEN		BIT(4)
 #define XE_BO_FLAG_VRAM(vram)		(XE_BO_FLAG_VRAM0 << ((vram)->id))
 #define XE_BO_FLAG_VRAM_IF_DGFX(tile)	(IS_DGFX(tile_to_xe(tile)) ? \
-					 XE_BO_FLAG_VRAM((tile)->mem.vram) : \
+					 XE_BO_FLAG_VRAM((tile)->mem.vram->region) : \
 					 XE_BO_FLAG_SYSTEM)
 #define XE_BO_FLAG_GGTT			BIT(5)
 #define XE_BO_FLAG_IGNORE_MIN_PAGE_SIZE BIT(6)
diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 036f7ad201833..ffd4a838d5949 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -32,6 +32,7 @@
 #include "xe_sriov_vf.h"
 #include "xe_step.h"
 #include "xe_sysctrl_debugfs.h"
+#include "xe_tile.h"
 #include "xe_tile_debugfs.h"
 #include "xe_ttm_vram_mgr.h"
 #include "xe_vsec.h"
@@ -101,7 +102,7 @@ static ssize_t inject_mempage_offline_trigger(struct file *f,
 {
 	struct xe_device *xe = file_inode(f)->i_private;
 	struct xe_tile *tile = xe_device_get_root_tile(xe);
-	struct xe_vram_region *vr = tile->mem.vram;
+	struct xe_vram_region *vr = xe_tile_to_vr(tile);
 	u64 pfn;
 	int ret;
 
diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 195c3fbdf990f..29552e7d83da5 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -703,7 +703,7 @@ static int xe_device_vram_alloc(struct xe_device *xe)
 	if (!IS_DGFX(xe))
 		return 0;
 
-	vram = drmm_kzalloc(&xe->drm, sizeof(*vram), GFP_KERNEL);
+	vram = xe_vram_region_alloc_device(xe);
 	if (!vram)
 		return -ENOMEM;
 
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 7b0e895df8099..678d9eca1a3ab 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -308,7 +308,7 @@ struct xe_device {
 
 	/** @mem: memory info for device */
 	struct {
-		/** @mem.vram: VRAM info for device */
+		/** @mem.vram: device level VRAM region aggregating all tiles */
 		struct xe_vram_region *vram;
 		/** @mem.sys_mgr: system TTM manager */
 		struct ttm_resource_manager sys_mgr;
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index 2841fb96ecfbe..af376f4fd5bd5 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -1747,7 +1747,7 @@ static int pf_provision_vf_lmem(struct xe_gt *gt, unsigned int vfid, u64 size)
 	bo = xe_bo_create_pin_range_novm(xe, tile,
 					 ALIGN(size, PAGE_SIZE), 0, ~0ull,
 					 ttm_bo_type_kernel,
-					 XE_BO_FLAG_VRAM(tile->mem.vram) |
+					 XE_BO_FLAG_VRAM(tile->mem.vram->region) |
 					 (alignment == SZ_2M ? XE_BO_FLAG_NEEDS_2M : 0) |
 					 XE_BO_FLAG_PINNED |
 					 XE_BO_FLAG_PINNED_LATE_RESTORE |
@@ -1958,7 +1958,8 @@ static u64 pf_query_free_lmem(struct xe_gt *gt)
 {
 	struct xe_tile *tile = gt->tile;
 
-	return xe_ttm_vram_get_avail(&tile->mem.vram->ttm.manager);
+	/* Only the general-purpose pool can back VF LMEM, see pf_provision_vf_lmem() */
+	return xe_ttm_vram_get_pool_avail(tile->mem.vram);
 }
 
 static u64 pf_query_max_lmem(struct xe_gt *gt)
@@ -1999,7 +2000,7 @@ static u64 pf_profile_fair_lmem(struct xe_gt *gt, unsigned int num_vfs)
 {
 	struct xe_tile *tile = gt_to_tile(gt);
 	bool admin_only_pf = xe_sriov_pf_admin_only(tile->xe);
-	u64 usable = xe_vram_region_usable_size(tile->mem.vram);
+	u64 usable = xe_vram_pool_usable_size(tile->mem.vram);
 	u64 spare = pf_get_min_spare_lmem(gt);
 	u64 available = usable > spare ? usable - spare : 0;
 	u64 shareable = ALIGN_DOWN(available, SZ_1G);
diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
index 45096d3db817c..76a75c4450824 100644
--- a/drivers/gpu/drm/xe/xe_migrate.c
+++ b/drivers/gpu/drm/xe/xe_migrate.c
@@ -2881,7 +2881,7 @@ int xe_migrate_debug_ccs_overlap(struct xe_migrate *m,
 	if (!xe_device_has_flat_ccs(xe))
 		return -EINVAL;
 
-	first_page_dpa = xe_vram_region_dpa_base(m->tile->mem.vram);
+	first_page_dpa = xe_vram_region_dpa_base(m->tile->mem.vram->region);
 	clear_L0_ofs = xe_migrate_vram_ofs(xe, first_page_dpa, true);
 
 	scratch_dpa = xe_bo_addr(scratch_bo, 0, XE_PAGE_SIZE);
diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index 162903db99cd9..77436d7faaa74 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -19,6 +19,7 @@
 #include "xe_pagefault_types.h"
 #include "xe_pm.h"
 #include "xe_svm.h"
+#include "xe_tile.h"
 #include "xe_trace_bo.h"
 #include "xe_vm.h"
 
@@ -207,7 +208,7 @@ static int xe_pagefault_handle_vma(struct xe_gt *gt, struct xe_vma *vma,
 		drm_exec_until_all_locked(&exec) {
 			struct xe_bo *bo = xe_vma_bo(vma);
 
-			err = xe_pagefault_begin(&exec, vma, tile->mem.vram,
+			err = xe_pagefault_begin(&exec, vma, xe_tile_to_vr(tile),
 						 needs_vram == 1);
 			drm_exec_retry_on_contention(&exec);
 			xe_validation_retry_on_oom(&ctx, &err);
diff --git a/drivers/gpu/drm/xe/xe_query.c b/drivers/gpu/drm/xe/xe_query.c
index 727ccf2b4d22c..231a4bfe6eece 100644
--- a/drivers/gpu/drm/xe/xe_query.c
+++ b/drivers/gpu/drm/xe/xe_query.c
@@ -414,12 +414,16 @@ static int query_gt_list(struct xe_device *xe, struct drm_xe_device_query *query
 		 * However the uAPI is generic and it's userspace's
 		 * responsibility to check the mem_class, without any
 		 * assumption.
+		 *
+		 * Only the general-purpose VRAM region of a tile is ever
+		 * exposed, and there is exactly one of them per tile, so its
+		 * region id doubles as the tile index here.
 		 */
 		if (!IS_DGFX(xe))
 			gt_list->gt_list[iter].near_mem_regions = 0x1;
 		else
 			gt_list->gt_list[iter].near_mem_regions =
-				BIT(gt_to_tile(gt)->mem.vram->id) << 1;
+				BIT(gt_to_tile(gt)->mem.vram->region->id) << 1;
 		gt_list->gt_list[iter].far_mem_regions = xe->info.mem_region_mask ^
 			gt_list->gt_list[iter].near_mem_regions;
 
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index f83a428d0480f..581062a3702f2 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -661,7 +661,7 @@ static int pf_check_profile_sizes(struct xe_device *xe, const struct xe_vgpu_pro
 		return 0;
 
 	for_each_tile(tile, xe, id)
-		vram += xe_vram_region_usable_size(tile->mem.vram);
+		vram += xe_vram_pool_usable_size(tile->mem.vram);
 	if (profile->vf.vram_size > div_u64(vram, profile->num_vfs))
 		return -E2BIG;
 
diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index e4c94a9f8e78f..9d0330ea75853 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -2120,7 +2120,7 @@ int xe_pagemap_cache_create(struct xe_tile *tile)
 		if (IS_ERR(cache))
 			return PTR_ERR(cache);
 
-		tile->mem.vram->dpagemap_cache = cache;
+		tile->mem.vram->region->dpagemap_cache = cache;
 	}
 
 	return 0;
diff --git a/drivers/gpu/drm/xe/xe_tile.c b/drivers/gpu/drm/xe/xe_tile.c
index 014b5efdb152e..578243e1fd2a3 100644
--- a/drivers/gpu/drm/xe/xe_tile.c
+++ b/drivers/gpu/drm/xe/xe_tile.c
@@ -122,20 +122,14 @@ int xe_tile_alloc_vram(struct xe_tile *tile)
 	if (!IS_DGFX(xe))
 		return 0;
 
-	vram = xe_vram_region_alloc(xe, tile->id, XE_PL_VRAM0 + tile->id);
+	vram = xe_vram_region_alloc_tile(xe, tile->id);
 	if (!vram)
 		return -ENOMEM;
-	tile->mem.vram = vram;
-
-	/*
-	 * If the kernel_vram is not already allocated,
-	 * it means that tile has common VRAM region for
-	 * kernel and user space.
-	 */
-	if (!tile->mem.kernel_vram)
-		tile->mem.kernel_vram = tile->mem.vram;
+	tile->mem.vram = xe_vram_region_alloc_general_pool(vram);
+	if (!tile->mem.vram)
+		return -ENOMEM;
 
-	return 0;
+	return xe_vram_tile_alloc_kernel(tile);
 }
 
 /**
@@ -193,12 +187,14 @@ int xe_tile_init_noalloc(struct xe_tile *tile)
 	if (err)
 		return err;
 
-	if (IS_DGFX(xe) && !ttm_resource_manager_used(&tile->mem.vram->ttm.manager)) {
-		err = xe_ttm_vram_mgr_init(xe, tile->mem.vram);
+	if (IS_DGFX(xe) && !ttm_resource_manager_used(&tile->mem.vram->region->ttm.manager)) {
+		err = xe_ttm_vram_mgr_init(xe, tile->mem.vram->region);
 		if (err)
 			return err;
 
-		xe->info.mem_region_mask |= BIT(tile->mem.vram->id) << 1;
+		/* The uAPI indexes the general-purpose region of a tile by tile id */
+		xe_assert(xe, tile->mem.vram->region->id == tile->id);
+		xe->info.mem_region_mask |= BIT(tile->mem.vram->region->id) << 1;
 	}
 
 	return xe_tile_sysfs_init(tile);
diff --git a/drivers/gpu/drm/xe/xe_tile.h b/drivers/gpu/drm/xe/xe_tile.h
index 5ae9f6753f96d..0da6c428a9ab7 100644
--- a/drivers/gpu/drm/xe/xe_tile.h
+++ b/drivers/gpu/drm/xe/xe_tile.h
@@ -7,6 +7,7 @@
 #define _XE_TILE_H_
 
 #include "xe_tile_types.h"
+#include "xe_vram_types.h"
 
 struct xe_device;
 struct xe_pagemap;
@@ -32,11 +33,12 @@ static inline bool xe_tile_is_root(struct xe_tile *tile)
  * struct xe_tile pointer
  * @tile: Pointer to the struct xe_tile.
  *
- * Return: Pointer to the struct xe_vram_region embedded in *@tile.
+ * Return: Pointer to the struct xe_vram_region backing *@tile's general
+ * purpose VRAM pool, or NULL if *@tile has no VRAM.
  */
 static inline struct xe_vram_region *xe_tile_to_vr(struct xe_tile *tile)
 {
-	return tile->mem.vram;
+	return tile->mem.vram ? tile->mem.vram->region : NULL;
 }
 
 #if IS_ENABLED(CONFIG_DRM_XE_PAGEMAP)
diff --git a/drivers/gpu/drm/xe/xe_tile_debugfs.c b/drivers/gpu/drm/xe/xe_tile_debugfs.c
index 5df2f461b7b7a..b69f4521eed35 100644
--- a/drivers/gpu/drm/xe/xe_tile_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_tile_debugfs.c
@@ -109,8 +109,8 @@ static const struct drm_info_list vf_safe_debugfs_list[] = {
 static void tile_debugfs_create_vram_mm(struct xe_tile *tile)
 {
 	if (tile->mem.vram)
-		ttm_resource_manager_create_debugfs(&tile->mem.vram->ttm.manager, tile->debugfs,
-						    "vram_mm");
+		ttm_resource_manager_create_debugfs(&tile->mem.vram->region->ttm.manager,
+						    tile->debugfs, "vram_mm");
 }
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_tile_types.h b/drivers/gpu/drm/xe/xe_tile_types.h
index dea17282501c6..65ca7aed16e22 100644
--- a/drivers/gpu/drm/xe/xe_tile_types.h
+++ b/drivers/gpu/drm/xe/xe_tile_types.h
@@ -66,20 +66,20 @@ struct xe_tile {
 	/** @mem: memory management info for tile */
 	struct {
 		/**
-		 * @mem.kernel_vram: kernel-dedicated VRAM info for tile.
+		 * @mem.kernel_vram: kernel-dedicated VRAM pool for tile.
 		 *
 		 * Although VRAM is associated with a specific tile, it can
 		 * still be accessed by all tiles' GTs.
 		 */
-		struct xe_vram_region *kernel_vram;
+		struct xe_vram_pool *kernel_vram;
 
 		/**
-		 * @mem.vram: general purpose VRAM info for tile.
+		 * @mem.vram: general purpose VRAM pool for tile.
 		 *
 		 * Although VRAM is associated with a specific tile, it can
 		 * still be accessed by all tiles' GTs.
 		 */
-		struct xe_vram_region *vram;
+		struct xe_vram_pool *vram;
 
 		/** @mem.ggtt: Global graphics translation table */
 		struct xe_ggtt *ggtt;
diff --git a/drivers/gpu/drm/xe/xe_ttm_stolen_mgr.c b/drivers/gpu/drm/xe/xe_ttm_stolen_mgr.c
index 5983b6c0ac3f3..2e4e2f96bd811 100644
--- a/drivers/gpu/drm/xe/xe_ttm_stolen_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_stolen_mgr.c
@@ -42,7 +42,7 @@ bool xe_ttm_stolen_cpu_access_needs_ggtt(struct xe_device *xe)
 static u64 detect_lmembar_dgfx(struct xe_device *xe, struct xe_ttm_stolen_mgr *mgr)
 {
 	struct xe_tile *root_tile = xe_device_get_root_tile(xe);
-	struct xe_vram_region *tile_vram = root_tile->mem.vram;
+	struct xe_vram_region *tile_vram = root_tile->mem.vram->region;
 	resource_size_t tile_io_start = xe_vram_region_io_start(tile_vram);
 	struct xe_mmio *mmio = &root_tile->mmio;
 	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 03ed4a86aa46b..3619e0094a4c2 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -29,6 +29,7 @@
 #include "xe_res_cursor.h"
 #include "xe_ttm_stolen_mgr.h"
 #include "xe_ttm_vram_mgr.h"
+#include "xe_vram.h"
 #include "xe_vram_types.h"
 
 static inline struct gpu_buddy_block *
@@ -503,6 +504,45 @@ static void xe_ttm_vram_mgr_fini(struct drm_device *dev, void *arg)
 	ttm_set_driver_manager(&xe->ttm, mgr->mem_type, NULL);
 }
 
+/**
+ * xe_ttm_vram_mgr_setup_zones - Set up the default zone layout of a manager
+ * @mgr: the VRAM manager, not initialized yet
+ * @size: usable size of the VRAM region
+ *
+ * Describe a single zone spanning the whole usable range of the region. The
+ * region can be split later, as long as the manager is not initialized.
+ */
+void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_mgr *mgr, u64 size)
+{
+	mgr->zones[0] = (struct xe_ttm_vram_mgr_zone) {
+		.offset = 0,
+		.size = size,
+	};
+	mgr->num_zones = 1;
+}
+
+/**
+ * xe_ttm_vram_mgr_addr_to_zone - Find the zone containing an address
+ * @mgr: the VRAM manager
+ * @addr: the offset from the start of the VRAM region
+ *
+ * Return: the zone containing @addr, or NULL if no zone contains it.
+ */
+struct xe_ttm_vram_mgr_zone *
+xe_ttm_vram_mgr_addr_to_zone(struct xe_ttm_vram_mgr *mgr, u64 addr)
+{
+	unsigned int i;
+
+	for (i = 0; i < mgr->num_zones; ++i) {
+		struct xe_ttm_vram_mgr_zone *zone = &mgr->zones[i];
+
+		if (addr >= zone->offset && addr < zone->offset + zone->size)
+			return zone;
+	}
+
+	return NULL;
+}
+
 int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
 			   u32 mem_type, u64 size, u64 io_size,
 			   u64 default_page_size)
@@ -585,7 +625,7 @@ int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
 			      enum dma_data_direction dir,
 			      struct sg_table **sgt)
 {
-	struct xe_tile *tile = &xe->tiles[res->mem_type - XE_PL_VRAM0];
+	struct xe_vram_region *vram = xe_map_resource_to_region(res);
 	struct xe_ttm_vram_mgr_resource *vres = to_xe_ttm_vram_mgr_resource(res);
 	struct xe_res_cursor cursor;
 	struct scatterlist *sg;
@@ -623,7 +663,7 @@ int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
 	 */
 	xe_res_first(res, offset, length, &cursor);
 	for_each_sgtable_sg((*sgt), sg, i) {
-		phys_addr_t phys = cursor.start + xe_vram_region_io_start(tile->mem.vram);
+		phys_addr_t phys = cursor.start + xe_vram_region_io_start(vram);
 		size_t size = min_t(u64, cursor.size, SZ_2G);
 		dma_addr_t addr;
 
@@ -690,13 +730,20 @@ void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
 	mutex_unlock(&mgr->lock);
 }
 
-u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man)
+/**
+ * xe_ttm_vram_get_pool_avail - Free memory of a VRAM pool
+ * @pool: The VRAM pool, its region's TTM manager must be initialized
+ *
+ * Return: the number of bytes still available for allocation from @pool.
+ */
+u64 xe_ttm_vram_get_pool_avail(struct xe_vram_pool *pool)
 {
-	struct xe_ttm_vram_mgr *mgr = to_xe_ttm_vram_mgr(man);
+	struct xe_ttm_vram_mgr *mgr = &pool->region->ttm;
 	u64 avail;
 
+	/* A pool still spans the whole region of its manager */
 	mutex_lock(&mgr->lock);
-	avail =  mgr->mm.avail;
+	avail = mgr->mm.avail;
 	mutex_unlock(&mgr->lock);
 
 	return avail;
@@ -718,13 +765,14 @@ int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_p
 	int ret;
 
 	for_each_tile(tile, xe, id) {
-		struct xe_vram_region *vr = tile->mem.vram;
 		struct ttm_resource_manager *man;
 		struct xe_ttm_vram_mgr *mgr;
+		struct xe_vram_region *vr;
 
 		man = ttm_manager_type(&xe->ttm, XE_PL_VRAM0 + id);
-		if (!man || !vr)
+		if (!man || !tile->mem.vram)
 			continue;
+		vr = tile->mem.vram->region;
 		mgr = to_xe_ttm_vram_mgr(man);
 
 		guard(mutex)(&mgr->lock);
@@ -1039,11 +1087,13 @@ static struct xe_vram_region *xe_ttm_vram_addr_to_region(struct xe_device *xe, u
 	u8 id;
 
 	for_each_tile(tile, xe, id) {
-		struct xe_vram_region *vr = tile->mem.vram;
+		struct xe_vram_region *vr;
 
-		if (!vr)
+		if (!tile->mem.vram)
 			continue;
 
+		vr = tile->mem.vram->region;
+
 		if (addr >= vr->dpa_base && addr < (vr->dpa_base + vr->usable_size))
 			return vr;
 
@@ -1141,7 +1191,7 @@ EXPORT_SYMBOL(xe_ttm_vram_handle_addr_fault);
 int xe_ttm_vram_inject_fault(struct xe_device *xe)
 {
 	struct xe_tile *tile = xe_device_get_root_tile(xe);
-	struct xe_vram_region *vr = tile->mem.vram;
+	struct xe_vram_region *vr = tile->mem.vram->region;
 	struct xe_ttm_vram_mgr *vram_mgr = &vr->ttm;
 	struct gpu_buddy *mm = &vram_mgr->mm;
 	u64 addr;
@@ -1193,11 +1243,13 @@ static int vram_bad_pages_show(struct seq_file *m, void *unused)
 	seq_printf(m, "max_pages: %u\n", xe_ras_get_max_pages(xe));
 
 	for_each_tile(tile, xe, id) {
-		struct xe_vram_region *vr = tile->mem.vram;
+		struct xe_vram_region *vr;
 
 		man = ttm_manager_type(&xe->ttm, XE_PL_VRAM0 + id);
-		if (!man || !vr)
+		if (!man || !tile->mem.vram)
 			continue;
+
+		vr = tile->mem.vram->region;
 		mgr = to_xe_ttm_vram_mgr(man);
 
 		mutex_lock(&mgr->lock);
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index 0e3081df0e7ee..524bc0f592e60 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -7,6 +7,7 @@
 #define _XE_TTM_VRAM_MGR_H_
 
 #include "xe_ttm_vram_mgr_types.h"
+#include "xe_vram_types.h"
 
 enum dma_data_direction;
 struct drm_ras_retired_pages;
@@ -18,6 +19,9 @@ int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
 			   u32 mem_type, u64 size, u64 io_size,
 			   u64 default_page_size);
 int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vram);
+void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_mgr *mgr, u64 size);
+struct xe_ttm_vram_mgr_zone *
+xe_ttm_vram_mgr_addr_to_zone(struct xe_ttm_vram_mgr *mgr, u64 addr);
 void xe_ttm_vram_debugfs_init(struct xe_device *xe, struct dentry *root);
 int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
 			      struct ttm_resource *res,
@@ -28,7 +32,7 @@ int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
 void xe_ttm_vram_mgr_free_sgt(struct device *dev, enum dma_data_direction dir,
 			      struct sg_table *sgt);
 
-u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man);
+u64 xe_ttm_vram_get_pool_avail(struct xe_vram_pool *pool);
 u64 xe_ttm_vram_get_cpu_visible_size(struct ttm_resource_manager *man);
 void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
 			  u64 *used, u64 *used_visible);
diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index 9469702362081..5f9560f7500b5 100644
--- a/drivers/gpu/drm/xe/xe_vram.c
+++ b/drivers/gpu/drm/xe/xe_vram.c
@@ -28,6 +28,20 @@
 #include "xe_vram.h"
 #include "xe_vram_types.h"
 
+static const char *stringify_vram_binding(enum xe_vram_binding binding)
+{
+	switch (binding) {
+	case XE_VRAM_BINDING_NONE:
+		return "None";
+	case XE_VRAM_BINDING_DEVICE:
+		return "Device";
+	case XE_VRAM_BINDING_TILE:
+		return "Tile";
+	}
+
+	return "Unknown";
+}
+
 static bool resource_is_valid(struct pci_dev *pdev, int bar)
 {
 	if (!pci_resource_flags(pdev, bar))
@@ -200,19 +214,21 @@ static void vram_fini(void *arg)
 
 	xe_assert(xe, !xe->mem.vram->mapping);
 
-	for_each_tile(tile, xe, id) {
-		tile->mem.vram->mapping = NULL;
-		if (tile->mem.kernel_vram)
-			tile->mem.kernel_vram->mapping = NULL;
-	}
+	for_each_tile(tile, xe, id)
+		tile->mem.vram->region->mapping = NULL;
 }
 
-struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 placement)
+static struct xe_vram_region *vram_region_alloc(struct xe_device *xe,
+						enum xe_vram_binding binding,
+						u8 id, u32 placement)
 {
 	struct xe_vram_region *vram;
 	struct drm_device *drm = &xe->drm;
+	bool tile_bound = binding != XE_VRAM_BINDING_DEVICE;
 
-	xe_assert(xe, id < xe->info.tile_count);
+	xe_assert(xe, binding != XE_VRAM_BINDING_NONE);
+	xe_assert(xe, !tile_bound || id < xe->info.tile_count);
+	xe_assert(xe, !tile_bound || placement >= XE_PL_VRAM0);
 
 	vram = drmm_kzalloc(drm, sizeof(*vram), GFP_KERNEL);
 	if (!vram)
@@ -221,30 +237,113 @@ struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
 	vram->xe = xe;
 	vram->id = id;
 	vram->placement = placement;
+	vram->binding = binding;
 #if defined(CONFIG_DRM_XE_PAGEMAP)
-	vram->migrate = xe->tiles[id].migrate;
+	if (tile_bound)
+		vram->migrate = xe->tiles[id].migrate;
 #endif
 	return vram;
 }
 
+/**
+ * xe_vram_region_alloc_device - Allocate the device level VRAM region
+ * @xe: the &xe_device
+ *
+ * The device level region only aggregates the sizes and ranges of all tile
+ * VRAM regions, it is not backed by any TTM resource manager.
+ *
+ * Return: the allocated region, or NULL on failure.
+ */
+struct xe_vram_region *xe_vram_region_alloc_device(struct xe_device *xe)
+{
+	return vram_region_alloc(xe, XE_VRAM_BINDING_DEVICE, 0, 0);
+}
+
+/**
+ * xe_vram_region_alloc_tile - Allocate a general-purpose tile VRAM region
+ * @xe: the &xe_device
+ * @id: tile id
+ *
+ * Return: the allocated region, or NULL on failure.
+ */
+struct xe_vram_region *xe_vram_region_alloc_tile(struct xe_device *xe, u8 id)
+{
+	return vram_region_alloc(xe, XE_VRAM_BINDING_TILE, id, XE_PL_VRAM0 + id);
+}
+
+static struct xe_vram_pool *vram_pool_alloc(struct xe_vram_region *vram,
+					    enum xe_vram_pool_type type,
+					    struct xe_ttm_vram_mgr_zone *zone)
+{
+	struct xe_vram_pool *pool;
+
+	pool = drmm_kzalloc(&vram->xe->drm, sizeof(*pool), GFP_KERNEL);
+	if (!pool)
+		return NULL;
+
+	pool->region = vram;
+	pool->zone = zone;
+	pool->type = type;
+
+	return pool;
+}
+
+/**
+ * xe_vram_region_alloc_general_pool - Allocate the general pool of a region
+ * @vram: the tile VRAM region
+ *
+ * The general pool uses zone 0 of the region manager. Until the region is
+ * split, zone 0 spans the whole usable range of the region.
+ *
+ * Return: the new pool, or NULL on failure.
+ */
+struct xe_vram_pool *xe_vram_region_alloc_general_pool(struct xe_vram_region *vram)
+{
+	xe_assert(vram->xe, vram->binding == XE_VRAM_BINDING_TILE);
+
+	return vram_pool_alloc(vram, XE_VRAM_POOL_GENERAL, &vram->ttm.zones[0]);
+}
+
+/**
+ * xe_vram_tile_alloc_kernel - Initialize the kernel VRAM pool of a tile
+ * @tile: the &xe_tile, with its general purpose VRAM pool already allocated
+ *
+ * Kernel allocations use the general-purpose pool by default.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int xe_vram_tile_alloc_kernel(struct xe_tile *tile)
+{
+	if (tile->mem.kernel_vram)
+		return 0;
+
+	tile->mem.kernel_vram = tile->mem.vram;
+
+	return 0;
+}
+
 static void print_vram_region_info(struct xe_device *xe, struct xe_vram_region *vram)
 {
 	if (vram->io_size < vram->usable_size)
 		xe_log_info(xe, VRAM, "Small BAR device\n");
 
 	xe_log_info(xe, VRAM,
-		    "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
-		    vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
-	xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
-		    vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
-		    &vram->io_start, vram->io_start + (u64)vram->io_size);
+		    "%s[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
+		    stringify_vram_binding(vram->binding), vram->id, &vram->actual_physical_size,
+		    &vram->usable_size, &vram->io_size);
+	xe_log_info(xe, VRAM, "%s[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
+		    stringify_vram_binding(vram->binding), vram->id, &vram->dpa_base,
+		    vram->dpa_base + (u64)vram->actual_physical_size, &vram->io_start,
+		    vram->io_start + (u64)vram->io_size);
 }
 
 static int vram_region_init(struct xe_device *xe, struct xe_vram_region *vram,
 			    struct xe_vram_region *lmem_bar, u64 offset, u64 usable_size,
 			    u64 region_size, resource_size_t remain_io_size)
 {
-	struct xe_tile *tile = vram != xe->mem.vram ? &xe->tiles[vram->id] : NULL;
+	struct xe_tile *tile = vram->binding == XE_VRAM_BINDING_TILE ? &xe->tiles[vram->id] : NULL;
+
+	xe_assert(xe, vram->binding != XE_VRAM_BINDING_NONE);
 
 	/* Check if VRAM region is already initialized */
 	if (vram->mapping)
@@ -274,11 +373,60 @@ static int vram_region_init(struct xe_device *xe, struct xe_vram_region *vram,
 	vram->dpa_base = lmem_bar->dpa_base + offset;
 	vram->usable_size = usable_size;
 
+	/* Nothing is allocated from the device aggregate, so it has no zones */
+	if (vram->binding == XE_VRAM_BINDING_TILE)
+		xe_ttm_vram_mgr_setup_zones(&vram->ttm, usable_size);
+
 	print_vram_region_info(xe, vram);
 
 	return 0;
 }
 
+/**
+ * xe_vram_pool_place - Fill in the TTM placement of a pool
+ * @pool: the VRAM pool
+ * @place: the placement to fill in
+ *
+ * Set the memory type of the region backing @pool and, if the zone of @pool
+ * does not span the whole region, clamp fpfn/lpfn to that zone. The range is
+ * never widened, so a range already set by the caller (e.g. the CPU visible
+ * range on small BAR) is preserved.
+ */
+void xe_vram_pool_place(const struct xe_vram_pool *pool, struct ttm_place *place)
+{
+	const struct xe_ttm_vram_mgr_zone *zone = pool->zone;
+	u64 fpfn, lpfn;
+
+	place->mem_type = pool->region->placement;
+
+	if (zone->offset == 0 && zone->size == pool->region->usable_size)
+		return;
+
+	xe_assert(pool->region->xe, IS_ALIGNED(zone->offset, PAGE_SIZE));
+	xe_assert(pool->region->xe, IS_ALIGNED(zone->size, PAGE_SIZE));
+
+	fpfn = zone->offset >> PAGE_SHIFT;
+	lpfn = (zone->offset + zone->size) >> PAGE_SHIFT;
+
+	place->fpfn = max_t(u64, place->fpfn, fpfn);
+	place->lpfn = place->lpfn ? min_t(u64, place->lpfn, lpfn) : lpfn;
+}
+
+/**
+ * xe_vram_pool_usable_size - Usable size of a pool
+ * @pool: the VRAM pool
+ *
+ * Unlike xe_vram_region_usable_size(), which reports the whole region, this
+ * reports only the size of the zone serving @pool, e.g. how much VRAM can be
+ * given to userspace.
+ *
+ * Return: the usable size of @pool.
+ */
+resource_size_t xe_vram_pool_usable_size(const struct xe_vram_pool *pool)
+{
+	return pool->zone->size;
+}
+
 /**
  * xe_map_resource_to_region - Map ttm resource to vram memory region
  * @res: The ttm resource
@@ -330,6 +478,7 @@ int xe_vram_probe(struct xe_device *xe)
 	remain_io_size = lmem_bar.io_size;
 
 	for_each_tile(tile, xe, id) {
+		struct xe_vram_region *tile_region;
 		u64 region_size;
 		u64 usable_size;
 		u64 tile_offset;
@@ -341,7 +490,8 @@ int xe_vram_probe(struct xe_device *xe)
 		total_size += region_size;
 		available_size += usable_size;
 
-		err = vram_region_init(xe, tile->mem.vram, &lmem_bar, tile_offset, usable_size,
+		tile_region = tile->mem.vram->region;
+		err = vram_region_init(xe, tile_region, &lmem_bar, tile_offset, usable_size,
 				       region_size, remain_io_size);
 		if (err)
 			return err;
@@ -352,7 +502,7 @@ int xe_vram_probe(struct xe_device *xe)
 				    total_size, (u64)lmem_bar.io_size);
 		}
 
-		remain_io_size -= min_t(u64, tile->mem.vram->actual_physical_size, remain_io_size);
+		remain_io_size -= min_t(u64, tile_region->actual_physical_size, remain_io_size);
 	}
 
 	err = vram_region_init(xe, xe->mem.vram, &lmem_bar, 0, available_size, total_size,
@@ -441,14 +591,14 @@ int xe_vram_reserve_memtest_bo(struct xe_device *xe)
 		if (!tile->mem.vram)
 			continue;
 
-		if (tile->mem.vram->io_size < tile->mem.vram->usable_size) {
+		if (tile->mem.vram->region->io_size < tile->mem.vram->region->usable_size) {
 			drm_info(&xe->drm,
 				 "Tile %d: Small-BAR system detected, skipping VRAM memtest\n",
 				 id);
 			continue;
 		}
 
-		vram_size = tile->mem.vram->usable_size;
+		vram_size = tile->mem.vram->region->usable_size;
 
 		tile->mem.memtest_bo = xe_bo_create_pin_map_at_novm(xe, tile, SZ_64K,
 								    vram_size - SZ_64K,
diff --git a/drivers/gpu/drm/xe/xe_vram.h b/drivers/gpu/drm/xe/xe_vram.h
index 38425d81f777f..904a52c54d578 100644
--- a/drivers/gpu/drm/xe/xe_vram.h
+++ b/drivers/gpu/drm/xe/xe_vram.h
@@ -8,14 +8,23 @@
 
 #include <linux/types.h>
 
+#include "xe_vram_types.h"
+
 struct xe_device;
-struct xe_vram_region;
+struct xe_tile;
 struct ttm_resource;
+struct ttm_place;
 
 struct xe_vram_region *xe_map_resource_to_region(struct ttm_resource *res);
 int xe_vram_probe(struct xe_device *xe);
 
-struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 placement);
+struct xe_vram_region *xe_vram_region_alloc_device(struct xe_device *xe);
+struct xe_vram_region *xe_vram_region_alloc_tile(struct xe_device *xe, u8 id);
+struct xe_vram_pool *xe_vram_region_alloc_general_pool(struct xe_vram_region *vram);
+int xe_vram_tile_alloc_kernel(struct xe_tile *tile);
+
+void xe_vram_pool_place(const struct xe_vram_pool *pool, struct ttm_place *place);
+resource_size_t xe_vram_pool_usable_size(const struct xe_vram_pool *pool);
 
 resource_size_t xe_vram_region_io_start(const struct xe_vram_region *vram);
 resource_size_t xe_vram_region_io_size(const struct xe_vram_region *vram);
-- 
2.34.1

