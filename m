Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C7E606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 13:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqnKNScj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FA8E10FACB;
	Tue, 22 Dec 2026 13:06:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADA8110FACB
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 13:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797944776; x=1829480776;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=iV9C6AQB+AX2ba75lA1vpvxwTIgEK9VnqpKg5DRUjJ8=;
 b=YqnKNScjjHqhsfD+AKKJ30ww9C6W8Xo9FMXZY0UdzhkEJFUnrC9xIKpg
 +YgHuUy7Ap5bX1Cc2hxR4QB2htXe/7sZngpQPvTHWKxkJF42fOBAeoIQp
 P7o48GTdu76RlWxqA8hp0Tr7MRXQNt//FHv1KffIiUvaaUf+4N4ebKO0W
 738v34kJ9kEycmpgVWnbSHD6kmjhRDLL4YfEQqfmhmZVi9biDNQsvnm/x
 kz6zmPEb1LXpQWk4wt/l3KQWt48Q2jMWFdCBUQ2w5oCJRnJvVxXUtKmio
 b5Zt0op6cqyCsAu0uPE7PVzIh5u/69h2Zm9kmU6JdBUTPdrWV1AfKuLT0 Q==;
X-CSE-ConnectionGUID: AxRUMbaVQrej6ZWq+1fTlQ==
X-CSE-MsgGUID: 4lLEZUSbQsqAjeEOHrvvsA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6937258"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6937258"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:06:16 -0800
X-CSE-ConnectionGUID: 0sU2Y+XZQj+aXzub+eLL6w==
X-CSE-MsgGUID: +Z8wNXC0Sr+lzUStJfp7/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19213761"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:06:14 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 05:06:13 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 05:06:13 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.25) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 05:06:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=btkcCF6O6FCIGnBm2ZiD0GbmDLwStIcZcDQrhY8OpsQqY+Q36BT1jCVkhm4GTN3YaNrnmTyaT2qOvMZrK+5o0LiblPXhy+2MXXG7D8L2jeZn3Stn/C+s2IKJrm5hMQDwv257dHzrIQ0XlLdcdxZWg6jmG/BKTj9aoH191pgfzmSeY94kRg3qKsKMDfOyBXkWZMLzY7bC9e0apCfv12Q5yrI2IcT18ERehrHFd9HxNEI0sanDxEfY1a0OPUFISza8XjKRi7VPiBJOcCip4id98O0cnjcm8Y5EbIvbX4gGeRDbTJnxACWUg2MLX8n8sqjOaioOBe99cR1d94HDKNdl4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iV9C6AQB+AX2ba75lA1vpvxwTIgEK9VnqpKg5DRUjJ8=;
 b=jhjQhPGfDoLunJaEMvRXaMjgj0YgOLc2Wd4574vv4LNtLzAA5hQY1dQBwE7ZmxmSciQurOKtTV5vP1KBX/MYKOES35hmS/6g0BnWJeN170Wm7Ytan++tC8K+lzrs7fALl/+cpUA44RoR0AzQf2ey74hI0+h2SCerIH1KIZymvsEp/lusTWEB4OzhEgVVhwsYA6/A+9xY+8GHqeq9eM1Mv9LkwwTZN4ASBfy8hyjh8w46CNg5Tg7acNnaQNTRlW6/M1RL+yGVjs5YyVikhcQyakTPP1rMhWU1VkIbuiUYhapozrbmDDYojtZDJBlYaxnc+hR0XtR/FePRlszp79D6mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by FT1PR11MB875833.namprd11.prod.outlook.com (2603:10b6:170:37::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 13:06:11 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 13:06:11 +0000
Date: Tue, 22 Dec 2026 14:06:06 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <himal.prasad.ghimiray@intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>, Matthew Brost
 <matthew.brost@intel.com>
Subject: Re: [PATCH 6/6] drm/xe/pf: Include VF-owned bad pages in the retired
 VRAM pages
Message-ID: <20261222130606.af6bhzf5efgvarqq@intel.com>
References: <20261221100005.980988-8-tejas.upadhyay@intel.com>
 <20261221100005.980988-14-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221100005.980988-14-tejas.upadhyay@intel.com>
X-ClientProxiedBy: TL2P290CA0022.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::6)
 To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|FT1PR11MB875833:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d181641-6948-4ccc-f033-08df602c59b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|6133799003|22082099003|18002099003|10067099003|261009220027099003|261021123027099003|261009223327099003|261009221227099003|261009221727099003|261009223027099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261102130727099003|5023799004|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: z2ived2Fuj3ALly8wBY4qn3zobZFstiXA/0n5l+E782SV8uzkpYjrTkk92yC51Ck9nKPG5HmnC8E+sN9zZclxJVt5rer37/dnDy+Jn0KlcPntdlFSaGGP9T3B6p1T0SD5xIDvRMAeraLifsoT8b53euRT4RF6+l8b8lVHgmH7fpWLwNMPbBSFP40dZEDupBqd3aFPKpo+sYZ+muQ4bPdW92b1Oj5YHVywq2B3pF/pSEWdpQE24wGxFTrGx6i2VEpXZlzuNDBiquEO+lmWWlzqI5pOi0fG42ZCCTNUBxkjIXb8J/h3bx0isZKAB9MwUPLqL9CipEF3UIu4dx3WWxz6+4cc0bA7UDuT1aNDO1+Z83HW8eRuweSS0cejW5MgnvMUq8nakQrnWbLyZL8r2YWP9UKjpIQj3zuAlCEUK8eyiw1zBvKbXVDsXo78ZDcV1++X7ZA1SIgQWtbx/nFC/f4EyYsknNigCggaF+3NS3IZJVcONtRAaF5oqNVbctRJzpDIFIjziahNXfix1EicNl0mNF6SVwDoN0w1j0zhn00pzV+E8zOWMnHPufpLWQO/z3xKJ0L15E42aGwu1h2BxHw9lEMZwogDvO+iqRPHXcR3FlElAzOC9ql0N6KPccwCQqWJ77uXpzf1jli7e/obNJ6FfXgKF+k2dMiTGPbNfnO+DA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(6133799003)(22082099003)(18002099003)(10067099003)(261009220027099003)(261021123027099003)(261009223327099003)(261009221227099003)(261009221727099003)(261009223027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261102130727099003)(5023799004)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZjA5SXFUYXVZTmRsak1FNDMwN2owSzY4OXlORnE5L1dXbGFkaXZUcEg3V29q?=
 =?utf-8?B?cXZqd1JPMmtSd24zVlBPTWhKVFd5K2NaMXN3eXFEUWFrL2FIRzhSenl1eUxi?=
 =?utf-8?B?SXpsa2pHektuZGFBM1I3bzJLUjZPbk1UZk9TSWhrd2lxdHY2WkxmdXlOOERs?=
 =?utf-8?B?TGhoaStxOTNTWVRReU9oQWRNL1lRR0dFQWxzYUR2dmpwc2E1VVYvaHBOd1Q0?=
 =?utf-8?B?SkQ5YkN5TWlkdHpETG55dmdLdUZyaXpmUXArUWhFT1Eyd0s4YzBkL1gxcU9o?=
 =?utf-8?B?RFd6czMvY1hlb3BvV2w1bGZwRVh3VDRGZmRYTE1ja1dXcG1KSjJkZnRaaEpa?=
 =?utf-8?B?R09sYkNnY3pZYmpqZ0lpZjZmWWh0VDFqR1Y4RW0wY2FlWjlrN3BTV3lsR3px?=
 =?utf-8?B?MjJKbmp6VmovVEt5RVJWMEtVUGZQS0laNUsyNThzRHBaNEJFalgwOWhPY1ZT?=
 =?utf-8?B?NDFIelRTcTMzNWh2K0RTQXhSaUs2dEJFbE5aYnZIQWJSU3lBR0F3S1pockFG?=
 =?utf-8?B?VldFVUQ4Vk1JOU9RYVM5UDA3TUx5UGQ0L09mVUNkaWhqcjJuVTJyMHFZVTFl?=
 =?utf-8?B?anE1MjhjSHRvN1hyeTM2cWVzQjRkdmF6RnRzYUxNSG5HRG9mMXk4UUtvU3hJ?=
 =?utf-8?B?Ui9Ia0g1L3BqclZrMW9sSXNzMi85T1c2eFUvcWZXWWFFZ1dac3MyakRweTYy?=
 =?utf-8?B?UU1ZL203SUNRb05WMGNRaWJQbkdZV0JBcVNaNXdaM1UvTVRseXNId090Q29F?=
 =?utf-8?B?T2hSN2pBeTVaVDhWTmZkeUdIM3RJRVpueDZIMkhyZjE1L1BWUjZSTkZKaFJY?=
 =?utf-8?B?Zkk5QmJ2dDJDNkw4ai9SZkc1V3pQYmtwNUNIVzlLWk03UGRCU0VlbjdROGps?=
 =?utf-8?B?MTVWaGN2anhROXFPVjk2QnBNMEljVmZwdTdyUTExVGdqK1lPQ3I5TVZKSHZ6?=
 =?utf-8?B?T1kxMjJrME1nNGZ4cDRuekdvK05PdnRpaW5pVmZRclc4aXhxN3FORDB6c1Qw?=
 =?utf-8?B?bmZOMlR5dWw4UlNrZWcvKzJsMldBVURTZGtWSW9HSWZKWXpRU1RieS9lOUU4?=
 =?utf-8?B?M3o4WS9RQ3VFeDFMUVA1aCtZaTlOSmFzQXhSeHdVN1EyVVgvcXVBNDN2V05w?=
 =?utf-8?B?cEdsUWVhQWpKOVhucExUc3E0aGJ2Ry9Kdk4xU2lqbzA0RVd1UzVNMk1uTFUx?=
 =?utf-8?B?R1RqM1d6cW5QT2M2VnV5U1MwSSsrZng0VmRMei8xN0x6R1BIb2hZSFJadmpn?=
 =?utf-8?B?TVRndnZtS3dlalhFTXRVNkluMG1URGhKMjhaTzlzNVk1Ulk3SnpzNUxTaW52?=
 =?utf-8?B?M1FjVVlQNE9BOXZEdHpTQnczRWxncUZaMjlnRll4QUswWnZiODFKaEtzR1JM?=
 =?utf-8?B?S1JBZEFRSWxTT0szNDJzdCtZZXcrNmZjNFhzem4wdk9wZGwwbVE0RU9ld0xo?=
 =?utf-8?B?bis0UWhTRFEzL3pwQS9TTXMwVVQycVZWSTVOM25FMVVHMEdIRFpTaDlyQkVv?=
 =?utf-8?B?NkJxK2NUM3BwMXJQODNuRGhaTXkwMEpiNXF2V2VXZm9Uc2JUN2VpbE1hRnE2?=
 =?utf-8?B?aU1vZkJBSE1oblNJeTZFK0E0TXZMQVpHSVpsOU9neU90cHVrUExHVVk2VUlO?=
 =?utf-8?B?U0trUWpZKzBGdjNVNFArMWczczRwa1NaVVpvaEZGTWNjVDN6c2I3RVBNWm9z?=
 =?utf-8?B?VjBMMDdmQTZFTjB3WXZPVjIveVNoWDZQQndJRUhhand2Y3c0cFlOdGNTblBY?=
 =?utf-8?B?amZXSHJhWUg5L3FjSG5HSWZrY1hEcEZkbTIxVThwYU1nKzZlM09YYlFwWW9i?=
 =?utf-8?B?L3FYeWl5TE52UDFwRlRUNTgycjI1dHlpSk0wN0dZcXJuZW9kUW12MU0wZTM0?=
 =?utf-8?B?QmtmQ0ZWME0rd1dYV0FBOStvWlpuVU1GYlVKV3Z3OUp3eWsxbmprazlVeVpx?=
 =?utf-8?B?UE01UWRlU2J3blhZS09Gb09KM0FIU0s2cmZobkNEaGlsOTFMMUk3dzVUYkE1?=
 =?utf-8?B?SDF4R1lQSmZ1a1JKNFo5T2E5Q3crTm1EQTVETGV2SkNJd3NvbE5LR24zRUxE?=
 =?utf-8?B?Ny9EV1NwaFl6L1RHVXlYRngvU00xOUo1L1J3cWZYS1B3eTZVSkdpOS9WNFly?=
 =?utf-8?B?WjR0bTZwb1BBTTNsL295S08yWExZcVN0amUyTmgvL3k1MnFVdnBCdElmVndR?=
 =?utf-8?B?MkFPUzV5Nit4OUNHck9hK2FjT3hkRGxiTkZ6SGJBbFBjM1pUUHBrUG9COTln?=
 =?utf-8?B?OVhOcE1vVHBpczlrZWp1QlZHbkxmNnRFNGlBTFVneFozcFFKWjJGQlpwbElW?=
 =?utf-8?B?aEJEUE8rRmRoL3V5VGpvRkhORWk3RWlwdHg1ZlUrM3p4SnZwOEVYejE4S3Zu?=
 =?utf-8?Q?bmmXlsbV9NEFoziY=3D?=
X-Exchange-RoutingPolicyChecked: hSixNz7bo/bOAa4IDgnD9x40exy98OUYk4dUZjg6XKLJLzbEhQzn9rLP0VvCiEfHkpF4jX+3N7huDQZM5A9XycSeThr6s3RqZlHF+CNmym+QV6Csx7eImKTqu+hqKSfeuQq7Wt69DiRjnOCFAmwrEzIILR9iGEkGgwdIiNa1Od1U85xOvg/BlhM2hDezzGQS31bM6KaDlZ09JvWSz7bOusaqFhXPs8BqxLF6y4VXm4U+sR0JnLAsCI13VB6F7ePbt0dA2lj35YAp2qV5HNYwz1GCAWIDRpA61DPJfcKtklYrb5qBnNOK3vDbMHJw+y1Z8aSR//iez9vPlG84waAmwg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d181641-6948-4ccc-f033-08df602c59b9
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 13:06:11.1028 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FP/ETPILGNoCKM0Kwk7oAqvwdVUfO6tAXMOgsP0TTzX1MqO3ZKrtj7RpDUBRvOif8CbToSyK8/n/BFX+iHQ4kDvda0Ww8nUjU0UZBCLGzKk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB875833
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tejas Upadhyay <tejas.upadhyay@intel.com> wrote on pon [2026-gru-21 15:30:11 +0530]:
> The drm-ras retired pages node and the vram_bad_pages debugfs file only
> list the pages offlined or queued by the PF VRAM managers. Bad pages in
> VF LMEM are tracked separately by the PF, which never reserves them, so
> they are missing.
> 
> Add xe_gt_sriov_pf_bad_pages_walk() to walk the bad pages tracked for
> the VFs on a tile, with their device address and the status last
> reported by the owning VF, and use it on the PF to append these pages to
> both. The device address is computed from the VF PFN through the VF
> LMEM object, which is only valid under the PF master mutex, so the walk
> is done after the VRAM manager locks are dropped.
> 
> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 66 +++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h | 14 ++++
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 18 +++++
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |  1 +
>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          | 54 ++++++++++++++-
>  5 files changed, 151 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> index e5f4341f365b..91437908b811 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> @@ -97,6 +97,32 @@ static int pf_lmem_offset(struct xe_bo *bo, u64 addr, u64 *offset)
>  	return -ENXIO;
>  }
>  
> +/* Inverse of pf_lmem_offset(). */
> +static int pf_lmem_addr(struct xe_bo *bo, u64 offset, u64 *addr)
> +{
> +	struct xe_res_cursor cur;
> +
> +	if (offset >= xe_bo_size(bo))
> +		return -ENXIO;
> +
> +	xe_res_first(bo->ttm.resource, offset, XE_PAGE_SIZE, &cur);
> +	*addr = xe_res_dma(&cur);
> +
> +	return 0;
> +}


Since pf_add_bad_page() already gets the tile-relative addr when the bad
page is recorded, couldn't we just store addr in xe_gt_sriov_pf_bad_page
(which would also help with handing pages back to PF on LMEM release, as
mentioned on patch 1/6)? Then we wouldn't need pf_lmem_addr() or
xe_gt_sriov_pf_config_get_lmem_obj_locked() at all.


> +
> +static enum drm_ras_retired_page_status pf_ras_status(u32 status)
> +{
> +	switch (status) {
> +	case GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING:
> +		return DRM_RAS_RETIRED_PAGE_STATUS_PENDING;
> +	case GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED:
> +		return DRM_RAS_RETIRED_PAGE_STATUS_FAILED;
> +	default:
> +		return DRM_RAS_RETIRED_PAGE_STATUS_RETIRED;
> +	}
> +}
> +
>  static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
>  			   struct xe_gt_sriov_pf_bad_page *new)
>  {
> @@ -490,6 +516,46 @@ int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
>  	return 0;
>  }
>  
> +/**
> + * xe_gt_sriov_pf_bad_pages_walk() - Walk the bad pages tracked in VF LMEM.
> + * @gt: the primary &xe_gt of the tile
> + * @dpa_base: device physical address of the tile's VRAM region
> + * @fn: callback invoked for each page, with the status last reported by the VF
> + * @arg: argument passed to @fn
> + *
> + * This function can only be called on PF, without the VRAM manager lock held.
> + *
> + * Return: 0 on success or the first error returned by @fn.
> + */
> +int xe_gt_sriov_pf_bad_pages_walk(struct xe_gt *gt, u64 dpa_base,
> +				  xe_gt_sriov_pf_bad_page_fn fn, void *arg)
> +{
> +	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
> +	struct xe_gt_sriov_pf_bad_page *page;
> +	struct xe_bo *bo;
> +	u64 addr;
> +	int err;
> +
> +	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	for (n = 1; n <= totalvfs; n++) {
> +		bo = xe_gt_sriov_pf_config_get_lmem_obj_locked(gt, n);
> +		if (!bo)
> +			continue;
> +
> +		list_for_each_entry(page, pf_bad_pages_list(gt, n), link) {
> +			if (pf_lmem_addr(bo, (u64)page->vf_pfn << XE_PTE_SHIFT, &addr))
> +				continue;
> +
> +			err = fn(arg, dpa_base + addr, XE_PAGE_SIZE, pf_ras_status(page->status));
> +			if (err)
> +				return err;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>  static void pf_bad_pages_fini(struct drm_device *drm, void *arg)
>  {
>  	struct xe_gt *gt = arg;
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> index 26bc97fede8e..31694d6e7754 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> @@ -9,9 +9,15 @@
>  #include <linux/errno.h>
>  #include <linux/types.h>
>  
> +#include <uapi/drm/drm_ras.h>
> +
>  struct xe_bo;
>  struct xe_gt;
>  
> +/* @dpa is the device physical address of the page */
> +typedef int (*xe_gt_sriov_pf_bad_page_fn)(void *arg, u64 dpa, u64 size,
> +					  enum drm_ras_retired_page_status status);
> +
>  #ifdef CONFIG_PCI_IOV
>  int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt);
>  void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt);
> @@ -22,12 +28,20 @@ int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
>  				   u32 start, u32 limit, u32 *pfns, u32 *remaining);
>  int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
>  					  const u32 *msg, u32 msg_len);
> +int xe_gt_sriov_pf_bad_pages_walk(struct xe_gt *gt, u64 dpa_base,
> +				  xe_gt_sriov_pf_bad_page_fn fn, void *arg);
>  #else
>  static inline int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
>  					       bool permanent)
>  {
>  	return -ENODEV;
>  }
> +
> +static inline int xe_gt_sriov_pf_bad_pages_walk(struct xe_gt *gt, u64 dpa_base,
> +						xe_gt_sriov_pf_bad_page_fn fn, void *arg)
> +{
> +	return 0;
> +}
>  #endif
>  
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> index 0b3c536a7375..2a6b7829bf96 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -1956,6 +1956,24 @@ struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj(struct xe_gt *gt, unsigned int
>  	return xe_bo_get(pf_get_vf_config_lmem_obj(gt, vfid));
>  }
>  
> +/**
> + * xe_gt_sriov_pf_config_get_lmem_obj_locked() - Get the struct &xe_bo backing VF LMEM.
> + * @gt: the &xe_gt
> + * @vfid: the VF identifier (can't be 0)
> + *
> + * This function can only be called on PF with the master mutex held. The
> + * returned object stays valid only while the mutex is held.
> + *
> + * Return: pointer to struct &xe_bo backing VF LMEM (if any).
> + */
> +struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj_locked(struct xe_gt *gt, unsigned int vfid)
> +{
> +	xe_gt_assert(gt, vfid);
> +	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	return pf_get_vf_config_lmem_obj(gt, vfid);
> +}
> +
>  /**
>   * xe_gt_sriov_pf_config_find_lmem_owner() - Find the VF whose LMEM is backed by a BO.
>   * @gt: the primary &xe_gt of the tile
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> index 4f090ac11afc..8833311b3021 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> @@ -50,6 +50,7 @@ int xe_gt_sriov_pf_config_set_lmem_locked(struct xe_gt *gt, unsigned int vfid, u
>  int xe_gt_sriov_pf_config_bulk_set_lmem_locked(struct xe_gt *gt, unsigned int vfid,
>  					       unsigned int num_vfs, u64 size);
>  struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj(struct xe_gt *gt, unsigned int vfid);
> +struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj_locked(struct xe_gt *gt, unsigned int vfid);
>  unsigned int xe_gt_sriov_pf_config_find_lmem_owner(struct xe_gt *gt, struct xe_bo *bo);
>  int xe_gt_sriov_pf_config_query_lmem_bad_pages(struct xe_gt *gt, unsigned int vfid,
>  					       u32 start, u32 limit, u32 *pfns, u32 *remaining);
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index 3a485de8f60d..6d1379adaf88 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -712,6 +712,42 @@ u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man)
>  	return avail;
>  }
>  
> +/* Bad pages in VF LMEM are tracked by the PF, but retired by the VFs. */
> +static int xe_ttm_vram_walk_vf_bad_pages(struct xe_device *xe,
> +					 xe_gt_sriov_pf_bad_page_fn fn, void *arg)
> +{
> +	struct xe_tile *tile;
> +	u8 id;
> +	int ret;
> +
> +	if (!IS_SRIOV_PF(xe))
> +		return 0;
> +
> +	for_each_tile(tile, xe, id) {
> +		if (!tile->mem.vram)
> +			continue;
> +
> +		ret = xe_gt_sriov_pf_bad_pages_walk(tile->primary_gt,
> +						    tile->mem.vram->dpa_base, fn, arg);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int retired_vf_page_add(void *arg, u64 dpa, u64 size,
> +			       enum drm_ras_retired_page_status status)
> +{
> +	struct drm_ras_retired_page page = {
> +		.address = dpa,
> +		.size = size,
> +		.status = status,
> +	};
> +
> +	return drm_ras_retired_pages_add(arg, &page);
> +}
> +
>  /**
>   * xe_ttm_vram_get_retired_pages - Get a snapshot of the retired VRAM pages
>   * @xe: xe device instance
> @@ -766,7 +802,7 @@ int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_p
>  		}
>  	}
>  
> -	return 0;
> +	return xe_ttm_vram_walk_vf_bad_pages(xe, retired_vf_page_add, list);
>  }
>  
>  static int xe_ttm_vram_purge_page(struct xe_device *xe, struct xe_bo *bo)
> @@ -1257,6 +1293,20 @@ int xe_ttm_vram_inject_fault(struct xe_device *xe)
>  }
>  EXPORT_SYMBOL(xe_ttm_vram_inject_fault);
>  
> +static int vram_bad_vf_page_show(void *arg, u64 dpa, u64 size,
> +				 enum drm_ras_retired_page_status status)
> +{
> +	static const char status_char[] = {
> +		[DRM_RAS_RETIRED_PAGE_STATUS_RETIRED] = 'R',
> +		[DRM_RAS_RETIRED_PAGE_STATUS_PENDING] = 'P',
> +		[DRM_RAS_RETIRED_PAGE_STATUS_FAILED] = 'F',
> +	};
> +
> +	seq_printf(arg, "0x%016llx : 0x%016llx : %c\n", dpa >> PAGE_SHIFT, size,
> +		   status_char[status]);


Nit: dpa is shifted by PAGE_SHIFT here, while size is passed as
XE_PAGE_SIZE. We should use the same page units.


Thanks,
Piotr

> +	return 0;
> +}
> +
>  static int vram_bad_pages_show(struct seq_file *m, void *unused)
>  {
>  	struct xe_device *xe = m->private;
> @@ -1296,7 +1346,7 @@ static int vram_bad_pages_show(struct seq_file *m, void *unused)
>  		mutex_unlock(&mgr->lock);
>  	}
>  
> -	return 0;
> +	return xe_ttm_vram_walk_vf_bad_pages(xe, vram_bad_vf_page_show, m);
>  }
>  DEFINE_SHOW_ATTRIBUTE(vram_bad_pages);
>  
> -- 
> 2.52.0
> 

-- 
