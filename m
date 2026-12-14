Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503AE606A6A3
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 14:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GhCCJxCs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1590C10F62B;
	Mon, 14 Dec 2026 14:52:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCC0D10EBEE
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 14:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797259943; x=1828795943;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=2GKr6wbuJqKqCDpXQ8TurLxAvPAIMiOKUGB5c4+8ZRw=;
 b=GhCCJxCsQg0O4a5tvpyP9jzTem2aPwY6Kdit7i10xjleo/3a37m7MHay
 tDw5za8976y2DBPC2QIsSJL3dVbf5nbVTCRVJgIKpWldKav7XHHAcUFEG
 LpQQtNslREXil9ZrSxnmNFUM8sherjt6lwMRw0VNrRRBOJZ2S0cozrkiK
 XrNyhLDebnQyEq0E54SmYwt33o4zT+pVqvXFkihML+OFsyPgk4rCy9nwC
 IyqINY0p1dtcqmviu0HfUtJtwergDdkKhXkc3WLn0nPAxNxkR0Et7FTY4
 hVXIfNe+e07wZNCTP1NEQWvu5ObmJRtJ4qIui8ra3rQEV2hY4Wk43n3vP Q==;
X-CSE-ConnectionGUID: J1m9layURrSdLEFb/02rOg==
X-CSE-MsgGUID: sacBmX5CRSy63yryJy+a9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6183135"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6183135"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:52:23 -0800
X-CSE-ConnectionGUID: 0xJqgIy0TauMNN6xbqWZdw==
X-CSE-MsgGUID: mIg+yHlkRzGAznS3RGaQ7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="8180183"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:52:23 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:52:22 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:52:22 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.4) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:52:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UMxeHEdWIy0Pqnh84HNXSV8qDcRtuZOFx702mBB5ryxB1b02Z5vq2StXScz8fRvEUk9I9PgykqY7a7FgD7HJ9o1qXEMQ8F624l4ADpGOP+EG2jd3Cr9ylthQWx0gUen+WX0hM4PRiCL6yzfy72ijlpIVheOKYwkBFSI3ljs/vOWpDX4lM+XFftDgOi+EplgCbazAqwdV4OIYU+66qdqtZBZ1dFEqXSid6OI6QjETw60fXZAOcFQaICnbS3G8jzwhiRsCtmU/jUrs8Y6tv2e0HCadRRH+eUA6DKGYH2jmhkzdgOSGfLU5N8Vi7jksi3ecummvO7aUWDWfj/OS5928vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2GKr6wbuJqKqCDpXQ8TurLxAvPAIMiOKUGB5c4+8ZRw=;
 b=dq2D9x4SaNOk4R1qQe9KbabfERzgNiX99bFWDB9VWuGaIF86lrF8pVTvCWaGbNXBKJH1B6LNlpGykYeVV1NMUrRXTKmTInFhKVB7kk5GK1ij7WH+a+r5b8+ZOi6zNIBJah4EB0mSsGNf5qGf4VC9xMSI7hIDB8I5THCI9Brt95GrAQZZzPs5lZT1Oy7Zwf/Qz9Ds/MarD/9VZflZQ0K8psDnUuxI2YZ3TAJAdxuSKP5RX1HQj2N90wSyAyDvyXiQJJDx9T5gGNq6P9Fx5Krxm0pmGhZz/40kC0UQGJLN9iXqYciNH9G1O8q8sAXMR+2/6r/XdSJNDTR3pMafSTTsSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by MW5PR11MB5858.namprd11.prod.outlook.com (2603:10b6:303:193::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:52:19 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 14:52:19 +0000
Date: Mon, 14 Dec 2026 15:52:14 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH 4/7] drm/xe/abi: Add PF2VF_OFFLINE_PAGE relay action
 definitions
Message-ID: <20261214145214.sw3abbc4ubyyx3ed@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
 <20261211101318.3556727-5-lukasz.laguna@intel.com>
 <20261214130707.6ips4k4ruvtbnywc@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214130707.6ips4k4ruvtbnywc@intel.com>
X-ClientProxiedBy: TL2P290CA0018.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::17) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|MW5PR11MB5858:EE_
X-MS-Office365-Filtering-Correlation-Id: f23d22ab-55d2-4d0a-1601-08df59f1da0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: It3nfdw7KgTS3BcVo8ros3JOz/4MKXix3q5e7HslfcASHincuGKT34r02vjgrOOM1hatSuVn9EpcjsnbJc+mZ91FUaS7K1Kcbtyc75wQzkz9kho0YlLOVjofOfEF+ucx973IbFB+7HLoI0JALlLZxV3C1X7+lBNehVu6OfhhtwvcrcfCUEJrzjEBiVbi/32om3CWqBxjOAJRrkJb1uQ/UwlVf8W0+dOx5LHLIYJPfLvNajYX6UbRYXuSE3NNiSK//AfQJdILxlWcChuPFlNxMC6KOxJfU1gSK3KLc5XApAxKGXpQq97XIuaKEP+aPCLs5Ic9qLkUAS/TnHowTxtPcB5/o9n+h5Wo+WvQ+z9ohHbh/TaVGp3oVn0KRLxzI0bIf7t/mD1vRRvqCZzMSpLUn2FU5mnDgzmssC6NEAc+8h/ARW/x4iW8kfJ0ovBj/z/m6Dluq1/8xLO67RcBv7Kmfgpg6rIY8cCgqzWeDeqrxpdixB5llgqVn3yY/fnovsiue71HZOYyPftoQPMIeBzYm9HfS8j34GFZXiAyVsb4z0Zp8xS7cyzd+V48UwzhGOrgs8lDw4/hKQ+0Nsv9uvBh6ouFFAnNZJ0khNRDyva+d79C5kfu7+ileoasudFEE/TIZOOrINoVaq5DNQxzNhKO4N1bHljRSHTdaVvk1tU1pyw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bXNSNjdZWVdPSEN5Vjl2ODBkS0tNVE1PYlRxalViUHZsd2VGa3V4NE40SFlK?=
 =?utf-8?B?N2lERXJBbTBPcmJhd1N1Z1ErbzhFa0RhWU5JTTVXZTRUTGM2bVp0QWUyOHRC?=
 =?utf-8?B?WjBHRVg0RStsVVorU2I4VkkyNVJhREExTXlSeEJmQ0dJQTV0MnZwVjltcDJz?=
 =?utf-8?B?cXJhY1JSVFdpSkF4VUpmNC9rTkpiT1VIZ0F1Wno0MHRiSnRCOHVZNjhhRHNB?=
 =?utf-8?B?d1NGb3lJUUlEbzkrSG1CcHhTQkhqb3Z6OGFqWmY5cmNoQTg1THBtdHE2TFJL?=
 =?utf-8?B?RndIR2NFMFBvK1B4RFNIbHZLT0hCVGQ4YUpyZG0rVXhkNTRjWi9MZGo4Wnd6?=
 =?utf-8?B?SUtyaDYyQVZPNWVLbHMyaGRFOWpaZE1hQTQvZUQwTU1CRXVRZnpZTlZ2ejFS?=
 =?utf-8?B?RUZleVhySWhlWVJIbk1laTZ0SEZKZGQyRXpid01NTHJvU1FQSEwrODhWSTIv?=
 =?utf-8?B?Y2FhZzc5TzRoU0NLR21VMnJER0E2aXhRc1RKMDZ3WGFQMlJHLzJEYmltQm5C?=
 =?utf-8?B?N2VBdlNxRlBmSkFmTlErY01XTzRPeXZUbTZreXpmbVV0bXVBaWx0WTl2b3o2?=
 =?utf-8?B?WVJ3RnJhWjQvdmlwV0xhd0hadnozd1pmZVp2bTV1WXJnVW1JUFZsU2ovNTYr?=
 =?utf-8?B?L0xKWGlsUERpeU42S29ncTBrRjhyRjRtYVE4Nmg3czJjSUlXQXM3S0V0b2pE?=
 =?utf-8?B?L2oxa0tJOEcvU0YyaWlqaWFVY1R5UUQzNm81LzdpR3ZlS1Z5WkdkUENLbnRQ?=
 =?utf-8?B?VTlPa2ovVjVOaVZFeWMrUGNmWUNoVDN2aUxSSGhYZ0lyRGUxZjhkWDVneHFU?=
 =?utf-8?B?ajl0dExoOEREN2F4SGFCdVRKc3N0QkN2enBQellFWFZiMHN0aStIYlUyMmxN?=
 =?utf-8?B?YXNEcXJMcHE2V0hJdTRXTS9rODUzeG5WZ3VrNUg5UjFwcUthTFIwcFpqcXhw?=
 =?utf-8?B?YmhBQVhiMjNWT0xCcnlNUkRHeVdNQVBwd0FCYTdlTEhNNklsWmV2SUVXUVpK?=
 =?utf-8?B?d2lsWjNUTWw5MHBHUzhUV3BCWHJiQlBiSTAzNVVLZGI2QjhZdVY4c2xsNDJX?=
 =?utf-8?B?N0NwRkgvOE9UZlpUZHgybVRocUU4Tmo0bVNHTmk1TUxlVUhWZmF2Q2hTYWs4?=
 =?utf-8?B?VUFOMTh1NXU2b2VESGNOUzN4SzFUVGNrb3Z2TzlxS0p4emFSZDY3N2lGazlh?=
 =?utf-8?B?MmxPTXRSNWY0U0lJeDRUQWhkZzJzckRyY01wWkVjWllyRjJWaWp5REFNR1p6?=
 =?utf-8?B?U1NQdnNSRFlScnBqSXM0UlkyRGhpSkV4UkJoVTZaVENHNmpRT1dhNUZpV3JS?=
 =?utf-8?B?V2F2aWZVdmVDU2tCTWVrK3EvaFNTcjZzRk5ITWlGZmZFVUJwV25nalIvNnRs?=
 =?utf-8?B?a1VPRHpKNGJHNFVjSmhaZjBOc3B4SHVBSk1MSkxoLzNDbERvNjVVWXJFREhB?=
 =?utf-8?B?MGRnRlJoMTd4SUFCQXFVSjZaZWhKdjFTaW8ybG5zQmowV0ZNc3FES1EyT20r?=
 =?utf-8?B?VndqaWg0Y2pZTWlIWnNEMVg2Y3ZwUk1RdGdBTWtNaDRGZlNEZmcyaVpoaUgr?=
 =?utf-8?B?RThpMXRwTno2RE5uVjdVMmZUNGF6eGpkbDltUzBuSmdOVlZRZTY0WXNBb2JX?=
 =?utf-8?B?Ylg3YW03SU5aSzFESjkxTFF6Y0REUzVoeThHU0lRVTdQVnYwWkxiSHI0Znpv?=
 =?utf-8?B?ZElXdk5ZcGVocE1xaU52Z2wzTEV2bS9GYlRnc1QwT0NWc3ptbGhlVm5HYkx2?=
 =?utf-8?B?NnZNYjdQWGlld1pQcERIQ3VXQ1BVYjZ2WU5hMTdnUC9qU0NITjRIdDd1cThn?=
 =?utf-8?B?N1NoSG5HUlhoSDZwd1NjbWVxQkhKdkNhRzZrZ204eXVqbC9SMCsxWk55T2tx?=
 =?utf-8?B?ai9DTDhvekkxMTBwUWhvYkc4eGVLRUlmVCt1aDBEeUIvKzlNUnIzcEh0dFUw?=
 =?utf-8?B?OGp6UWdPV1Z6RlpyanRxYkJ2LzF4RXhRc3ZZRzBKZ2l6M3RqeS9pcDVrdWJy?=
 =?utf-8?B?bGYwQWQ5OW5TdjArRE1Gd3N3YjB0RzVwTHF0Zm56TlRud3l1T21kWVp2NDVx?=
 =?utf-8?B?SXpFTGV1dzY3VFBWNmRheXFIcjFFdnZxMnJhU0tkNlptMkJvZ3JURkx6UFJj?=
 =?utf-8?B?dVJRVUxLR3lPem5QZElzeGdxSDF4TjhOQnFhNzBrTVM2d3l3VndKT3dPbEZR?=
 =?utf-8?B?eG1sYlZwZTVxRTU4ZEY4S0hlNTVVRGZJU2Zrd1ByWEQ0TTA1RVVTamYvZ2Ix?=
 =?utf-8?B?cnFWQml5cVlsYnhlbWIrMVJURTI4aXpZK0oyc2M3TXNDMlZTeTk5RG5aYjF4?=
 =?utf-8?B?K1JKMTRtQWJVdWY0SGJldG4yRFcwM1JxWW9yOE9LVk5KQjgzNUsxRkJCb3Ry?=
 =?utf-8?Q?sQo5uJFUOcM3G6QA=3D?=
X-Exchange-RoutingPolicyChecked: WlvlcAFTl3LTguRSQMoCrJYinEI19/Oy6zC/jOqdllrcCKrlT2Sp8p1g14N9nLeMr4o5mWPPJ6pZLvxqI7PMfd0l0bVbUBK138hXyyJhoiRQQbacRGmgnyMO64OqzsIPuWdcP6Y3L5CfhbFC4gJyKQX6HScdFwiPoiwt2gBigmc9RLWxRr8xxZQQAX3e3PUcZ5bjF7PAe5/beh2SJ3OQq5XbZTD5aCVEzSobWq1JiLpQ3+XmNnwb82IO0OlVknkoqkwwg7zhBzpclJFeFcYCDB9To/YSFEq5M4DZW5yYriR6Q2+3TSxt7JWLmhXJT1foQhApc1XnFjMYijqrfQQhhA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f23d22ab-55d2-4d0a-1601-08df59f1da0d
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:52:19.1589 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0w+bBHpZVzhJKt/xDTpoRmD/XMTK/H98OWU5dxhTi6hDAUk+pl4l9NMdnM7so7aDRbihR0TjYj1ugzo5AdB8d5f9NYbW3xzWZNhLc+BtslE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5858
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

Piotr Piórkowski <piotr.piorkowski@intel.com> wrote on pon [2026-gru-14 14:07:07 +0100]:
> Lukasz Laguna <lukasz.laguna@intel.com> wrote on pią [2026-gru-11 11:12:35 +0100]:
> > Add the PF2VF_OFFLINE_PAGE relay request, available from VF/PF ABI
> > version 1.1, which allows the PF to notify the VF about a newly
> > discovered bad page within its provisioned LMEM range. The VF replies
> > with the page retirement status.
> > 
> > Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> > ---
> >  .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 80 +++++++++++++++++++
> >  1 file changed, 80 insertions(+)
> > 
> > diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> > index 52a5357ff2fe..7cb4682e4dec 100644
> > --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> > +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> > @@ -38,6 +38,7 @@
> >   * The following actions are supported from VF/PF ABI version 1.1:
> >   *
> >   *  * `VF2PF_QUERY_BAD_PAGES`_
> > + *  * `PF2VF_OFFLINE_PAGE`_
> >   */
> >  
> >  /**
> > @@ -260,6 +261,85 @@
> >  #define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn
> >  #define VF2PF_QUERY_BAD_PAGES_RESPONSE_DATAn_VF_PFNx	GUC_HXG_RESPONSE_MSG_n_DATAn
> >  
> > +/**
> > + * DOC: PF2VF_OFFLINE_PAGE
> > + *
> > + * This `Relay Message`_ is used by the PF to notify the VF about a newly
> > + * discovered bad page within the LMEM range assigned to the VF.
> > + *
> > + * The PF driver shall use @TILE field to indicate which tile the bad page
> > + * belongs to, and @VF_PFN field to indicate the bad page as a 0-based page
> > + * offset within the LMEM range assigned to the VF on that tile. The @VF_PFN is
> > + * always in 4K page units.
> > + *
> > + * The @FLAGS field is reserved for potential future use and shall be zero.
> > + *
> > + * In the response, the VF driver shall report the immediate @STATUS of the
> > + * page retirement, see `GUC_RELAY_OFFLINE_PAGE_STATUS`_.
> > + *
> > + * This message definition is supported from ABI version 1.1.
> > + *
> > + *  +---+-------+--------------------------------------------------------------+
> > + *  |   | Bits  | Description                                                  |
> > + *  +===+=======+==============================================================+
> > + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> > + *  |   +-------+--------------------------------------------------------------+
> > + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
> > + *  |   +-------+--------------------------------------------------------------+
> > + *  |   | 27:16 | DATA0 = **FLAGS** - reserved (MBZ)                           |
> > + *  |   +-------+--------------------------------------------------------------+
> > + *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE` = 0x0201     |
> > + *  +---+-------+--------------------------------------------------------------+
> > + *  | 1 | 31:28 | DATA1 = **TILE** - index of the tile                         |
> 
> Once again, as in the previous patch, I believe that the tile ID in this ABI definition doesn't make sense for the reasons I've already described.
> 
> > + *  |   +-------+--------------------------------------------------------------+
> > + *  |   |  27:0 | DATA1 = MBZ                                                  |
> > + *  +---+-------+--------------------------------------------------------------+
> > + *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of the bad page (0-based offset     |
> > + *  |   |       | within the LMEM range assigned to the VF)                    |
> > + *  +---+-------+--------------------------------------------------------------+
> > + *
> > + *  +---+-------+--------------------------------------------------------------+
> > + *  |   | Bits  | Description                                                  |
> > + *  +===+=======+==============================================================+
> > + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> > + *  |   +-------+--------------------------------------------------------------+
> > + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
> > + *  |   +-------+--------------------------------------------------------------+
> > + *  |   |  27:0 | DATA0 = **STATUS** - page retirement status                  |
> > + *  +---+-------+--------------------------------------------------------------+
> > + */
> > +#define GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE		0x0201u
> > +
> > +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN		3u
> > +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS		GUC_HXG_REQUEST_MSG_0_DATA0
> > +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_TILE		(0xfu << 28)
> > +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_MBZ		(0xfffffffu << 0)
> > +#define PF2VF_OFFLINE_PAGE_REQUEST_MSG_2_VF_PFN		GUC_HXG_REQUEST_MSG_n_DATAn
> > +
> > +#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN		GUC_HXG_MSG_MIN_LEN
> > +#define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS	GUC_HXG_RESPONSE_MSG_0_DATA0
> > +
> > +/**
> > + * DOC: GUC_RELAY_OFFLINE_PAGE_STATUS
> > + *
> > + * The page retirement status, as reported by the VF driver in
> > + * `PF2VF_OFFLINE_PAGE`_:
> > + *
> > + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED` = 0 - page was retired
> > + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING` = 1 - page can't be retired now,
> > + *     retirement will be retried later
> > + *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED` = 2 - page retirement failed
> > + *
> > + * The status is only used by the PF driver for RAS statistics. Since the VF
> > + * is not trusted, the PF driver shall not use it to drive any recovery
> > + * decisions.
> > + */
> > +enum guc_relay_offline_page_status {
> > +	GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED = 0,
> > +	GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING = 1,
> > +	GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED = 2,
> > +};


The preferred approach here is to define the status as `define`—since we’re dealing with 
DWORDs in the ABI—the ABI documentation should be independent of C abstractions,
and that’s how we’ve done it so far for SR-IOV

Piotr
> > +
> >  /**
> >   * DOC: GuC Relay Debug Actions
> >   *
> > -- 
> > 2.43.0
> > 
> 
> -- 

-- 
