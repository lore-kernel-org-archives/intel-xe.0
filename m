Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62937606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 16:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HbXID4jX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27B06112A9B;
	Wed, 16 Dec 2026 16:10:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3DC4112A90
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 16:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797437441; x=1828973441;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ZEeWusiPAygGQm6weWtSvY+At8GQ8xQDLdcEnN6Pymg=;
 b=HbXID4jXuFNK/LJgUAohiX0VYQD+2NdSsXujeeWq2KstJUVC3mHq1WNx
 PZXlL+gOf/axMrJajFnuM/e5GnyJT7GhZFC2ZdWbNlJMyk33C17SdfxVh
 7gEVy/knfmVbHUDUwN5MUkKacVIDaN404syCXfnswM5OGYye5zWwoD5B+
 kVJBChcZU6if+qN8LTniqhGBab6DKCMpBd6wbdRblTdY6nAN38llAv99j
 Iis+GtI9mh19zGa2LzOxQs+CT4ntfOnLSbO3/KHI8c0M4PXdcFSMIlQ7j
 SR3fCpgs09Q8+WusVak7Jm/0mIPG0e9zfuezH6Wm7Iy9JMxmUo8meph27 A==;
X-CSE-ConnectionGUID: wRNqpeFfTAyWEJ1Ul49U4g==
X-CSE-MsgGUID: Ec21ysoGQNyTtO9C304zqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6437715"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6437715"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 08:10:41 -0800
X-CSE-ConnectionGUID: aEpZ7hmqS/m7NLNmGOS3uA==
X-CSE-MsgGUID: afn+jcOeSI2bhLf9mmHyvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17897748"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 08:10:40 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 08:10:39 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 08:10:39 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.27) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 08:10:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w3XuISroGYg5iRAFFwBKxw7BSNhQ8tLBRHlcmqOSA/tNbFKHk5+Sx64vRLSqOjFOO5Jv6I4EtIMmX1GiuqZHo9WSUNcBh6F6LZMvkRFC9Kxo6zZjlHbNmZaoPJRbj/1VBr8RkwV3mln/nPAWBvW340KC+igSSb4175nmJ7Hra2daCUjSesxt7RaiuBzf6sC8IKprSPd6OEqcQHeL//Ly2QFDQhZrl9sZdl95rUqQfrjRz1/hcLCFJrYdQkuSR1jH8qC0SZC4CWeW62aRBZNYR9z7rqtygKZHVitbx7oQk622byTsQUV7nQJnraChKiwh4UARawBgNbKpVo6Iksqw/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZEeWusiPAygGQm6weWtSvY+At8GQ8xQDLdcEnN6Pymg=;
 b=S6FHT+JqaWYrGS0LPaWG4tWw/srT5fY3Z5jsXJLYesdrtoNAsnqpPHCupVuFbIkTaqlmOCXpC8PkjOzEI5fiKF7k1HvJgl7khohq5EWe7kGbhWjH/Wfyjhd9HGtb8Xcw8SLFzZf9ZeaFpkWb9XSIVUq/tLIjLxIWeRGXiWHLKPDbmmMxpSCy55GBqcYS98IuEDJ1ujJZqjl7bQQxYu1LFpZxOrSBxfKbgYm2sfQBkvVYBncvocUt4HvGvVqKWj+YyAQm4NVi43sscLsZjPKP6IIBUskf1M0Nzy4AJJb07IqYI7GzfYxW5UDz2jNQLOtofPx93e4Ix3tf/2q0woDEPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by SA1PR11MB7040.namprd11.prod.outlook.com
 (2603:10b6:806:2b7::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Wed, 16 Dec
 2026 16:10:33 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 16:10:32 +0000
Message-ID: <03783384-aac1-4e76-8f3c-6038a05b1005@intel.com>
Date: Wed, 16 Dec 2026 21:40:24 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 03/14] drm/xe/vsec: Cache the telemetry GUID of each
 PMT record
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
 <20261216151220.843098-19-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261216151220.843098-19-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0109.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b5::14) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|SA1PR11MB7040:EE_
X-MS-Office365-Filtering-Correlation-Id: f9769081-c8a8-48b6-65f0-08df5b8f1be6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|18002099003|22082099003|261028144727099003|10067099003|261021121427099003|261022115727099003|261022105027099003|261026121527099003|261009223027099003|261026140227099003|261102123227099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 4DxfMskHl7yVqdpvRFJjIadN1I7S4bzPoC53FkW/OoL2scAbTdMdTYoOEHMHuUP1X40y7JqlnGuVNv9rNv0X2ZUP1eGZFNaaLcx18NnDPEBBhKbUt1edhWI/brODmikmPd/vktpLMPO8lC/7eVolnzaOmGvpHISvWr1dk91I6ovSZi53UkUat7EHUoJiuzARLfeAYGLANzbt3sDdX///eevRzxjnLNQ8Fk/UPU1H5+NcbUby0jmz9ZBMH5uKkI1xGcbU8iQPfmES9zp1f1ewZRLRAWZny5s47VZBGwPkuZcnNJMElTcOJ2SrG2/bzp/Nd8UpwOhY2EoUCJGxInopZNMmCUvpicTnsjUbM5/WC0m3E/Su49UhK/Cr64DFuE3WKO74qn1ZAc8FgILG844PZfogcgQygH7x+DMDMDGwfkOY9KOEWiE+D4qNAm3mYXNnIJ5L0sCSK79moOy6l6RA7u4Tju1TtS1Op5mvMKwkdsOB16RVc+T9b0zQ1oXgymGoLXUWuAQf3HZoruVXwgw+fWK24Fg2XMz92Dcu0ixAfde1/cLCSoshmefeCze6YnSgWUXAKhdNftqJoPgFA7h61sUv5efS1JOvutyBq8B7CyKUVDnIwHPQxuR3Ej0/8/6ZxrdktOWM8krAIHpHtAhnANMVMI+Pn2OFm21h1ZWzZX4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(22082099003)(261028144727099003)(10067099003)(261021121427099003)(261022115727099003)(261022105027099003)(261026121527099003)(261009223027099003)(261026140227099003)(261102123227099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NXgzYW5ibjZNNGV5eTlJTXVrV1pyMGNOVjBLVlA4RU5CWVNsdjVqNjdLVnla?=
 =?utf-8?B?bngrTFNMN2VrU0dja1N3c1BKQkFGMGRBbkF2QzZWSUZEc2QxN1BlZDB3ZW92?=
 =?utf-8?B?Rk9xNms3RmFmeWQrYmJxRXkzdUtEWDlrcFNhcEJNSm44RWQxOHhTQ0pRSllu?=
 =?utf-8?B?MDRKNGRNRnNybTFFazZOdlhucVducDdaR2FseEtodzJIY0tZeHFJTTV3NFp5?=
 =?utf-8?B?RW4rRFNORjdDRWJ5WjVXM2hmV0cxTVVkL1N5S0cvR21tOXMrcVpUWjg1azky?=
 =?utf-8?B?SWxvVmQ1ME9QbzVlYU5SaThpbFphbzZNLzg0NkVEZGZ6WVJEQ3NpbVJ1bXd3?=
 =?utf-8?B?c05GNzlsUjE4eEp1WTZIb1BBQ2h6NXllT1g5MEE0R255bVgxZ0VWcStXSkVG?=
 =?utf-8?B?YlVaVUZubmZxdmpNQ2s3emRCblVYTmtPOWQ0SE0rcHBIeENZMG1SUURhdU1I?=
 =?utf-8?B?SlNHWlc4djgvc1g3Q01pUEJCSDdDTW84RXJtWVBxL2pZRHZsRHVCYVlkMU10?=
 =?utf-8?B?ZlZOcDRNV0hPVmNHMXRZNXkzY0JKcnFxckd1Mm56MllmSDZCbVZCWXZqMEp4?=
 =?utf-8?B?VCtTSk1QVTF1eDJ3ZXJBZkVjNklWYmZIT2dLVnFtRUZNaXBRcXZ5UlI1R3d5?=
 =?utf-8?B?RzhwcmtodUVrdksrcjJvRElwN3JWcW5XQ3NZSnZKVnhXOUM3c05mT1RZWVlp?=
 =?utf-8?B?TmNVNFFmUmlRUmg5RWVqTUFubytxY1VVZEI0UlZmRUVJWnNqNk1NbG1vbEZ6?=
 =?utf-8?B?RVhINUZ4TWZkTG9NdXA4ZlRtVVRMSmEybFA3RVcwTktxTkpVSWoyMjZvbHAv?=
 =?utf-8?B?bVhZMUd1K3QwVVJmMGVTaDJVQ1BxRDh0U2o4YUdTTXF0ajQ4TGNqR3N3OVFX?=
 =?utf-8?B?djdnd21uVVI1cHlzYkQvQXZiN1BHK0UycVV6NitaWjladGt3bEJVdUdCRTA5?=
 =?utf-8?B?ZkRPeWJWZlBLeXh1WHc3dzYxQjlpWWFlVmR2eEdDWHRMVjNpNFlmMmpwWDJx?=
 =?utf-8?B?SndMWmVlVzlDQittMFRCUkFXV24xSEpYUGhwaWUvbXMrSTdLVnY1NnNReFZx?=
 =?utf-8?B?YnY2bm9wc1dMTk14OGtyM3JYTmwyMVBBYkg1UGlrbXEwZ1VaQ0Z1N3l2eENX?=
 =?utf-8?B?U2JUTXpMOG9JUkUwcWx3ZkE4YVBJY1BrVUxrUTYzdGdhQWlXZHBvdjRiTnhB?=
 =?utf-8?B?aHpXdUJvVkYvdWEreGxOR2Nmc01MREUwZ21EMlJrVXpGMmlzQ25mbXhIZnM5?=
 =?utf-8?B?VDBIb0FaUS9jRnBSaHZLdGRiTGVjenVCakhnUkRuNE9VMDBRZ0hTd1doRkNu?=
 =?utf-8?B?QVdNQlRnT2duSThsUXpDOURVQVVhTjhPaHgxdlhhTGhUUG1YZnhRbTFRZktt?=
 =?utf-8?B?N1RaWmdWWjZuRFJDQXl2NzNkRGg2dUQxY2tjUVE2SDlwaFJkY2l1eDZEOEpR?=
 =?utf-8?B?WXI2UjgzNmNjeHFpVDBramdvbm85Z05Yd3V2bFp3UjZRWDgvLzhqRUoydkdK?=
 =?utf-8?B?dzFTbStvcUlKU1F4UXM3S1A1emhDdEZPL2tOWk9pSE9vZjBESXZZamRVOStx?=
 =?utf-8?B?M09GTlVmaFRDY2x0dXBtL0tSUHVSOVlPMmRHNFR5SlZUZkt4UHU2TnNyK3k5?=
 =?utf-8?B?clBXVkJBRjBDQW1GdDlaVE5jSW1OaHdGRGwwUzFCV3JINzVGMkd6TGFkQU5G?=
 =?utf-8?B?WTVhdzFmVG1FVDhtV2VGNG1tQTZ2eEZvd1BGWE13Y0p6dko3b2NnaDVkY2tk?=
 =?utf-8?B?ZlViUEhTVGE0NzlwMEllWlgvS1Nia1RIUURsOXhwSzJZbWZBNjlRN3JKc0Fa?=
 =?utf-8?B?QUg2MnFuWjNzQldKK3VWOXlQNTY0NE5YMFR2d2Q0Lysra1liWUsxc3d6K0pu?=
 =?utf-8?B?OFlZSzlmTnIyRG5zWHNmVU4xUkd5di9ENG9qWjBBSkFVc0wzeEZaMDBmOEM3?=
 =?utf-8?B?Z3JndUE5K0F0bXJaVHptRDBPd0RpRldhdWRUZ1VsQStRM0NWcXlRSkhJL1hN?=
 =?utf-8?B?K3Q0ZWVDL3dSMlVGNlF6SkxsTktoZ3BPNkQ5aWNqY3FlU2tqWGUwazg2OGJK?=
 =?utf-8?B?UmQ0eWxJT3hDekdkcG5FaktVbW40VlV4UkpTUWQrVTA1V0RwT1Vyc3dwSThJ?=
 =?utf-8?B?c3BJM013MjB3MVp3ZUlGUG5aWUJLa2JhTFBvcHE3RGhJcUJoTlQxT1BqdEZI?=
 =?utf-8?B?R0p2S29uNTh4a01hU2hzTjlCRDVxekNPYmpsbkNiRWpNZlZZMnVBaUdtbEcw?=
 =?utf-8?B?Z09WOFZYdDhCbkZIY0dDRVdCalVIckJKKzhKUkg2WCtuS1haZzBwbnMyQjV0?=
 =?utf-8?B?S09YOEROb2M1ZmZwSzNsb0U4T1MraWZQdjU5TC9KRW9DMDNnV3pxUT09?=
X-Exchange-RoutingPolicyChecked: Ld9VsrPwB23KnOlF2xnHI4LC9xbbtJAKXdBKosk+jkgBxSgzm7bSuvaoa8PzgeU4qZZKWGuCVlcayRJy+88D2zzoRxDCZfptTByIDKhOy4d9b5Odg4cddgVmH+D3vJcBBuaLhjLPCm7tHHuSVMTP8tvjd1/zyXbsncGhbLBtU15KGJM4bYtfwYzHCZOcab4d9Qzjd00OEjoc6DhjY0OxIzTTyxXNTBosNky4zG1aJED4SaG/vTp3avtiMA0Fecn903tdmJsAe4v4qroJqa0V/H/BuXrF+7zOYS9cuGhrQ51vDDD6VxXVzrluMRBKUETLlxfsioJfaHI1dCGR9VEzww==
X-MS-Exchange-CrossTenant-Network-Message-Id: f9769081-c8a8-48b6-65f0-08df5b8f1be6
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:10:31.9940 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AvWZX7elrAVyPDQ9aiL9KBoEnQjugmJwF6hb9RagSIkeZSQd49BrP3qsAMMfwn4JuoUJ4xMGoPguAiUZKqxt1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB7040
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 16-12-2026 20:42, Rodrigo Vivi wrote:
> xe_pmt_read() looks up the GUID of the region in the PMT discovery
> entries on every read, waiting for the firmware each time, while
> xe_vsec_get_guid() cached the PUNIT GUID.
>
> The GUIDs do not change, so keep the GUID of each record once it is
> found, and return it before waking the device or waiting for the
> firmware. xe_vsec_get_guid() and its PUNIT GUID cache go away later in
> the series, once its users move to xe_pmt_read().
>
> v6 (Rodrigo+LLM):
>   - Use XE_PMT_RECORD_MAX instead of a magic number (Karthik).
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Cc: Karthik Poosa <karthik.poosa@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_device_types.h |  3 +++
>   drivers/gpu/drm/xe/xe_vsec.c         | 11 +++++++++++
>   drivers/gpu/drm/xe/xe_vsec.h         |  2 ++
>   3 files changed, 16 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> index 62ca5c645179..1d79486a89c8 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -33,6 +33,7 @@
>   #include "xe_sysctrl_types.h"
>   #include "xe_tile_types.h"
>   #include "xe_validation.h"
> +#include "xe_vsec.h"
>   #include "xe_wedge_types.h"
>   
>   #if IS_ENABLED(CONFIG_DRM_XE_DEBUG)
> @@ -511,6 +512,8 @@ struct xe_device {
>   		u32 punit_guid_cache;
>   		/** @pmt.survivability_mode: cache of survivability mode state */
>   		bool survivability_mode;
> +		/** @pmt.telem_guid: cache of the telemetry GUID of each PMT record */
> +		u32 telem_guid[XE_PMT_RECORD_MAX];
>   	} pmt;
>   
>   	/** @soc_remapper: SoC remapper object */
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 48b76b7cf053..e12a7a57d1b3 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -767,6 +767,16 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
>   		return -EINVAL;
>   	}
>   
> +	static_assert(XE_PMT_BMG_OOBMSM_1 < XE_PMT_RECORD_MAX);
> +	static_assert(XE_PMT_CRI_GFSP < XE_PMT_RECORD_MAX);
> +
> +	scoped_guard(mutex, &xe->pmt.lock) {
> +		if (xe->pmt.telem_guid[record]) {
> +			*guid = xe->pmt.telem_guid[record];
> +			return 0;
> +		}
> +	}
> +
>   	if (!xe_pm_runtime_get_if_active(xe))
>   		return -ENODATA;
>   
> @@ -787,6 +797,7 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
>   			if (FIELD_GET(GUID_CAP_TYPE, val) == TELEMETRY &&
>   			    FIELD_GET(GUID_RECORD_ID, val) == record_id &&
>   			    xe_guid_instance(xe, val) == instance) {
> +				xe->pmt.telem_guid[record] = val;
>   				*guid = val;
>   				ret = 0;
>   				break;
> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index 36f343aa384a..b780a6694ae6 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -9,6 +9,8 @@
>   struct device;
>   struct xe_device;
>   
> +#define XE_PMT_RECORD_MAX 3
> +
>   /**
>    * enum xe_pmt_bmg_record - PMT records of BMG
>    * @XE_PMT_BMG_PUNIT: PUNIT

LGTM.

Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>


