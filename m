Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64833606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 07:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=erg+hyXy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D53E10E825;
	Wed, 16 Dec 2026 07:12:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF0BC10E7BA
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 07:12:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797405121; x=1828941121;
 h=message-id:date:subject:to:references:from:in-reply-to:
 mime-version; bh=3iAulQwz6fDSZXrAV+by7gUrnGrZpZBMvGPmOKfNUKE=;
 b=erg+hyXyWFML+r8cKsphTILWIv5gOD93Rov7bWgzUaGuPtPnPrxjW+hg
 AOR+y/iSswK8/2TO8l/ay3RVCLNjoDkUG/EKqa39i0d98ZCtlgoholzzr
 bzGX9aNKYJAuzb9hT+L+fw8k5Y4uXAowe7cxUk5khTngTAOqR24UyvBBy
 JsntO+NB+xFDjeK/8jrS8wzHKQjkAcjtwzm9Qo5hUSbH180+8kLpEPJ81
 aPbRrDHfuV6PA3vrd4ZmBUtkVIT97/74on1OucFKXA6nLEPxPZMTiBv+d
 cdL81uqHdyrK0T9eMfgNA6GebQVqQQd2XqinTC1j8Nk5D+j0tGqNu6b9B A==;
X-CSE-ConnectionGUID: 9lAPPGZaS/6czTBKyZv+4g==
X-CSE-MsgGUID: vwzdO/HVRIimBq7MQ5GWOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6343186"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208,217";a="6343186"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:12:00 -0800
X-CSE-ConnectionGUID: 3JLAefdIRzqxlP4u76KIog==
X-CSE-MsgGUID: xEeHC/DLS+KmeleRSeRqTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208,217";a="8783014"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:12:01 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 23:11:59 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 23:11:59 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.35) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 23:11:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=reve3abkoi4Pv2iE7l/2+IBElqnHsEYelFSC8gaQcwYO1C1yS0f2tFdJv8g+PRZCebNEtDR0mC7Tc/+PkTScZqt5eCTCc3k1V/N2F7TmyNIG0ahVBK/HXv/OkWsVGXPmpaq86IQwTAIiGQ+t747DiPwAVmqKL7pxFlbP+vWqDyX2A/gNULee5gtaqcPYNonEx/E/K6QwLsAdqE/BNgdjZE2PEd2bduo9KRhgVmnFjyi3aEhb0QkSoIWOXoQ9N8+5/pih8+lfFIWWdnGUII6HihTYGEkp18kryDHe6nQluolXDiPCfDlylVXyRqQXtE86uLB8HRNJURdL9e5lsif2qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3iAulQwz6fDSZXrAV+by7gUrnGrZpZBMvGPmOKfNUKE=;
 b=RBKu+ZNmjzzhBrGk9GvwvPgTHnxQrudfkwdHLEngVIZU6ie5YnBIkzc6xmHnH1wKarHrQMhog8Z+OPgmgDy6GhoYJblSFdxH4Cy7pqxKesoSxGXPn0vPCMl3gTQdkzeS8LQcinUkkXV0ahXM8iaujDNKNWO4Q/6H93i4atEey4gS6g6rZ2Abj/4a5oo1PQS0SIhO0hSRWLpcf2rvAZdTrGs8C4PVRhndM2vkJUMjmxZDnTT7NJlW8U0D/2QX1bs6vHpSuKewjmPlMjXmyQ3dX6qkOjlUy92LSlTnKoHwvos/l+EROo/+YTnxMuP+IHDsFLobliXFumcipa/LidpFLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6463.namprd11.prod.outlook.com (2603:10b6:930:31::7)
 by BL4PR11MB8797.namprd11.prod.outlook.com (2603:10b6:208:5a7::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 07:11:56 +0000
Received: from CY5PR11MB6463.namprd11.prod.outlook.com
 ([fe80::a436:8f7d:41f2:329]) by CY5PR11MB6463.namprd11.prod.outlook.com
 ([fe80::a436:8f7d:41f2:329%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 07:11:56 +0000
Content-Type: multipart/alternative;
 boundary="------------vl23Ob58GOxhfYTRRz48Kx68"
Message-ID: <0428a063-2fd5-49ed-8f93-7ba308da6330@intel.com>
Date: Wed, 16 Dec 2026 12:41:49 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] drm/xe/kunit: Extend GuC doorbells manager
 split-pool coverage
To: <intel-xe@lists.freedesktop.org>
References: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
 <20261211125748.1342035-3-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "K V P, Satyanarayana" <satyanarayana.k.v.p@intel.com>
In-Reply-To: <20261211125748.1342035-3-piotr.piorkowski@intel.com>
X-ClientProxiedBy: MA5P287CA0132.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d2::15) To CY5PR11MB6463.namprd11.prod.outlook.com
 (2603:10b6:930:31::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6463:EE_|BL4PR11MB8797:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e43b701-7fed-4bcb-1ab2-08df5b43de2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|4143699003|56012099006|261009223027099003|8096899003|22082099003|18002099003|261028144727099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261026121527099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: SlyyeudnjvpqcgidVY1+QqNNpLNhbPgydjMmerzqWyMJcLaaC8ArE4cAcYPiUpZU/h3StuZ443kBpyYTOx2Sec32FeDHKqBwyzu9Ne9gU6BTXNfMIyHROI+QgiaOGiY8Lq802R9gT1TVEFPVKzKI6FL9jlBrqmqewHYLOsnPKZyA+j/onPxoieYvbgO5VZrzXObXVlkAKpscHhtb2CmwST7ltAH2T1LPplgoy6p0gP5lbbDIOiV3gHVoCNPVTyShWWbpW5zYSSPohCZBPGNIdeWNjFns82iBC9GMPfIrTMwizcqdjJ+VpqtbgQQBqZ0s21NlC8+qSDUj4S9eYOAtCTHValnltcb8kTojw7lUY98JOv+mjTjaxzSt07xrQlCNz/Q4/0WpqLg2EMAvrq2WiNbbYN5zK87EA3yZ+F2qeYBSVILRUKoiby6nPPJUBSSY3aOyK7uCregt0j3jw9yHtNGjoLmQfVSho8y/0PHb9EqJ9QBV7jytzXBuFZ6dVcnuTd5oQfbm/7bjrcVlcX/cMdjKhoFIJPhpWQt5GwNjW+mHbKBuWZkASjNZ3GGVgaoU1e75QZAUnIZydImFt3d1ho77taberjgwCUtRGcuVYmt5uBSiUb6ksGSdM78LCeLF2ynwmiZ2ZvEzqEEvJwsJktmEZlf5is6KGP4iQfjO8S4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6463.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(4143699003)(56012099006)(261009223027099003)(8096899003)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261026121527099003)(10067099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VVV3UTA4UEx5cmpYc3MzWXRCMW4wVkx6UnIrdUxyaDBFTEgwUFpBWTFZR2s5?=
 =?utf-8?B?Z1dYd0VXbjk4akFDVk9Pd0Qra1pHV29iR2FWZU1kVWc1V2dENlgrRVA0bmx6?=
 =?utf-8?B?cDdFaEM0ZW9LRThnRGtuTXNSYWpKWVVKK2k5TXZKSGRaWnV3bHN6aGFwY0E4?=
 =?utf-8?B?clpod2xvQU1jRUxpcUtvU3FnZGV1Wm9TZUs5eFpEZ0RTMHh2cTlkRHg5Z2pL?=
 =?utf-8?B?RmhNRUFTMEpOT05zNy9OK09rMWcwampSSUMrWnI4MTIvT2FYQVR4cTFKNE5Q?=
 =?utf-8?B?ZDZ3R2hmYjJsWnZlbHFZSFRiV0ZkdzU3MzJVQjRhY0lyU29yeVdMcnk0WGxt?=
 =?utf-8?B?WTMrL2N3OHpBazBSN3llOWVqMllCL3k4THcyQlR0WnVSdFFhcmx5VDBZSFBh?=
 =?utf-8?B?cDMxYVZpbHRIUkJXMnVFOElVbzhXei9jUkJ1QkpDZWVOVkxwODRKTmVMbklS?=
 =?utf-8?B?TkJOY0FmbW92eUd5QzFpaFczTkJtYzJCSDJyTlVzQm5uaWJGK1ZJcUdtUldi?=
 =?utf-8?B?TlRQc1l6anlEem9IOEtXM3NHNjVoVVA0T1VYRmxyMk5nUEJsQ1VjUmdYTjlL?=
 =?utf-8?B?U0JOMjdwc3JMRGtodjJyYjBHSmowcjMzeW5oUjR0SFFUMzdJeUpCQURIQTNH?=
 =?utf-8?B?Y2ZxV0oxb2djWGdMZkQ4Mk9zdmR2VktrU0c3M1gxWGowdmJuc3YraVFZNVli?=
 =?utf-8?B?aVMxWDBKSVZ0dFZzbkVOVHF4Z2FxQXFjNHUrenlxakNzSEh3eStoSzJscUpt?=
 =?utf-8?B?NXg2VGZYd2orVzhOYU1zYnpVSEN5T3RtSS9FazNVbjVlZTJpL3FjZDJIc2Nt?=
 =?utf-8?B?RmxLM1kxSk02Y0swa0lwQmkvVUNtYXJvcllYSEQ0OGFsTTFsY0xxdjlsWmJy?=
 =?utf-8?B?UFRoTlBKaXRUNVB4WXBYMUl6VVM4cTVFbGVGOG50SkFrL0JlN29YdG5wTVBQ?=
 =?utf-8?B?YUdkOS9ObUQ1bzIxZ2swUkwyVHVlcFFYWmY1M3V3S2lJeFc0N2dwTzJFOHhF?=
 =?utf-8?B?dy9TWSs4aEVON2p4TkFoUm94T3JqWlNkQTdDQWRoY0hxYW5kcWZJd2c3eE9v?=
 =?utf-8?B?QXl4aVFSbmR0RUluQ3FGS0lsS2lBMWhvV2NIR0ladm9IRFhrR3pOd2NqQ0FD?=
 =?utf-8?B?cTdzaHhDdzRyazdScmd4c1RCRTVhbWh0WlJCN1J5V2lxckwvMWZ5ZTE1Q1hK?=
 =?utf-8?B?U1ZmNHNYUDUwSnJVNlRZMHFFay83VU5VYlRYcUpLaElEY3RydWJNeWpnYzl5?=
 =?utf-8?B?a1NpMkZmOUplaXJIcE9QSGlRM0lucWdxQStPNGRDRkJZTkhPZ05HTklFdGht?=
 =?utf-8?B?dlViQ1lhcXdqV0VrNXpOZEtnS0toS1I2d1dLZ3M3WGNQWVN5NzNUZTdKalVp?=
 =?utf-8?B?WHVkMGQrTWRhZm5GOTYwMzF1OTFBOXFZTnlWZE9zN2k2b0p5anVsd0J3Wnk3?=
 =?utf-8?B?ak5ldnRnenMvbnNiNHRuZmdmVkhyRzdpSWFQL3c0anZXdVdBSXF1eGlLU2NV?=
 =?utf-8?B?NkJhVWxpamtoNEt3WWNyZHdXdVpmVjc5YmpQYXJkOUozRi8wdEZzVEFXWUpU?=
 =?utf-8?B?UWJzUk1QTXFNK0lBUk85RGhKTm8wbWZULytmTlpHbVUwellQT0ZCUVZsQ1dN?=
 =?utf-8?B?YzF0dWgvQlBXbVNncllUVmp6ZDBQb0lJb1BXbkMrUmtIU3lMUjFCUkRZTUNG?=
 =?utf-8?B?WFM0ZENia3pYRjhPVzgxOXo5ME5ZU3MzNmdYM2N0WTBzb3NPWjZUckpjZXph?=
 =?utf-8?B?R3RpWUZBWTlROGxaT2J5dzVtWU52dDRpT3N1c0Zkb3FtN0h1SkIxNmRBcVJ0?=
 =?utf-8?B?M3UveWdTYk1qaEpQMFhEek5PeGpoYlpxVHZmVlZobmpmTDJLc3VxT21wQ083?=
 =?utf-8?B?T2IvRkMxYzZIcVE3cG43RjJnR0NMQzBEU2JyRWdxSmtXbWRqanc1d05KU3lj?=
 =?utf-8?B?OWwydXZNNnFDRUtMRkJrb3hqNGlHdTJYWTZNQmk3THBQbk9lUEJySDYzQkcw?=
 =?utf-8?B?OUN1VE4wblE3bEJRRllXS3BpU08yTkxTbXExZTZuRDQwVDhiR2dEOUp0d3dC?=
 =?utf-8?B?MGsvQzduZEsrdHNpUmpsMXVVbldOckw5YnRhNmc0R0R3TzZnZllIMWRBNGI2?=
 =?utf-8?B?VDczTEl6Y2ZQOTY0NWZMbUxMQ3BQOVVjYy9zNmZibGxBYUV0QXE4ZE9aTWtI?=
 =?utf-8?B?cGJoVXZZMDFvTDhEaXVEVHl4NE1ONmcxMlJReXZXMkFnU0hQM3UrZjc4TW16?=
 =?utf-8?B?c0ZocEdqcmRuTWJBa1h6bVo2S21ydE5mWnJrNjNLdnNwV0JmUHFTQ1JqVWJr?=
 =?utf-8?B?c0NZTnl4dEd1akRaNTh1RzVEd2tqcXlmRXlBOHZQZWpMN1hqYzdiTVA2UHJB?=
 =?utf-8?Q?L2x9XaAilkPDw+a8=3D?=
X-Exchange-RoutingPolicyChecked: lglE6LF8xqD/GCRC1RgIHELfPyHTT0ZobWnrwdAv/RhJKbAVBe2C74g4dextD8zYKImUVcJYFNFrlVqVZyx5KZQdqTMWpZZZ2cYHYhLY+Mu6K7q8U9jUCbMmBX/HucDiwABZIhbuOEAnNnyPlSJ/a70bbV2sOOiAQ4bs7DLZdbWHkd4lMnA7Ubs9WXgmrktmgTViqayfc9LEeG0uBbbTahWl5U6X6J3JrumdrD4UWhA78q220ovZasL7sYclMmWFL0BUaKYHfi+BY5Gm6KH/B0PcPZ+pF3Dk6dOYQ8GC/FquGcRtBLMiMqpusTeOksiYm700n6MnOb1E5JUc+rLakw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e43b701-7fed-4bcb-1ab2-08df5b43de2d
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6463.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:11:56.2646 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4IcbP9S3+c6zn22Glsw+b8tTG8Ofv8/S9pEmp/T2P0xoxsBcKQbhtMR7ytmmGOucrKKAEd3wafF90KFZJ8jrfMcmsnB47lORiCgAXA05dTI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR11MB8797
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------vl23Ob58GOxhfYTRRz48Kx68
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 11-Dec-26 6:27 PM, Piórkowski, Piotr wrote:
> From: Piotr Piórkowski<piotr.piorkowski@intel.com>
>
> Expand the GuC doorbells manager KUnit coverage to exercise the new
> usable/shareable pool model.
>
> Keep tests that use only the usable pool in the native mode suite and
> move tests that need the shareable pool to a separate PF suite, which
> is skipped without CONFIG_PCI_IOV.
>
> v2:
>   - Rename pool size macros to describe disjoint and overlapping pools (Satya).
>   - Rename test_bad_init() to test_init_out_of_range() (Satya).
>   - Split tests that need CONFIG_PCI_IOV into a separate PF suite and do
>     the IOV check only in its init (Satya).
>
> Signed-off-by: Piotr Piórkowski<piotr.piorkowski@intel.com>
> ---
>   drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c | 770 ++++++++++++++++--
>   1 file changed, 714 insertions(+), 56 deletions(-)

LGTM.

Reviewed-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

--------------vl23Ob58GOxhfYTRRz48Kx68
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 11-Dec-26 6:27 PM, Piórkowski, Piotr
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261211125748.1342035-3-piotr.piorkowski@intel.com">
      <pre wrap="" class="moz-quote-pre">From: Piotr Piórkowski <a class="moz-txt-link-rfc2396E" href="mailto:piotr.piorkowski@intel.com">&lt;piotr.piorkowski@intel.com&gt;</a>

Expand the GuC doorbells manager KUnit coverage to exercise the new
usable/shareable pool model.

Keep tests that use only the usable pool in the native mode suite and
move tests that need the shareable pool to a separate PF suite, which
is skipped without CONFIG_PCI_IOV.

v2:
 - Rename pool size macros to describe disjoint and overlapping pools (Satya).
 - Rename test_bad_init() to test_init_out_of_range() (Satya).
 - Split tests that need CONFIG_PCI_IOV into a separate PF suite and do
   the IOV check only in its init (Satya).

Signed-off-by: Piotr Piórkowski <a class="moz-txt-link-rfc2396E" href="mailto:piotr.piorkowski@intel.com">&lt;piotr.piorkowski@intel.com&gt;</a>
---
 drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c | 770 ++++++++++++++++--
 1 file changed, 714 insertions(+), 56 deletions(-)
</pre>
    </blockquote>
    <p>LGTM.</p>
    <p><span style="font-family:Menlo">Reviewed-by: </span><span style="font-family:Aptos">Satyanarayana
        K V P <a class="moz-txt-link-rfc2396E" href="mailto:satyanarayana.k.v.p@intel.com">&lt;satyanarayana.k.v.p@intel.com&gt;</a></span></p>
    <blockquote type="cite" cite="mid:20261211125748.1342035-3-piotr.piorkowski@intel.com">
      <pre wrap="" class="moz-quote-pre">
</pre>
    </blockquote>
  </body>
</html>

--------------vl23Ob58GOxhfYTRRz48Kx68--
