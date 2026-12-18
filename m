Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1112D606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f1m3h9Pt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C88DA113604;
	Fri, 18 Dec 2026 11:40:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21C65113606
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 11:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797594040; x=1829130040;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=nbw3W8WpifBtT6fMO3MJzpda6kTDDM7a4B+v51ZcKrA=;
 b=f1m3h9Ptk0VsNQulck+wWdRz1uCK7omINR7LSsXNhMB2nL453IBxBd3K
 wdLsx5CoksLYphdIIIVx3v2JZ9aQTjrWm4CGxl/AlhUKPALVetWBiSU24
 xBBrNBdJN57SSqHeGheW2a9fiqXi7YLAa8WwKnZlvwILMhkC9L4sVOWfm
 TkVJmmU14GaDyIkKIQV75DkbK4cWwovt/jQFr3rKvkvPMJ/WXh8qp4oAm
 g2w7GeUiiE0CTJlr8aGaxdn5DxybIfTmzMPg/r0wDyIHvMhSHiwN6nz29
 SzJ5ZgcVHkvZT1VMYPdIpoP3dQ/6R2OugXPqKXLm/SCfA6S5xeqSEq16C w==;
X-CSE-ConnectionGUID: ZHhp9wa+ROmC0OJ9DrJnHw==
X-CSE-MsgGUID: Izb7/0gwSMWsv0FWSjDbyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6818953"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6818953"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 03:40:40 -0800
X-CSE-ConnectionGUID: wBZlKtz7QcO82/9M8mn8cQ==
X-CSE-MsgGUID: xW7HtSU5S1KZievCKqeUZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18077243"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 03:40:40 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:40:39 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 03:40:39 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.12)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:40:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DBkTN2KJOJqQN+W6cXHRJMbXwN85lbaCWCV1xQOPqH9eQkccHUuP+mDDZA/NuJHu3VAIuadHEuCd2GRSvg1vmIWLZudxDtbuevj5CgtPJUPzcjV9UHlSWkHjIs+aEPIsZco247TU7xsXZJYSGgp8MIp6gKPUR1yCqf+xKVSFCMd0eIsHxUkDKSFgENfOCq707teWvHBmbCQqLxpvgn3GGPCk/gSzhVWz1YGDFSTMFYJYPYHoupnBYMU7xpBzDGiZHTS6aB6XTe671YhCZ4Xnao1Ihs3UbHq6C8FM+vnNMec5jTtzxK9o6lTYJOrMuRK11UawoL1IE/RtC8EbW/379g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nbw3W8WpifBtT6fMO3MJzpda6kTDDM7a4B+v51ZcKrA=;
 b=Uet8x0FjnY/cSNejXK1SPEEdJxdWnMyXxm+lSByfx18Dn2iZp5+IKDY19r3FpZ4rJ5nKUuOOJgeTNvbWp2SHl+FCh46LI2n1ekcn2Vsm35SimyuaUhL4fcsvlmVr9N4AU4NY93x0vaCIW12oCjR8EFj983JrMyQQn0SKPXIHLTSq2/AEiO871BQ2seBcygomb9CKRpHFp7zHfgeZb7d/7bdrE+hddEVZFYcUxNr3rnKL4Yxe+1lzboim0skFceD3WpbM9NU6RKAlXL00HijTc2OASGch7tHPlqnHsV+gh6r0rIs9bDbXJI+1t9b61VH9lwL0ytmY3ndS8x+4rjhtyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ0PR11MB4813.namprd11.prod.outlook.com (2603:10b6:a03:2df::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 11:40:32 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:40:31 +0000
Date: Fri, 18 Dec 2026 12:40:28 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 3/9] drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES relay
 action definitions
Message-ID: <20261218114028.u7p7f3txqyspihja@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-4-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217164428.4126895-4-lukasz.laguna@intel.com>
X-ClientProxiedBy: DU7PR01CA0042.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50e::26) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ0PR11MB4813:EE_
X-MS-Office365-Filtering-Correlation-Id: ef71a021-5374-4f74-d63a-08df5cfbb8db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|18002099003|22082099003|10067099003|260925021911599003|260925021311599003|261028144727099003|260925022911599003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|261026140227099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: mW88/Kq8xQF9+2ndXUU58Wwfut9TqGpBZZgij+C+LT3EkmIXUGdppEdAhYeUK7L2ZrxpE5Vz2gajJaqMl3zEhGpJLsdMY08zDeLuSv4pgdpRAHmyEwJInOHzYM/G76Ku1pJOd4XGUlbtNKVGpn+63fzkEVEZ05OEqrJZti3KrUapPpPYXQ8nAU3aMUajyAVMWMcDxfnnIVDoS2OlUix3nyLLYqffkVlhyDK02kpg5Lmrzi+AyMZDvplyrdWR2OmLzCnardqnXogidgrQH2vA6YoIornNgrgYFnvy2G7AJdy8FiPKvztHS55S+V1Ggls2cvVeOlR24/iU25zj2IcXe8grQ54pMcCTKo0hbr3vgueoDF5PJPWwK9MepveBJyM+3KAMz5QWOa6ZlL41duVH3KaLAPGtYUoo00V2LiMJSCKvHShrAEP4xiSrQuaFTm5xPYXCd8q5QKjVQ+J8mVogr/5ZwdUnnG8kps1RRkchqccZp/I5lFaA4/XxeCdq1gmS1OVfSGrYiRravCHpS++vfuZdnowdDYxjDxNRgc8slUfysQzzT9+4qYEeZYGi8IajtSkGZ8U5cFIcrPJu+OVrYCiD6jRrXK0hIGlld87TFLy7U1AUc8bLhUaSYzhI7UYJkLiShG0COaEUmgyEAguuUNNHKvzmQNTr9JrpAyYlndQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(260925021911599003)(260925021311599003)(261028144727099003)(260925022911599003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(261026140227099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RTR6dngwV09peVZMaGdLRlY1WW1qYUFtVzRZWDRiMS9FRDJGbmxNcTJFWUt6?=
 =?utf-8?B?OU1FUlFxcDZ6dU9WbFBrMTRrbmRwZHAzRGc4c1lxNU93NVhLRFBiSHlTU05q?=
 =?utf-8?B?VVZmbkt6Q0pYUis2dGF6L09RUEZITU5JQWF0SlZBZzZDMDUvNmQzSFcwRWdi?=
 =?utf-8?B?VjJ0WXJiQ3U4eG5nRXhpdjNObGYyMU5MZDN3TW1YSFJMZGRrazFnSVZpczA5?=
 =?utf-8?B?YlRyaHN1S1doV1l3ak1UZHYzQlZGUnlKMC9weExzcnMydHpxK2VVZ2xwTTdt?=
 =?utf-8?B?ekpGa3RjYzYzUFNxTlNkU1NSZ244VExxbTN6dkRHRjA3WDNmelV2dUw2andN?=
 =?utf-8?B?dk9FTjhrT1UvTWw1UXR1eXJkUU00OVNTaG5rYWQvTnkvR09xNlZ5TERIdVBp?=
 =?utf-8?B?TnpzVFhvWTh5SHc3SFBaQkNQWDFmZk5GRzdTcHVqTEpNTW01YlNmWXorU3I1?=
 =?utf-8?B?ejFpZ3dsWlFaOTFjek9nVHVtQ2RJeXZCTkFMbmhTTkVkNG1KUU9wTGM2R3dt?=
 =?utf-8?B?RUlDdWNVZTVyUDU4MU90bjZZQXRGNDF3elFNTFJ5R2pnTkFLSllxL2JBcTQ3?=
 =?utf-8?B?MU0rY3MxcDVOT3lQRVA4ZlhLUjRuaS95R0FmU2VubTZwWkxod0JJK3JhSXVW?=
 =?utf-8?B?ZnN1Tk5nVUhUTXI0VGpkdVI5UGdwVE5GV2dsNjZ1MEw3SXh3TEgwQW1kbUVT?=
 =?utf-8?B?U2lJVFpKZUVkL3RHUTA3TFRTN3oycHRPOHR5SUNDYk1JTTBidVZtblJEc2w2?=
 =?utf-8?B?TGpweUZVamNlcWpGMTY1eVAwQVJrY04yb01sNlpZdUNuWEViY1VpbEF0dE05?=
 =?utf-8?B?UlJUVEdmNlVTQU1OV0ZKTE82Qm1KNmd0cW00RTBwUzhvWDcyOGJGdFN6MFBv?=
 =?utf-8?B?NnhEMHBUQ2tEbE9qR2NCNGlnc0NpbGI0VUlNUXRrRXRTVTFrVzBqR2d0OW1R?=
 =?utf-8?B?TXpqSitZRCtCYnhJQWdaOGxPNkY2RlVOTDdlMGNTSTBDd2ZheTJsZTU5THZY?=
 =?utf-8?B?OE9BeDdVOFNOMnlrZVdGckhDZnppcHZxQXozN25CYkVSdkZTT01Qc2ZxSlU4?=
 =?utf-8?B?VENLTDM2WWxoY1o3Ry90UVBZdmF2L3R3WXVhRndQVFhlUEFuZWI4MFM5TWlC?=
 =?utf-8?B?ME9WZytoSW50TG1RTitrbFBVUjhXc041US81b2cyOSs1UFRmcGJsZ05OOEoy?=
 =?utf-8?B?alpPbUdYOVIzT0x5UEUxU1dGV2tMVFJmcVBpOEpKMFIyS2g4MTk4M2tGV2dv?=
 =?utf-8?B?dVdFS0Vyc1JielpSdnFOeDhPMTRpeHdSdTMwYVNzTUpXdjA2MlJoWWN1U2Qz?=
 =?utf-8?B?bnhPM2pFQTJteVBQc3NURjdEOEJpZCtLODRKaGVZRy9MTjVvb1JTZTM4Zks0?=
 =?utf-8?B?dW1INWtDMGpoM1dBSUJ0N2xpcXdyMGZmOFJ6QXRsckJvRUZjOGdVbisrUFNB?=
 =?utf-8?B?dlFuUWZkQ2kwaVJZNlhDM2lGWTVVODNoSXpsVnYyVEtqQWVJelAvcTZMdUxl?=
 =?utf-8?B?bisveExpR0JJZlowbm53VUFWQnR3S3NZRGcvM0p3K3ErMDB3akNVWENleVpO?=
 =?utf-8?B?OUZhVzlOaXBPdWJENFNCeFNpbm9uVkMvZEtnWnplRXBVNUxKOWJTMGpuMUVW?=
 =?utf-8?B?ZHRBNWRDU3k1R1IwZzVnbi9Nem15N0ord0lnVE5FQldSd0NMczZLRHZrS0M4?=
 =?utf-8?B?bmNvalRLTUVTRGRVbTZzRXdQL2ljc040bGxsTXEyUWgvQ1c3RXJ1cTM2bHlY?=
 =?utf-8?B?NGRmR29jdTgzRi8vUjVrSmJ2S1hYUnJFa2lZeG5QZjlXTE5YRVFWUDdnN0tE?=
 =?utf-8?B?S3RMQ3VqeDJLd0Z0ck5nY3VNTXRubktIdzJBVzZQc2xITmN0Um85MnRkZHUx?=
 =?utf-8?B?VmxmTmxBKzhLcTQyK040MXVSM2Zrd0FPcmRmWTNlNkJGWDFiRXIzN3BrTEVi?=
 =?utf-8?B?OG1xVDVWSktOSUd2KzAyRzRBUkcyZDUybTN0R1E4c3NaTTBLdkx3WHdISXdW?=
 =?utf-8?B?dURBNXAvNWtwSGhYV2laQzgvSmY4ZEtoVERKZmdZYVhibG5IRnlVemxJSjdB?=
 =?utf-8?B?cXR2RDJCRDdpNTV1MVhtY2xKOHB4MEdtM2l5SnpCakNQUFcvWDBYRUp4c1hL?=
 =?utf-8?B?Z08vanc2UlZzbi9ZNk4xcHIxeDN2R0x5WmJsZE1uTDFJRnM0dVFlQlQ5bzFM?=
 =?utf-8?B?Tk1NN3ZHd1p0VzQ5dHRJVnkvM3VBQ1gyTkRFcndNd0s5SDJCQ0RlYWYrNjBn?=
 =?utf-8?B?T0M4WHJOUHBNVnZxSXY3bnN4K0Uvb2xqTWNHS3VOelVOazRoYTF0WVBYVHI4?=
 =?utf-8?B?enZCbWVyekNLRlF0RjFEUlVqcWNJRWthczB5WDNORlJkb0tnT2F5dDA2UFYw?=
 =?utf-8?Q?QgepTuSG3d2MERYc=3D?=
X-Exchange-RoutingPolicyChecked: Wd3eqHfJA5JxVZ9YoRhDCq/priY80jE5TyBqC7+Xb/y7cl62TI9Rm8fUaRlVyid3uNn0he6kU4BgzRzka84kcLZDh7r0+gQTIFeq/ucP5NGPlN88lCK6LaZAxf8s/t8CcKdkJCdxsHmGeX9KGJAet3uruzjYkQBHZXv74jZkdj0cEBPLxEA/fWiPNPqWf2C3ZMXE4FVJPX5yh17++st0pLa/wIEO/kRzDvdHYx3okkMKQrpedzDLOm7/DqGVdR3ZkryD90KEvf5dsKySW6DjTYEV+ua3caBKGa0zB7mAkG6gz5Ir93zjlUQxjdxJkfjVDnaSFP74GGKHmCAm/3Js7Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: ef71a021-5374-4f74-d63a-08df5cfbb8db
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:40:31.8841 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pwsbxaxo5qM07/UQKkioRUNt5MK5ya3T8rvhKQDop5Pq/jCJwA/WC8hbjRUVtxhMpfqpE/gcE1dx65Y6hTlMCyaZoCy5YF6qEmy4a8dIyew=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4813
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on czw [2026-gru-17 17:44:06 +0100]:
> Add the VF2PF_QUERY_BAD_PAGES relay request, available from VF/PF ABI
> version 1.1, which allows the VF to query the PF for bad pages within
> its provisioned LMEM range.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v2: Change subject prefix from drm/xe/abi to drm/xe/guc (Piotr)
>     Drop TILE field (Piotr)
> ---
>  .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 84 +++++++++++++++++++
>  1 file changed, 84 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> index 6c2834613081..4519227e6d90 100644
> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> @@ -34,6 +34,10 @@
>   *
>   *  * `VF2PF_HANDSHAKE`_
>   *  * `VF2PF_QUERY_RUNTIME`_
> + *
> + * The following actions are supported from VF/PF ABI version 1.1:
> + *
> + *  * `VF2PF_QUERY_BAD_PAGES`_
>   */
>  
>  /**
> @@ -174,6 +178,86 @@
>  #define VF2PF_QUERY_RUNTIME_RESPONSE_DATAn_REG_OFFSETx	GUC_HXG_RESPONSE_MSG_n_DATAn
>  #define VF2PF_QUERY_RUNTIME_RESPONSE_DATAn_REG_VALUEx	GUC_HXG_RESPONSE_MSG_n_DATAn
>  
> +/**
> + * DOC: VF2PF_QUERY_BAD_PAGES
> + *
> + * This `Relay Message`_ is used by the VF to query bad pages within its
> + * assigned LMEM range.
> + *
> + * Bad pages are LMEM pages that were found to be faulty and shall not be used.
> + * The PF driver owns the information about all bad pages and, for the LMEM
> + * range provisioned to the VF, reports them as 0-based page offsets @VF_PFN
> + * within that range, so the VF driver can avoid allocating those pages.
> + * The @VF_PFN is always in 4K page units.
> + *
> + * The bad pages are reported for the LMEM of the tile associated with the GuC
> + * that relays this message.

Nit:
I would suggest perhaps mentioning that this is expected to be sent via the primary GuC on tile
 - since a single tile can have more than one GuC

> + *
> + * The VF driver may only initiate the query sequence and indicate in the @START
> + * field the starting index of the next requested bad page from the list
> + * maintained by the PF driver.
> + *
> + * In the response, the PF driver will return @COUNT bad page PFNs, one per
> + * dword, along with the number of entries that were not included (@REMAINING).
> + * If @REMAINING is non-zero, the VF driver shall send another request with
> + * @START advanced by the number of already received entries.
> + *
> + * The VF driver can use @LIMIT field to limit number of returned entries.
> + * If @LIMIT is unset then PF decides about number of returned entries.
> + *
> + * This message definition is supported from ABI version 1.1.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = **LIMIT** - limit number of returned entries         |
> + *  |   |       | (use zero to not enforce any limits on the response)         |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES` = 0x0200  |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 1 |  31:0 | DATA1 = **START** - index of the first requested entry       |
> + *  +---+-------+--------------------------------------------------------------+
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  27:0 | DATA0 = **COUNT** - number of entries included in response   |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 1 |  31:0 | DATA1 = **REMAINING** - number of remaining entries          |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of bad page [START] (0-based offset |
> + *  |   |       | within the LMEM range assigned to the VF)                    |
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   |       |                                                              |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | n |  31:0 | DATAn = **VF_PFN** - PFN of bad page [START + x]             |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES		0x0200u
> +
> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN		2u
> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT	GUC_HXG_REQUEST_MSG_0_DATA0
> +#define   VF2PF_QUERY_BAD_PAGES_NO_LIMIT		0u
> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START	GUC_HXG_REQUEST_MSG_n_DATAn
> +
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN	(GUC_HXG_MSG_MIN_LEN + 1u)
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MAX_LEN	\
> +		(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + VF2PF_QUERY_BAD_PAGES_MAX_COUNT)
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT	GUC_HXG_RESPONSE_MSG_0_DATA0
> +#define   VF2PF_QUERY_BAD_PAGES_MIN_COUNT		0
> +#define   VF2PF_QUERY_BAD_PAGES_MAX_COUNT		\
> +		(GUC_RELAY_MSG_MAX_LEN - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN)
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_DATAn_VF_PFNx	GUC_HXG_RESPONSE_MSG_n_DATAn
> +
>  /**
>   * DOC: GuC Relay Debug Actions
>   *
> -- 
> 2.43.0

One comment above.
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>


-- 
