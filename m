Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803E5606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wans8vgq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43B3C10F8EB;
	Tue,  8 Dec 2026 10:07:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22E1E10F8EB
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724462; x=1828260462;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=UXIORFVvfj1BxhqxFZxb0IZh7npEJ3bRZVuMEd/NYG4=;
 b=Wans8vgqNtJeqbFhq8KLgG5grNMHsEdJqX33B6JuOSqhYrg+MApg1y0U
 4tR7YhqSNRCSte3cL0hD0bD46g68bZBSv32Q9ErwQTP89iwioVWN/PuWf
 SiTSb5mneVnwdFl4mx5XmGCW2TT3I8vICVyyqv2Q0Lfnft2y/T9ZuJfrp
 PXfnGLl6dnS6NJVrhfvTvd3GXnCc8AwLJRK31PN6LYAmy/Z/EpklctVST
 UZ7mEcKXs2cs3r8KmejN5FVXu+oAgaBsiUnY0WejEXYJvoyRRgYcDxp41
 v+yTjv9mu77+Ij6jBzYzeF7pwugPu+6mrancyRGkfbHe8+WIsze7t/CcZ w==;
X-CSE-ConnectionGUID: YTjM7np5T8eLLw0SxCv8IQ==
X-CSE-MsgGUID: a5CL5vsuQcC6c/3GcNpl7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5540921"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5540921"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:42 -0800
X-CSE-ConnectionGUID: J9X/ymu3Qq23Q+NsCbfGyQ==
X-CSE-MsgGUID: CjX26MvuTteU/B9xJMkmSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15187601"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:41 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:41 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:07:41 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.64) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aakgWBT38U3Ji2sqZs0VIb5qRKrmFLNi6O8BtZZq9Cemrejwo3pddjx0srMAhFJ9Su4J3N2UbfR/wqiNaFd4gOUmZy6WJI+P7ro/LETXvKdqPHMsdoyQw+DzUzCDJ7qKcs3W2iIJ9ToUQYnRUHmUfWsBRPtFZpl0wc/xMkVa/s4UQ1UtKpWqQaYzAcbvRiRdNed3Kb8MZjchzdME/wR5bhlQDW0LhoSSzLLasgQBAq1jPvDqF54uCE6xXqIdfYPVvLda2gaunUBdiGlk+LZs99AlQezd8LKl5tj6au9e86IXjlLSmxzfJmx4GksAQlHS57iBKSd12TkBl+qmCTQo1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UXIORFVvfj1BxhqxFZxb0IZh7npEJ3bRZVuMEd/NYG4=;
 b=myvzu532YeC3C9ikz5UWhS/pY7m9XNV9/JCQb6cQ4llYg+eoTAkE79fH9fZ+PZHA1InKZRrItbH6xesGaZ8zHzrYa7/ZZP8JweNinSNgRTskCQabD+3AKZzlBvL9vFS4GxjrmR/HbdwU9Li/YgtsafOolsET06lXPNW9M3+9wSADCXue/zti7dYR06YDaIDKzE6ivmZf9fwJNCbIl2d8zHGok/Ng+TOgtILwiU/3ire6mEdWPUvH6v6BIPoEcC1I4hPtTR+mnPMpFm/ivoWoH657qWerrJwMnz7IRd3feayF1qcaZB8KEW6ABS4qxHBJPVum5srICJcPm/oSPwYPcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB452602.namprd11.prod.outlook.com (2603:10b6:208:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:07:39 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:07:39 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v2 03/12] drm/xe/pf: Add new provisioning mode
Date: Tue,  8 Dec 2026 11:07:06 +0100
Message-Id: <20261208100715.967706-4-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0210.eurprd04.prod.outlook.com
 (2603:10a6:10:28d::35) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB452602:EE_
X-MS-Office365-Filtering-Correlation-Id: 428dd9be-d34b-464d-ae92-08df55131768
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|56012099006|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: svohxI8IQXNU5UbSa0xa7XKpEOjup9Wm34zemS+L8KIcOTZzK+ydUvvCdKoS9vZiBNWLyxotyDa535tEzz0j1jjj1FWB2TQzO8rDjsQcyvQtNygjr7vjPX87ySyqNx9UPqOpO40MDnSPbbDUR7VhoZVZJcN6qj2G9HMTBlLlPzibPQ/81sNV40qOMLWCU1Ff3Ww4UkrQP6Focvu/EgvBTOoWW3Atjp8DSkIIOza5gI5PsF61ktjSOZCa/Vc7+jrjH8Fm7vHiOMvHL14zydCmtAwFS+D9O7UPjGCSWrAAZ6viiletQ8jhGnebPi75ZiQvNwHk2My+0ksqDbz6THUfvNgr4k+wdjcN6Tn76+3FBdweTR2JhH1/u1srBtEzQoM4oFV1PiXv2fofhnQGtndVVhAix4gIsdPL6QpGqrnmyYXXY0YHHOGA5EOhbuC5OXlQL1pwar0NgshuLlpAG2009lh5WLP0SjdBIvE9c0M8eHY/JrTtRfcvZ48k76aZOXjQDNpMfnKt/VhI63Kkwbp8fbQIS0faX1brdCtMMPg+QBQlM/wp1rcgqBVv/7YbeZrgz0RrnhogFsK/vePlvs9ROhCUlB0BnpZy0WzrCKoqGzP0n005YuJDSdZCvGLKBWmfg6hyZ+f+PmldS2AjAGnHOxpzHiWbgQW8iJdSx+23Pw0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TmFCbVl4T0pnV082SEVDUDFTcStyU2xZd2h5MmF6dkdqUU9ZOGtqankrMnlr?=
 =?utf-8?B?RStmLzAxRzlGa0ZLRmp3TFM3K1VZUXZrRDNZdFRSeGQwdll2ZWFmRVMxdXhR?=
 =?utf-8?B?Wnh3M1ZreThJd3htMG5Kc3k5bGtnWlk0MVlNZFNsUmZCWUpmbWg0c1hsOHJD?=
 =?utf-8?B?dmVrTys4ZlBReHBJb2t5QTBnUnJEVTdPd0hGamRMc2toZWJ1Yi9qT25udVB3?=
 =?utf-8?B?Smt0bWsva1pMeHRuZGs3ZFk5dkNkTjZ2em9VMU10dmo3M2tKNjdJaXRWcUVL?=
 =?utf-8?B?czRXUU5IclkxVEZIdGJwemUraHdBeGVPbUZiSGpVdFdTSTlSd09QM21lQzBR?=
 =?utf-8?B?YmFrRXM3M1JKc3gzU1JoRXg1RXNpSWQ4VG9GTWRSQmMwcGowVUxtUmR4Mm9C?=
 =?utf-8?B?Y1o4RXVjNWhyckQ5bEZXeTNHcjVDTlRrSkhmQ1VuQkdSNTNraUVSYWg4TE04?=
 =?utf-8?B?T0E0Q3Z1MWVSeVdiT1kwSGM3c0hoM0xEK0s5Wk9ZTFFyVStjR0JxSWkrZXNk?=
 =?utf-8?B?bGtWUjYxWkhWNEMyVStvQTJ4aWRTa2xMZ0JEUno1SUQyQkh1dXVJTnlaMFlC?=
 =?utf-8?B?bnNZOTRmSVFIbHR2TjZkSlpQdFZNaExraXN2czhHeTZlNGZaR1NJajh3ZTN6?=
 =?utf-8?B?MG9MdzFSRTUwd3hrY1NrRkpXay9mWXh6MW5VQ0I2YzFzb3NXdm9DcEtUdldi?=
 =?utf-8?B?ZDhyaFFKRjdiZjFZRHJHaElnQ1pPR1pDZW96Nmw5c2FjNU5LSTJ2R2UxMWph?=
 =?utf-8?B?c2FCU2JaSmhFYjYrN2VWU0lHdG1ITXNEcGdBUy9KUGtCcUw3NlN3Nm5XRGhS?=
 =?utf-8?B?ZXZLYy9YZlovZ2REVDBsTmJKSkNIek5ORjFsT2VvYmYwdGNCNk8yN1IvNGk5?=
 =?utf-8?B?YUxsaW1HQVJhTGh2bHpmSk9NSGo3R1llMzJBNGNVNmREcTMraE0wTTJ2L3o2?=
 =?utf-8?B?RFpiQWNBci9udU9pc1dRZ2xLLzc5b1ZUdHUrV0xIVXI2Z2QxcXV3UmpGWHlY?=
 =?utf-8?B?SWc4T2hWaHBEQ0lPRmRoQVV5YU1PcDdkb0xXTnp0MnpYRGVWMzU0SDBKbzQw?=
 =?utf-8?B?RW1VZGJZU3d2TURkbk9xdXkxZHhZZlAyREFVQVMwcHQvWkgyQlFwRVd6Wk1L?=
 =?utf-8?B?VUcvd2Q5TVhwMVdtbWN6Y2dHcC9kalhHT3dJUWtWK2dQZ1lEWlptMWZDbTMx?=
 =?utf-8?B?RDJidVVKeDZDT1ZvbEhVRzdpZS9RNFNKakRBUnM3V2U3b1o0WXdlMkU3ZTVO?=
 =?utf-8?B?eFZVQmNYa1JSUldGWHF3aGU2ZWRVZ0ZxV1VZVnJCOEUvZXJNaStuUzErMVlL?=
 =?utf-8?B?YXBQcDJrRWVhdllseFR3aHJpditQYm9TclpBSEx6R2dnSkpuU1kzekFDN3kv?=
 =?utf-8?B?TXQwZExmMytFOElZMktOUzl5Z01LTDQybTN2N1ByLzIyRnpjOWpGUUFVWWVs?=
 =?utf-8?B?ekN4em9yNjFDcEdQTGpkeEVrcGxmazZ3dGlMeVhyNmJCSzBKQ1d1UklxRTZx?=
 =?utf-8?B?WldwTDhYdjNpYmpzRXZ3MG1VN2U2OGFYdlRYbmEvblhNNVhVMVZzRXZObWo2?=
 =?utf-8?B?amJVeGFPeW1TRk93dWY2dHRUWXFzcGQ2bitKMm93cHpFTXFkU3RwRHdqUDdS?=
 =?utf-8?B?TU5qWS84VTV0cDByc040TnJ4YXFZZDlHMlJmOTJWK3VrYmNHZVJKeVJEYit0?=
 =?utf-8?B?eEM3TUlCYXg4V250UmRWQWdwaElxZkJpdEt6dDBoT1VWWEcwWDEyVXFuUFpS?=
 =?utf-8?B?OTZxdHlPTThWV3ZPUjF1Y0VISW5yeDRwYU81ZFNBWjNjdko5dkdWVVFrYytK?=
 =?utf-8?B?eXV6MDRRb0wzM1lEWUt3bS96cExISzFzdjhlMkVXSm1rVDh3S0NxQ0l3a3kr?=
 =?utf-8?B?V3dnZ1k1U1ZyQXVtaTh3amVqekRKQmRua0RCNlpjNy9BTnNUcVZCa25IR0s2?=
 =?utf-8?B?SnlsMTQxN1lwaldXYk1JRVhtdzFVSjF0empsR1VTOUI2R29FSlYwOTZjSStC?=
 =?utf-8?B?OXVXYUk4NG9FVDhaYnBaeGl4NmRDTkJjejNtSmIrRVhsSnlFSW80UjJTTC9w?=
 =?utf-8?B?VFRLMzQrRjl6eTB5Y2tBSmlLMXNGd0RCa3J3cnNHWjU3MDVJUndCbUhGQXJj?=
 =?utf-8?B?TTNoUml5bmI1RHhoemRyVmRNN3c5TnRzdjJnM3g3Y3lnaXFXMHF1ZHVlRlhP?=
 =?utf-8?B?V1kzaTlOd3RqbFNzNkpHSXNqakh4ZFhXQVF2dUxRVktFQ2Y1ZWhkbUFYSDgy?=
 =?utf-8?B?Ny90Mm5UeVRaSnJwY0NPQ3JSdDZJZnpnWGIwRndJamhWUVNtZlJRSTcrWmlu?=
 =?utf-8?B?bVVwbmpGVlMxUy9QZ2xRYlh1ZmFGRXlnc29iUEJQRm9UNUI4UzRIajlBejlL?=
 =?utf-8?Q?Hq3r0qFvcDHzlyNA=3D?=
X-Exchange-RoutingPolicyChecked: jUWrX7Pvxc8fjue1r0xVxf1piUszs4Vxtq5PxWzFjf0ZjiebDMk/jbh+9h96sBpIa3bLuYAQI2srDBpR2CFhg65TuJOYlWdUoM5SLP5Rl5b5j6DvASaF0dsIpLLbAcUruPfromY52Gnv5ee9V8RpN153M5RHAYEb0N1awKdacR1RlCe4skN/Y2R26P+qr97IQt99mGW8R5fMi1mMoNJf8Plymg2fJl1ZFVx9ulrDumIDjqtKLTKWYR6DWv+wuRz6jRfwFZFBVJFayhXNsHQYvX5git2AXlk/OjaKD9+ATBA6wG4X2B3rflGbYCGMDr2nDggW2eGRZIqCrH0lBVdEZg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 428dd9be-d34b-464d-ae92-08df55131768
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:07:39.6491 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Eg3By/7LP5nPDfjoiOTLoTz49Qwi4IIVgKOb2YFOPVGaxTaYK8iVrrLccaIAxuRdaNhXmb5UsH0SKCLR1ZXaEECpO+jP2zHpfUcakwcqLI4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB452602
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

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

In addition to existing AUTO and CUSTOM modes, define PROFILE mode,
which will be used to indicate that VFs provisioning was based on
the data from the VGPU profile. In this mode, during VFs disabling,
VFs will be unprovisioned, same as in the AUTO mode.

v2: update kernel-doc of xe_sriov_pf_unprovision_vfs() and
    xe_sriov_pf_reprovision_default() to mention profile mode (Sashiko)

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 19 ++++++++++++++-----
 .../gpu/drm/xe/xe_sriov_pf_provision_types.h  |  4 ++++
 2 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 0ad1b51142f6b..b04b3a788152b 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -21,6 +21,8 @@ static const char *mode_to_string(enum xe_sriov_provisioning_mode mode)
 		return "auto";
 	case XE_SRIOV_PROVISIONING_MODE_CUSTOM:
 		return "custom";
+	case XE_SRIOV_PROVISIONING_MODE_PROFILE:
+		return "profile";
 	default:
 		return "<invalid>";
 	}
@@ -33,6 +35,13 @@ static bool pf_auto_provisioning_mode(struct xe_device *xe)
 	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_AUTO;
 }
 
+static bool pf_custom_provisioning_mode(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
+	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_CUSTOM;
+}
+
 static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
 {
 	struct xe_gt *gt;
@@ -92,7 +101,7 @@ int xe_sriov_pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
 }
 
 /**
- * xe_sriov_pf_unprovision_vfs() - Unprovision VFs in auto-mode.
+ * xe_sriov_pf_unprovision_vfs() - Unprovision VFs in auto or profile mode.
  * @xe: the PF &xe_device
  * @num_vfs: the number of VFs to unprovision
  *
@@ -106,7 +115,7 @@ int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs)
 
 	guard(mutex)(xe_sriov_pf_master_mutex(xe));
 
-	if (!pf_auto_provisioning_mode(xe))
+	if (pf_custom_provisioning_mode(xe))
 		return 0;
 
 	pf_unprovision_vfs(xe, num_vfs);
@@ -135,7 +144,7 @@ static int pf_reprovision_default(struct xe_device *xe)
 }
 
 /**
- * xe_sriov_pf_reprovision_default() - Reprovision default PF in auto-mode.
+ * xe_sriov_pf_reprovision_default() - Reprovision default PF in auto or profile mode.
  * @xe: the PF &xe_device
  *
  * This function can only be called on PF.
@@ -148,7 +157,7 @@ int xe_sriov_pf_reprovision_default(struct xe_device *xe)
 
 	guard(mutex)(xe_sriov_pf_master_mutex(xe));
 
-	if (!pf_auto_provisioning_mode(xe))
+	if (pf_custom_provisioning_mode(xe))
 		return 0;
 
 	return pf_reprovision_default(xe);
@@ -195,7 +204,7 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
  * @xe: the PF &xe_device
  * @mode: the new VFs provisioning mode
  *
- * When changing from AUTO to CUSTOM mode, any already allocated VFs resources
+ * When changing to CUSTOM mode, any already allocated VFs resources
  * will remain allocated and will not be released upon VFs disabling.
  *
  * When changing back to AUTO mode, if VFs are not enabled, already allocated
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
index a847b8a4c4da0..c8882474068bd 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
@@ -18,10 +18,14 @@
  * @XE_SRIOV_PROVISIONING_MODE_CUSTOM: Explicit VFs provisioning using uABI interfaces.
  *                                     VFs resources remains allocated regardless if
  *                                     VFs are enabled or not.
+ * @XE_SRIOV_PROVISIONING_MODE_PROFILE: VFs provisioned using predefined VGPU profile.
+ *                                      All VFs resources will be released when disabling VFs
+ *                                      and the mode will change back to the auto mode.
  */
 enum xe_sriov_provisioning_mode {
 	XE_SRIOV_PROVISIONING_MODE_AUTO,
 	XE_SRIOV_PROVISIONING_MODE_CUSTOM,
+	XE_SRIOV_PROVISIONING_MODE_PROFILE,
 };
 static_assert(XE_SRIOV_PROVISIONING_MODE_AUTO == 0);
 
-- 
2.34.1

