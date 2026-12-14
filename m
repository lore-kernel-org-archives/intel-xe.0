Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B9A606A32F
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 13:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lhSJUZeZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8108A10E675;
	Mon, 14 Dec 2026 13:47:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1A7310E675
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 13:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797256026; x=1828792026;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=tUUGRUeZMS8cDQt/XueTJ8d2KH1033mSwtAy8N1Pm4M=;
 b=lhSJUZeZE9LpKi+otoxYpqPuJDzP5KDc0rtOyZ1DI50Y9MWC19W1LtjD
 52KiTiZj5x0cDlow+o50RlZWPm27gi2KEveKeYGS0/f+PTgiUGAhr1euZ
 8FjQmbOieFlSlLSQUugGiDZVikSH2+J0iglROZc/lOOYWn5uO8C7d0ECS
 JqG9u264sNHZpBwscalFMvRb4UEFnQ2NXvlOBfQ/BlcSo/0y04+XHBvEB
 qduDPfKNTnC+ZDLcLmTiQP8TynTb5Z+WfRV4DJpJbUpmw17d+tLqtpEq3
 DXJDN7lBy+ZUeIuffTH0hDGoOvWxypqZJ9/oscZhUOs92rqAXiotXbSaC g==;
X-CSE-ConnectionGUID: GBaFo7IPQJ+LMkGh51ZBlQ==
X-CSE-MsgGUID: aRaBaMdWRCWUUceQkzcjzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="131392"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="131392"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 05:47:06 -0800
X-CSE-ConnectionGUID: DA/vbJgHSWujgpeFPXiSPA==
X-CSE-MsgGUID: gjg4bCIcTiW7jzNgkL7chg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="18375068"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 05:47:05 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 05:47:05 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 05:47:05 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.51) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 05:47:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LQJj0TNp+TuLSvIv2gLDIUSQEQzUiQcU1t++97QKqevkvQHOIASEzetHrWRPb7w1MLy+OJ6+ZoKKDDRlnsUj3GEKcrV/c9GOUqMws4pz4H8ntR1hwxhc9Kz24R4UKoPPfEHO5XtLvUE5NqznKoNKtrI0HOP8TXuEYHseMsmdiCbF4BRNMN4yzHJfCTmDqWTa0xwBoPDcI1jHtD9ozvNBwn0h4gl4z9QxlsvaATOjO2TKachkThVTHBY+mNVGz0YcbJzzw9kgLFnHezdonyzF5lVkkUOiK9JDgJ1M+8pERyCD/9kWhAULItE1MRO3sT5UbGofS7/cmgi/1cwZPU3o7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/S5DRcHObKtEUrph2vcRjb3l8qRTrFRmgbLEyTaXJMk=;
 b=La9e8/uSM8nBfUGcbHG81az4jigOeQ69ZoJs+yw9qdKb8pTdWpm+EITLVEv5ZZ7hjs+ET0OZbR2cLDEEV/Y2/bMUhx6h+50GKXLpCf+Wyxy68HcBvA8uIFoIRdpWUjOuGLuszFZFoTaZB9OktmKrem4AoV+qRPK46zTBS8tAOSeVsHrxflyojC511/g3jPVip1fqW5jtfAVfqmDSxz8koJDSnAQPxG+Qgzzy0neV2lWKBbMv96OgTzocKPjM4mdt8pW+yylugBGVp3R5xEMVz0EcTTyuPUvyUNkYcq1lBvZ5F8uPesgslI9tHaQtUwv/gJFzEk961TlL2U7nGLjjjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SA1PR11MB9635.namprd11.prod.outlook.com (2603:10b6:806:4dc::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 13:47:02 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 13:47:02 +0000
Date: Mon, 14 Dec 2026 14:46:57 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH 5/7] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
Message-ID: <20261214134657.qds7biitpnyb6y4d@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
 <20261211101318.3556727-6-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211101318.3556727-6-lukasz.laguna@intel.com>
X-ClientProxiedBy: TL2P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::16) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SA1PR11MB9635:EE_
X-MS-Office365-Filtering-Correlation-Id: b5cbaa66-bae4-4b84-ae10-08df59e8bb9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026140227099003|261022113327099003|261026121527099003|261022075727099003|261022105027099003|261009221227099003|261009223027099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: LTfhHzeYHggpEXtcqdUsPH1TUTNisMUGK34quBYzhvfjnBaLuudA7Y7687II0/K8agOn0UczWmgBnE1mfC6bDBI8iDIKoJqWCSGduK+F+/FgAX8EdYFsymXZNm1yEa0eAIRNVedwfYbom9n8A7tWAa2V97VUxxRyyDqCe65BpGXBZI1KqbqSHY/fGIb3sdd9jXgw5+QIxomQ5iTIhrgjN66KWCRnMvAIzcxrB88qUsJWm2c6zE1glDEitkfVbXwaLcicTIdCeNsLd4K9u8Hi/tK2xIYmQsmFHrV6QxJWnmPliNe92l6XGFFnxE1xZxR98lk4qtC7D1L8AKTv2hLEKa2lzzZWHVWgLSD7wvzYLW1LCcnRDDLVAcucHh6L57spfyDM6GqC/wfCfa6zpkaMh7X2+uoH7DWS76qg1ipvzWWBxoO3XdrpTWH9/2voQXANNrh0XbPGm3PEH9PtrGex/kfE1RtKgI17IuxuvDlUkUOEmcUW4gAoDLtoo+OBX9vasT3lZy3iQMg9RjK+ZFHD0qC32gKEz8avYHUatYwXajU5iRmlUomAO+8eeISyeG69fWlyMrFyBblSTb5hSn4bEqdtbakK4bbWrOgav/q04Rc7oi2Uq6IfIexbK2O6JiQPmqEOrH/QZpnx/nQniYr/VV4iHlhNJFhqlgcRfMzwcL0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022113327099003)(261026121527099003)(261022075727099003)(261022105027099003)(261009221227099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MFlGSEdpUC81SHdxTCsyaTlzNXljNnJRVzRBODRMNGpjcnErYVJmQ2VneDhw?=
 =?utf-8?B?MStLS1hSOXZOTXlRcVk1WjJ6UmRJRUYwVlVGVFZTQnhTc3o2OExYVUhVcXYr?=
 =?utf-8?B?RHBxdTN5TnFCQ25lak01R3NNbUVoekYra0JsYUZqU3ZOUU5YK1lQdlIyVEk5?=
 =?utf-8?B?dUFpUUIrcWFaYVNzQlFteE5KRDNmN1V6U3RrbG9hOTBQZlQ2enVmUkpTU0xt?=
 =?utf-8?B?OXdMT0N2em50M1BLaVpHYldCdVA0YXBzK0QvYmhQckJicmNscVdyclpVTU8w?=
 =?utf-8?B?Q2ZXV0laNUh6VjJRZWQ0aTN0UGpMakJTamIxRE9DclZmZURrWmszQTdKV00z?=
 =?utf-8?B?ZFMybEtwUTFKLzZYUCtnbEZEbGt5aU1OTnc3Z1FFeE5aazA5bVQ3ZU9GOU56?=
 =?utf-8?B?ZDVuR1MwV0MxQm5zb1BydU9lVjc3QUpoUzVBcHZPNkpkTFNqZWkrd3BOaHBM?=
 =?utf-8?B?cVRDWmlSRTRDUlcrcGxmVlRZTXIzYXVCREwyRWJyc0NZK0d4cmw5QVZidGsw?=
 =?utf-8?B?ODFhY0xtRDhjR04wL2syL2FXZjdrVlpsWlJtcFAxc1U2RHVrYzZzTXVFbmo2?=
 =?utf-8?B?Vm5aSGFub2xsYWV2b0JHYURaL1ZFMlpnc1dyTkpHWjVaemtYMkp6Uy9hZjN2?=
 =?utf-8?B?NmlXNnVReVhPeVVFalZYR2RLTzJ4MlVEckhCMk1pcE1nVlk3WVkwNHNyc1Y1?=
 =?utf-8?B?TklUcFpXTmU0OEFWc3BiMGVUUTVZV3pXSUFab3FYR3pLekdwV2M4ZCtzaFdI?=
 =?utf-8?B?c3RDQUJ4QUd1MllVMzR3bVdsejhkbThkMVJVUklYUkNBWGw0MVpiU3NYcTcz?=
 =?utf-8?B?a0JGM1JvMmtpN21LNi8vL2NzbDVCVUV0NjlXZEVhalhaMUxkU0RXY1FCR2hB?=
 =?utf-8?B?YVRPTU05MHU5a3c3U2Vtb1UySDZDOEFGMzJ0VlBtQlM2dEJVQWdYQkw5Vnkr?=
 =?utf-8?B?YjRZRVZNY1JpeXpBd2hhSXRkT0x1YlpEY0pnUHRZWG5Qb01VazNjTjBVVTVU?=
 =?utf-8?B?cGZwM20xVGtnaXBXbjZrdEJFMXNpQmU3UGIwdy9TZGoxdnJNL2s4cXUzdUVp?=
 =?utf-8?B?aTZnc3hGOVVWVi9EVmpDRWVqTnZHK3VmTWRYWSsxQWNoZE1aSGwwbW9JV1FK?=
 =?utf-8?B?T2FCMjI1NEZLc0pEOU9XbkZUZkRPZXdXU0ZhTjdCQjA4UlQ3QkovSkFXbWJH?=
 =?utf-8?B?elR0bExtTS8rWGpieE5hUlY3d2ZmUXB0UHlFY2tQeHRjQWdRV0wzSjlhcnYv?=
 =?utf-8?B?ajhYc05YVEdFMUVwRnY1QXd6a1UxN1ZJQ05Hd29PSHFTM3dHdDVEdEZVOUx6?=
 =?utf-8?B?OC9aTys2blNkOFRkcm9OU2czVzNTck5QSVpJQ3MxTlA2VDBhdTJBTXZUTHlJ?=
 =?utf-8?B?NXBxSzN4N2JJSUluYXoyZVEvK0pJZ2NISmgzZ09RbGJzY2xiallpKzZuNkhV?=
 =?utf-8?B?NGdaeWhNTklsYnlGdkViNFpjZ08rMkZHTFduUWxYbmcva05RakV3VkUybmNj?=
 =?utf-8?B?WXA3cDhzZUQvL3ZoWFBCcUhPNHBYUkViU2x5RHhIY1dadjN2bytrSVRUVWdi?=
 =?utf-8?B?QzZ0eSs5UTBaaFdNM0t0Zlc0cnNpSzJNYkRjclYxSGJSK1ovNEdyWFVjS3JP?=
 =?utf-8?B?QnBxZjVMUnNqZVllUU0vUjgvNk9GYVNrNjR2S3NvcmlxR2tKcldvWWVPMFQx?=
 =?utf-8?B?WXVOY3kvUEpZdFJWY2dWRnVIbW5WQk1mS0VheENPbm1uTjliRWQ1NGJUY3Fj?=
 =?utf-8?B?ZDB2RDVxQlVLYTBjbWNvS3pBcFVSUDFUbjExVHliSEYwWlhEN3k1SVpnbnRC?=
 =?utf-8?B?QldKdGIvaFhWM1BFNVZheldDajlCUzFPMkFIMnFYY0VPTlZLTkNLSm1uMVFJ?=
 =?utf-8?B?NTYrNU9PeVQ3L0d0TlN2Smx2Wi9EWGRDRU1JUktBM0tMVy9OVnJIbVdQSndI?=
 =?utf-8?B?WnZ1YTJKWmxFRGtMdEtra21lcnFpdXViN3dSVzViSDM3U2Z3M3dxQy9yRS9E?=
 =?utf-8?B?UlR3ci9JdWhOa0thZW9uSWh1NzZsem4vRGZIcXRZSnplMm1MbWIrelNNUVhm?=
 =?utf-8?B?SDZCTW15WE1JTjJaSFU1YkJJMGV3NkZneDhFS25FVm91YWRPYXZYWkkrYVJP?=
 =?utf-8?B?bWlyR2tqV3dOREpQMG95S1E2NWFGeml5eXlnY2NnY3o4UitSNEVWRnk4NkVm?=
 =?utf-8?B?WnZ4bzNnc1g5dVhHd05QcWpwWGI0U2gzdmVuNEFMRm5XSHJORXM3STZGZGt4?=
 =?utf-8?B?KzhXbDFYTFc2RldaREtKSGRjcEpXK1doeVk2MCtoVEpTSjBaSURHT3RQanI3?=
 =?utf-8?B?YVJKMzJCeTlrNURBbjV0QTE4WEVYcWFIVFVlTDRYU2sxdHJBSFl3cWk2NzB2?=
 =?utf-8?Q?aQqZI3wC4Cl83aHw=3D?=
X-Exchange-RoutingPolicyChecked: MaHPNmqojP9H5UUU1wt0HsEsJGzjT6IfqdtVPprsmBcctuZTEIZum2LJf4Opjlzugcu19igLJaeWC0RsU8u7muczCuI7BxxvX63Z3zDaJLujk20Ytr2RmnKOYWoF1/nOQNiWbMY96wpGoIL6jDWh0E6jrRMqcPO06rlS2capAozGDtovuxCQDo6ZtT2TJ0LVOYwKfuXx4aB5vi6CbcAIOHxv9KexcrL9kxYx3afVKvoiGGt+BOqJ8jxEXE7FrrW+Ir1muBNLYgVq/KavNErlFI1TaY+xC/Ojw4dCDQLJ6+TyHGcrbnEpYee9qEa5s45IDyLb5/YmXB8puJcCVrgScA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b5cbaa66-bae4-4b84-ae10-08df59e8bb9d
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:47:02.7099 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CPle4yU3xdWc32e1veHMZsz/WHx4gAhBrT0WZE0Kah94cV4yuWzovitvwNI/K+otiUSON3voS3PZyC3v7P7X7/OmSqUITyQppWjdEVnFvbc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9635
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on pią [2026-gru-11 11:12:36 +0100]:
> So far the VF rejected all relay requests sent by the PF. Add a VF
> service that processes them, and use it to handle PF2VF_OFFLINE_PAGE.
> 
> On PF2VF_OFFLINE_PAGE, reserve the reported page and reply with the
> retirement status: RETIRED if the page was reserved, FAILED otherwise.
> 
> Reporting PENDING is not supported. The existing implementation doesn't
> distinguish deferred reservations and treats such pages as retired.
> Follow the same flow on the VF.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  drivers/gpu/drm/xe/Makefile                   |  1 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 58 +++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  4 ++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   | 56 ++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   | 16 +++++
>  drivers/gpu/drm/xe/xe_guc_relay.c             |  7 ++-
>  6 files changed, 139 insertions(+), 3 deletions(-)
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> 
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index b669cdb4c976..a0533d1c4583 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -176,6 +176,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \
>  xe-y += \
>  	xe_gt_sriov_vf.o \
>  	xe_gt_sriov_vf_bad_pages.o \
> +	xe_gt_sriov_vf_service.o \
>  	xe_guc_relay.o \
>  	xe_memirq.o \
>  	xe_sriov.o \
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> index dfe925e44ca4..186e35d2c948 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -135,3 +135,61 @@ void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
>  		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe), continuing without it\n",
>  				ERR_PTR(err));
>  }
> +
> +/**
> + * xe_gt_sriov_vf_bad_pages_process_request() - Handle PF2VF_OFFLINE_PAGE.
> + * @gt: the &xe_gt that received the request
> + * @msg: the PF2VF_OFFLINE_PAGE request message
> + * @msg_len: length of the request message (in dwords)
> + * @response: placeholder for the response message
> + * @resp_size: length of the response message buffer (in dwords)
> + *
> + * Reserve the bad page reported by the PF and reply with the page retirement
> + * status.
> + *
> + * This function is for VF use only.
> + *
> + * Return: length of the response message or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size)
> +{
> +	struct xe_device *xe = gt_to_xe(gt);
> +	enum guc_relay_offline_page_status status;
> +	u32 tile_id, pfn;
> +	int err;
> +
> +	/* this action is available from ABI 1.1 */
> +	if (!xe_gt_sriov_vf_is_negotiated(gt, 1, 1))
> +		return -EACCES;
> +
> +	if (unlikely(msg_len > PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
> +		return -EMSGSIZE;
> +	if (unlikely(msg_len < PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
> +		return -EPROTO;
> +	if (unlikely(resp_size < PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN))
> +		return -EINVAL;
> +
> +	if (unlikely(FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, msg[0]) ||
> +		     FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_MBZ, msg[1])))
> +		return -EPFNOSUPPORT;
> +
> +	if (unlikely(!IS_DGFX(xe)))
> +		return -EOPNOTSUPP;
> +
> +	tile_id = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_TILE, msg[1]);
> +	pfn = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_2_VF_PFN, msg[2]);
> +
> +	if (unlikely(tile_id >= xe->info.tile_count))
> +		return -EINVAL;
> +
> +	err = vf_reserve_bad_page(xe->tiles[tile_id].primary_gt, pfn);
> +	status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +		       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;

Actually, xe_ttm_vram_mgr does distinguish deferred reservations on
mgr->queued_pages (and reports them as PENDING/FAILED via
xe_ttm_vram_get_retired_pages()); it's only xe_ttm_vram_handle_addr_fault()
that returns 0 for both immediate and queued pages. Please clarify this in
the commit message

> +
> +	response[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		      FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_RESPONSE_SUCCESS) |
> +		      FIELD_PREP(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, status);
> +
> +	return PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> index c62ab3e880ad..b854970a1e54 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> @@ -6,8 +6,12 @@
>  #ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
>  #define _XE_GT_SRIOV_VF_BAD_PAGES_H_
>  
> +#include <linux/types.h>
> +
>  struct xe_gt;
>  
>  void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size);
>  
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> new file mode 100644
> index 000000000000..3a10bf4e061f
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <linux/bitfield.h>
> +
> +#include "abi/guc_relay_actions_abi.h"
> +
> +#include "xe_assert.h"
> +#include "xe_device.h"
> +#include "xe_gt_sriov_printk.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
> +#include "xe_gt_sriov_vf_service.h"
> +#include "xe_sriov.h"
> +
> +/**
> + * xe_gt_sriov_vf_service_process_request() - Process GT level SR-IOV request message from the PF.
> + * @gt: the &xe_gt that received the request
> + * @msg: request message
> + * @msg_len: length of the request message (in dwords)
> + * @response: placeholder for the response message
> + * @resp_size: length of the response message buffer (in dwords)
> + *
> + * This function processes `Relay Message`_ request from the PF.
> + *
> + * This function is for VF use only.
> + *
> + * Return: length of the response message or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					   u32 *response, u32 resp_size)
> +{
> +	u32 action, data __maybe_unused;
> +	int ret;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_assert(gt, msg_len >= GUC_HXG_MSG_MIN_LEN);
> +	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) == GUC_HXG_TYPE_REQUEST);
> +
> +	action = FIELD_GET(GUC_HXG_REQUEST_MSG_0_ACTION, msg[0]);
> +	data = FIELD_GET(GUC_HXG_REQUEST_MSG_0_DATA0, msg[0]);
> +	xe_gt_sriov_dbg_verbose(gt, "service action %#x:%u from PF\n", action, data);
> +
> +	switch (action) {
> +	case GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE:
> +		ret = xe_gt_sriov_vf_bad_pages_process_request(gt, msg, msg_len,
> +							       response, resp_size);
> +		break;
> +	default:
> +		ret = -EOPNOTSUPP;
> +		break;
> +	}
> +
> +	return ret;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> new file mode 100644
> index 000000000000..d2a0864c234e
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> @@ -0,0 +1,16 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_VF_SERVICE_H_
> +#define _XE_GT_SRIOV_VF_SERVICE_H_
> +
> +#include <linux/types.h>
> +
> +struct xe_gt;
> +
> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					   u32 *response, u32 resp_size);
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
> index e528d95ba7fe..cb390088662d 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -20,6 +20,7 @@
>  #include "xe_device_types.h"
>  #include "xe_gt_sriov_printk.h"
>  #include "xe_gt_sriov_pf_service.h"
> +#include "xe_gt_sriov_vf_service.h"
>  #include "xe_guc.h"
>  #include "xe_guc_ct.h"
>  #include "xe_guc_hxg_helpers.h"
> @@ -691,12 +692,12 @@ static int relay_action_handler(struct xe_guc_relay *relay, u32 origin,
>  	type = FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]);
>  	relay_assert(relay, guc_hxg_type_is_action(type));
>  
> -	if (IS_SRIOV_PF(relay_to_xe(relay))) {
> -		if (type == GUC_HXG_TYPE_REQUEST)
> +	if (type == GUC_HXG_TYPE_REQUEST) {
> +		if (IS_SRIOV_PF(relay_to_xe(relay)))
>  			ret = xe_gt_sriov_pf_service_process_request(gt, origin, msg, len,
>  								     response, size);
>  		else
> -			ret = -EOPNOTSUPP;
> +			ret = xe_gt_sriov_vf_service_process_request(gt, msg, len, response, size);

I'm guessing we're protected against the code being executed in native mode, but just to be safe,
I'd add IS_SRIOV_VF here.

In general, we start the worker relay on VF using this code.
We should stop relay->worker with disable_work_sync(&relay->worker) (and
free any remaining transactions queued on relay->incoming_actions) during
device/GuC teardown (devm, after CT is disabled, so before any drmm VRAM
manager cleanup runs), as well as in __fini_relay() before mempool_exit().

Thanks
Piotr

>  	} else {
>  		ret = -EOPNOTSUPP;
>  	}
> -- 
> 2.43.0
> 

-- 
