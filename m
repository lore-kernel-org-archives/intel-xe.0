Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A2B606A32E
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 13:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KI7bLlPm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 288BA10F15D;
	Fri, 18 Dec 2026 13:25:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B6D910F15D
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 13:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797600309; x=1829136309;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=mis3l0QK9Q/o5x+oRdsT+FyGeRyEx3hbTLeBUomcERI=;
 b=KI7bLlPmvTnhLBQvFbSpxVDvbjAchhHZrGPrOXKe02nETcM4ByHlXWYo
 PPTYJCz8jSdnJxGM74y6+bb4v19WuTz/hGWBDCnXLaEmeizdAon/Eu3Nj
 QMFAEOrxAaL1qVLhqw7CLJGIRnkt1DiazCCsYAOTFB+3+NazHPO29oMs2
 OEw6oZ3SR9FIcFKuqtDptXb1Z+lY6aZRVyrbme3J5FUQmrNyfjVRnIxTy
 iotyCCG9z6JSFPctr4xGUNp93aaxnxhlzFxDoThjCpmoqmFjUJ4kb4ZXN
 ON1ExotL0XIEOk/GEQ5lRcc5zidDcdjzpVIn5swRNhkUcvoZBr6gZuVsN g==;
X-CSE-ConnectionGUID: uvnCrKN/Q8KLAl5pLPWo/w==
X-CSE-MsgGUID: YW+h5rYsR6SIxT7C/4hTSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6678233"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6678233"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:25:09 -0800
X-CSE-ConnectionGUID: CiNmSQprSqmfq9cueyEV/g==
X-CSE-MsgGUID: 5/x15uAJSkCN1YL+0WpRmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18027551"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:25:09 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 05:25:08 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 05:25:08 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.69) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 05:25:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QKOvx8vE/3BH++NPLLCDZwN+98oosa2z6SnYrznjj7hcpHsssH36GfOsQy4h4shQyk7SdQuCmuF3j1SYMWKJQH4Nr2ygTaffzPSAkb6RvSerPdTYqgLYeUmwgzBN8mAedXWcUtjgTJQ3TBcoDGbxWjyzYEXM2nSoDJH5QnqhGa6RX/b/LeZITqN7Zj1Ex+S17o5hVSsHMmpdGaYoKN/HHYGzbmLCbcKEhCVqgNLKSHRhU8mGF7mjfRlzQloMy01n3DaU2/+e5hanLJxTxS5xh/8wZukPj3UG/TwBm9CrfJm7MF7T9waZ1A9DOfuGLJxKa0XsmCvyf0LD9pRVjPZbsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mis3l0QK9Q/o5x+oRdsT+FyGeRyEx3hbTLeBUomcERI=;
 b=EJswLdnda1mNLEDJJefh7pKsRAQe1ffmqf2BQaVCUadwDen/mUWV99yenPGo5kMeybdg8TE+Oecy5hN31F2kXsMghD1Cz6YmZyMciLWTy4usWNde6k+xeHqB3jGScGum/GcEa89fzu6QcfAYvp2p3Wlmei7g55JVEUXj+5Ri6R0zIq2viOQXKFVnyY8oc3AgvGuDYY0pGp7gNDZN2qrwPOFLw16AOKxqrT+68KefcpD2CfZdcT6NOHetat1vTAS49QFd7hvN4bxVufHAi6G3LoMaSJf6z1auqgeHDP/AQx0stM1n/DTGPR4anoJUUHNf9MFLbOkAB8kh5WOtLqXG+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LY0PR11MB972267.namprd11.prod.outlook.com (2603:10b6:404:225::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 13:25:06 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 13:25:06 +0000
Date: Fri, 18 Dec 2026 14:25:01 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 6/9] drm/xe/guc: Stop the relay worker on device
 teardown
Message-ID: <20261218132501.bkpqgvvb4odip5ki@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-7-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217164428.4126895-7-lukasz.laguna@intel.com>
X-ClientProxiedBy: TL2P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::19) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LY0PR11MB972267:EE_
X-MS-Office365-Filtering-Correlation-Id: df121ae5-1b33-475e-fcd4-08df5d0a54b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|56012099006|4143699003|11063799006|5023799004|6133799003|18002099003|22082099003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|261022075727099003|261021135927099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: OONm3XdeBwfLzqjuKVO41lBRi4rQjdTYYTw5EyNBh3IhvV2Uf9HUnTzSGd0NZVwNnCQPSL6FOV/maVRZ/kp7tSuPuJoPQG4fOr5rrwlgR8u6wLfeobl+JS9kVq7yBUhmsP0n93kHlSJsYzYCfv8MHUaQyKYGK9qbFzlO8sEsrsSzOw5xlFCVbtp7bqIs7o/+wIfe5Afr3WwXavAhBPA4f8wn4vUT9SORtrZMqCaZUdokJJCTr9KWalxVabOOwYnU5EsLCetzv8IvrPmuThltAKReLMKX/wVKKRrk1r9otAQTxheimslz6fmY0GefpWLmyeoC0Uj1CedUoMXYlo5kJ3rfSuhIGtZNNgNZ9qP+UfjXuI0JfapnKl8Cqo6xkufWbnmhusZonMJD/fSf2BXdIM78lOH0C0K/KTwGXPV1uWPbdezcpsTuKKK3GPm6JSLOzvl7pMm/72C9HFHcR476/sgFUmpednsai5dUuaX2j8o5H+ptU3OHkE6970YIfkoEbqOvvLzzXTJ9sesnXc5iI43hsiEvnO5uTVHG+R8/oiKeRnysv6Rbdo4boAOerjZ5tYLDPDVw9tBAr09onAQBOEgD55qPXCMAhooyzuVxlZkrFmg38+KvvJrwFO1cQ/QaGrO0GmTWkJjxDtCL7d1XuMhe8fEpkX7U6cFcfsdEzO8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(261022075727099003)(261021135927099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RGNEZzZSSmZEMnM3bmw4Tnh4N1lLN3pXZEtDTW95RUJha0llT2dUVW1BeUtP?=
 =?utf-8?B?TFNGVWg1L2llUmJsZ2hIOHpSU1NEK25lNFNTTmZhL3RCQ1lscDZwZDhKVWxn?=
 =?utf-8?B?Zjc0eWJNQXl4NitodG1QeGt3N3MzZjV6UkFtaE95K1cwTiswOEJWdUwyMHRs?=
 =?utf-8?B?ejdsS3Vudk1QMWlCVnh5WkxGN2RyL0FxdDBCY1BsZXdia0NnOXlobWxxQlpC?=
 =?utf-8?B?UzhhZ1M2aCt4N1JEVm5ZYnVRRmZpVmlxOVVoYnB5eVJqZm50WDlpczZqeUM4?=
 =?utf-8?B?dnJ1Ly8rSVlqZ09aaGtyS2JTQkdnRWhzUkIzbmpIYUorTnpzaGU2NDJWUzh0?=
 =?utf-8?B?Q3lMSXZwYm9wYzIrT0dKeWhqbklYeXlaM083K2ZCK1BhamlCUUVWQnB1L3Mv?=
 =?utf-8?B?T2puRUdhWUw0N2I1ODNFMUtwdjlsSU96bHYrY2lhSEUzbjArcDZNdEV2aE94?=
 =?utf-8?B?Z1A1bWlScUxFYmxHUWMvemxUaUEvc1dUMm9naSs5QlJPSUVwVk1CS2lBenph?=
 =?utf-8?B?TllDOU9makxocnJNN1BDZk5od3dRNllkOU1FNGtxd0phQ3BQanhCRmlPdFUz?=
 =?utf-8?B?NFpROVZBeDlyeC9GM2VjdVJ3dkhKcU4vNHNCa2xkS25oVXMwcTBud0dBVlQx?=
 =?utf-8?B?MFRkYjY2Wll4UTcyWW9pSTRYUG51bFZ1TXdUM2I3V0dWeHJzK05zV25hOUlU?=
 =?utf-8?B?YTVBY1J5b2FUQkdyQW1WRVgyS054bnVabFRqaGVzQ0hPRWZ3bXZZSUdUYVBj?=
 =?utf-8?B?ckRwNzR2STY2bEEwTEI0a3dwQTRtNGhtSlgyeE1LMnFHNmVvNVlDTUZqTWlX?=
 =?utf-8?B?QjlwR3RwVWZsU1hhc25hemJNUUZITTd5dEtUQ0NtZS9QSTlFTktQeUlzV3kr?=
 =?utf-8?B?aWtyQjhLMWduSjVGSGhTUUU0MXVhSnVNMWdrS1BDbUlVbFlOTXVpUGN4SnJt?=
 =?utf-8?B?MUlHTTVqb3hkc3I0UkVIYy8xK3pSOGpsaDVpcDVITUxTUEN0ZUZXd2taOUdW?=
 =?utf-8?B?K2FSb2JyVW5GMW5TMnNtazlsWGU3dE1lalFtRzlsYjk0WWdrclBFRC96VDZ6?=
 =?utf-8?B?YzVCMWJTTXZYMWtCNFpJdXNsTHliNmdXeXpYWUFhOUFYNm1GMWxTeGNXUjVK?=
 =?utf-8?B?RmxZUWxuRlJrODhSM1d5SUQ4QnpiSCt4SDJVWVpkOHY4NktsQXVpR2FDMmlL?=
 =?utf-8?B?YUgrWUhQUGZ2cWF3ek1TazNKbzVEL3k1WnNmSTVsajIxKzZvcGtvdFBrZVQ4?=
 =?utf-8?B?QjI0ZExCWDRaV3UySy9JeXFFd0tnUy9td1g4MnNIUjJ2Rkc4TytpOG1MWGFF?=
 =?utf-8?B?RVZvNVBSMUVGd3c5RUQyZm5TWjBvMmJic0xzWTY0OUpjVTlEa1JNdlMybXpW?=
 =?utf-8?B?dEE4dUdONjgraU5aeWVzeDRIVUFoOFpxVit0WEZhYlZvTjNRYUx1dDRUS25Y?=
 =?utf-8?B?TlFVVGZMMjZDenFQS21TcXU1bGlrSWZCcEZUTjdvUlp0b3V2REI0RFVETnBU?=
 =?utf-8?B?OEQzOWN0dDU3d1g4L0tBMmhpUVd5S0RMTjdudHVTOFNGemVubmlGVGlhcEgx?=
 =?utf-8?B?THFzZ0VzQWc5bXhWbjF1V3QrTTBiNVpsYWtUQThHU2d0S0RhS1N0blFOVnRw?=
 =?utf-8?B?TVdvUkp5Z3duc0tNMmFrMUF2cnkvTlVBQlJLR3JmZ0x2Y0RBLy83VjlRZFh5?=
 =?utf-8?B?aDlYOWlsanNSUVNEV29wL2V5cDhPa0JJc3FwcVZUVVhMSGtmdXRyN3d4V0oy?=
 =?utf-8?B?bEtSU1dkVWRFNFozUmhtdkFrbjVZL3ByNXozVXpDNkxGeEY1ODlGdno0QjBj?=
 =?utf-8?B?cnZINXdHRlVnWnJiRkxGS2J0cTVHbUtUQTAzeFVxYzR2M2J1NU9xT1hiZXBW?=
 =?utf-8?B?QUNhRkQvNld0OG5QWmJXbWtkdFdUY0xqYkszY0g3NEh1aEd4T3FZSjdIRUZo?=
 =?utf-8?B?M3FpcG5CdHo1VUwvRXRrU2NEb2cxMVoxNzhUK1UxcUdNWUx4NFl5VmZaYzcz?=
 =?utf-8?B?NTRvbFltQjVsSVlvT1JuamFkK3BqcHZiTjM0eVNmakFSYUpHNVE4NTFsbTgr?=
 =?utf-8?B?WTgvSnJ4aDVrbmpMb0h3Q3MybmRaeHhFOGtDN0VqSXNjRGZJaWlaYmZEYnBV?=
 =?utf-8?B?ZDNYRGgvWHVZcVRnODl0R1Y5MmJHUC9oc3ZlWEptbjhWbk55MTF2TnpXRVQy?=
 =?utf-8?B?M0hhY2M2ZHZVNWlqM3MweUdKODNsdmcxOHZkdVYvMHhvcjk1NDM1UGpObGRQ?=
 =?utf-8?B?SC91QmlDb3loaWtOeGgxSWdtRHNqVWRBaEk0M01TalRuZEFZK29ra0kxbXZG?=
 =?utf-8?B?OTgxSlB3UjF0MEFMalpPZzBJTDhoSHByQjJNZlB5UWZwOG82dkhXa1paa3J3?=
 =?utf-8?Q?ml/ABguRJQZmXUlU=3D?=
X-Exchange-RoutingPolicyChecked: DzsnC/yQSUrK63xqPBA8QCjQBAjf2TqdJlbwJlx12JDzYK7R8HyHXEX7/qX7fmpw33o/rDCRqImS+OgD96rNJcDESEFwlX5/2Il3jcvzFuigoPNvsiBx8CxnYZESeLbeG6HHDRvBODtDzkEQqglpidVGLVQt7wFdRdRwn1y9RNWTor8N2iK1yo2/5HBBZ3w0UkRrQiZKN/Zw9sE6MVkEkDg8Zeb/qNsYCW54HMiEETpPbUFVQhn+suHB3IIpLAV80dQkxoz4TTx3+hTlLjtxbaAfIFyx18zsIxpWrpD2Nbfhz7RHbnPrdgrmUFKkbWsgX9900OuYIenVnEcKAKix5A==
X-MS-Exchange-CrossTenant-Network-Message-Id: df121ae5-1b33-475e-fcd4-08df5d0a54b7
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:25:06.4810 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Okp8Jsd2Q88CGEcQCH9og48TsnZ2ud2iuzPUagNLELEXYlNoPTpjsfkX7J7a2MxJdRp4+mdqSQ50p8yOxNeOTi+Ruv1bHL3Je072GCill04=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB972267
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

Lukasz Laguna <lukasz.laguna@intel.com> wrote on czw [2026-gru-17 17:44:09 +0100]:
> Incoming relay actions are handled by the relay worker, but nothing
> stops it during the device teardown. The worker runs on the SR-IOV
> workqueue, which is only drained in fini_sriov(), one of the last drmm
> actions. A queued action may therefore be handled after other drmm
> managed resources, used by the action handlers, were already released.
> 
> Add a devm action that disables the worker and releases all pending
> incoming transactions. It is registered before the CT, so it runs after
> the CT is disabled, when no new incoming actions can be queued, and
> before any drmm cleanup.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>

This fixes a pre-existing bug on the PF path as well, so please add:
Fixes: 811fe9f556fc ("drm/xe/guc: Introduce Relay Communication for SR-IOV")
and consider moving this patch to the beginning of the series so it can be
backported cleanly without pulling in the rest.

> ---
>  drivers/gpu/drm/xe/xe_guc_relay.c | 20 +++++++++++++++++++-
>  1 file changed, 19 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
> index e528d95ba7fe..b37f71cf4a57 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -5,6 +5,7 @@
>  
>  #include <linux/bitfield.h>
>  #include <linux/delay.h>
> +#include <linux/device.h>
>  #include <linux/error-injection.h>
>  
>  #include <drm/drm_managed.h>
> @@ -34,6 +35,7 @@
>  #define RELAY_TIMEOUT_MSEC	(2500)
>  
>  static void relays_worker_fn(struct work_struct *w);
> +static void relay_fini_worker(void *arg);
>  
>  static struct xe_guc *relay_to_guc(struct xe_guc_relay *relay)
>  {
> @@ -366,7 +368,12 @@ int xe_guc_relay_init(struct xe_guc_relay *relay)
>  
>  	relay_debug(relay, "using mempool with %d elements\n", relay->pool.min_nr);
>  
> -	return drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
> +	err = drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
> +	if (err)
> +		return err;
> +
> +	/* stop the worker after CT is disabled, but before drmm cleanup */
> +	return devm_add_action_or_reset(xe->drm.dev, relay_fini_worker, relay);
>  }


One question on the teardown ordering: devm actions run only after
xe_pci_remove() -> xe_device_remove() finishes. That means CT and
relay->worker remain active while xe_device_remove() executes
xe_device_force_wake_stop() and xe_bo_pci_dev_remove_all(). Once patch 7
hooks up PF2VF_OFFLINE_PAGE, can an incoming request race with BO eviction /
stopped forcewake in xe_device_remove(), or should the relay worker / CT also
be stopped earlier on device removal?

Thanks,
Piotr

>  ALLOW_ERROR_INJECTION(xe_guc_relay_init, ERRNO); /* See xe_pci_probe() */
>  
> @@ -806,6 +813,17 @@ static void relays_worker_fn(struct work_struct *w)
>  		relay_kick_worker(relay);
>  }
>  
> +static void relay_fini_worker(void *arg)
> +{
> +	struct xe_guc_relay *relay = arg;
> +	struct relay_transaction *txn;
> +
> +	disable_work_sync(&relay->worker);
> +
> +	while ((txn = relay_dequeue_transaction(relay)))
> +		relay_release_transaction(relay, txn);
> +}
> +
>  static int relay_queue_action_msg(struct xe_guc_relay *relay, u32 origin, u32 rid,
>  				  const u32 *msg, u32 len)
>  {
> -- 
> 2.43.0
> 

-- 
