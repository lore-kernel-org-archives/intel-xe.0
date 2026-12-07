Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EACC606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 22:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AaMeuOaS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C55FB10F6E3;
	Mon,  7 Dec 2026 22:41:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BAEB10F6EB
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 22:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796683281; x=1828219281;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=XBA4s3JdO7in0bhrdw2eKB/qXnYIzCjKu5laiPJxis0=;
 b=AaMeuOaSz5aGGyfNRFeB9hZkOayOwDCPgYNe3Lz8lTlOLRa3kSwiGOHM
 0EO675W/p+P79fmH3errKg0mPUbhbKKyXe1NqHwCDE556xYV3p7WBedYG
 1tSfeyBjLMo2rnxLpZ6yKvqxVSK8g6evVR3k/hZQ/16XgY7rj+ohqlH47
 3Ij2QQmW57d1kcZMmpnFsSe99HYEHC9e9kIKGJia4LsOwAsSwNNtn7UNa
 +uGsnCbGQqRJJcGsuosyeIIs/4XHJLHP74nDZoaToJEuBk9VPcaI1rRHx
 vhGdZf9sLcKD8k93Lh9WhyHmiwAyXmp76YkVOKk3K/9jb6zCvYoqdddiu g==;
X-CSE-ConnectionGUID: XZ2AIAuwRtm+//Wj6DBMuw==
X-CSE-MsgGUID: BFoNly9aQBmRAAAJsCJvtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5536329"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5536329"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:41:20 -0800
X-CSE-ConnectionGUID: 3R7HnCWEQdW1FwGkNJYbkQ==
X-CSE-MsgGUID: TOYP0ugOQAiushQpilyFRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15120914"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:41:20 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:41:19 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 14:41:19 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.10) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:41:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dJLHl4T6PYIAbV/4UK2E1TPiCbG+4jA9AM4FGItl8IIODEXdxZVMcYUqxeti/4mvvj5Ay2O0D8DJLZUjbLmn6TDEZNAgg9dMd6KeRA8FqzdQGruVZ87KvOcw1zy9+OHTB+f0E/PBo1+heKjodcg+gwlRllvbMWyEYtAVx52tcZnLAiULaX9KjdfPr4jzY+pbh8/571oTV+9r970YtSM19V7lhy2CU4yxUBGkmVrLscMq4MCLNtQ1j2LJNlCL8e0cWphhfZrQGVluMDBy0DFaVnxpwYnQkWmLCTcbCKxx5z1x5F5i7gp91PXnm0QPABeseSa56wwYwJhVHJdsL6ORHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XBA4s3JdO7in0bhrdw2eKB/qXnYIzCjKu5laiPJxis0=;
 b=tbYyJwNQcrZiH8W68tQOR0n4zT1kWKPCQvI19xQI1QzVpUrhOB6aq06F66trWHzlW9p3LtXPIGQoXhgvs/eek+Pqh97lUg125s4iJIdFW42wKSjgZENmoZ/4k0Us9YJoqYKWhB/MJge+9slmWvwg+wvCcBsXuTWi5EpuS6yW3eX/uChfueRcDhWp0Ph6bRtBmBH3HCfdAO8gidLqXs2f9iwcxJzsqam9VTyMIu+u5ztzEvjAolHhPeUBtNclwIh+5IKkHcFcQEJk0JJaP5IKkLLlZYxkwYwBhER4iR70xMOpELY9/Ois++j9lJ2C2dNXL8/FlAS2t6gfC9SPRtW5uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by CY8PR11MB7267.namprd11.prod.outlook.com (2603:10b6:930:9a::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:41:16 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:41:16 +0000
Message-ID: <884436f6-0d59-4a8d-88c5-3728958d72be@intel.com>
Date: Mon, 7 Dec 2026 14:41:12 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 05/11] drm/xe/pf: Enable VF Guc log and debug state capture
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
 <20261204144712.3520695-18-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261204144712.3520695-18-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY1P220CA0049.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::15) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|CY8PR11MB7267:EE_
X-MS-Office365-Filtering-Correlation-Id: 65371741-ae84-44f4-a871-08df54b33414
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|18002099003|22082099003|56012099006|10067099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: w2yAYmusRroo0EgVWXY8PzXDauNQBGmdwToGz/8ZGdjeSOlvzxypj5cObe7UaLMiabnULFts/avK/7KpJAjsvIM39188Y761p3DfXbCHkaA3qrq4wMzsbWRrbe9vqkuxuEShRrFE3VYO21OE9K7feviG07a5HdDnlvFSmUVczsIxwFzye7//X/pZ8I+18LqtT91zaBHpXrLRTHQHMyfd/3do2E6fCa1uhxc4Ise0BCS3LmocojvZ/qxX8Obq+9/Xo78X5CBFNgCogdwguZSqLAmG20k402M653snJtf6hXHrLlvjaX8kqae057YPtQaVJ74po7wC9WcRCeK6ywguCvBKM8hMkl7Ug5nOb6YZqPouE7u4pbawugAqEMRhtM9E6mfh9fUsYXfvClGXyYlbJYUkuhmECvscPDhabd7h0BHdT8Go1pGXFVR7y1OIPFnqI8BWcfLxnTw1aekSwIQMniqpIkIig3iVsuUlC0TnPGcMKKDcKIRcOwDVBh/ORQejRi/B7WUL3ysjKmpqZ98tI1303lluBXTT9RSfriwPaq1d51UW+lLpnjqrjr43lBSjDNDXcPOJ/SHzaK998YSuNP88MeJEtPaVZ86bTUqUaY4IISdPalr9rn65G89Xv6NYZ8ZqSOS5zLjhm3p2+eCgTK11tBh5NZbpObTeSvQiJVA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TTE0WHZpa3c3N2lOaDJqR05lWnZTZmQrTmh4S0EvY3pjcCs5b09Gb1hmbS9i?=
 =?utf-8?B?SmcwS3JhSkNsZVdFWUcrbEd6enBQeTQva3ZsWEt5SDZBWVc1WTl5a054U21Y?=
 =?utf-8?B?VDB0VTNqc2Y4SGRlVklhSzFoY3B3OERaMzJJQkJRdzZpSkthdEd1U2tXd2Rr?=
 =?utf-8?B?RCtUMmFZR3FtdUdRa2RteWd0ZVNoellHaEtnclYveDdlaXdDUldkQU1QRHcy?=
 =?utf-8?B?dGxjSGhMN3JpSGZkQUtCd0Vnd21OdjRGdHJjaVkwemxOVzFSNVY4VnhxckMw?=
 =?utf-8?B?V25vMi9XOTlVbmVqVTBEclB1QmlmNHUxTDF0Q0xENFc4RUJUOWo0NEg5bWZR?=
 =?utf-8?B?QmFtRGJPTGd4UzNjeXFyeFVJd2RaSVJlUFJBQUdUV2lENms1aUZURExBQVor?=
 =?utf-8?B?b2VtUUlnaWJNdEhxb25YNkZzZ3VrR1NvY0tqN3NNL0dubVF2bTJSWndTdUVC?=
 =?utf-8?B?Ump3NFVnZ3Y0MWtUNHRWL1RqUkdhM21yeHV6b3ZYemtHeGxuanY4WFFWQXpX?=
 =?utf-8?B?aTIrQXl0VWNGL3pwZHFqWEdQN2I2YlZHZFJObTBuZW9jMGxPc3NPQUQycXJl?=
 =?utf-8?B?eUFTNWl3R0tBVU5ZbmV5VHFGQ0ppZnpqeDFVMi83K2tiL2Ewc2szejVQclB2?=
 =?utf-8?B?elhHSTJMYUk0SWE2L0JMRlNqbWdOQlZ5d2xmemZ2VlhsN2FmQzhETjU5ZHc4?=
 =?utf-8?B?U01HdnRJaTlqUFA2ajdkT0VPMG5oY2dxYkxYd21ha3cwZXZTMXYzZjhlTlU0?=
 =?utf-8?B?TENVV3NUVWhFWEZJNTdTUlNUdUY0OEVEMk1rSFplMWExa09qeFMxYkRwczV2?=
 =?utf-8?B?MjE4cngyM05sdXYwR2VRM1lWVFdEcmFwSGo4L0VuVXVUb09tVjhQRk9OZ3Z4?=
 =?utf-8?B?R3MvZEs4UEprMmpBTThCa2hxaXFjWEZxOVlHN2RaSGVLNXdjSmNNczhobEtG?=
 =?utf-8?B?N1NBMnpadDFJSTZPZGhBTFpRemEzY1NzZ2JKZTVFYm1LcmFiQzdwV3NVbm1o?=
 =?utf-8?B?d1ByVjJBNWFPb3JxY2Zic0tKOG5kYlM3OHpxcysrS213ZUhHank1OUFmMVgr?=
 =?utf-8?B?TWVUOVVvK1FmREJNUzlVb20rQnl2Tmh3eENNUThHKzYzejNwcEpvRFpCMWNr?=
 =?utf-8?B?VUwzMGJXSHU3YncxQkVMK1pBVHdFdkF6Yk9QQW8wcFFiS1JmVklBVzZHS29P?=
 =?utf-8?B?QUd1TUZGSng4MGhNS0ZiOWNHZ2x2ekJ5Q0lDaUpnbWN3VnZVMVhIV3BNR2p4?=
 =?utf-8?B?OFp3Z0dHYUpyQXd4Z3gvaXZiSWRCUEZRM0RXSU0wUkxRY1d6NDNpZXFpRTZY?=
 =?utf-8?B?c0tvd3ZwQ2FoY3AzbHBMTCtRdFBja21GbUJVRlE0Yk5wL3hvRXo5SFhMZkZM?=
 =?utf-8?B?eW13bkpaNEVMSzB3cHMzSU1JT3Z3UWVrUTlSZzJ1MVZVb1A3K2dKbXNFMWJF?=
 =?utf-8?B?Q29QYUdKSHk0M0JTZm11Uzg3Sk9WMlBiVVFVNG96cjFZblZYK2VqUVB6OVFh?=
 =?utf-8?B?SU1USzcvSlI3YTBqcEVUYVN0bjdNeXc3Ymw4dGZuRHM1OFZaNFJVTzNvbjNx?=
 =?utf-8?B?b3lkMXZuME9MV0hMc2dWOEZpd1VKcmRKeFRNTDlaMmYxSnFaeXJTUjRybmJM?=
 =?utf-8?B?Uk8vTGk5MlVBNlEyWTN5b0NZUmxJNXJVWXg1amt0VjlzNG1vOUROVE15cFVW?=
 =?utf-8?B?QVV1R1I1bWhDaWhnd1dQdldNbUpJNm9lOHJkYTRIcDNOTFZZUXI5aTViR2lU?=
 =?utf-8?B?cUt2Q0k2L1NpeWY5VGU1NEpoenRKQ0Q3blBpeW8zMUZPU2xNTDhTUG13NTdm?=
 =?utf-8?B?RGZoM2Yra3BuVEc4eGZ1NG11UlYrQ1BOS1JZM28zbWQ2MC96KzYwdHQ4OXAy?=
 =?utf-8?B?cnVyeGlpdDBqT3RRblVaQlpmTHMyaEFYSUhiMHlOVEdXTVpIeGxQSmUzdjlG?=
 =?utf-8?B?Q1N6aUIxUzQ0VDYrRjYvZERNdXREbFo3eG1xdVQrZm9WRFN2LytDVmRhNFFw?=
 =?utf-8?B?NUhQbWRxSTJtUlBvaWIyeHpTdks1bUdTLzVzSjFZYWhlQXJnVUd0dEl3VGNI?=
 =?utf-8?B?aEhZMmFHK09Ga1M3NDNDUnZoLzIxUldEb0Q0eGc2SnppMGlrTHhGZUt3ODVo?=
 =?utf-8?B?Z2luZWw1MTdsQ01yM3gvRW5EOCthWUF5aHloVHRLZUhwRmFqYWtPeEZ6bjZP?=
 =?utf-8?B?UjZSbS85S2gzVmNMUGcyaUpOVWd0Nnc0K1dYTWN5UlhyVHJXWU54VGZEN3g3?=
 =?utf-8?B?aDdqR0tyMU5hYzFqVjZ3VXd4czNGcGw2TnBVR2RqTjJKQkkyVnVvb0pZY2oy?=
 =?utf-8?B?UmNEMDBLcnI0NnozTmhJczhNOHczMWZ0b215ODJSTnJwWWc5TFczbE9ZeWkr?=
 =?utf-8?Q?vWYFQQQI/ZXhCLD8=3D?=
X-Exchange-RoutingPolicyChecked: eILklnUeTqkJFGUjnKckqG4dddCRk0gcDpRoAcDRn8a3PfIxhe5BAy0dJ1h2ie4Esk6qgGDvYwoEz306OiPbz4WoEkguJ46DCp9E8UPNuDgehEnJWQ+yy2T94M1CaNPdxPEnNPZKxt5C5XV+u7AEno3uQ+w4GwZhhWQBVV33UujxplZiIho9HENYoDEnzOA4nAwotq+Ozkv4aco33OCAXOd6dRDxgCNQfG6T3b4njKFipW6dNYj5jOp1jUrZFfW2J8TZZ1FuUuwf5GDTMLQjSqPZ4EkCwKvbE1/x76Kb2psCuAapFGbHqeElvkm4tjoIsnZOS2JmXS3DnomTORp2gg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 65371741-ae84-44f4-a871-08df54b33414
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:41:16.0680 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BXT6Lbb1hWJZfw3+GI8QlCUFvJfVGpvvSgN7OixN6J3T8AzzHq1+9jzljQVFsoqRxbPtk6aea7bfQu64OmftcEVMpMwenCCMeUysanY93lc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7267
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 6:47 AM, Satyanarayana K V P wrote:
> Starting with GuC 70.84.0, the PF can enable a VF's access to its GuC log
> and debug state capture independently.
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c | 30 ++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h |  4 +++
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.c | 22 ++++++++++++++++
>   3 files changed, 56 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> index ee8054cca183..2235e0ea5ce8 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -192,6 +192,36 @@ static int pf_push_vf_cfg_dbs(struct xe_gt *gt, unsigned int vfid, u32 begin, u3
>   	return pf_push_vf_cfg_klvs(gt, vfid, 2, klvs, ARRAY_SIZE(klvs));
>   }
>   
> +static int pf_push_vf_cfg_guc_log(struct xe_gt *gt, unsigned int vfid, u32 enable)
> +{
> +	u32 klvs[] = {
> +		PREP_GUC_KLV_TAG(SELF_CFG_GUC_LOG_ENABLE),
> +		enable,
> +	};
> +
> +	return pf_push_vf_cfg_klvs(gt, vfid, 1, klvs, ARRAY_SIZE(klvs));
> +}
> +
> +static int pf_push_vf_cfg_debug_state_capture(struct xe_gt *gt, unsigned int vfid, u32 enable)
> +{
> +	u32 klvs[] = {
> +		PREP_GUC_KLV_TAG(SELF_CFG_DEBUG_STATE_CAPTURE_ENABLE),
> +		enable,
> +	};
> +
> +	return pf_push_vf_cfg_klvs(gt, vfid, 1, klvs, ARRAY_SIZE(klvs));
> +}
> +
> +int xe_gt_sriov_pf_cfg_vf_guc_log(struct xe_gt *gt, unsigned int vfid, bool enable)
> +{
> +	return pf_push_vf_cfg_guc_log(gt, vfid, enable);
> +}
> +
> +int xe_gt_sriov_pf_cfg_vf_debug_state_capture(struct xe_gt *gt, unsigned int vfid, bool enable)
> +{
> +	return pf_push_vf_cfg_debug_state_capture(gt, vfid, enable);
> +}
> +
>   static int pf_push_vf_grp_cfg_u32(struct xe_gt *gt, unsigned int vfid,
>   				  u16 key, const u32 *values, u32 count)
>   {
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> index 0d45dc9672e7..97a84aab3c88 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> @@ -118,4 +118,8 @@ int xe_gt_sriov_pf_config_print_lmem(struct xe_gt *gt, struct drm_printer *p);
>   
>   int xe_gt_sriov_pf_config_print_available_ggtt(struct xe_gt *gt, struct drm_printer *p);
>   
> +int xe_gt_sriov_pf_cfg_vf_guc_log(struct xe_gt *gt, unsigned int vfid, bool enable);
> +int xe_gt_sriov_pf_cfg_vf_debug_state_capture(struct xe_gt *gt, unsigned int vfid,
> +					      bool enable);
> +
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> index 598fd77c230f..04f30cd00a6f 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> @@ -6,6 +6,7 @@
>   #include "xe_assert.h"
>   #include "xe_device.h"
>   #include "xe_gt_sriov_pf_config.h"
> +#include "xe_gt_sriov_pf_helpers.h"
>   #include "xe_gt_sriov_pf_policy.h"
>   #include "xe_lmtt.h"
>   #include "xe_sriov.h"
> @@ -33,6 +34,25 @@ static bool pf_auto_provisioning_mode(struct xe_device *xe)
>   	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_AUTO;
>   }
>   
> +static int pf_config_guc_debug_logs(struct xe_gt *gt, unsigned int num_vfs, bool enable)
> +{
> +	unsigned int n;
> +	int result = 0;
> +	int err;
> +
> +	if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +		return 0;
> +
> +	for (n = 1; n <= num_vfs; n++) {
> +		err = xe_gt_sriov_pf_cfg_vf_guc_log(gt, n, enable);

The GuC log must not be enabled by default on VF even if the GuC is new 
enough. The GuC will copy to VF the whole GuC log, which contains info 
regarding the PF and other VFs. This should therefore only be explicitly 
enabled by the admin for debug purposes, so we need an interface for the 
admin to opt in. I think a per-vf sysfs (with a global variant to set 
them all at the same time) it's probably the cleaner option.

> +		result = result ?: err;
> +		err = xe_gt_sriov_pf_cfg_vf_debug_state_capture(gt, n, enable);

The capture should be safe to always enable because AFAIK VF should only 
receive the capture info of its own contexts, but we should probably 
confirm with the GuC team.

> +		result = result ?: err;
> +	}
> +
> +	return result;
> +}
> +
>   static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
>   {
>   	struct xe_gt *gt;
> @@ -43,6 +63,8 @@ static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
>   	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
>   
>   	for_each_gt(gt, xe, id) {
> +		err = pf_config_guc_debug_logs(gt, num_vfs, true);
> +		result = result ?: err;
>   		err = xe_gt_sriov_pf_config_set_fair_sched_locked(gt, num_vfs);
>   		result = result ?: err;
>   		err = xe_gt_sriov_pf_config_set_fair_locked(gt, VFID(1), num_vfs);

