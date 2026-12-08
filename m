Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A67E606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hedL5HuE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C369010F872;
	Tue,  8 Dec 2026 09:11:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D9B710F869;
 Tue,  8 Dec 2026 09:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796721073; x=1828257073;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=PVsWhhC/s5n2D8oo1rAGgOjJF8LGUgxcNQsYT/X/RRE=;
 b=hedL5HuEPrw05+KTX+Odyx96G/cbDSFJT/jBLVkyOiufXadDu2Wf5xxU
 RmpZ5NI+sx2C9IAvOr4aabfPIZsVsRO5j4DBxVWQh2MIzACxB8q3iBGEp
 A+XauRRzwtdJxgAa4uwcpyYfo6jDi3KFY0oAk2429F61/Vg/uFgJnYsE3
 LPNSieOMspyGdAUeyoTtGjOx/c0nkE8bKxt5thj5jyez2C9GWTItC9hp5
 vuwDOiQ/bYvPLY7CD5niWpun3tVooxtUGr4ctI5+DQfb/+N//5mMA8ViU
 nR5fuDuPDlJGhNK02+uAU+y4aecQdeX8Un1/SZkKOO1GRrfPdMI060g4O g==;
X-CSE-ConnectionGUID: 2Z0825L2RiiCkrLoVcMkHw==
X-CSE-MsgGUID: jXATte2tSDqQTT/aBzFw+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5516494"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5516494"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:11:11 -0800
X-CSE-ConnectionGUID: 3RNBIqM2Se2mckt2E2tHLQ==
X-CSE-MsgGUID: YpfyrNeZR3urcef+zdszzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16548688"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:11:11 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:11:10 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:11:10 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.13) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:11:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iDsJlHZBYGQfszB7em+nNWnJ2OCRuMOikgFOSSRzZQXW7o6Dtp8RC0WE3ebCULMSH2zekBKYcQs2x0uDkCD5qdLKhAXt3Cmti/fYQGeME6keW8kooMqsgFpJEyZdquZPmJiBjOMFfdPwlwhaOIO3JnMh8AA5F2AWG/G2NSnj8Dk5RfNnZaQhoH/YjYJuVbN4O1B6X2WekLO260UzW/e031GuPXbJ2+PucZZ6ujjWQ/ZIynlpwSRRzb0bNsvwcPmhHDhQ56fd+HImE86TrF9Xt41CNgXr4uo+rHV0TqFV/TWj6mKelOxhXxG5alZMSLKXMWA2NJMuURHgEi/yVHbzoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PVsWhhC/s5n2D8oo1rAGgOjJF8LGUgxcNQsYT/X/RRE=;
 b=KH/3p1cgQls7B6qxqHWkaarwlaXBwUilfa6nEJZCBcRD6VN/zUoIkFAFe9/qETP4VMcmwLtTOw5SmoqPY8BK8pAKDhmeegQpK6VnwkA/9GyhMl+upbZkSCbNjohrr1Aa7ENX2V9cq+IYdmANxJM0vmu4P9HUEODmfLD+PVJhewNIgFA7RmLpoCJKqlggl1nOEYI5TNxpQ5dljbE8GHhMtO+eHat0M597L7ckZViQ6bOoPACNdJgtzwdTSCG9rDF7BgjmcT19ija2nXwazhdncZicHA+2KyOzhzQIfSP6LnaNBKJ+j1+rC/PNEcej3BWVFXz9oLBE/Vmcm5/wKTRwOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by IA1PR11MB7943.namprd11.prod.outlook.com
 (2603:10b6:208:3fc::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:11:06 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:11:06 +0000
Message-ID: <142b70a5-dd6d-4788-8126-3306cdb373c9@intel.com>
Date: Tue, 8 Dec 2026 14:40:58 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 05/18] drm/i915/ddi: Don't hold the DP link in idle
 with pipelock
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-6-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-6-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0045.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:175::11) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|IA1PR11MB7943:EE_
X-MS-Office365-Filtering-Correlation-Id: fb3f2deb-5dad-4c43-d285-08df550b30d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: y9V6/R6pkDQVlwpCsdY8ChZk++FO+I8pxQ6bUbV8Lc4oeS1K58X1lr09kD6QV7el9BrowtdcIqmwmiikyyRSPiuUPjMIZaf2+Bil/unVlhCI20mDzcqzy9tbKOnP6W19vYvyS76qrl9sHZJ/2l4mqu/X1vMxnpVfmPooLesi3OKXbb+EssuMRXzeXJ3OIKcRn2VoSy7/jzGaEvgcAzy8Vgo7wQCfAXFfWTGtjOfj2JH8T5DDTjLi1IZVzMe+Pgo7CcWvfAzTHX7jhuVlpbSWPVtmbT2VEco91dvmkRdYulv/ar8iE3Slu1qCbayx+Nk1sYF4obrjZs+zPtgQxPtQDvAy45UAgx4YTG4WFqXwM3nDAvc33V/5S96TOxoo+SzVqXaX/vaqCudfd0EuO1k2bDuBEkpqV8DRWqQbNPR6kFWz9QR4qmXDYLGivsJYh9xWYn+9K+9/dBhnkEgCTrn/3zVsaA0yMN1YLGsQJzqpGWxUQqSo7f5J7J4cgpv6UStfqGl9n1kvWXgIg3KN6NmpY/ct++LnvASzloWoNSG5qwdd3OPrWVZ/Gl7FeEVsrK1MtZ+L92e1g8Vmj2PuuwJ6A0yEvHPAU1JXgL+7NDHYcy2wk+SHGuiOju464J9dPdSmUcBUQ87s0ed0GMltbenRzEQaGX9C3g+3vhw0Zcs42Ds=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R04xc0dpT1gwZHlEU3diTVZOQ2VIekNscjFuK2JRVGRBZlRlSVRUd0VZOGZX?=
 =?utf-8?B?bzZ3MTcxZm81QU93Y1Fzb0JQSVpGM0hlOWMzZlBnS1hhRDZZMmMrYVBQUVBS?=
 =?utf-8?B?VURHUmg5RUM4RVJXU0N5NWx5L2R1ZXlYcUwrenNBUHhvT2g3SWVMb3NIOGk0?=
 =?utf-8?B?ZFZsK2YydFpiMlR2MUowMnA1QVhOL1NUWk1SOGRXMzlPMkk2aVdNNFYwUEUv?=
 =?utf-8?B?bjRtQmhpcUMvUmxtc1hCNHNBREI4d28vME1uaWYxTGVGdWowZVgyWkluMWZy?=
 =?utf-8?B?RkpXM2UyZm0vejdML1NmbW1YZWhOQThBeWx4SXlvMVBQeXlSTDlNNElNdS90?=
 =?utf-8?B?dUg1dFJ6dlUrOTgwNHQ1Um9VYkNIbDRYaCtJbnJ0Umx6Z1dvYlJJVVhvTDAw?=
 =?utf-8?B?R3hONE5ROS92UEhlS0FZd3N2WmRzeWpxN1EwTWh3V016ZW1rVGNQcCtXaTM0?=
 =?utf-8?B?U3hEZWFXZHFnTWZqQ1JpV0RCVDZVMExlbjBaaXh6a25vQWd1TFVGSmdYOFdp?=
 =?utf-8?B?NjB5cEd2TlNJTzAwSERKMlRCdlU3SDl4RUg1OWN4NnNXUHpQZGtKTFdnM2l5?=
 =?utf-8?B?N2ErODUvUEd3ZlZSMW1uMmVLNVovZm9iYlpTWU9Cak9HNnFWdS92YlJrMi9s?=
 =?utf-8?B?YjdONGF3ZytnR2NrWUZLK0RiVTh4bHc3YlBtWlFLKzkyeGkrclNMOFVMMUVL?=
 =?utf-8?B?YmdHaGd1Q1g4YjVxbkJUTkFTcytxdlROK21jK2VqSDhjalRDSXBDdVJHdmlS?=
 =?utf-8?B?SGVPVXExTlZ3UjFDMWRkcEphMEFLZ3JQYk5IdnNNczhsSFdFVVA3SkQyWHVH?=
 =?utf-8?B?VFhRZkNMZzdiMTFENTVzYlc4ckwzUTViUVEvd2VLNnByaTEzR05LR283U3E5?=
 =?utf-8?B?eU12clpRVTJyVytIOEwvZ2s4elBtd1ExU1UwUzB4OEJ4SVhmcHNQMUxEN2NK?=
 =?utf-8?B?a1ZxNDlrbGtCUmN3ZEJtMWdNajNyYnBtME1VNURUb0N3Tnkzb05zMWlwRE9V?=
 =?utf-8?B?Y29Rdi9neGdlZDJUTUFITlQyUUhkV3owZDFvK1I1M2hMZkxINEp2ZU5TblZF?=
 =?utf-8?B?UjAwUnZTUTc1QnBoZ3ZPcGxhWGd6a1VnSjYvdmFBU2diSEVZaDQ2MTd6N2Jo?=
 =?utf-8?B?dVFUMHBXbVZmQ1c3TFNQb082YkUxWnlkQkFkUldUTXVzVWFTR3NVMzRmeDhB?=
 =?utf-8?B?bjhDT1pTMTgvOU9ENnV0ZW1zWlhYTEtzSlVibXlvcDU5UlV4QTJXajNpOGRX?=
 =?utf-8?B?RSt0T05TK0ZzOHdaTllXaFZCbFY0RDNrTTNrWjYzTGo2SFM3bzhGK2EyTlZt?=
 =?utf-8?B?Zk5ReUx6bC9UWUR4MkZ6R0VUY2RibXM3TnMzNmgra0pYbDJoYWdIcjNISHA3?=
 =?utf-8?B?WWhPb2xuM2lnTmJ1Yk5FdTljcXJ1REZqd0NVKzNaS3hTNzEzanpYQVNDT3pw?=
 =?utf-8?B?eEh0RXFWcVFYSE5PcDRRc1VzS0xLWEcxUXk0MTBic1lYL2N0c2VacWdsRGpu?=
 =?utf-8?B?anE2N2gzR0wvZlhiTWNNdlZOVWFSa3F1K0dMSlRYZDF3SzZRbHZKbUR2WDFt?=
 =?utf-8?B?U1hBaU1aYmM4a2h1OVRrcENLT1dZUElnVkkxRk84UkJYdHlnVG1RZlpRcmE2?=
 =?utf-8?B?M2JCTjFYS2RvdnhoNDdYWU9jOVBIeEJCVloxM2hmbW0xd1l4Wm9hSFFwRjlt?=
 =?utf-8?B?M1R1T3V0dmd4VE82MW1pL3N6MXozdUxJZXIxZXQreTNIanZlY2Nhd01sRXlz?=
 =?utf-8?B?SGViMjFpMC9tRkN5NkpyT2JRbHpuR1AvT2d1MDZZL3B5OVhMbzBIbWNKT1N5?=
 =?utf-8?B?cXVUekowR0lyWWlFdnhNc1VlelJ5NWhVODA2YjZiMjNDd01OcGNEU1FOZmNp?=
 =?utf-8?B?bWhCRHBrZzREVHkrdVI2aTMxdjlLdUMxRjd2TGFRejBYc0QvQ1E1MHpFQlQz?=
 =?utf-8?B?NVljTGFlendGZ0VJZUdad0R5amMzZkJYcnQ4ZFVCODRkYXBNcDRvYWZ3Vzhv?=
 =?utf-8?B?VGh5R0poNy9lVTljemtFeThGdlBzcEtsMjl2bVVqVWcvaDFNNVNIclhCaFZl?=
 =?utf-8?B?RGRXUk9EMWFZdjZDVVBNN2g5eU1zRHc0RGgzQzJLbFcrekdWY3g2bktLcGtv?=
 =?utf-8?B?cDRuQkQ3YWtrVXpSNEU1UUFyWktUQVpMYlN2MUdITzlBTHJqbkN6a0d6NlpO?=
 =?utf-8?B?Z1BXMDVoL1JjbnNiYndIeE4zOWdJYjUyN0pHVlBPNG5qS0xLWW9EUnQ5QXNP?=
 =?utf-8?B?d3lleWFPbzEzRE5BT1Vsdm5SS3piRGZPNlkrTGU5bzhHT2kwVG5WeVR0VSs5?=
 =?utf-8?B?dW54TGM5NkNOTXBvUSszY1p5clE2TW04KzlyamJxQWlLNlB2OWRSdUUxai80?=
 =?utf-8?Q?ogqHWa6Ib50RU6oE=3D?=
X-Exchange-RoutingPolicyChecked: Roq42gJ0vh0ZUtYocKkdrb1TdH/JL1L7W+2uBv8vvQTfvVw70OWsJfNGwfd7ry/SpSK//Za7GSio0p8svIO/1M3Qv+s61mFVoJIdXQX+Rc/dxJSrCKIyL64urHHB4ZrsgMSTo8muzmN0VtbM9CEgt9V+B9vAAdjMXpMidiNMbmy2i+50J24WpDb81c0wfgfxFq2rGlVWdVJsIr0p8hTnQpMyVc/sFGggqlOWFhlMlrWasNbPpf7G8AEmNT8DT/TSobWcnEmNnmjUgD7rfryUft+yBL48mglvoyw83iPsFyjyBK5tuqfDjZmvIOiPR4dD826OddkEuF2GajNnf74Wcw==
X-MS-Exchange-CrossTenant-Network-Message-Id: fb3f2deb-5dad-4c43-d285-08df550b30d9
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:11:06.5549 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 59H7sBf1pnbif6NH9XBvexJkgxSZVm5aNLjgNzYt3B1TyramSmwFoNunrlBIQ8lZ7xb+2HmVDuLisiC2eb2JJtl3Ej1+c5UV83cbugt4lEk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7943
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/27/2026 11:39 AM, Suraj Kandpal wrote:
> Port sync needs all the links in the group kept in the idle pattern
> until every port is trained, and then switched to normal together.
> Pipelock has no such requirement, each port can go to normal as soon
> as it's trained. Limit the idle hold to port sync.
>
> Bspec: 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_ddi.c | 16 ++++++++++++----
>   1 file changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index b664d7201d6f..fe18d9737f91 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -2657,6 +2657,13 @@ static void mtl_port_buf_ctl_io_selection(struct intel_encoder *encoder)
>   		     XELPDP_PORT_BUF_IO_SELECT_TBT, val);
>   }
>   
> +static bool port_sync_hold_link_idle(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +
> +	return !HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
> +}
> +
>   static void mtl_ddi_pre_enable_dp(struct intel_atomic_state *state,
>   				  struct intel_encoder *encoder,
>   				  const struct intel_crtc_state *crtc_state,
> @@ -2754,7 +2761,7 @@ static void mtl_ddi_pre_enable_dp(struct intel_atomic_state *state,
>   	intel_dp_start_link_train(state, intel_dp, crtc_state);
>   
>   	/* 6.n Set DP_TP_CTL link training to Normal */
> -	if (!intel_crtc_in_sync_group(crtc_state))
> +	if (!port_sync_hold_link_idle(crtc_state))
>   		intel_dp_stop_link_train(intel_dp, crtc_state);
>   
>   	/* 6.o Configure and enable FEC if needed */
> @@ -2904,7 +2911,7 @@ static void tgl_ddi_pre_enable_dp(struct intel_atomic_state *state,
>   	intel_dp_start_link_train(state, intel_dp, crtc_state);
>   
>   	/* 7.k Set DP_TP_CTL link training to Normal */
> -	if (!intel_crtc_in_sync_group(crtc_state))
> +	if (!port_sync_hold_link_idle(crtc_state))
>   		intel_dp_stop_link_train(intel_dp, crtc_state);
>   
>   	/* 7.l Configure and enable FEC if needed */
> @@ -2977,7 +2984,7 @@ static void hsw_ddi_pre_enable_dp(struct intel_atomic_state *state,
>   	intel_dp_sink_set_fec_ready(intel_dp, crtc_state, true);
>   	intel_dp_start_link_train(state, intel_dp, crtc_state);
>   	if ((port != PORT_A || DISPLAY_VER(display) >= 9) &&
> -	    !intel_crtc_in_sync_group(crtc_state))
> +	    !port_sync_hold_link_idle(crtc_state))
>   		intel_dp_stop_link_train(intel_dp, crtc_state);
>   
>   	intel_ddi_enable_fec(encoder, crtc_state);
> @@ -3369,7 +3376,8 @@ static void trans_port_sync_stop_link_train(struct intel_atomic_state *state,
>   	struct drm_connector *conn;
>   	int i;
>   
> -	if (!crtc_state->sync_secondaries_mask)
> +	if (!port_sync_hold_link_idle(crtc_state) ||
> +	    !intel_crtc_is_sync_primary(crtc_state))
>   		return;
>   
>   	for_each_new_connector_in_state(&state->base, conn, conn_state, i) {
